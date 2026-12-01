"""Translate a GameCube program (a DOL) to C.

    python3 tools/gc_translate.py PROGRAM.dol OUTPUT_FOLDER

The output is the program's own code in another form: it is made on the machine of whoever owns the disc,
stays there, and is never part of this project.

Every stretch of code between two function starts becomes one C function. Registers live in the global
context (src/gc_cpu.h). A call sets the guest's link register and program counter and calls the C function;
on return the caller checks that the guest is where the call should return to and otherwise returns as well,
down to the dispatcher, which starts again from the guest's program counter. So a guest thread switch, an
interrupt, rfi or longjmp needs nothing special: whoever is on the C stack just leaves. Each function can be
entered at every address the guest can come back to (after a call, at a loop's head, at any address the
program's data mentions), and anything else is interpreted by a C interpreter built from the very same
instruction templates, until the program counter reaches code that has been translated.

The number of instructions is counted down block by block; below zero, the next loop head or function entry
goes back to the dispatcher, which is where time passes and interrupts are taken.
"""
import argparse, bisect, re, struct, sys
from pathlib import Path

# ---------------------------------------------------------------------------------------------- templates
# Fields are numbers when translating and C variables when interpreting: {d} {a} {b} {c} register fields,
# {sh} {mb} {me}, {crfd}, {i} (signed immediate as u32), {u} (unsigned immediate), {w} {q} quantised loads.
A0 = '(({a})?C.r[{a}]:0u)'
EA = '(' + A0 + '+{i})'; EAU = '(C.r[{a}]+{i})'; EAX = '(' + A0 + '+C.r[{b}])'; EAUX = '(C.r[{a}]+C.r[{b}])'
def arith(expr): return 'C.r[{d}]=' + expr + ';', 'd'
def logic(expr): return 'C.r[{a}]=' + expr + ';', 'a'
D = {   # primary opcode: (template, register whose value a record form compares, or None)
    7: ('C.r[{d}]=C.r[{a}]*{i};', None),
    8: ('C.r[{d}]=gc_addc(~C.r[{a}],{i},1u,&C.ca);', None),
    10: ('C.cr[{crfd}]=CMPU(C.r[{a}],{u});', None),
    11: ('C.cr[{crfd}]=CMPS(C.r[{a}],{i});', None),
    12: ('C.r[{d}]=gc_addc(C.r[{a}],{i},0u,&C.ca);', None),
    13: ('C.r[{d}]=gc_addc(C.r[{a}],{i},0u,&C.ca);C.cr[0]=CMPS(C.r[{d}],0u);', None),
    14: ('C.r[{d}]=' + EA + ';', None),
    15: ('C.r[{d}]=' + A0 + '+({u}<<16);', None),
    20: ('{{u32 m=gc_mask({mb},{me});C.r[{a}]=(gc_rol(C.r[{d}],{sh})&m)|(C.r[{a}]&~m);}}', 'a'),
    21: ('C.r[{a}]=gc_rol(C.r[{d}],{sh})&gc_mask({mb},{me});', 'a'),
    23: ('C.r[{a}]=gc_rol(C.r[{d}],C.r[{b}])&gc_mask({mb},{me});', 'a'),
    24: ('C.r[{a}]=C.r[{d}]|{u};', None), 25: ('C.r[{a}]=C.r[{d}]|({u}<<16);', None),
    26: ('C.r[{a}]=C.r[{d}]^{u};', None), 27: ('C.r[{a}]=C.r[{d}]^({u}<<16);', None),
    28: ('C.r[{a}]=C.r[{d}]&{u};C.cr[0]=CMPS(C.r[{a}],0u);', None),
    29: ('C.r[{a}]=C.r[{d}]&({u}<<16);C.cr[0]=CMPS(C.r[{a}],0u);', None),
    46: ('{{u32 e=' + EA + ',k;for(k={d};k<32u;k++,e+=4u)C.r[k]=LD32(e);}}', None),
    47: ('{{u32 e=' + EA + ',k;for(k={d};k<32u;k++,e+=4u)ST32(e,C.r[k]);}}', None),
}
def load(op, upd, idx):
    ea = {(0, 0): EA, (1, 0): EAU, (0, 1): EAX, (1, 1): EAUX}[upd, idx]
    u = 'C.r[{a}]=e;' if upd else ''
    body = {'lwz': 'C.r[{d}]=LD32(e);', 'lbz': 'C.r[{d}]=LD8(e);', 'lhz': 'C.r[{d}]=LD16(e);', 'lha': 'C.r[{d}]=(u32)(s32)(s16)LD16(e);',
            'stw': 'ST32(e,C.r[{d}]);', 'stb': 'ST8(e,C.r[{d}]);', 'sth': 'ST16(e,C.r[{d}]);',
            'lfs': 'C.f[{d}]=C.g[{d}]=LDF(e);', 'lfd': 'C.f[{d}]=LDD(e);', 'stfs': 'STF(e,C.f[{d}]);', 'stfd': 'STD(e,C.f[{d}]);'}[op]
    return '{{u32 e=' + ea + ';' + body + u + '}}', None
for k, op in ((32, 'lwz'), (34, 'lbz'), (36, 'stw'), (38, 'stb'), (40, 'lhz'), (42, 'lha'), (44, 'sth'), (48, 'lfs'), (50, 'lfd'), (52, 'stfs'), (54, 'stfd')):
    D[k] = load(op, 0, 0); D[k + 1] = load(op, 1, 0)
def psq(tpl, ea, w, q, upd): return tpl % (ea, q, w, w, 'C.r[{a}]=e;' if upd else '')
PSQ_LOAD = "{{u32 e=%s,q=C.gqr[{%s}];if(GC_LIKELY(!(q>>16))){{C.f[{d}]=LDF(e);C.g[{d}]={%s}?1.0:LDF(e+4u);}}else{{C.f[{d}]=gc_psq_l0(e,q);C.g[{d}]={%s}?1.0:gc_psq_l1(e,q);}}%s}}"
PSQ_STORE = "{{u32 e=%s,q=C.gqr[{%s}];if(GC_LIKELY(!(q&0xffffu))){{STF(e,C.f[{d}]);if(!{%s})STF(e+4u,C.g[{d}]);}}else gc_psq_st(e,q,{%s},C.f[{d}],C.g[{d}]);%s}}"
D[56] = (psq(PSQ_LOAD, EA, 'w', 'q', 0), None); D[57] = (psq(PSQ_LOAD, EAU, 'w', 'q', 1), None)
D[60] = (psq(PSQ_STORE, EA, 'w', 'q', 0), None); D[61] = (psq(PSQ_STORE, EAU, 'w', 'q', 1), None)
X31 = {
    0: ('C.cr[{crfd}]=CMPS(C.r[{a}],C.r[{b}]);', None), 32: ('C.cr[{crfd}]=CMPU(C.r[{a}],C.r[{b}]);', None),
    8: arith('gc_addc(~C.r[{a}],C.r[{b}],1u,&C.ca)'), 10: arith('gc_addc(C.r[{a}],C.r[{b}],0u,&C.ca)'), 11: arith('gc_mulhwu(C.r[{a}],C.r[{b}])'), 75: arith('gc_mulhw(C.r[{a}],C.r[{b}])'),
    40: arith('C.r[{b}]-C.r[{a}]'), 104: arith('0u-C.r[{a}]'), 136: arith('gc_addc(~C.r[{a}],C.r[{b}],C.ca,&C.ca)'), 138: arith('gc_addc(C.r[{a}],C.r[{b}],C.ca,&C.ca)'),
    200: arith('gc_addc(~C.r[{a}],0u,C.ca,&C.ca)'), 202: arith('gc_addc(C.r[{a}],0u,C.ca,&C.ca)'), 232: arith('gc_addc(~C.r[{a}],0xffffffffu,C.ca,&C.ca)'), 234: arith('gc_addc(C.r[{a}],0xffffffffu,C.ca,&C.ca)'),
    235: arith('C.r[{a}]*C.r[{b}]'), 266: arith('C.r[{a}]+C.r[{b}]'), 459: arith('gc_divwu(C.r[{a}],C.r[{b}])'), 491: arith('gc_divw(C.r[{a}],C.r[{b}])'),
    24: logic('(C.r[{b}]&32u)?0u:C.r[{d}]<<(C.r[{b}]&31u)'), 536: logic('(C.r[{b}]&32u)?0u:C.r[{d}]>>(C.r[{b}]&31u)'), 792: logic('gc_sraw(C.r[{d}],C.r[{b}],&C.ca)'), 824: logic('gc_sraw(C.r[{d}],{b},&C.ca)'),
    26: logic('gc_clz(C.r[{d}])'), 28: logic('C.r[{d}]&C.r[{b}]'), 60: logic('C.r[{d}]&~C.r[{b}]'), 124: logic('~(C.r[{d}]|C.r[{b}])'), 284: logic('~(C.r[{d}]^C.r[{b}])'),
    316: logic('C.r[{d}]^C.r[{b}]'), 412: logic('C.r[{d}]|~C.r[{b}]'), 444: logic('C.r[{d}]|C.r[{b}]'), 476: logic('~(C.r[{d}]&C.r[{b}])'),
    922: logic('(u32)(s32)(s16)C.r[{d}]'), 954: logic('(u32)(s32)(s8)C.r[{d}]'),
    19: ('C.r[{d}]=gc_mfcr();', None), 144: ('gc_mtcrf({crm},C.r[{d}]);', None), 512: ('C.cr[{crfd}]=(C.so<<3)|(C.ca<<1);C.so=C.ca=0u;', None),
    83: ('C.r[{d}]=C.msr;', None), 146: ('gc_mtmsr(C.r[{d}]);', None), 339: ('C.r[{d}]=gc_mfspr({spr});', None), 467: ('gc_mtspr({spr},C.r[{d}]);', None), 371: ('C.r[{d}]=gc_mftb({spr});', None),
    595: ('C.r[{d}]=C.spr[960u+({a}&15u)];', None), 210: ('C.spr[960u+({a}&15u)]=C.r[{d}];', None), 659: ('C.r[{d}]=C.spr[960u+(C.r[{b}]>>28)];', None), 242: ('C.spr[960u+(C.r[{b}]>>28)]=C.r[{d}];', None),
    54: ('', None), 86: ('', None), 246: ('', None), 278: ('', None), 470: ('', None), 982: ('', None), 598: ('', None), 854: ('', None), 306: ('', None), 566: ('', None), 4: ('', None),
    1014: ('gc_dcbz(' + EAX + ');', None),
    20: ('{{u32 e=' + EAX + ';C.r[{d}]=LD32(e);C.reserve=1u;}}', None), 150: ('if(C.reserve){{ST32(' + EAX + ',C.r[{d}]);C.reserve=0u;C.cr[0]=2u|C.so;}}else C.cr[0]=C.so;', None),
    534: ('{{u32 e=' + EAX + ';C.r[{d}]=__builtin_bswap32(LD32(e));}}', None), 662: ('{{u32 e=' + EAX + ';ST32(e,__builtin_bswap32(C.r[{d}]));}}', None),
    790: ('{{u32 e=' + EAX + ',v=LD16(e);C.r[{d}]=((v&255u)<<8)|(v>>8);}}', None), 918: ('{{u32 e=' + EAX + ',v=C.r[{d}];ST16(e,((v&255u)<<8)|((v>>8)&255u));}}', None),
    597: ('{{u32 e=' + A0 + ',n={b}?{b}:32u,k={d}-1u,t=0u;for(;n;n--,e++,t=(t+8u)&31u){{if(!t){{k=(k+1u)&31u;C.r[k]=0u;}}C.r[k]|=LD8(e)<<(24u-t);}}}}', None),
    725: ('{{u32 e=' + A0 + ',n={b}?{b}:32u,k={d}-1u,t=0u;for(;n;n--,e++,t=(t+8u)&31u){{if(!t)k=(k+1u)&31u;ST8(e,C.r[k]>>(24u-t));}}}}', None),
    983: ('ST32(' + EAX + ',(u32)gc_bits(C.f[{d}]));', None),
    310: ('{{u32 e=' + EAX + ';C.r[{d}]=LD32(e);}}', None), 438: ('{{u32 e=' + EAX + ';ST32(e,C.r[{d}]);}}', None),
}
for k, op in ((23, 'lwz'), (87, 'lbz'), (151, 'stw'), (215, 'stb'), (279, 'lhz'), (343, 'lha'), (407, 'sth'), (535, 'lfs'), (599, 'lfd'), (663, 'stfs'), (727, 'stfd')):
    X31[k] = load(op, 0, 1); X31[k + 32] = load(op, 1, 1)
for k in [8, 10, 40, 104, 136, 138, 200, 202, 232, 234, 235, 266, 459, 491]: X31[k + 512] = X31[k]    # the overflow-recording forms
X19 = {
    0: ('C.cr[{crfd}]=C.cr[{crfs}];', None), 150: ('', None),
    33: ('gc_crset({d},(gc_crbit({a})|gc_crbit({b}))^1u);', None), 129: ('gc_crset({d},gc_crbit({a})&(gc_crbit({b})^1u));', None), 193: ('gc_crset({d},gc_crbit({a})^gc_crbit({b}));', None),
    225: ('gc_crset({d},(gc_crbit({a})&gc_crbit({b}))^1u);', None), 257: ('gc_crset({d},gc_crbit({a})&gc_crbit({b}));', None), 289: ('gc_crset({d},gc_crbit({a})^gc_crbit({b})^1u);', None),
    417: ('gc_crset({d},gc_crbit({a})|(gc_crbit({b})^1u));', None), 449: ('gc_crset({d},gc_crbit({a})|gc_crbit({b}));', None),
}
F, G = 'C.f[{%s}]', 'C.g[{%s}]'
def s1(expr): return '{{double v=gc_sgl(' + expr + ');C.f[{d}]=v;C.g[{d}]=v;}}', 'fp'
X59 = {18: s1('C.f[{a}]/C.f[{b}]'), 20: s1('C.f[{a}]-C.f[{b}]'), 21: s1('C.f[{a}]+C.f[{b}]'), 24: s1('gc_fres(C.f[{b}])'), 25: s1('C.f[{a}]*C.f[{c}]'),
       28: s1('C.f[{a}]*C.f[{c}]-C.f[{b}]'), 29: s1('C.f[{a}]*C.f[{c}]+C.f[{b}]'), 30: s1('-(C.f[{a}]*C.f[{c}]-C.f[{b}])'), 31: s1('-(C.f[{a}]*C.f[{c}]+C.f[{b}])')}
def d1(expr): return 'C.f[{d}]=' + expr + ';', 'fp'
X63A = {18: d1('C.f[{a}]/C.f[{b}]'), 20: d1('C.f[{a}]-C.f[{b}]'), 21: d1('C.f[{a}]+C.f[{b}]'), 23: d1('C.f[{a}]>=-0.0?C.f[{c}]:C.f[{b}]'), 25: d1('C.f[{a}]*C.f[{c}]'), 26: d1('gc_frsqrte(C.f[{b}])'),
        28: d1('C.f[{a}]*C.f[{c}]-C.f[{b}]'), 29: d1('C.f[{a}]*C.f[{c}]+C.f[{b}]'), 30: d1('-(C.f[{a}]*C.f[{c}]-C.f[{b}])'), 31: d1('-(C.f[{a}]*C.f[{c}]+C.f[{b}])')}
X63 = {0: ('C.cr[{crfd}]=FCMP(C.f[{a}],C.f[{b}]);', 'fp'), 32: ('C.cr[{crfd}]=FCMP(C.f[{a}],C.f[{b}]);', 'fp'),
       12: s1('C.f[{b}]'), 14: d1('gc_dbl(0xfff8000000000000ull|gc_fctiw(C.f[{b}],0))'), 15: d1('gc_dbl(0xfff8000000000000ull|gc_fctiw(C.f[{b}],1))'),
       40: d1('gc_dbl(gc_bits(C.f[{b}])^0x8000000000000000ull)'), 72: d1('C.f[{b}]'), 136: d1('gc_dbl(gc_bits(C.f[{b}])|0x8000000000000000ull)'), 264: d1('gc_dbl(gc_bits(C.f[{b}])&0x7fffffffffffffffull)'),
       38: ('C.fpscr|=0x80000000u>>{d};', 'fp'), 70: ('C.fpscr&=~(0x80000000u>>{d});', 'fp'), 64: ('C.cr[{crfd}]=(C.fpscr>>(28u-4u*{crfs}))&15u;', 'fp'), 134: ('', 'fp'),
       583: d1('gc_dbl(0xfff8000000000000ull|C.fpscr)'), 711: ('{{u32 m=0u,k;for(k=0;k<8u;k++)if({fm}&(0x80u>>k))m|=0xf0000000u>>(4u*k);C.fpscr=(C.fpscr&~m)|((u32)gc_bits(C.f[{b}])&m);}}', 'fp')}
def p2(x, y): return '{{double v=' + x + ',w=' + y + ';C.f[{d}]=v;C.g[{d}]=w;}}', 'fp'
def ps(e): return p2('gc_sgl(' + e.replace('#', 'f') + ')', 'gc_sgl(' + e.replace('#', 'g') + ')')
X4A = {10: p2('gc_sgl(C.f[{a}]+C.g[{b}])', 'C.g[{c}]'), 11: p2('C.f[{c}]', 'gc_sgl(C.f[{a}]+C.g[{b}])'),
       12: p2('gc_sgl(C.f[{a}]*C.f[{c}])', 'gc_sgl(C.g[{a}]*C.f[{c}])'), 13: p2('gc_sgl(C.f[{a}]*C.g[{c}])', 'gc_sgl(C.g[{a}]*C.g[{c}])'),
       14: p2('gc_sgl(C.f[{a}]*C.f[{c}]+C.f[{b}])', 'gc_sgl(C.g[{a}]*C.f[{c}]+C.g[{b}])'), 15: p2('gc_sgl(C.f[{a}]*C.g[{c}]+C.f[{b}])', 'gc_sgl(C.g[{a}]*C.g[{c}]+C.g[{b}])'),
       18: ps('C.#[{a}]/C.#[{b}]'), 20: ps('C.#[{a}]-C.#[{b}]'), 21: ps('C.#[{a}]+C.#[{b}]'), 24: ps('gc_fres(C.#[{b}])'), 25: ps('C.#[{a}]*C.#[{c}]'), 26: ps('gc_frsqrte(C.#[{b}])'),
       23: p2('C.f[{a}]>=-0.0?C.f[{c}]:C.f[{b}]', 'C.g[{a}]>=-0.0?C.g[{c}]:C.g[{b}]'),
       28: ps('C.#[{a}]*C.#[{c}]-C.#[{b}]'), 29: ps('C.#[{a}]*C.#[{c}]+C.#[{b}]'), 30: ps('-(C.#[{a}]*C.#[{c}]-C.#[{b}])'), 31: ps('-(C.#[{a}]*C.#[{c}]+C.#[{b}])')}
def bitop(op): return p2('gc_dbl(gc_bits(C.f[{b}])' + op + ')', 'gc_dbl(gc_bits(C.g[{b}])' + op + ')')
X4 = {0: ('C.cr[{crfd}]=FCMP(C.f[{a}],C.f[{b}]);', 'fp'), 32: ('C.cr[{crfd}]=FCMP(C.f[{a}],C.f[{b}]);', 'fp'), 64: ('C.cr[{crfd}]=FCMP(C.g[{a}],C.g[{b}]);', 'fp'), 96: ('C.cr[{crfd}]=FCMP(C.g[{a}],C.g[{b}]);', 'fp'),
      40: bitop('^0x8000000000000000ull'), 72: p2('C.f[{b}]', 'C.g[{b}]'), 136: bitop('|0x8000000000000000ull'), 264: bitop('&0x7fffffffffffffffull'),
      528: p2('C.f[{a}]', 'C.f[{b}]'), 560: p2('C.f[{a}]', 'C.g[{b}]'), 592: p2('C.g[{a}]', 'C.f[{b}]'), 624: p2('C.g[{a}]', 'C.g[{b}]'), 1014: ('gc_dcbz(' + EAX + ');', None)}
X4P = {6: (psq(PSQ_LOAD, EAX, 'xw', 'xq', 0), 'fp'), 7: (psq(PSQ_STORE, EAX, 'xw', 'xq', 0), 'fp'), 38: (psq(PSQ_LOAD, EAUX, 'xw', 'xq', 1), 'fp'), 39: (psq(PSQ_STORE, EAUX, 'xw', 'xq', 1), 'fp')}
FP_D = set(range(48, 58)) | {60, 61}
FP_X31 = {535, 567, 599, 631, 663, 695, 727, 759, 983}

def template(w):
    """(template, record register, uses the floating-point unit) of a non-branch instruction, or None."""
    op = w >> 26; xo = (w >> 1) & 1023
    if op in D: return D[op] + (op in FP_D,) if op in FP_D else (D[op][0], D[op][1], False)
    if op == 31 and xo in X31: return X31[xo][0], X31[xo][1], xo in FP_X31
    if op == 19 and xo in X19: return X19[xo][0], None, False
    if op == 59 and (xo & 31) in X59: return X59[xo & 31][0], None, True
    if op == 63:
        if (xo & 31) in X63A and (xo & 31) >= 16: return X63A[xo & 31][0], None, True
        if xo in X63: return X63[xo][0], None, True
    if op == 4:
        if (xo & 31) in X4A: return X4A[xo & 31][0], None, True
        if (xo & 63) in X4P: return X4P[xo & 63][0], None, True
        if xo in X4: return X4[xo][0], None, xo != 1014
    return None
def fields(w):
    s = w & 0xffff; i = s - 0x10000 if s & 0x8000 else s; op = w >> 26
    f = dict(d=(w >> 21) & 31, a=(w >> 16) & 31, b=(w >> 11) & 31, c=(w >> 6) & 31, sh=(w >> 11) & 31, mb=(w >> 6) & 31, me=(w >> 1) & 31, crfd=(w >> 23) & 7, crfs=(w >> 18) & 7,
             i='0x%xu' % (i & 0xffffffff), u='0x%xu' % s, spr=((w >> 16) & 31) | ((w >> 6) & 0x3e0), crm=(w >> 12) & 255, fm=(w >> 17) & 255, w=(w >> 15) & 1, q=(w >> 12) & 7, xw=(w >> 10) & 1, xq=(w >> 7) & 7)
    if op in (56, 57, 60, 61): v = w & 0xfff; f['i'] = '0x%xu' % ((v - 0x1000 if v & 0x800 else v) & 0xffffffff)
    return f
REC = {20, 21, 23, 31}

# ---------------------------------------------------------------------------------------------- the interpreter
IFIELDS = dict(d='d', a='a', b='b', c='c', sh='b', mb='c', me='((w>>1)&31u)', crfd='(d>>2)', crfs='(a>>2)', i='si', u='(w&0xffffu)', spr='(a|((w>>6)&0x3e0u))', crm='((w>>12)&255u)', fm='((w>>17)&255u)',
               w='((w>>15)&1u)', q='((w>>12)&7u)', xw='((w>>10)&1u)', xq='((w>>7)&7u)')
def interpreter():
    out = ['#include "gc_cpu.h"', 'u32 gc_fetch(u32 pc);', 'int gc_in_text(u32 pc);',
           '/* One instruction at C.pc. */', 'void gc_step1(void){', ' u32 pc=C.pc,w=gc_fetch(pc),op=w>>26,d=(w>>21)&31u,a=(w>>16)&31u,b=(w>>11)&31u,c=(w>>6)&31u,xo=(w>>1)&1023u,rc=w&1u;u32 si=(u32)(s32)(s16)w;',
           ' C.cycles--;(void)c;(void)si;', ' if(!(C.msr&0x2000u)&&((op>=48u&&op<=61u)||op==63u||(op==4u&&xo!=1014u)||(op==31u&&(%s)))){gc_fpu_off();return;}' % '||'.join('xo==%du' % x for x in sorted(FP_X31)), ' C.pc=pc+4u;', ' switch(op){']
    def case(n, t, rec, indent, psq=False):
        f = dict(IFIELDS)
        if psq: f['i'] = '((w&0x800u)?(w&0xfffu)|0xfffff000u:(w&0xfffu))'
        s = t.format(**f)
        if rec in ('a', 'd'): s += 'if(rc)C.cr[0]=CMPS(C.r[%s],0u);' % rec
        return '%scase %d: %s break;' % (indent, n, s)
    for n in sorted(D): out.append(case(n, D[n][0], D[n][1], '  ', n in (56, 57, 60, 61)))
    out.append('  case 16: {u32 t=(u32)(s32)(s16)(w&0xfffcu)+((w&2u)?0u:pc),ok=1u;if(!(d&4u)){C.ctr--;ok=(C.ctr!=0u)^((d>>1)&1u);}if(!(d&16u)&&gc_crbit(a)!=((d>>3)&1u))ok=0u;if(w&1u)C.lr=pc+4u;if(ok)C.pc=t;break;}')
    out.append('  case 17: gc_sc(pc+4u); break;')
    out.append('  case 18: {u32 t=((w&0x3fffffcu)^0x2000000u)-0x2000000u;if(!(w&2u))t+=pc;if(w&1u)C.lr=pc+4u;C.pc=t;break;}')
    out.append('  case 19: switch(xo){')
    for n in sorted(X19): out.append(case(n, X19[n][0], None, '   '))
    for n, reg in ((16, 'lr'), (528, 'ctr')):
        out.append('   case %d: {u32 t=C.%s&~3u,ok=1u;if(!(d&4u)){C.ctr--;ok=(C.ctr!=0u)^((d>>1)&1u);}if(!(d&16u)&&gc_crbit(a)!=((d>>3)&1u))ok=0u;if(w&1u)C.lr=pc+4u;if(ok)C.pc=t;break;}' % (n, reg))
    out.append('   case 50: gc_rfi(); break;'); out.append('   default: gc_bad(pc,w);} break;')
    out.append('  case 31: switch(xo){')
    for n in sorted(X31): out.append(case(n, X31[n][0], X31[n][1], '   '))
    out.append('   default: gc_bad(pc,w);} break;')
    out.append('  case 59: switch(xo&31u){')
    for n in sorted(X59): out.append(case(n, X59[n][0], None, '   '))
    out.append('   default: gc_bad(pc,w);} break;')
    out.append('  case 63: switch(xo&31u){')
    for n in sorted(X63A): out.append(case(n, X63A[n][0], None, '   '))
    out.append('   default: switch(xo){')
    for n in sorted(X63): out.append(case(n, X63[n][0], None, '    '))
    out.append('    default: gc_bad(pc,w);}} break;')
    out.append('  case 4: switch(xo&31u){')
    for n in sorted(X4A): out.append(case(n, X4A[n][0], None, '   '))
    out.append('   case 6: case 7: switch(xo&63u){')
    for n in sorted(X4P): out.append(case(n, X4P[n][0], None, '    '))
    out.append('    } break;'); out.append('   default: switch(xo){')
    for n in sorted(X4): out.append(case(n, X4[n][0], None, '    '))
    out.append('    default: gc_bad(pc,w);}} break;')
    out.append('  default: gc_bad(pc,w);}'); out.append('}')
    out.append('void gc_interp(void){ do gc_step1(); while(C.cycles>=0&&!gc_in_text(C.pc)); }')
    return '\n'.join(out) + '\n'

# ---------------------------------------------------------------------------------------------- the program
class Program:
    def __init__(self, dol):
        h = struct.unpack('>57I', dol[:228]); self.sections = []
        for k in range(18):
            if h[36 + k]: self.sections.append((h[18 + k], dol[h[k]:h[k] + h[36 + k]], k < 7))
        self.bss, self.bss_size, self.entry = h[54], h[55], h[56]
        self.text = [(a, struct.unpack('>%dI' % (len(b) // 4), b[:len(b) // 4 * 4])) for a, b, t in self.sections if t]
        self.lo = min(a for a, _ in self.text); self.hi = max(a + 4 * len(w) for a, w in self.text)
        self.word = {}
        for a, ws in self.text:
            for k, w in enumerate(ws): self.word[a + 4 * k] = w
    def is_text(self, a): return a in self.word
def branch_target(w, pc):
    op = w >> 26
    if op == 18: t = ((w & 0x3fffffc) ^ 0x2000000) - 0x2000000
    elif op == 16: t = ((w & 0xfffc) ^ 0x8000) - 0x8000
    else: return None
    return (t if w & 2 else pc + t) & 0xffffffff
def analyse(p):
    starts = {p.entry}; starts.update(a for a, _ in p.text); pointers = set()
    for pc, w in p.word.items():
        if w >> 26 == 18 and w & 1:
            t = branch_target(w, pc)
            if p.is_text(t): starts.add(t)
    for a, b, t in p.sections:
        if t: continue
        for k in range(0, len(b) // 4 * 4, 4):
            v = struct.unpack_from('>I', b, k)[0]
            if v & 3 == 0 and p.is_text(v): pointers.add(v)
    # addresses built by a pair of instructions (lis and addi or ori) within a few instructions of each other
    for a, ws in p.text:
        hi = {}
        for k, w in enumerate(ws):
            op = w >> 26; d = (w >> 21) & 31; s = (w >> 16) & 31
            if op == 15 and s == 0: hi[d] = (k, (w & 0xffff) << 16)
            elif op in (14, 24):
                src = s if op == 14 else d
                if src in hi and k - hi[src][0] < 40:
                    imm = w & 0xffff; v = hi[src][1] + (imm - 0x10000 if op == 14 and imm & 0x8000 else imm)
                    v &= 0xffffffff
                    if v & 3 == 0 and p.is_text(v): pointers.add(v)
    # a pointed-at address right after a return starts a function of its own
    for v in pointers:
        prev = p.word.get(v - 4)
        if prev is None or prev in (0x4e800020, 0) : starts.add(v)
    return sorted(starts), pointers
def ends(w):
    """unconditional transfer: nothing falls through"""
    op = w >> 26; xo = (w >> 1) & 1023
    if op == 18: return not w & 1
    if op == 19 and xo in (16, 528): return ((w >> 21) & 20) == 20 and not w & 1
    if op == 19 and xo == 50: return True
    if op == 16: return ((w >> 21) & 20) == 20 and not w & 1
    return False
STACK = {32: 'lwz', 34: 'lbz', 36: 'stw', 38: 'stb', 40: 'lhz', 42: 'lha', 44: 'sth', 48: 'lfs', 50: 'lfd', 52: 'stfs', 54: 'stfd'}
STACK_C = {'lwz': 'C.r[{d}]=SLD32({e});', 'lbz': 'C.r[{d}]=SLD8({e});', 'lhz': 'C.r[{d}]=SLD16({e});', 'lha': 'C.r[{d}]=(u32)(s32)(s16)SLD16({e});', 'stw': 'SST32({e},C.r[{d}]);', 'stb': 'SST8({e},C.r[{d}]);', 'sth': 'SST16({e},C.r[{d}]);',
           'lfs': 'C.f[{d}]=C.g[{d}]=SLDF({e});', 'lfd': 'C.f[{d}]=SLDD({e});', 'stfs': 'SSTF({e},C.f[{d}]);', 'stfd': 'SSTD({e},C.f[{d}]);'}
SIZE = {'lwz': 4, 'stw': 4, 'lhz': 2, 'lha': 2, 'sth': 2, 'lbz': 1, 'stb': 1, 'lfs': 4, 'stfs': 4, 'lfd': 4, 'stfd': 4}
def imm_of(f): return int(f['i'][2:-1], 16)
def waiting_loop(words, at, t, pc):
    """A loop that only reads memory and compares, and whose every turn starts from the same registers: the address of its first load (as C), or
    None. Nothing changes inside it until an interrupt or a device does something, so the rest of the slice may pass at once. A walk along a
    list also only reads and compares, but takes the next turn's address from this one's, so it is getting somewhere."""
    body = words[(t - at) // 4:(pc - at) // 4]
    if len(body) > 8: return None
    ea, first, written = None, set(), set()                               # (first: registers read before the loop has written them)
    for w in body:
        op = w >> 26; xo = (w >> 1) & 1023; d, a, b = (w >> 21) & 31, (w >> 16) & 31, (w >> 11) & 31
        if op in (32, 34, 40, 42):
            if ea is None: f = fields(w); ea = EA.format(**f)
            reads, writes = [a] if a else [], [d]
        elif op in (10, 11): reads, writes = [a], []
        elif op in (21, 28): reads, writes = [d], [a]
        elif op == 15 and not a: reads, writes = [], [d]
        elif op == 31 and xo in (0, 32): reads, writes = [a, b], []
        elif op == 31 and xo == 444: reads, writes = [d, b], [a]
        elif op == 31 and xo in (922, 954): reads, writes = [d], [a]
        else: return None
        first |= set(reads) - written; written |= set(writes)
    return None if first & written else ea
def writes_reg(w, n):
    op = w >> 26; d = (w >> 21) & 31; a = (w >> 16) & 31
    if op in (7, 8, 12, 13, 14, 15, 32, 34, 40, 42): return d == n
    if op in (33, 35, 41, 43): return n in (d, a)
    if op in (37, 39, 45, 49, 51, 53, 55, 57, 61, 20, 21, 23, 24, 25, 26, 27, 28, 29): return a == n
    if op == 46: return d <= n
    if op == 31: return n in (d, a)
    return False
REF = re.compile(r'C\.(r|f|g|cr)\[(\d+)\]|C\.(lr|ctr|ca)\b')
LOCAL = {'r': 'r%s', 'f': 'f%s', 'g': 'g%s', 'cr': 'c%s'}
def local(text):
    """The template's text with the guest's registers as C locals."""
    return REF.sub(lambda m: LOCAL[m.group(1)] % m.group(2) if m.group(1) else m.group(3), text)
def key_of(m): return LOCAL[m.group(1)] % m.group(2) if m.group(1) else m.group(3)
def uses_defs(text):
    use, dfn = set(), set()
    for m in REF.finditer(text):
        k = key_of(m); after = text[m.end():m.end() + 2]; pointer = text[max(0, m.start() - 2):m.start()] in (',&', '(&')      # (the carry is written through a pointer; any other & is the operator)
        if pointer or after[:1] == '=' and after != '==': dfn.add(k)
        else: use.add(k)
    if 'if(C.reserve)' in text: use |= dfn
    return use, dfn
def home(k):
    if k in ('lr', 'ctr', 'ca'): return 'C.' + k
    return 'C.%s[%s]' % ({'r': 'r', 'f': 'f', 'g': 'g', 'c': 'cr'}[k[0]], k[1:])
VOLATILE_CR = {'c0', 'c5', 'c6', 'c7'}                                    # dead across calls and returns in compiled code (checked in main)
class Block:
    __slots__ = ('at', 'n', 'ops', 'use', 'dfn', 'succ', 'dirty_in', 'live', 'fp_in', 'call')
class Translator:
    """One guest function at a time. Registers are C locals inside a function: loaded where the guest can enter it (only those read before
    being written), stored before anything that leaves it or calls another (only those written since)."""
    def __init__(self, p, starts, pointers, fixed):
        self.p, self.starts, self.pointers, self.fixed = p, starts, pointers, fixed; self.start_set = set(starts); self.missing = {}; self.cr_seen = set()
    def local_pointers(self, at, end):
        k = bisect.bisect_left(self.plist, at); r = []
        while k < len(self.plist) and self.plist[k] < end: r.append(self.plist[k]); k += 1
        return r
    def call(self, t): return 'f_%08x()' % t if t in self.start_set else 'gc_call()'
    def plain(self, pc, w):
        """C text (with C.x registers) and whether it needs the floating-point unit, of an instruction that does not transfer control; None if unknown."""
        t = template(w)
        if t is None: return None
        op = w >> 26; xo = (w >> 1) & 1023; tpl, rec, fp = t; f = fields(w); s = None
        if op in STACK:
            o = STACK[op]; imm = imm_of(f)
            if f['a'] == 1 and imm & (SIZE[o] - 1) == 0: s = STACK_C[o].format(d=f['d'], e='C.r[1]+%s' % f['i'])
            elif f['a'] in self.fixed:
                e = (self.fixed[f['a']] + imm) & 0xffffffff
                if e & (SIZE[o] - 1) == 0 and 0x80000000 <= e < 0x81800000: s = STACK_C[o].format(d=f['d'], e='0x%xu' % e)
        elif op == 14 and f['a'] in self.fixed: s = 'C.r[%d]=0x%xu;' % (f['d'], (self.fixed[f['a']] + imm_of(f)) & 0xffffffff)
        elif op == 37 and f['a'] == 1 and f['d'] == 1 and imm_of(f) & 3 == 0: s = '{u32 e=C.r[1]+%s;SST32(e,C.r[1]);C.r[1]=e;}' % f['i']
        elif op in (46, 47):
            b = '(C.r[%d]+%s)' % (f['a'], f['i']) if f['a'] else f['i']; st = f['a'] == 1 and imm_of(f) & 3 == 0
            s = '{u32 e=%s;' % b + ''.join(('C.r[%d]=%s(e+%du);' % (k, 'SLD32' if st else 'LD32', 4 * (k - f['d'])) if op == 46 else '%s(e+%du,C.r[%d]);' % ('SST32' if st else 'ST32', 4 * (k - f['d']), k)) for k in range(f['d'], 32)) + '}'
        elif op == 31 and xo in (597, 725): return None                    # (string moves name registers by number: interpreted)
        elif op == 31 and xo == 339 and f['spr'] in (8, 9): s = 'C.r[%d]=C.%s;' % (f['d'], 'lr' if f['spr'] == 8 else 'ctr')
        elif op == 31 and xo == 467 and f['spr'] in (8, 9): s = 'C.%s=C.r[%d];' % ('lr' if f['spr'] == 8 else 'ctr', f['d'])
        elif op == 31 and xo == 339 and f['spr'] == 1: s = 'C.r[%d]=(gc_mfspr(1)&~0x20000000u)|(C.ca<<29);' % f['d']
        elif op == 31 and xo == 467 and f['spr'] == 1: s = 'gc_mtspr(1,C.r[%d]);C.ca=(C.r[%d]>>29)&1u;' % (f['d'], f['d'])
        elif op == 31 and xo == 19: s = 'C.r[%d]=%s;' % (f['d'], '|'.join('((C.cr[%d]&15u)<<%du)' % (k, 28 - 4 * k) for k in range(8)))
        elif op == 31 and xo == 144: s = ''.join('C.cr[%d]=(C.r[%d]>>%du)&15u;' % (k, f['d'], 28 - 4 * k) for k in range(8) if f['crm'] & (0x80 >> k))
        elif op == 31 and xo == 512: s = 'C.cr[%d]=(C.ca<<1);C.ca=0u;' % f['crfd']
        elif op == 19 and xo in X19 and xo not in (0, 150):
            bit = lambda n: '((C.cr[%d]>>%du)&1u)' % (n >> 2, 3 - (n & 3)); A, B = bit(f['a']), bit(f['b'])
            e = {33: '(%s|%s)^1u', 129: '%s&(%s^1u)', 193: '%s^%s', 225: '(%s&%s)^1u', 257: '%s&%s', 289: '(%s^%s)^1u', 417: '%s|(%s^1u)', 449: '%s|%s'}[xo] % (A, B)
            if f['a'] == f['b'] and xo in (193, 289): e = '0u' if xo == 193 else '1u'
            k, sh = f['d'] >> 2, 3 - (f['d'] & 3); s = 'C.cr[%d]=(C.cr[%d]&%du)|((%s)<<%du);' % (k, k, 15 & ~(1 << sh), e, sh)
        if s is None: s = tpl.format(**f)
        if rec in ('a', 'd') and w & 1 and op in REC: s += 'C.cr[0]=CMPS(C.r[%d],0u);' % f[rec]
        s = re.sub(r'\(\((\d+)\)\?(C\.r\[\d+\]):0u\)', lambda m: m.group(2) if int(m.group(1)) else '0u', s)
        return s, fp
    def function(self, at, end):
        p = self.p; words = []; pc = at
        while pc < end and pc in p.word: words.append(p.word[pc]); pc += 4
        end = pc; n = len(words); labels = {at}; entries = {at}; loops = set(); after_call = set(); leaders = {at}
        kind = lambda w: (w >> 26, (w >> 1) & 1023)
        for k, w in enumerate(words):
            pc = at + 4 * k; op, xo = kind(w); t = branch_target(w, pc); br = op in (16, 18) or (op == 19 and xo in (16, 528))
            if t is not None and at <= t < end and not w & 1:
                labels.add(t); leaders.add(t)
                if t <= pc: loops.add(t); entries.add(t)
            if br and w & 1 or op == 17:
                if pc + 4 < end: labels.add(pc + 4); entries.add(pc + 4); after_call.add(pc + 4)
            if br or op == 17 or (op == 19 and xo == 50) or w == 0: leaders.add(pc + 4)
        ptrs = self.local_pointers(at, end); labels.update(ptrs); entries.update(ptrs); leaders.update(ptrs)
        has_bctr = any(kind(w) == (19, 528) and not w & 1 for w in words)
        order = sorted(x for x in leaders if x < end); blocks = {}
        for k, a in enumerate(order):
            b = Block(); b.at = a; b.n = ((order[k + 1] if k + 1 < len(order) else end) - a) // 4; b.ops = []; b.use = set(); b.dfn = set(); b.succ = []; b.dirty_in = set(); b.live = set(); b.fp_in = None; b.call = None; blocks[a] = b
            for i in range(b.n):
                pc = a + 4 * i; w = words[(pc - at) // 4]; op, xo = kind(w); bo = (w >> 21) & 31; bi = (w >> 16) & 31; nxt = pc + 4
                if op in (16, 18) or (op == 19 and xo in (16, 528)):
                    cond = []; pre = ''
                    if op != 18:
                        if not bo & 4: pre = 'C.ctr=C.ctr-1u;'; cond.append('C.ctr==0u' if bo & 2 else 'C.ctr!=0u')
                        if not bo & 16: cond.append('%s(C.cr[%d]&%du)' % ('' if bo & 8 else '!', bi >> 2, 8 >> (bi & 3)))
                    b.ops.append(('branch', pc, w, pre, '&&'.join(cond)))
                    t = branch_target(w, pc)
                    if w & 1: b.call = nxt; b.succ = [nxt] if nxt < end else []
                    else:
                        if op in (16, 18) and at <= t < end: b.succ.append(t)
                        if op == 19 and xo == 528: b.succ += sorted(entries)
                        if cond and nxt < end: b.succ.append(nxt)
                elif op == 17 or (op == 19 and xo == 50): b.ops.append(('leave', pc, w)); b.call = None
                else:
                    r = None if w == 0 else self.plain(pc, w)
                    if r is None:
                        if w: self.missing[w] = self.missing.get(w, 0) + 1
                        b.ops.append(('interp', pc, w)); break
                    b.ops.append(('op', pc, w, r[0], r[1]))
            last = words[(a - at) // 4 + b.n - 1]; lo, lx = kind(last)
            if not (lo in (16, 18) or (lo == 19 and lx in (16, 528, 50)) or lo == 17 or b.ops[-1][0] == 'interp') and a + 4 * b.n < end: b.succ.append(a + 4 * b.n)
        # what is written and not yet stored on the way into each block
        def dirty_after(b, d):
            d = set(d)
            for o in b.ops:
                if o[0] == 'op': d |= uses_defs(o[3])[1]
                elif o[0] == 'branch' and o[3]: d.add('ctr')
            return d
        work = list(order)
        while work:
            b = blocks[work.pop()]; out = set() if b.call else dirty_after(b, b.dirty_in)
            # (a conditional call leaves what is written unstored on the path that does not call)
            if b.call and b.ops[-1][4]: out = dirty_after(b, b.dirty_in)
            for t in b.succ:
                if not out <= blocks[t].dirty_in: blocks[t].dirty_in |= out; work.append(t)
        # what is read before being written, where storing what may be unstored counts as reading it
        def exits(o, d):
            """registers stored when op o leaves the function or calls"""
            if o[0] in ('leave', 'interp'): return d
            if o[0] == 'branch':
                op, xo = kind(o[2]); t = branch_target(o[2], o[1])
                if o[2] & 1 or op == 19 or not at <= t < end: return self.keep(d, o[2])
            return set()
        def live_in(b):
            live = set()
            for t in b.succ: live |= blocks[t].live
            if b.call: live = (live if b.ops[-1][4] else set())
            # walk backwards with the set of unstored registers known at each op
            d = set(b.dirty_in); ds = []
            for o in b.ops:
                ds.append(set(d))
                if o[0] == 'op': d |= uses_defs(o[3])[1]
                elif o[0] == 'branch' and o[3]: d.add('ctr')
            if b.ops and b.ops[-1][0] in ('op',) and a_end(b): live |= self.keep(d, 0)
            for o, dd in zip(reversed(b.ops), reversed(ds)):
                if o[0] == 'op':
                    u, f = uses_defs(o[3]); live = (live - f) | u
                    if o[4]: live |= dd                                     # (the floating-point check may leave here)
                elif o[0] == 'branch':
                    dx = dd | ({'ctr'} if o[3] else set()); live |= exits(o, dx); op, xo = kind(o[2])
                    for m in REF.finditer(o[4]): live.add(key_of(m))
                    if op == 19: live.add('lr' if xo == 16 else 'ctr')
                    if o[3]: live.add('ctr')
                else: live |= dd
            if b.at in loops or b.at == at: live |= b.dirty_in
            return live
        def a_end(b): return b.at + 4 * b.n >= end
        pred = {a: [] for a in order}
        for a in order:
            for t in blocks[a].succ: pred[t].append(a)
        work = list(order)
        while work:
            a = work.pop(); v = live_in(blocks[a])
            if v != blocks[a].live: blocks[a].live = v; work += pred[a]
        # a condition field that compiled code does not carry across calls must really not be: read before written, at a start or after a call
        def reads(b, live):
            for o in reversed(b.ops):
                if o[0] == 'op':
                    u, f = uses_defs(o[3]); save = kind(o[2]) == (31, 19)          # (saving the whole register reads nothing that matters)
                    live = (live - f) | (set() if save else u & VOLATILE_CR)
                elif o[0] == 'branch':
                    if b.call and not o[4]: live = set()
                    for m in REF.finditer(o[4]):
                        if key_of(m) in VOLATILE_CR: live = live | {key_of(m)}
            return live
        carried = {a: set() for a in order}; work = list(order)
        while work:
            a = work.pop(); v = reads(blocks[a], set().union(*[carried[t] for t in blocks[a].succ]) if blocks[a].succ else set())
            if v != carried[a]: carried[a] = v; work += pred[a]
        self.cr_seen |= carried[at] if n else set()
        for a in after_call:
            if a in carried: self.cr_seen |= carried[a]
        # is the floating-point unit known to be on when a block starts?
        for a in order: blocks[a].fp_in = a not in entries
        work = list(order)
        while work:
            b = blocks[work.pop()]; ok = b.fp_in
            for o in b.ops:
                if o[0] == 'op':
                    if o[4]: ok = True
                    if 'gc_mtmsr' in o[3]: ok = False
            if b.call: ok = False
            for t in b.succ:
                if blocks[t].fp_in and not ok: blocks[t].fp_in = False; work.append(t)
        # ---- the text
        names = set()
        for a in order:
            names |= blocks[a].live
            for o in blocks[a].ops:
                if o[0] == 'op': u, f = uses_defs(o[3]); names |= u | f
                elif o[0] == 'branch':
                    for m in REF.finditer(o[3] + o[4]): names.add(key_of(m))
                    if kind(o[2])[0] == 19: names.add('lr' if kind(o[2])[1] == 16 else 'ctr')
        rank = lambda k: (k[0] in 'fg', k)
        ints = sorted((k for k in names if k[0] not in 'fg'), key=rank); flo = sorted((k for k in names if k[0] in 'fg'), key=rank)
        store = lambda d: ''.join('%s=%s;' % (home(k), k) for k in sorted(d, key=rank))
        load = lambda d: ''.join('%s=%s;' % (k, home(k)) for k in sorted(d, key=rank))
        out = []; ap = out.append
        ap('void f_%08x(void){' % at)
        if ints: ap(' u32 %s;' % ','.join(ints))
        if flo: ap(' double %s;' % ','.join(flo))
        ap(' if(C.pc!=0x%08xu)switch(C.pc){%s default: gc_interp();return;}' % (at, ''.join('case 0x%xu: %s' % (e, ('goto R_%x;' % e) if e in after_call else '%sgoto L_%x;' % (load(blocks[e].live), e)) for e in sorted(entries - {at}) if e in blocks)) if len(entries) > 1 else ' if(C.pc!=0x%08xu){gc_interp();return;}' % at)
        ap(' ' + load(blocks[at].live))
        for a in order:
            b = blocks[a]; d = set(b.dirty_in); fp_ok = b.fp_in
            if a in after_call: ap(' goto L_%x; R_%x: %s' % (a, a, load(b.live)))
            if a in labels: ap(' L_%x:;' % a)
            if a == at or a in loops: ap(' if(GC_UNLIKELY(C.cycles<0)){%sC.pc=0x%xu;return;}' % (store(d), a))
            ap(' C.cycles-=%d;' % b.n)
            for o in b.ops:
                pc = o[1]; w = o[2]
                if o[0] == 'op':
                    if o[4] and not fp_ok: ap(' if(GC_UNLIKELY(!(C.msr&0x2000u))){%sC.pc=0x%xu;gc_fpu_off();return;}' % (store(d), pc)); fp_ok = True
                    t = local(o[3]); ap(' ' + t); d |= uses_defs(o[3])[1]
                    if 'gc_mtmsr' in t: fp_ok = False; ap(' if(C.cycles<0&&C.pending){%sC.pc=0x%xu;gc_interp();return;}' % (store(d), pc + 4))
                elif o[0] == 'interp': ap(' %sC.pc=0x%xu;gc_interp();return;' % (store(d), pc))
                elif o[0] == 'leave': ap(' %s%s;return;' % (store(d), 'gc_rfi()' if w >> 26 == 19 else 'gc_sc(0x%xu)' % (pc + 4)))
                else:
                    op, xo = kind(w); nxt = pc + 4; link = w & 1; pre, cond = local(o[3]), local(o[4])
                    if o[3]: d.add('ctr')
                    st = store(self.keep(d, w)); t = branch_target(w, pc)
                    if op in (16, 18):
                        if link: body = '%sC.lr=0x%xu;C.pc=0x%xu;%s;if(GC_UNLIKELY(C.pc!=0x%xu))return;' % (st, nxt, t, self.call(t), nxt)
                        elif at <= t < end:
                            idle = waiting_loop(words, at, t, pc) if t <= pc and (w >> 21) & 4 else None
                            body = ('if((%s^0x80000000u)<GC_RAM_SIZE)C.cycles=-1;' % local(re.sub(r'\(\((\d+)\)\?(C\.r\[\d+\]):0u\)', lambda m: '0x%xu' % self.fixed[int(m.group(1))] if int(m.group(1)) in self.fixed else m.group(2) if int(m.group(1)) else '0u', idle)) if idle else '') + 'goto L_%x;' % t
                        else: body = '%sC.pc=0x%xu;%s;return;' % (st, t, self.call(t))
                    else:
                        reg = 'lr' if xo == 16 else 'ctr'
                        if link: body = 'u32 t=%s&~3u;%sC.lr=0x%xu;C.pc=t;gc_call();if(GC_UNLIKELY(C.pc!=0x%xu))return;' % (reg, st, nxt, nxt)
                        elif xo == 16: body = '%sC.pc=lr&~3u;return;' % st
                        else: body = 'C.pc=ctr&~3u;switch(C.pc){%s default:;}%s if(C.pc>=0x%xu&&C.pc<0x%xu)gc_interp();else gc_call();return;' % (''.join('case 0x%xu: goto L_%x;' % (e, e) for e in sorted(entries) if e in blocks), st, at, end)
                    if link: body += ('goto R_%x;' % nxt) if nxt < end else 'C.pc=0x%xu;return;' % nxt
                    ap(' %s%s{%s}' % (pre, 'if(%s)' % cond if cond else '', body))
            if b.ops and b.ops[-1][0] == 'op' and a_end(b): ap(' %sC.pc=0x%xu;%s;return;' % (store(self.keep(d, 0)), end, self.call(end)))
            elif b.ops and b.ops[-1][0] == 'branch' and a_end(b) and b.ops[-1][4]: ap(' %sC.pc=0x%xu;%s;return;' % (store(self.keep(d, 0)), end, self.call(end)))
        ap('}')
        return out
    def keep(self, d, w):
        """What has to be stored when the function calls or returns: condition fields that compiled code never carries across are not."""
        return {x for x in d if x not in VOLATILE_CR} if not self.all_cr else d
    all_cr = False
def fixed_registers(p):
    """r2 and r13 point at the two small-data areas; the start-up code sets them and nothing else may."""
    out = {}
    for n in (2, 13):
        hi = None
        for pc in sorted(p.word):
            w = p.word[pc]
            if w >> 26 == 15 and (w >> 21) & 31 == n and (w >> 16) & 31 == 0: hi = (w & 0xffff) << 16
            elif w >> 26 == 24 and (w >> 16) & 31 == n and (w >> 21) & 31 == n and hi is not None: out[n] = hi | (w & 0xffff); break
    return out
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('dol'); ap.add_argument('out'); ap.add_argument('--shards', type=int, default=64); ap.add_argument('-v', action='store_true'); a = ap.parse_args()
    p = Program(Path(a.dol).read_bytes()); out = Path(a.out); out.mkdir(parents=True, exist_ok=True)
    starts, pointers = analyse(p); fixed = fixed_registers(p); tr = Translator(p, starts, pointers, fixed); tr.plist = sorted(pointers)
    def segment_end(s):
        for base, ws in p.text:
            if base <= s < base + 4 * len(ws): return base + 4 * len(ws)
    funcs = []
    for k, s in enumerate(starts):
        end = min(starts[k + 1] if k + 1 < len(starts) else 1 << 32, segment_end(s)); funcs.append((s, end))
    per = sum(e - s for s, e in funcs) // a.shards + 4; shard = []; size = 0; n = 0
    decl = ''.join('void f_%08x(void);' % s + ('\n' if k % 6 == 5 else '') for k, (s, _) in enumerate(funcs))
    (out / 'gc_funcs.h').write_text('#include "gc_cpu.h"\n' + decl + '\n')
    for f in out.glob('part_*.c'): f.unlink()
    def flush():
        nonlocal shard, size, n
        if shard: (out / ('part_%03d.c' % n)).write_text('#include "gc_funcs.h"\n' + '\n'.join(shard) + '\n'); n += 1
        shard = []; size = 0
    texts = [tr.function(s, e) for s, e in funcs]
    if tr.cr_seen:                                  # some code does carry one: store them all everywhere
        print('condition fields carried across calls:', sorted(tr.cr_seen)); tr.all_cr = True; texts = [tr.function(s, e) for s, e in funcs]
    for (s, e), text in zip(funcs, texts):
        shard += text; size += e - s
        if size >= per: flush()
    flush()
    t = ['#include "gc_funcs.h"', 'const u32 gc_func_count=%du;' % len(funcs), 'const u32 gc_text_lo=0x%xu,gc_text_hi=0x%xu;' % (p.lo, p.hi), 'const u32 gc_func_start[]={']
    t += [','.join('0x%xu' % s for s, _ in funcs[k:k + 10]) + ',' for k in range(0, len(funcs), 10)] + ['};', 'void (*const gc_func[])(void)={']
    t += [','.join('f_%08x' % s for s, _ in funcs[k:k + 8]) + ',' for k in range(0, len(funcs), 8)] + ['};']
    (out / 'gc_table.c').write_text('\n'.join(t) + '\n'); (out / 'gc_interp.c').write_text(interpreter())
    print('functions %d, shards %d, fixed registers %s, code addresses in data %d, untranslated words %s' % (len(funcs), n, {k: hex(v) for k, v in fixed.items()}, len(pointers), {hex(k): v for k, v in tr.missing.items()}))
if __name__ == '__main__': main()
