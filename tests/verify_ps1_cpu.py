"""Differential test of the PlayStation R3000A interpreter.

An independent reference interpreter, written from the MIPS I instruction definitions, runs random
programs; each program is also wrapped in a minimal PlayStation disc image and booted through the
core's real loader. Final registers, HI/LO and a memory window must agree.

Every program then runs a second time with a timer interrupt landing somewhere inside it. The
interrupt goes through the exception vector, the BIOS replacement's handler, a hook the test
installs, and ReturnFromException, and must leave the program's results unchanged. One difference is
the processor's own: a load still in flight completes before the interrupt is taken, so the
reference lands its pending load at the instruction the interrupt reported.
Last, programs that wait in loops for a counter a repeating timer interrupt bumps, once in a loop that
changes nothing and once in one that also counts down a timeout in memory, run with the core's
waiting-loop skip off and on: the log of where every interrupt landed, the timeout left and the
registers must be the same.
Usage: python3 tests/verify_ps1_cpu.py [--programs 400] [--seed 1]
"""
import argparse, random, struct, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from machine import Machine
M32 = 0xffffffff
def s32(x): x &= M32; return x - (1 << 32) if x & 0x80000000 else x
def s16(x): x &= 0xffff; return x - 0x10000 if x & 0x8000 else x
class Ref:
    def __init__(self, code, base, entry):
        self.r = [0] * 32; self.hi = self.lo = 0; self.mem = {}; self.pc = entry; self.npc = entry + 4; self.pend = None
        for i in range(0, len(code), 4): self.mem[(base + i) & 0x1ffffc] = struct.unpack_from('<I', code, i)[0]
    def rw(self, a): return self.mem.get(a & 0x1ffffc, 0)
    def ww(self, a, v): self.mem[a & 0x1ffffc] = v & M32
    def rb(self, a, n): return (self.rw(a) >> ((a & 3) * 8)) & ((1 << (8 * n)) - 1)
    def wb(self, a, n, v):
        sh = (a & 3) * 8; m = ((1 << (8 * n)) - 1) << sh; self.ww(a, (self.rw(a) & ~m) | ((v << sh) & m))
    def land(self):
        if self.pend: self.r[self.pend[0]] = self.pend[1]; self.pend = None
    def step(self):
        o = self.rw(self.pc); pc = self.pc; self.pc = self.npc; self.npc = (self.npc + 4) & M32
        op = o >> 26; rs = (o >> 21) & 31; rt = (o >> 16) & 31; rd = (o >> 11) & 31; sa = (o >> 6) & 31; imm = o & 0xffff; si = s16(imm)
        a = self.r[rs]; b = self.r[rt]; pend = self.pend; self.pend = None; mb = b; out = None
        if pend:
            if 32 <= op <= 38 and rt == pend[0]: mb = pend[1]; pend = None
        def load(reg, v):
            if reg: self.pend = (reg, v & M32)
        def setr(reg, v):
            nonlocal out
            out = (reg, v & M32)
        ad = (a + si) & M32; al = ad & 3
        if op == 0:
            f = o & 63
            if f == 0: setr(rd, b << sa)
            elif f == 2: setr(rd, b >> sa)
            elif f == 3: setr(rd, s32(b) >> sa)
            elif f == 4: setr(rd, b << (a & 31))
            elif f == 6: setr(rd, b >> (a & 31))
            elif f == 7: setr(rd, s32(b) >> (a & 31))
            elif f == 8: self.npc = a
            elif f == 9: setr(rd, pc + 8); self.npc = a
            elif f == 16: setr(rd, self.hi)
            elif f == 17: self.hi = a
            elif f == 18: setr(rd, self.lo)
            elif f == 19: self.lo = a
            elif f == 24: p = s32(a) * s32(b); self.hi = (p >> 32) & M32; self.lo = p & M32
            elif f == 25: p = a * b; self.hi = (p >> 32) & M32; self.lo = p & M32
            elif f == 26:
                n, d = s32(a), s32(b)
                if d == 0: self.lo = M32 if n >= 0 else 1; self.hi = a
                elif n == -0x80000000 and d == -1: self.lo = 0x80000000; self.hi = 0
                else:
                    q = abs(n) // abs(d); q = -q if (n < 0) != (d < 0) else q; self.lo = q & M32; self.hi = (n - q * d) & M32
            elif f == 27:
                if b == 0: self.lo = M32; self.hi = a
                else: self.lo = a // b; self.hi = a % b
            elif f in (32, 33): setr(rd, a + b)
            elif f in (34, 35): setr(rd, a - b)
            elif f == 36: setr(rd, a & b)
            elif f == 37: setr(rd, a | b)
            elif f == 38: setr(rd, a ^ b)
            elif f == 39: setr(rd, ~(a | b))
            elif f == 42: setr(rd, 1 if s32(a) < s32(b) else 0)
            elif f == 43: setr(rd, 1 if a < b else 0)
            else: raise ValueError('special %d' % f)
        elif op == 1:
            c = s32(a) < 0 if (rt & 1) == 0 else s32(a) >= 0
            if (rt & 0x1e) == 0x10: setr(31, pc + 8)
            if c: self.npc = (pc + 4 + si * 4) & M32
        elif op == 2: self.npc = ((pc + 4) & 0xf0000000) | ((o & 0x3ffffff) << 2)
        elif op == 3: setr(31, pc + 8); self.npc = ((pc + 4) & 0xf0000000) | ((o & 0x3ffffff) << 2)
        elif op in (4, 5, 6, 7):
            c = {4: a == b, 5: a != b, 6: s32(a) <= 0, 7: s32(a) > 0}[op]
            if c: self.npc = (pc + 4 + si * 4) & M32
        elif op in (8, 9): setr(rt, a + si)
        elif op == 10: setr(rt, 1 if s32(a) < si else 0)
        elif op == 11: setr(rt, 1 if a < (si & M32) else 0)
        elif op == 12: setr(rt, a & imm)
        elif op == 13: setr(rt, a | imm)
        elif op == 14: setr(rt, a ^ imm)
        elif op == 15: setr(rt, imm << 16)
        elif op == 32: v = self.rb(ad, 1); load(rt, v - 256 if v & 128 else v)
        elif op == 33: v = self.rb(ad, 2); load(rt, v - 65536 if v & 32768 else v)
        elif op == 34: w = self.rw(ad); load(rt, [(mb & 0x00ffffff) | (w << 24), (mb & 0xffff) | (w << 16), (mb & 0xff) | (w << 8), w][al])
        elif op == 35: load(rt, self.rw(ad))
        elif op == 36: load(rt, self.rb(ad, 1))
        elif op == 37: load(rt, self.rb(ad, 2))
        elif op == 38: w = self.rw(ad); load(rt, [w, (mb & 0xff000000) | (w >> 8), (mb & 0xffff0000) | (w >> 16), (mb & 0xffffff00) | (w >> 24)][al])
        elif op == 40: self.wb(ad, 1, b)
        elif op == 41: self.wb(ad, 2, b)
        elif op == 42: w = self.rw(ad); self.ww(ad, [(w & 0xffffff00) | (b >> 24), (w & 0xffff0000) | (b >> 16), (w & 0xff000000) | (b >> 8), b][al])
        elif op == 43: self.ww(ad, b)
        elif op == 46: w = self.rw(ad); self.ww(ad, [b, (w & 0xff) | (b << 8), (w & 0xffff) | (b << 16), (w & 0xffffff) | (b << 24)][al])
        else: raise ValueError('op %d' % op)
        if pend: self.r[pend[0]] = pend[1]
        if out and out[0]: self.r[out[0]] = out[1]
        self.r[0] = 0
def R(f, rs, rt, rd, sa=0): return (rs << 21) | (rt << 16) | (rd << 11) | (sa << 6) | f
def I(op, rs, rt, imm): return (op << 26) | (rs << 21) | (rt << 16) | (imm & 0xffff)
BASE = 0x80010000; SCR = 0x80100000; SREG = 23        # s7 holds the scratch window address and is never a destination
def program(rng, n=220):
    code = []; regs = [r for r in range(1, 26) if r != SREG]
    for r in regs: v = rng.choice([rng.getrandbits(32), rng.getrandbits(8), M32 - rng.getrandbits(4), 0x80000000, 0x7fffffff, 0]); code += [I(15, 0, r, v >> 16), I(13, r, r, v & 0xffff)]
    code += [I(15, 0, SREG, SCR >> 16), I(13, SREG, SREG, SCR & 0xffff)]
    body = 0
    while body < n:
        k = rng.random(); a, b, d = rng.choice(regs + [0]), rng.choice(regs + [0]), rng.choice(regs)
        if k < 0.34: code.append(R(rng.choice([33, 35, 36, 37, 38, 39, 42, 43]), a, b, d))
        elif k < 0.46: code.append(R(rng.choice([0, 2, 3]), 0, b, d, rng.randrange(32)) if rng.random() < .6 else R(rng.choice([4, 6, 7]), a, b, d))
        elif k < 0.60: code.append(I(rng.choice([9, 10, 11, 12, 13, 14]), a, d, rng.getrandbits(16)) if rng.random() < .9 else I(15, 0, d, rng.getrandbits(16)))
        elif k < 0.68: code.append(R(rng.choice([24, 25, 26, 27]), a, b, 0) if rng.random() < .6 else R(rng.choice([16, 18]), 0, 0, d) if rng.random() < .8 else R(rng.choice([17, 19]), a, 0, 0))
        elif k < 0.84:
            op = rng.choice([32, 33, 34, 35, 36, 37, 38, 40, 41, 42, 43, 46]); off = rng.randrange(0, 240)
            if op in (33, 37, 41): off &= ~1
            if op in (35, 43): off &= ~3
            code.append(I(op, SREG, d if op < 40 else b, off))
            if op < 40 and rng.random() < 0.5: code.append(R(rng.choice([33, 37, 38]), d, b, rng.choice(regs))); body += 1   # reads the register while the load is in flight
        else:
            skip = rng.randrange(1, 4); kind = rng.choice([4, 5, 6, 7, 1, 1])
            code.append(I(kind, a, rng.choice([0, 1]) if kind == 1 else (b if kind in (4, 5) else 0), skip + 1))
            code.append(R(rng.choice([33, 36, 37, 38]), a, b, d))                                # delay slot
            for _ in range(skip): code.append(I(rng.choice([9, 13, 14]), a, d, rng.getrandbits(16)))
            body += skip + 1
        body += 1
    end = BASE + 4 * len(code); code += [(2 << 26) | ((end >> 2) & 0x3ffffff), 0]
    return struct.pack('<%dI' % len(code), *code), end
INFO = 0x80100800; HOOK = 0x80100900; K1, T0, T1, T2, T3, A0, A1 = 27, 8, 9, 10, 11, 4, 5
def with_interrupt(code, end, pad, target):
    """Wrap a program: handler, hook installation, a one-shot timer interrupt, then pad NOPs and the program."""
    def li(r, v): return [I(15, 0, r, v >> 16), I(13, r, r, v & 0xffff)]
    def mfc0(rt, rd): return (16 << 26) | (rt << 16) | (rd << 11)
    handler = [I(15, 0, K1, 0x1f80), I(43, K1, 0, 0x1070),                       # acknowledge
               I(15, 0, T0, INFO >> 16), I(13, T0, T0, INFO & 0xffff),
               mfc0(K1, 14), 0, I(43, T0, K1, 0), mfc0(K1, 13), 0, I(43, T0, K1, 4),  # where and why
               I(35, T0, T1, 8), 0, I(9, T1, T1, 1), I(43, T0, T1, 8),                 # count
               I(9, 0, T2, 0xb0), R(8, T2, 0, 0), I(9, 0, T1, 0x17)]                    # ReturnFromException
    hbase = BASE + 8
    setup = li(T0, HOOK) + li(T1, hbase) + [I(43, T0, T1, 0)] + li(T1, 0x801f8000) + [I(43, T0, T1, 4)]
    setup += [R(37, T0, 0, A0), I(9, 0, T2, 0xb0), R(9, T2, 0, 31), I(9, 0, T1, 0x19)]               # HookEntryInt
    setup += [I(9, 0, A0, 2), I(9, 0, A1, 0), I(9, 0, T2, 0xc0), R(9, T2, 0, 31), I(9, 0, T1, 0x0a)]  # ChangeClearRCnt(2,0)
    setup += [I(15, 0, T0, 0x1f80), I(13, 0, T3, target), I(43, T0, T3, 0x1128), I(13, 0, T3, 0x10), I(43, T0, T3, 0x1124),
              I(13, 0, T3, 0x40), I(43, T0, T3, 0x1074), I(13, 0, T3, 0x401), (16 << 26) | (4 << 21) | (T3 << 16) | (12 << 11)]
    start = hbase + 4 * len(handler)
    pre = [(2 << 26) | ((start >> 2) & 0x3ffffff), 0] + handler + setup + [0] * pad
    words = list(struct.unpack('<%dI' % (len(code) // 4), code)); shift = 4 * len(pre)
    words[-2] = (2 << 26) | (((end + shift) >> 2) & 0x3ffffff)
    return struct.pack('<%dI' % (len(pre) + len(words)), *(pre + words)), BASE + shift
def waiting(period, first, second):
    """A program that waits twice for a counter a timer interrupt bumps: first in a loop that changes nothing,
    then in one that also counts down a timeout in memory. The handler logs where each interrupt landed."""
    def li(r, v): return [I(15, 0, r, v >> 16), I(13, r, r, v & 0xffff)]
    def mfc0(rt, rd): return (16 << 26) | (rt << 16) | (rd << 11)
    handler = [I(15, 0, K1, 0x1f80), I(43, K1, 0, 0x1070)] + li(T0, INFO) + [
               I(35, T0, T1, 8), 0, R(0, 0, T1, T2, 2), R(33, T2, T0, T2), mfc0(K1, 14), 0, I(43, T2, K1, 16),      # log[count] = where
               I(9, T1, T1, 1), I(43, T0, T1, 8),                                                                    # count += 1
               I(9, 0, T2, 0xb0), R(8, T2, 0, 0), I(9, 0, T1, 0x17)]                                                 # ReturnFromException
    hbase = BASE + 8
    setup = li(T0, HOOK) + li(T1, hbase) + [I(43, T0, T1, 0)] + li(T1, 0x801f8000) + [I(43, T0, T1, 4)]
    setup += [R(37, T0, 0, A0), I(9, 0, T2, 0xb0), R(9, T2, 0, 31), I(9, 0, T1, 0x19)]               # HookEntryInt
    setup += [I(9, 0, A0, 2), I(9, 0, A1, 0), I(9, 0, T2, 0xc0), R(9, T2, 0, 31), I(9, 0, T1, 0x0a)]  # ChangeClearRCnt(2,0)
    setup += [I(15, 0, T0, 0x1f80), I(13, 0, T3, period), I(43, T0, T3, 0x1128), I(13, 0, T3, 0x58), I(43, T0, T3, 0x1124),   # every `period` clocks
              I(13, 0, T3, 0x40), I(43, T0, T3, 0x1074), I(13, 0, T3, 0x401), (16 << 26) | (4 << 21) | (T3 << 16) | (12 << 11)]
    S0, V0, V1 = 16, 2, 3
    body = li(S0, INFO)
    a = len(body); body += [I(35, S0, V0, 8), 0, I(11, V0, V0, first), I(5, V0, 0, -4), 0]                          # wait: count < first
    body += li(T3, 0x00100000) + [I(43, S0, T3, 12), I(9, 0, V1, -1)]
    b = len(body); body += [I(35, S0, V0, 12), 0, I(9, V0, V0, -1), I(43, S0, V0, 12), I(35, S0, V0, 12), 0, I(5, V0, V1, 3), 0]
    body += [0, 0]                                                                                                 # (a timeout would fall through here)
    body += [I(35, S0, V0, 8), 0, I(11, V0, V0, second), I(5, V0, 0, b - (len(body) + 3) - 1), 0]
    body += [I(35, S0, T3, 12), 0] + li(T0, SCR) + [I(43, T0, T3, 0), I(35, S0, T3, 8), 0, I(43, T0, T3, 4), I(13, 0, T3, 0), (16 << 26) | (4 << 21) | (T3 << 16) | (12 << 11)]
    start = hbase + 4 * len(handler); pre = [(2 << 26) | ((start >> 2) & 0x3ffffff), 0] + handler + setup
    end = BASE + 4 * (len(pre) + len(body)); words = pre + body + [(2 << 26) | ((end >> 2) & 0x3ffffff), 0]
    return struct.pack('<%dI' % len(words), *words)
def image(code):
    def rec(name, lba, size): n = name.encode(); r = bytearray(33 + len(n) + ((33 + len(n)) & 1)); r[0] = len(r); r[2:6] = struct.pack('<I', lba); r[10:14] = struct.pack('<I', size); r[32] = len(n); r[33:33 + len(n)] = n; return bytes(r)
    cnf = b'BOOT = cdrom:\\TEST.EXE;1\r\nTCB = 4\r\n'; exe = bytearray(2048); exe[0:8] = b'PS-X EXE'
    struct.pack_into('<I', exe, 0x10, BASE); struct.pack_into('<I', exe, 0x18, BASE); struct.pack_into('<I', exe, 0x1c, (len(code) + 2047) & ~2047); struct.pack_into('<I', exe, 0x30, 0x801ffff0)
    body = bytes(exe) + code.ljust((len(code) + 2047) & ~2047, b'\0')
    img = bytearray(2048 * 20 + len(body)); pvd = bytearray(2048); pvd[0] = 1; pvd[1:6] = b'CD001'; pvd[8:19] = b'PLAYSTATION'; pvd[156:190] = rec('\0', 18, 2048)[:34]
    img[16 * 2048:17 * 2048] = pvd; d = rec('SYSTEM.CNF;1', 19, len(cnf)) + rec('TEST.EXE;1', 20, len(body)); img[18 * 2048:18 * 2048 + len(d)] = d; img[19 * 2048:19 * 2048 + len(cnf)] = cnf; img[20 * 2048:] = body
    return bytes(img)
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--programs', type=int, default=400); ap.add_argument('--seed', type=int, default=1); a = ap.parse_args()
    rng = random.Random(a.seed); bad = 0; PS = 0x4d0000; RAM = 0x390000
    inside = slots = after_load = changed = 0
    def word(d, addr): return int(d[RAM + ((addr & 0x1ffffc) >> 2)])
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / 'ps1test.iso'
        for t in range(a.programs):
            code, end = program(rng); ref = Ref(code, BASE, BASE); ref.r[29] = ref.r[30] = 0x801ffff0
            for _ in range(4000):
                if ref.pc == end and ref.npc == end + 4: break
                ref.step()
            ref.step(); ref.step()
            path.write_bytes(image(code)); m = Machine(path); assert int(m.debug[55]) == 4, 'image not detected as PlayStation'
            m.step(0); d = m.debug
            mine = [int(d[PS + i]) for i in range(34)]; want = ref.r + [ref.hi, ref.lo]
            diff = [(i, '%08x' % want[i], '%08x' % mine[i]) for i in range(34) if want[i] != mine[i]]
            mem = [(o, ref.rw(SCR + o), int(d[RAM + (((SCR + o) & 0x1ffffc) >> 2)])) for o in range(0, 256, 4) if ref.rw(SCR + o) != int(d[RAM + (((SCR + o) & 0x1ffffc) >> 2)])]
            if diff or mem or int(d[19]):
                bad += 1
                if bad <= 3: print('program %d: registers (index, reference, core) %s | memory %s | fault %x at %08x' % (t, diff[:6], mem[:4], int(d[19]), int(d[20])))
            # The same program again, interrupted once.
            late = rng.random() < 0.5; pad = rng.randrange(180, 268) if late else rng.randrange(0, 241)
            wrapped, pbase = with_interrupt(code, end, pad, 600 if late else 1)
            path.write_bytes(image(wrapped)); m = Machine(path); m.step(0); d = m.debug
            epc, cause, count = word(d, INFO), word(d, INFO + 4), word(d, INFO + 8)
            at = epc - pbase + BASE                                   # the same instruction in the reference's copy
            plain = (ref.r[:], ref.hi, ref.lo, dict(ref.mem))
            ref = Ref(code, BASE, BASE); ref.r[29] = ref.r[30] = 0x801ffff0
            for _ in range(4000):
                if ref.pc == at: ref.land()
                if ref.pc == end and ref.npc == end + 4: break
                ref.step()
            ref.step(); ref.step()
            changed += plain != (ref.r, ref.hi, ref.lo, ref.mem)      # the landed load altered the outcome
            keep = list(range(1, 26)) + [28, 29, 30, 32, 33]
            mine = [int(d[PS + i]) for i in range(34)]; want = ref.r + [ref.hi, ref.lo]
            diff = [(i, '%08x' % want[i], '%08x' % mine[i]) for i in keep if want[i] != mine[i]]
            mem = [(o, ref.rw(SCR + o), word(d, SCR + o)) for o in range(0, 256, 4) if ref.rw(SCR + o) != word(d, SCR + o)]
            state = [] if (count == 1 and int(d[PS + 76]) == 0x401) else ['interrupts taken %d, status %x' % (count, int(d[PS + 76]))]
            if BASE <= at < end:
                inside += 1; slots += cause >> 31; after_load += 1 if at > BASE and 32 <= (ref.rw(at - 4) >> 26) <= 38 else 0
            if diff or mem or state or int(d[19]):
                bad += 1
                if bad <= 3: print('program %d interrupted at %08x (cause %08x, pad %d): registers (index, reference, core) %s | memory %s | %s | fault %x at %08x' % (t, epc, cause, pad, diff[:6], mem[:4], state, int(d[19]), int(d[20])))
        # Waiting loops are left out pass by pass when they provably change nothing (or only count): the result must
        # be what running every pass gives, down to where each interrupt lands.
        IDLE = PS + 3590; waits = 0; left = 0
        for period, first, second in [(3000, 5, 12), (1777, 3, 30), (40000, 2, 5), (911, 9, 40), (65000, 1, 3)]:
            path.write_bytes(image(waiting(period, first, second))); got = []
            for skip in (0, 1):
                m = Machine(path); d = m.debug; d[IDLE + 1] = skip
                for _ in range(3): m.step(0)
                got.append(([word(d, INFO + o) for o in range(0, 16 + 4 * 48, 4)], word(d, SCR), word(d, SCR + 4), [int(d[PS + i]) for i in range(36)], int(d[19])))
                if skip: left += int(d[IDLE + 8])
            ok = got[0] == got[1] and got[0][2] >= second and got[0][4] == 0 and 0 < got[0][1] < 0x00100000; waits += 1; bad += not ok
            if not ok: print('waiting loops, timer every %d clocks: every pass %s | passes left out %s' % (period, [hex(v) for v in got[0][0][2:8]] + list(got[0][1:3]), [hex(v) for v in got[1][0][2:8]] + list(got[1][1:3])))
        assert left > 100000, 'no passes were left out: the waiting-loop cases test nothing'
    print('programs: %d, each run plain and interrupted; waiting-loop cases: %d (instructions left out: %d); mismatching runs: %d' % (a.programs, waits, left, bad))
    print('interrupts landing inside the program: %d (in a branch delay slot: %d, right after a load: %d, changing the expected result: %d)' % (inside, slots, after_load, changed))
    assert bad == 0
if __name__ == '__main__': main()
