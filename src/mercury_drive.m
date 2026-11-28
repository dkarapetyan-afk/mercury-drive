% A cartridge- and disc-driven NTSC Mega Drive / Sega CD / 32X / Saturn emulator.
% Addresses in this section are private indices in the portable machine store,
% distinct from 68000 or SH-2 bus addresses.
:- module mercury_drive.
:- interface.
:- import_module io.
:- pred reset(io::di, io::uo) is det.
:- pred frame(int::in, io::di, io::uo) is det.
:- implementation.
:- import_module int.
:- pragma foreign_decl("C", "#include \"md_host.h\"").
:- pragma foreign_export("C", reset(di,uo), "md_reset").
:- pragma foreign_export("C", frame(in,di,uo), "md_frame").
:- pred rd(int::in, int::out, io::di, io::uo) is det.
:- pragma foreign_proc("C", rd(I::in, V::out, IO0::di, IO::uo),
    [will_not_call_mercury, promise_pure, thread_safe],
    "V = md_cells[(unsigned) I]; IO = IO0;").
:- pred wr(int::in, int::in, io::di, io::uo) is det.
:- pragma foreign_proc("C", wr(I::in, V::in, IO0::di, IO::uo),
    [will_not_call_mercury, promise_pure, thread_safe],
    "md_cells[(unsigned) I] = (unsigned) V; IO = IO0;").
:- func cart(int) = int.
:- pragma foreign_proc("C", cart(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;").
:- func sine(int) = int.
:- pragma foreign_proc("C", sine(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe], "V = md_sine[(unsigned)I & 1023];").

% Base Mega Drive store (0..0x48FFF preserved verbatim for Genesis compatibility).
:- func ram = int.    ram = 0x100.
:- func vram = int.   vram = 0x10200.
:- func cram = int.   cram = 0x20200.
:- func vsram = int.  vsram = 0x20240.
:- func vr = int.     vr = 0x20280.
:- func palette = int. palette = 0x20300.
:- func psg = int.    psg = 0x20400.
:- func ym = int.     ym = 0x20500.
:- func ops = int.    ops = 0x20800.
:- func zram = int.   zram = 0x21000.
:- func fb = int.     fb = 0x24000.
:- func layers = int. layers = 0x36000.
:- func audio = int.  audio = 0x48000.

% Expansion store (>= 0x49000): Sega CD and Sega 32X hardware state & memory.
:- func cd = int.        cd = 0x49000.
:- func rf = int.        rf = 0x49080.
:- func sh(int) = int.   sh(C) = 0x49100 + C*64.
:- func x32 = int.       x32 = 0x49180.
:- func x32_cram = int.  x32_cram = 0x49200.
:- func x32_pal = int.   x32_pal = 0x49300.
:- func cd_prg = int.    cd_prg = 0x4a000.
:- func cd_word = int.   cd_word = 0xca000.
:- func cd_pcm = int.    cd_pcm = 0x10a000.
:- func x32_sdram = int. x32_sdram = 0x4a000.
:- func x32_fb(int) = int. x32_fb(B) = (if B = 0 then 0x8a000 else 0x9a000).
:- func x32_pwmbuf = int. x32_pwmbuf = 0xaa000.

% Expansion store (>= 0x49400): Sega Saturn SMPC, SCU, VDP1, VDP2, SCSP & RAM.
:- func sat = int.          sat = 0x49400.
:- func vdp1_reg = int.     vdp1_reg = 0x49440.
:- func vdp2_reg = int.     vdp2_reg = 0x49500.
:- func scsp_reg = int.     scsp_reg = 0x49600.
:- func scsp_common = int.  scsp_common = 0x49800.
:- func scsp_state = int.   scsp_state = 0x49880.
:- func sat_cram = int.     sat_cram = 0x4a000.
:- func sat_pal = int.      sat_pal = 0x4a800.
:- func sat_wram_h = int.   sat_wram_h = 0x4b000.
:- func sat_wram_l = int.   sat_wram_l = 0xcb000.
:- func sat_vdp1_vram = int. sat_vdp1_vram = 0xeb000.
:- func sat_vdp1_fb(int) = int. sat_vdp1_fb(B) = 0x12b000 + B*0x20000.
:- func sat_vdp2_vram = int. sat_vdp2_vram = 0x16b000.
:- func sat_snd_ram = int.  sat_snd_ram = 0x1ab000.

% D0..7 and A0..7 = 0..15, PC=16, SR=17, stopped=18, fault=19, faultPC=20.
% VDP address=24, command=25, pending=26, first word=27, status=28.
% Pad buttons=30, port output=31, direction=32, scanline=33, hwmode=55.
:- func cpu_base(int) = int.
cpu_base(Cpu) = (if Cpu = 0 then 0 else cd).

:- func mask(int) = int.
mask(S) = (if S = 1 then 255 else if S = 2 then 65535 else 0xffffffff).
:- func signbit(int) = int.
signbit(S) = (if S = 1 then 128 else if S = 2 then 32768 else 0x80000000).
:- func signed(int,int) = int.
signed(V,S) = ((V /\ mask(S)) `xor` signbit(S)) - signbit(S).
:- func signed12(int) = int.
signed12(V) = ((V /\ 4095) `xor` 2048) - 2048.
:- func siz(int) = int.
siz(N) = (if N=0 then 1 else if N=1 then 2 else 4).
:- func cart16(int) = int.
cart16(A) = (cart(A) << 8) \/ cart(A+1).
:- func cart32(int) = int.
cart32(A) = (cart16(A) << 16) \/ cart16(A+2).

:- pred vrword(int::in,int::out,io::di,io::uo) is det.
vrword(A,V,!IO) :- rd(vram+(A /\ 65535),H,!IO), rd(vram+((A+1) /\ 65535),L,!IO), V=(H<<8) \/ L.
:- pred clear(int::in,int::in,io::di,io::uo) is det.
clear(I,E,!IO) :- (if I<E then wr(I,0,!IO),clear(I+1,E,!IO) else true).
:- pred copy_cart_to_cells(int::in,int::in,int::in,io::di,io::uo) is det.
copy_cart_to_cells(Src,Dst,N,!IO) :-
    (if N>0 then wr(Dst,cart(Src),!IO),copy_cart_to_cells(Src+1,Dst+1,N-1,!IO) else true).

% Hardware detection from Genesis, Sega CD, Sega 32X, and Sega Saturn headers.
:- func detect_hw = int.
detect_hw = (
    if cart(0)=0x53,cart(1)=0x45,cart(2)=0x47,cart(3)=0x41,cart(4)=0x20,
       cart(5)=0x53,cart(6)=0x45,cart(7)=0x47,cart(8)=0x41,cart(9)=0x53,
       cart(10)=0x41,cart(11)=0x54,cart(12)=0x55,cart(13)=0x52,cart(14)=0x4e
    then 3
    else if (cart(0)=0x53,cart(1)=0x45,cart(2)=0x47,cart(3)=0x41,
             cart(4)=0x44,cart(5)=0x49,cart(6)=0x53,cart(7)=0x43) ;
            (cart(0x100)=0x53,cart(0x101)=0x45,cart(0x102)=0x47,cart(0x103)=0x41,
             cart(0x105)=0x4d,cart(0x106)=0x45,cart(0x107)=0x47,cart(0x108)=0x41,cart(0x10a)=0x43,cart(0x10b)=0x44)
    then 1
    else if (cart(0x100)=0x53,cart(0x101)=0x45,cart(0x102)=0x47,cart(0x103)=0x41,
             cart(0x105)=0x33,cart(0x106)=0x32,cart(0x107)=0x58) ;
            (cart(0x3c0)=0x4d,cart(0x3c1)=0x41,cart(0x3c2)=0x52,cart(0x3c3)=0x53)
    then 2
    else 0 ).

reset(!IO) :-
    clear(0,audio+1600,!IO),
    clear(cd,cd+256,!IO),
    clear(sh(0),sh(0)+128,!IO),
    clear(x32,x32+128,!IO),
    clear(x32_cram,x32_cram+512,!IO),
    clear(sat,scsp_state+128,!IO),
    Hw=detect_hw, wr(55,Hw,!IO),
    ( if Hw=1 then cd_reset(!IO)
      else if Hw=2 then x32_reset(!IO)
      else if Hw=3 then sat_reset(!IO)
      else true ),
    ( if Hw=3 then wr(18,1,!IO)
      else bus_read(0,4,SP,!IO), bus_read(4,4,PC,!IO), wr(15,SP,!IO),wr(16,PC,!IO),
           wr(17,0x2700,!IO), wr(31,0x40,!IO),wr(vr+15,2,!IO),
           wr(psg+1,15,!IO),wr(psg+3,15,!IO),wr(psg+5,15,!IO),wr(psg+7,15,!IO),
           wr(psg+14,0x8000,!IO) ).

:- pred cd_reset(io::di,io::uo) is det.
cd_reset(!IO) :-
    MainOff0=cart32(0x30), MainLen0=cart32(0x34),
    MainOff=(if MainOff0=0 then 0x800 else MainOff0),
    MainLen=(if MainLen0=0 then 0x7800 else int.min(MainLen0,0x80000)),
    wr(cd+88,MainOff,!IO), wr(cd+89,MainLen,!IO),
    SpOff=cart32(0x40), SpLen=int.min(cart32(0x44),0x80000),
    (if SpLen>0 then copy_cart_to_cells(SpOff,cd_prg,SpLen,!IO) else true),
    wr(cd+60,0,!IO), wr(cd+61,1,!IO),
    wr(rf+1,255,!IO),
    rf_init_pan(0,!IO).

:- pred rf_init_pan(int::in,io::di,io::uo) is det.
rf_init_pan(C,!IO) :-
    (if C<8 then wr(rf+16+C*8+1,0xff,!IO), rf_init_pan(C+1,!IO) else true).

:- pred x32_reset(io::di,io::uo) is det.
x32_reset(!IO) :-
    Src=cart32(0x3d4) /\ 0x3fffff,
    Dst=cart32(0x3d8) /\ 0x3ffff,
    Size=int.min(cart32(0x3dc),0x40000-Dst),
    (if Size>0 then copy_cart_to_cells(Src,x32_sdram+Dst,Size,!IO) else true),
    MPC=cart32(0x3e0), SPC=cart32(0x3e4), MVBR=cart32(0x3e8), SVBR=cart32(0x3ec),
    wr(sh(0)+15,0x0603ff00,!IO), wr(sh(0)+16,MPC,!IO), wr(sh(0)+19,MVBR,!IO), wr(sh(0)+22,0xf0,!IO),
    wr(sh(1)+15,0x0603fe00,!IO), wr(sh(1)+16,SPC,!IO), wr(sh(1)+19,SVBR,!IO), wr(sh(1)+22,0xf0,!IO),
    wr(x32+0,3,!IO), wr(x32+33,1024,!IO).

% Main 68000 bus dispatch (HwMode 0 = Genesis, 1 = Sega CD, 2 = Sega 32X).
:- pred bus_read(int::in,int::in,int::out,io::di,io::uo) is det.
bus_read(A0,S,V,!IO) :-
    A=A0 /\ 0xffffff,
    ( if S=4 then bus_read(A,2,H,!IO),bus_read(A+2,2,L,!IO),V=(H<<16) \/ L
    else rd(55,Hw,!IO),
        ( if Hw=1,A<0x400000 then cd_main_read(A,S,V,!IO)
          else if Hw=1,A>=0xa12000,A<0xa12030 then cd_ga_main_read(A,S,V,!IO)
          else if Hw=2,A>=0x840000,A<0x900000 then x32_68k_read_mid(A,S,V,!IO)
          else if Hw=2,A>=0x900000,A<0xa00000 then
              rd(x32+2,Bk,!IO),Off=((Bk /\ 3)<<20) \/ (A /\ 0xfffff),
              V=(if S=1 then cart(Off) else cart16(Off))
          else if Hw=2,A>=0xa130ec,A<0xa130f0 then
              (if S=1 then V=cart_mars(A-0xa130ec) else V=(cart_mars(A-0xa130ec)<<8) \/ cart_mars(A-0xa130ec+1))
          else if Hw=2,A>=0xa15100,A<0xa15400 then x32_reg_read16((A-0xa15000) /\ 0x3fe,W,!IO),
              V=(if S=1 then (if A /\ 1=0 then W>>8 else W /\ 255) else W)
          else if A<0x400000 then (if S=1 then V=cart(A) else V=(cart(A)<<8) \/ cart(A+1))
          else if A>=0xe00000 then rd(ram+(A /\ 65535),B,!IO),
              (if S=1 then V=B else rd(ram+((A+1) /\ 65535),C,!IO),V=(B<<8) \/ C)
          else if A>=0xc00000,A<0xe00000 then
              P=A /\ 0x1c,
              ( if P=4 then rd(28,T,!IO),wr(26,0,!IO),W=T \/ 0x3400
                else if P=0 then vdp_read(W,!IO)
                else if P=8 then rd(33,Y,!IO),W=(Y /\ 255)<<8 else W=0xffff),
              (if S=1 then (if A /\ 1=0 then V=W>>8 else V=W /\ 255) else V=W)
          else if A=0xa10003 then
              rd(30,B,!IO),rd(31,O,!IO),rd(32,D,!IO),
              (if (O \/ (\ D)) /\ 64=0 then P=((B /\ 3) \/ ((B>>2) /\ 48)) `xor` 0x33
               else P=(B /\ 63) `xor` 63), V=(P /\ (\ D)) \/ (O /\ D)
          else if A=0xa10001 then V=0xa0
          else if A>=0xa00000,A<0xa02000 then rd(zram+(A /\ 8191),V,!IO)
          else if A=0xa11100 then rd(41,G,!IO),V=(if G=0 then (if S=1 then 1 else 0x100) else 0)
          else V=0 ) ).

:- func cart_mars(int) = int.
cart_mars(I) = (if I=0 then 0x4d else if I=1 then 0x41 else if I=2 then 0x52 else 0x53).

:- pred bus_write(int::in,int::in,int::in,io::di,io::uo) is det.
bus_write(A0,S,V0,!IO) :-
    A=A0 /\ 0xffffff,V=V0 /\ mask(S),
    ( if S=4 then bus_write(A,2,V>>16,!IO),bus_write(A+2,2,V,!IO)
    else rd(55,Hw,!IO),
        ( if Hw=1,A<0x400000 then cd_main_write(A,S,V,!IO)
          else if Hw=1,A>=0xa12000,A<0xa12030 then cd_ga_main_write(A,S,V,!IO)
          else if Hw=2,A>=0x840000,A<0x880000 then x32_68k_write_fb(A,S,V,!IO)
          else if Hw=2,A>=0xa15100,A<0xa15400 then x32_68k_reg_write(A,S,V,!IO)
          else if A>=0xe00000 then
              (if S=1 then wr(ram+(A /\ 65535),V,!IO)
               else wr(ram+(A /\ 65535),V>>8,!IO),wr(ram+((A+1) /\ 65535),V /\ 255,!IO))
          else if A>=0xc00000,A<0xe00000 then
              P=A /\ 0x1f,
              ( if P<4 then vdp_data(V,!IO) else if P<8 then vdp_control(V,!IO)
                else if P>=0x10,P=<0x17 then psg_write(V /\ 255,!IO) else true)
          else if A=0xa10003 then wr(31,V /\ 127,!IO)
          else if A=0xa10009 then wr(32,V /\ 127,!IO)
          else if A=0xa11100 then wr(41,(if V=0 then 0 else 1),!IO)
          else if A=0xa11200 then wr(42,(if V=0 then 0 else 1),!IO),
              (if V=0 then clear(z,z+41,!IO),wr(z+10,65535,!IO) else true)
          else if A>=0xa00000,A<0xa02000 then wr(zram+(A /\ 8191),(if S=2 then V>>8 else V),!IO)
          else if A>=0xa04000,A=<0xa04003 then ym_write(A /\ 3,V /\ 255,!IO)
          else true ) ).

% Unified CPU bus interface selecting Main 68000 (Cpu=0) or Sega CD Sub-CPU (Cpu=1).
:- pred cpu_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
cpu_read(Cpu,A,S,V,!IO) :- (if Cpu=0 then bus_read(A,S,V,!IO) else sub_read(A,S,V,!IO)).
:- pred cpu_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cpu_write(Cpu,A,S,V,!IO) :- (if Cpu=0 then bus_write(A,S,V,!IO) else sub_write(A,S,V,!IO)).

:- pred vdp_control(int::in,io::di,io::uo) is det.
vdp_control(W,!IO) :-
    rd(26,P,!IO),
    ( if P=0, W /\ 0xc000=0x8000 then R=(W>>8) /\ 31,wr(vr+R,W /\ 255,!IO),wr(25,0,!IO)
    else if P=0 then wr(27,W,!IO),wr(26,1,!IO)
    else rd(27,F,!IO),A=(F /\ 0x3fff) \/ ((W /\ 3)<<14),
        C=((F>>14) /\ 3) \/ ((W>>2) /\ 0x3c),
        wr(24,A,!IO),wr(25,C,!IO),wr(26,0,!IO),
        (if C /\ 32 \= 0 then vdp_dma(!IO) else true) ).
:- pred vdp_advance(int::in,io::di,io::uo) is det.
vdp_advance(A,!IO) :- rd(vr+15,N,!IO),wr(24,(A+N) /\ 65535,!IO).
:- pred vdp_data(int::in,io::di,io::uo) is det.
vdp_data(V,!IO) :-
    wr(26,0,!IO),rd(24,A,!IO),rd(25,C,!IO),Code=C /\ 15,
    ( if Code=1 then wr(vram+A,V>>8,!IO),wr(vram+(A `xor` 1),V /\ 255,!IO)
      else if Code=3 then I=(A>>1) /\ 63,wr(cram+I,V /\ 0xeee,!IO),
        R=((V>>1) /\ 7)*255//7,G=((V>>5) /\ 7)*255//7,B=((V>>9) /\ 7)*255//7,
        wr(palette+I,0xff000000 \/ (B<<16) \/ (G<<8) \/ R,!IO)
      else if Code=5 then wr(vsram+((A>>1) /\ 63),V /\ 0x7ff,!IO) else true),
    vdp_advance(A,!IO).
:- pred vdp_read(int::out,io::di,io::uo) is det.
vdp_read(V,!IO) :- rd(24,A,!IO),rd(25,C,!IO),
    (if C /\ 15=8 then rd(cram+((A>>1) /\ 63),V,!IO)
     else if C /\ 15=4 then rd(vsram+((A>>1) /\ 63),V,!IO)
     else vrword(A,V,!IO)),vdp_advance(A,!IO).
:- pred vdp_dma(io::di,io::uo) is det.
vdp_dma(!IO) :- rd(vr+23,H,!IO),rd(vr+1,En,!IO),
    (if H<128,En /\ 16 \= 0 then
        rd(vr+21,L,!IO),rd(vr+22,M,!IO),rd(vr+19,N0,!IO),rd(vr+20,N1,!IO),
        Src=((H<<16) \/ (M<<8) \/ L),N=(N1<<8) \/ N0,
        Count=(if N=0 then 65536 else N),dma_words(Count,Src<<1,!IO),
        End=Src+Count,wr(vr+21,End /\ 255,!IO),wr(vr+22,(End>>8) /\ 255,!IO),
        wr(vr+19,0,!IO),wr(vr+20,0,!IO) else true).
:- pred dma_words(int::in,int::in,io::di,io::uo) is det.
dma_words(N,A,!IO) :- (if N>0 then
    % 68K-to-VDP DMA reads the cartridge, Sega CD Word-RAM, or work RAM bus.
    AA=A /\ 0xffffff, rd(55,Hw,!IO),
    (if Hw=1,AA<0x400000 then bus_read(AA,2,W,!IO)
     else if AA<0x400000 then W=(cart(AA)<<8) \/ cart((A+1) /\ 0xffffff)
     else if AA>=0xe00000 then bus_read(AA,2,W,!IO) else W=0),
    vdp_data(W,!IO),dma_words(N-1,A+2,!IO) else true).

% Parameterized 68000 decoder/executor (Cpu=0 Main, Cpu=1 Sega CD Sub-CPU).
:- pred fetch(int::in,int::out,io::di,io::uo) is det.
fetch(Cpu,V,!IO) :- Base=cpu_base(Cpu),rd(Base+16,P,!IO),cpu_read(Cpu,P,2,V,!IO),wr(Base+16,(P+2) /\ 0xffffff,!IO).
:- pred fetchlong(int::in,int::out,io::di,io::uo) is det.
fetchlong(Cpu,V,!IO) :- fetch(Cpu,H,!IO),fetch(Cpu,L,!IO),V=(H<<16) \/ L.
:- pred index_addr(int::in,int::in,int::out,io::di,io::uo) is det.
index_addr(Cpu,BaseAddr,A,!IO) :- Base=cpu_base(Cpu),fetch(Cpu,E,!IO),rd(Base+((E>>12) /\ 15),X,!IO),
    I=(if E /\ 2048=0 then signed(X,2) else signed(X,4)),A=(BaseAddr+I+signed(E,1)) /\ 0xffffff.
:- pred ea(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ea(Cpu,M,R,S,E,!IO) :- Base=cpu_base(Cpu),
    ( if M<2 then E=0x1000000+(M<<3)+R
    else if M<7 then rd(Base+8+R,B,!IO),Step=(if R=7,S=1 then 2 else S),
        ( if M=2 then E=B /\ 0xffffff
          else if M=3 then E=B /\ 0xffffff,wr(Base+8+R,B+Step,!IO)
          else if M=4 then E=(B-Step) /\ 0xffffff,wr(Base+8+R,B-Step,!IO)
          else if M=5 then fetch(Cpu,D,!IO),E=(B+signed(D,2)) /\ 0xffffff
          else index_addr(Cpu,B,E,!IO))
    else if R=0 then fetch(Cpu,D,!IO),E=signed(D,2) /\ 0xffffff
    else if R=1 then fetchlong(Cpu,D,!IO),E=D /\ 0xffffff
    else if R=2 then rd(Base+16,P,!IO),fetch(Cpu,D,!IO),E=(P+signed(D,2)) /\ 0xffffff
    else if R=3 then rd(Base+16,P,!IO),index_addr(Cpu,P,E,!IO)
    else (if S=4 then fetchlong(Cpu,D,!IO) else fetch(Cpu,D,!IO)),wr(Base+49,D,!IO),E=0x1000000+49 ).
:- pred src(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
src(Cpu,E,S,V,!IO) :-
    (if E>=0x1000000 then rd(cpu_base(Cpu)+E-0x1000000,T,!IO),V=T /\ mask(S)
     else cpu_read(Cpu,E,S,V,!IO)).
:- pred dst(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dst(Cpu,E,S,V,!IO) :-
    (if E>=0x1000000 then R=cpu_base(Cpu)+E-0x1000000,rd(R,T,!IO),
        wr(R,(T /\ (\ mask(S))) \/ (V /\ mask(S)),!IO)
     else cpu_write(Cpu,E,S,V,!IO)).
:- pred operand(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
operand(Cpu,O,S,E,V,!IO) :- ea(Cpu,(O>>3) /\ 7,O /\ 7,S,E,!IO),src(Cpu,E,S,V,!IO).
:- func nz(int,int) = int.
nz(S,V) = (if V /\ mask(S)=0 then 4 else if V /\ signbit(S) \= 0 then 8 else 0).
:- pred flags(int::in,int::in,int::in,io::di,io::uo) is det.
flags(Cpu,S,V,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfff0) \/ nz(S,V),!IO).
:- pred mathflags(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
mathflags(Cpu,Sub,S,A0,B0,V,X,!IO) :-
    Base=cpu_base(Cpu),A=A0 /\ mask(S),B=B0 /\ mask(S),
    ( if Sub=1 then C=(if B>A then 1 else 0), O=(A `xor` B) /\ (A `xor` V)
      else C=(if A+B>mask(S) then 1 else 0),O=(\ (A `xor` B)) /\ (A `xor` V) ),
    OV=(if O /\ signbit(S) \= 0 then 2 else 0),rd(Base+17,F,!IO),
    XF=(if X=1 then C<<4 else F /\ 16),
    wr(Base+17,(F /\ 0xffe0) \/ XF \/ nz(S,V) \/ OV \/ C,!IO).
:- pred cond(int::in,int::in,int::out,io::di,io::uo) is det.
cond(Cpu,K,T,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),C=F /\ 1,V=(F>>1) /\ 1,Z=(F>>2) /\ 1,N=(F>>3) /\ 1,
    (if K<2 then T=1-K else
      (if K<4 then Pos=1-(C \/ Z) else if K<6 then Pos=1-C
       else if K<8 then Pos=1-Z else if K<10 then Pos=1-V
       else if K<12 then Pos=1-N else if K<14 then Pos=1-(N `xor` V)
       else Pos=1-(Z \/ (N `xor` V))),T=Pos `xor` (K /\ 1)).
:- pred push(int::in,int::in,int::in,io::di,io::uo) is det.
push(Cpu,S,V,!IO) :- Base=cpu_base(Cpu),rd(Base+15,P,!IO),wr(Base+15,P-S,!IO),cpu_write(Cpu,P-S,S,V,!IO).
:- pred pop(int::in,int::in,int::out,io::di,io::uo) is det.
pop(Cpu,S,V,!IO) :- Base=cpu_base(Cpu),rd(Base+15,P,!IO),cpu_read(Cpu,P,S,V,!IO),wr(Base+15,P+S,!IO).
:- pred fault(int::in,int::in,io::di,io::uo) is det.
fault(Cpu,O,!IO) :-
    Base=cpu_base(Cpu),
    Tag=(if Cpu=0 then 0 else 0x20000),
    wr(19,Tag+O+1,!IO),rd(Base+50,P,!IO),wr(20,P,!IO),wr(Base+18,1,!IO),wr(18,1,!IO).

:- pred cpu(int::in,int::in,io::di,io::uo) is det.
cpu(Cpu,O,!IO) :-
    Base=cpu_base(Cpu),G=O>>12,R=(O>>9) /\ 7,M=(O>>3) /\ 7,N=O /\ 7,Q=(O>>6) /\ 3,
    ( if G>=1,G=<3 then
        S=(if G=1 then 1 else if G=2 then 4 else 2), operand(Cpu,O,S,_,V,!IO),
        DM=(O>>6) /\ 7,
        (if DM=1 then wr(Base+8+R,signed(V,S),!IO)
         else ea(Cpu,DM,R,S,E,!IO),dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO))
    else if G=7 then V=signed(O,1),wr(Base+R,V,!IO),flags(Cpu,4,V,!IO)
    else if G=6 then rd(Base+16,P,!IO),K=(O>>8) /\ 15,
        (if O /\ 255=0 then fetch(Cpu,D,!IO),Off=signed(D,2) else Off=signed(O,1)),
        (if K=1 then rd(Base+16,Ret,!IO),push(Cpu,4,Ret,!IO),wr(Base+16,(P+Off) /\ 0xffffff,!IO)
         else cond(Cpu,K,T,!IO),(if T=1 then wr(Base+16,(P+Off) /\ 0xffffff,!IO) else true))
    else if G=5 then
        (if Q=3 then K=(O>>8) /\ 15,cond(Cpu,K,T,!IO),
            (if M=1 then rd(Base+16,P,!IO),fetch(Cpu,D,!IO),
                (if T=0 then rd(Base+N,V,!IO),New=(V-1) /\ 65535,dst(Cpu,0x1000000+N,2,New,!IO),
                    (if New\=65535 then wr(Base+16,(P+signed(D,2)) /\ 0xffffff,!IO) else true) else true)
             else ea(Cpu,M,N,1,E,!IO),dst(Cpu,E,1,(if T=1 then 255 else 0),!IO))
         else B=(if R=0 then 8 else R),S=(if M=1 then 4 else siz(Q)),
            operand(Cpu,O,S,E,A,!IO),Sub=(O>>8) /\ 1,V=(if Sub=1 then A-B else A+B),
            dst(Cpu,E,S,V,!IO),(if M=1 then true else mathflags(Cpu,Sub,S,A,B,V,1,!IO)))
    else if G=0 then
        ( if O=0x003c;O=0x023c;O=0x0a3c then fetch(Cpu,I,!IO),rd(Base+17,F,!IO),
            V=(if O=0x003c then F \/ I else if O=0x023c then F /\ I else F `xor` I),
            wr(Base+17,(F /\ 0xffe0) \/ (V /\ 31),!IO)
          else if O=0x0a7c then fetch(Cpu,I,!IO),rd(Base+17,F,!IO),wr(Base+17,F `xor` I,!IO)
          else if O=0x007c then fetch(Cpu,I,!IO),rd(Base+17,F,!IO),wr(Base+17,F \/ I,!IO)
          else if O=0x027c then fetch(Cpu,I,!IO),rd(Base+17,F,!IO),wr(Base+17,F /\ I,!IO)
          else if O /\ 0xf100=0x0100 ; O /\ 0xff00=0x0800 then
             (if O /\ 0x100=0 then fetch(Cpu,BN,!IO) else rd(Base+R,BN,!IO)),
             S=(if M=0 then 4 else 1),operand(Cpu,O,S,E,A,!IO),Bit=1<<(BN /\ (S*8-1)),
             rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfffb) \/ (if A /\ Bit=0 then 4 else 0),!IO),
             (if Q=1 then dst(Cpu,E,S,A `xor` Bit,!IO) else if Q=2 then dst(Cpu,E,S,A /\ (\ Bit),!IO)
              else if Q=3 then dst(Cpu,E,S,A \/ Bit,!IO) else true)
          else S=siz(Q),(if S=4 then fetchlong(Cpu,B,!IO) else fetch(Cpu,B,!IO)),
             operand(Cpu,O,S,E,A,!IO),K=(O>>8) /\ 15,
             (if K=0 then V=A \/ B,dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO)
              else if K=2 then V=A /\ B,dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO)
              else if K=10 then V=A `xor` B,dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO)
              else if K=4 then V=A-B,dst(Cpu,E,S,V,!IO),mathflags(Cpu,1,S,A,B,V,1,!IO)
              else if K=6 then V=A+B,dst(Cpu,E,S,V,!IO),mathflags(Cpu,0,S,A,B,V,1,!IO)
              else if K=12 then mathflags(Cpu,1,S,A,B,A-B,0,!IO) else fault(Cpu,O,!IO)))
    else if G=4 then misc(Cpu,O,M,N,R,Q,!IO)
    else if O /\ 0xf1f8=0xc140 then exchange(Base+R,Base+N,!IO)
    else if O /\ 0xf1f8=0xc148 then exchange(Base+8+R,Base+8+N,!IO)
    else if O /\ 0xf1f8=0xc188 then exchange(Base+R,Base+8+N,!IO)
    else if G=14 then shifts(Cpu,O,R,N,Q,!IO)
    else if G=8 ; G=9 ; G=11 ; G=12 ; G=13 then
        Op=(O>>6) /\ 7,
        (if Q=3 then
            (if G=8 ; G=12 then operand(Cpu,O,2,_,B,!IO),rd(Base+R,A,!IO),
                (if G=12 then V=(if Op=7 then signed(A,2)*signed(B,2) else (A /\ 65535)*B),
                    wr(Base+R,V,!IO),flags(Cpu,4,V,!IO)
                 else if B=0 then fault(Cpu,O,!IO)
                 else (if Op=7 then D=signed(A,4)//signed(B,2),Rem=signed(A,4) rem signed(B,2)
                       else D=A//B,Rem=A rem B),
                      (if (Op=7,(D< -32768;D>32767);Op=3,D>65535) then
                         rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfff0) \/ 2,!IO)
                       else wr(Base+R,(Rem<<16) \/ (D /\ 65535),!IO),flags(Cpu,2,D,!IO)))
             else S=(if Op=3 then 2 else 4),operand(Cpu,O,S,_,B0,!IO),B=signed(B0,S),rd(Base+8+R,A,!IO),
                (if G=11 then mathflags(Cpu,1,4,A,B,A-B,0,!IO)
                 else wr(Base+8+R,(if G=9 then A-B else A+B),!IO)))
         else S=siz(Q),operand(Cpu,O,S,E,EA,!IO),DR=0x1000000+R,src(Cpu,DR,S,D,!IO),
            (if Op<4 then A=D,B=EA,Dest=DR else A=EA,B=D,Dest=E),
            (if G=8 then V=A \/ B,dst(Cpu,Dest,S,V,!IO),flags(Cpu,S,V,!IO)
             else if G=12 then V=A /\ B,dst(Cpu,Dest,S,V,!IO),flags(Cpu,S,V,!IO)
             else if G=11,Op>=4 then V=A `xor` B,dst(Cpu,Dest,S,V,!IO),flags(Cpu,S,V,!IO)
             else if G=11 then mathflags(Cpu,1,S,A,B,A-B,0,!IO)
             else Sub=(if G=9 then 1 else 0),V=(if Sub=1 then A-B else A+B),
                  dst(Cpu,Dest,S,V,!IO),mathflags(Cpu,Sub,S,A,B,V,1,!IO)))
    else fault(Cpu,O,!IO)).
:- pred misc(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
misc(Cpu,O,M,N,R,Q,!IO) :- Base=cpu_base(Cpu),
    ( if O=0x4e71 then true
    else if O=0x4e72 then fetch(Cpu,F,!IO),wr(Base+17,F,!IO),wr(Base+18,1,!IO)
    else if O=0x4e73 then pop(Cpu,2,F,!IO),pop(Cpu,4,P,!IO),wr(Base+17,F,!IO),wr(Base+16,P,!IO)
    else if O=0x4e75 then pop(Cpu,4,P,!IO),wr(Base+16,P,!IO)
    else if O /\ 0xfff8=0x4e50 then fetch(Cpu,D,!IO),rd(Base+8+N,Old,!IO),push(Cpu,4,Old,!IO),rd(Base+15,SP,!IO),wr(Base+8+N,SP,!IO),wr(Base+15,SP+signed(D,2),!IO)
    else if O /\ 0xfff8=0x4e58 then rd(Base+8+N,SP,!IO),wr(Base+15,SP,!IO),pop(Cpu,4,Old,!IO),wr(Base+8+N,Old,!IO)
    else if O /\ 0xfff0=0x4e60 then
        (if O /\ 8=0 then rd(Base+8+N,A,!IO),wr(Base+51,A,!IO) else rd(Base+51,A,!IO),wr(Base+8+N,A,!IO))
    else if O /\ 0xfb80=0x4880,M>=2 then movem(Cpu,O,M,N,!IO)
    else if O /\ 0xfff0=0x4e40 then rd(Base+16,P,!IO),rd(Base+17,F,!IO),push(Cpu,4,P,!IO),push(Cpu,2,F,!IO),
        cpu_read(Cpu,(32+(O /\ 15))*4,4,Handler,!IO),wr(Base+16,Handler,!IO),wr(Base+17,F \/ 0x2000,!IO)
    else if O=0x4e77 then pop(Cpu,2,C,!IO),pop(Cpu,4,P,!IO),rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xff00) \/ (C /\ 31),!IO),wr(Base+16,P,!IO)
    else if O /\ 0xffc0=0x44c0 then operand(Cpu,O,2,_,C,!IO),rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xff00) \/ (C /\ 31),!IO)
    else if O /\ 0xffc0=0x4e80 ; O /\ 0xffc0=0x4ec0 then
       ea(Cpu,M,N,4,E,!IO),(if O /\ 64=0 then rd(Base+16,P,!IO),push(Cpu,4,P,!IO) else true),wr(Base+16,E,!IO)
    else if O /\ 0xf1c0=0x41c0 then ea(Cpu,M,N,4,E,!IO),wr(Base+8+R,E,!IO)
    else if O /\ 0xfff8=0x4840 then rd(Base+N,A,!IO),V=((A<<16) \/ ((A /\ 0xffffffff)>>16)) /\ 0xffffffff,wr(Base+N,V,!IO),flags(Cpu,4,V,!IO)
    else if O /\ 0xffc0=0x4840 then ea(Cpu,M,N,4,E,!IO),push(Cpu,4,E,!IO)
    else if O /\ 0xfff8=0x4880 ; O /\ 0xfff8=0x48c0 then
       S=(if O /\ 64=0 then 2 else 4),rd(Base+N,A,!IO),V=signed(A,S//2),dst(Cpu,0x1000000+N,S,V,!IO),flags(Cpu,S,V,!IO)
    else if O /\ 0xffc0=0x46c0 then operand(Cpu,O,2,_,V,!IO),wr(Base+17,V,!IO)
    else if O /\ 0xffc0=0x40c0 then ea(Cpu,M,N,2,E,!IO),rd(Base+17,F,!IO),dst(Cpu,E,2,F,!IO)
    else if O /\ 0xff00=0x4200 then ea(Cpu,M,N,siz(Q),E,!IO),dst(Cpu,E,siz(Q),0,!IO),flags(Cpu,siz(Q),0,!IO)
    else if O /\ 0xff00=0x4a00 then operand(Cpu,O,siz(Q),_,V,!IO),flags(Cpu,siz(Q),V,!IO)
    else if O /\ 0xff00=0x4400 then S=siz(Q),operand(Cpu,O,S,E,V,!IO),dst(Cpu,E,S,0-V,!IO),mathflags(Cpu,1,S,0,V,0-V,1,!IO)
    else if O /\ 0xff00=0x4600 then S=siz(Q),operand(Cpu,O,S,E,V,!IO),dst(Cpu,E,S,\ V,!IO),flags(Cpu,S,\ V,!IO)
    else fault(Cpu,O,!IO)).
:- pred shifts(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
shifts(Cpu,O,R,N,Q,!IO) :- Base=cpu_base(Cpu),
    (if Q=3 then operand(Cpu,O,2,E,A,!IO),S=2,K=(O>>9) /\ 3,Count=1
     else S=siz(Q),E=0x1000000+N,src(Cpu,E,S,A,!IO),K=(O>>3) /\ 3,
          (if O /\ 32=0 then Count=(if R=0 then 8 else R) else rd(Base+R,C0,!IO),Count=C0 /\ 63)),
    rd(Base+17,F,!IO),Dir=(O>>8) /\ 1,shift_n(Count,Dir,K,S,A,(F>>4) /\ 1,0,0,V,C,X,OV),
    dst(Cpu,E,S,V,!IO),XF=(if K=3 ; Count=0 then F /\ 16 else X<<4),
    CF=(if Count=0,K=2 then (F>>4) /\ 1 else C),
    wr(Base+17,(F /\ 0xffe0) \/ XF \/ nz(S,V) \/ (OV<<1) \/ CF,!IO).
:- pred shift_n(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::out,int::out,int::out,int::out) is det.
shift_n(N,Dir,K,S,A,X,C0,O0,V,C,XF,OV) :-
    (if N=0 then V=A,C=C0,XF=X,OV=O0 else
       (if Dir=1 then Carry=(A>>(S*8-1)) /\ 1,
            Ins=(if K=2 then X else if K=3 then Carry else 0),B=((A<<1) \/ Ins) /\ mask(S)
        else Carry=A /\ 1,Ins=(if K=2 then X else if K=3 then Carry else if K=0 then (A>>(S*8-1)) /\ 1 else 0),
            B=(A>>1) \/ (Ins<<(S*8-1))),
       O1=(if Dir=1,K=0,(A `xor` B) /\ signbit(S) \= 0 then 1 else O0),
       shift_n(N-1,Dir,K,S,B,Carry,Carry,O1,V,C,XF,OV)).

% Mode 5 renderer. The priority cell also records the first opaque sprite
% pixel, independently of whether a high-priority tile covers that sprite.
:- func table_dim(int) = int.
table_dim(V) = (if V /\ 3=1 then 64 else if V /\ 3=3 then 128 else 32).
:- pred draw_line(int::in,io::di,io::uo) is det.
draw_line(Y,!IO) :- rd(vr+7,B,!IO),rd(palette+(B /\ 63),BG,!IO),
    fill_line(Y*320,(Y+1)*320,BG \/ 0xff000000,!IO),rd(vr+1,D,!IO),
    (if D /\ 64 \= 0 then rd(vr+12,M,!IO),W=(if M /\ 1=1 then 320 else 256),
        tile_line(Y,W,!IO),sprite_line(0,0,Y,W,0,0,!IO) else true).
:- pred fill_line(int::in,int::in,int::in,io::di,io::uo) is det.
fill_line(I,End,C,!IO) :- (if I<End then wr(fb+I,C,!IO),wr(layers+I,0,!IO),
    fill_line(I+1,End,C,!IO) else true).
:- pred tile_line(int::in,int::in,io::di,io::uo) is det.
tile_line(Y,W,!IO) :-
    rd(vr+16,PS,!IO),NW=table_dim(PS),NH=table_dim(PS>>4),
    rd(vr+13,HB,!IO),rd(vr+11,Mode,!IO),SC=Mode /\ 3,
    HS=((HB /\ 63)<<10)+(if SC=3 then 4*Y else if SC=2 then 4*(Y /\ 0xf8) else 0),
    vrword(HS,SA,!IO),vrword(HS+2,SB,!IO),rd(vsram,VA,!IO),rd(vsram+1,VB,!IO),
    rd(vr+4,B,!IO),plane_line(0,W,Y,0-SB,Y+VB,NW,NH,(B /\ 7)<<13,1,!IO),
    rd(vr+2,A,!IO),rd(vr+17,WH,!IO),rd(vr+18,WV,!IO),
    (if (WV /\ 128=0,Y<(WV /\ 31)*8; WV /\ 128 \= 0,Y>=(WV /\ 31)*8) then
        window_line(0,W,Y,W,!IO)
     else Cut=int.min(W,(WH /\ 31)*16),
        (if WH /\ 128=0 then window_line(0,Cut,Y,W,!IO),
            plane_line(Cut,W,Y,0-SA,Y+VA,NW,NH,(A /\ 56)<<10,2,!IO)
         else plane_line(0,Cut,Y,0-SA,Y+VA,NW,NH,(A /\ 56)<<10,2,!IO),
            window_line(Cut,W,Y,W,!IO))).
:- pred window_line(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
window_line(X,End,Y,W,!IO) :- rd(vr+3,R,!IO),
    (if W=320 then NW=64,Base=(R /\ 60)<<10 else NW=32,Base=(R /\ 62)<<10),
    plane_line(X,End,Y,0,Y,NW,32,Base,2,!IO).
:- pred plane_line(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
plane_line(X,End,Y,Scroll,SY,NW,NH,Base,Order,!IO) :-
    (if X<End then SX=X+Scroll,Col=(SX>>3) /\ (NW-1),Row=(SY>>3) /\ (NH-1),
        vrword(Base+((Row*NW+Col)<<1),Tile,!IO),
        In=SX /\ 7,Width=int.min(8-In,End-X),
        (TY=(if Tile /\ 4096=0 then SY /\ 7 else 7-(SY /\ 7)),
             Addr=((Tile /\ 2047)<<5)+TY*4,Pr=Order+(if Tile /\ 32768=0 then 0 else 3),
             pal_pixels(0,Width,In,Y*320+X,Addr,(Tile>>13 /\ 3)<<4,Tile /\ 2048,Pr,0,!IO)),
        plane_line(X+Width,End,Y,Scroll,SY,NW,NH,Base,Order,!IO) else true).
:- pred pal_pixels(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
pal_pixels(I,Width,Start,Pix,Adr,Pal,Flip,Pr,Sp,!IO) :-
    (if I<Width then U=(if Flip=0 then Start+I else 7-Start-I),
        rd(vram+((Adr+(U>>1)) /\ 65535),Pair,!IO),
        C=(if U /\ 1=0 then Pair>>4 else Pair /\ 15),
        (if C\=0 then P=Pix+I,rd(layers+P,Prev,!IO),
            (if Sp=1,Prev /\ 128 \= 0 then rd(28,Status,!IO),wr(28,Status \/ 32,!IO)
             else Mark=(if Sp=1 then 128 else 0),
                (if Pr>=(Prev /\ 7) then rd(palette+Pal+C,RGB,!IO),wr(fb+P,RGB \/ 0xff000000,!IO),
                    wr(layers+P,Pr \/ Mark,!IO)
                 else wr(layers+P,Prev \/ Mark,!IO))) else true),
        pal_pixels(I+1,Width,Start,Pix,Adr,Pal,Flip,Pr,Sp,!IO) else true).
:- pred sprite_line(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sprite_line(I,Seen,Y,W,Count,Dots,!IO) :- Limit=(if W=320 then 80 else 64),
    (if Seen<Limit,I<Limit then rd(vr+5,B,!IO),Base=((B /\ (if W=320 then 126 else 127))<<9)+8*I,
        vrword(Base,Y0,!IO),vrword(Base+2,SL,!IO),WT=((SL>>10) /\ 3)+1,HT=((SL>>8) /\ 3)+1,
        DY=Y-((Y0 /\ 511)-128),
        (if DY>=0,DY<HT*8 then C=Count+1,N=Dots+WT*8,
            (if C>Limit//4 then rd(28,St,!IO),wr(28,St \/ 64,!IO)
             else if Dots<W then vrword(Base+4,T,!IO),vrword(Base+6,X0,!IO),X=(X0 /\ 511)-128,
                 TY=(if T /\ 4096=0 then DY else HT*8-1-DY),
                 sprite_cols(0,WT,HT,X,Y,int.min(W,X+W-Dots),TY,T,!IO) else true)
         else C=Count,N=Dots),
        Link=SL /\ 127,(if Link=0 then true else sprite_line(Link,Seen+1,Y,W,C,N,!IO))
     else true).
:- pred sprite_cols(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sprite_cols(I,WT,HT,X,Y,W,TY,T,!IO) :- (if I<WT then SX=X+I*8,
    Left=int.max(0,0-SX),Right=int.min(8,W-SX),Flip=T /\ 2048,
    (if Left<Right then Col=(if Flip=0 then I else WT-1-I),
        A=(((T /\ 2047)+Col*HT+(TY>>3))*32)+(TY /\ 7)*4,
        Pr=(if T /\ 32768=0 then 3 else 6),
        pal_pixels(0,Right-Left,Left,Y*320+SX+Left,A,(T>>13 /\ 3)<<4,Flip,Pr,1,!IO) else true),
    sprite_cols(I+1,WT,HT,X,Y,W,TY,T,!IO) else true).

% TI-compatible PSG.
:- pred psg_write(int::in,io::di,io::uo) is det.
psg_write(B,!IO) :-
    (if B /\ 128 \= 0 then R=(B>>4) /\ 7,wr(psg+8,R,!IO) else rd(psg+8,R,!IO)),
    (if R /\ 1=1 then wr(psg+R,B /\ 15,!IO)
     else if R=6 then wr(psg+6,B /\ 7,!IO),wr(psg+14,0x8000,!IO)
     else rd(psg+R,Old,!IO),New=(if B /\ 128 \= 0 then (Old /\ 1008) \/ (B /\ 15) else (Old /\ 15) \/ ((B /\ 63)<<4)),
        wr(psg+R,New,!IO)).
:- func volume(int) = int.
volume(A) = (if A>=15 then 0 else 2048*int1(A rem 3) // (1024<<(A//3))).
:- func int1(int) = int.
int1(N) = (if N=0 then 1024 else if N=1 then 813 else 646).
:- pred psg_sample(int::in,int::in,int::out,io::di,io::uo) is det.
psg_sample(C,Sum,V,!IO) :-
    (if C=4 then V=Sum else rd(psg+2*C,N,!IO),rd(psg+2*C+1,Att,!IO),
        (if C<3 then Period=(if N=0 then 1 else N) else
            (if N /\ 3=3 then rd(psg+4,P,!IO),Period=int.max(1,P) else Period=16<<(N /\ 3))),
        rd(psg+9+C,Old,!IO),Phase=Old+(39098177//Period),
        wr(psg+9+C,Phase /\ 0xffffff,!IO),
        (if C=3 then rd(psg+14,Seed,!IO),
            (if Phase>=0x1000000 then Bit=(if N /\ 4=0 then Seed /\ 1 else (Seed `xor` (Seed>>3)) /\ 1),
                L=(Seed>>1) \/ (Bit<<15),wr(psg+14,L,!IO) else L=Seed),Hi=L /\ 1
         else Hi=(Phase>>23) /\ 1),
        Amp=volume(Att),psg_sample(C+1,Sum+(if Hi=1 then Amp else 0-Amp),V,!IO)).

% YM2612 FM synthesizer.
:- pred ym_write(int::in,int::in,io::di,io::uo) is det.
ym_write(P,B,!IO) :- Bank=P>>1,
    (if P /\ 1=0 then wr(45+Bank,B,!IO) else rd(45+Bank,R,!IO),wr(ym+Bank*256+R,B,!IO),
        (if Bank=0,R=0x28,B /\ 3<3 then Ch=(B /\ 3)+(if B /\ 4=0 then 0 else 3),
            keys(0,Ch,B,!IO) else true)).
:- pred keys(int::in,int::in,int::in,io::di,io::uo) is det.
keys(I,Ch,B,!IO) :- (if I<4 then A=ops+Ch*32+I*6,K=(B>>(I+4)) /\ 1,rd(A+3,Old,!IO),
    (if K=1,Old=0 then wr(A,0,!IO),wr(A+1,1,!IO),wr(A+2,1,!IO)
     else if K=0,Old=1 then wr(A+2,4,!IO) else true),
    wr(A+3,K,!IO),keys(I+1,Ch,B,!IO) else true).
:- pred op(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
op(I,Ch,Base,Inc,Mod,Sample,!IO) :-
    A=ops+Ch*32+I*6,rd(A+2,Stage,!IO),
    (if Stage=0 then Sample=0 else
        Off=(if I=1 then 8 else if I=2 then 4 else I*4),Reg=Base+Off,
        rd(ym+Reg+0x30,MM,!IO),rd(ym+Reg+0x40,TL,!IO),
        rd(ym+Reg+0x50,AR,!IO),rd(ym+Reg+0x60,DR,!IO),rd(ym+Reg+0x70,SR,!IO),rd(ym+Reg+0x80,SLRR,!IO),
        rd(A+1,Lev,!IO),Sustain=4095>>(SLRR>>4),
        (if Stage=1 then Rate=AR /\ 31,
            L0=(if Rate>=30 then 4095 else if Rate=0 then Lev else Lev+1+((4095-Lev)*(1<<(Rate//4))>>8)),
            L=int.min(L0,4095),NS=(if L=4095 then 2 else 1)
         else if Stage=2 then L=int.max(Sustain,Lev-((DR /\ 31)*(DR /\ 31)//128)),NS=(if L=<Sustain then 3 else 2)
         else if Stage=3 then L=int.max(0,Lev-((SR /\ 31)*(SR /\ 31)//256)),NS=(if L=0 then 0 else 3)
         else L=int.max(0,Lev-1-(SLRR /\ 15)*(SLRR /\ 15)//12),NS=(if L=0 then 0 else 4)),
        wr(A+1,L,!IO),wr(A+2,NS,!IO),rd(A,Prev,!IO),Mult=MM /\ 15,
        Phase=(Prev+(if Mult=0 then Inc//2 else Inc*Mult)) /\ 0xfffff,wr(A,Phase,!IO),
        Level=TL /\ 127,Gain=((16-(Level /\ 7))<<4)>>(Level>>3),
        Wave=sine((Phase>>10)+(Mod>>3)),
        Sample=Wave*L*Gain//(4096*256)).
:- pred fm_channels(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
fm_channels(Ch,LA,RA,L,R,!IO) :- (if Ch=6 then L=LA,R=RA else
    Base=(Ch//3)*256+(Ch rem 3),rd(ym+Base+0xb4,Pan,!IO),
    (if Pan /\ 192=0 then V=0 else
        rd(ym+0x2b,DAC,!IO),
        (if Ch=5,DAC /\ 128 \= 0 then rd(ym+0x2a,PCM,!IO),V=(PCM-128)*32 else
         rd(ym+Base+0xa4,FH,!IO),rd(ym+Base+0xa0,FL,!IO),
         Inc=((((FH /\ 7)<<8)+FL)<<(FH>>3 /\ 7))*7670454//13824000,
         rd(ym+Base+0xb0,AF,!IO),Alg=AF /\ 7,Feedback=(AF>>3) /\ 7,
         rd(ops+Ch*32+25,Last,!IO),Mod=(if Feedback=0 then 0 else Last>>(8-Feedback)),
         op(0,Ch,Base,Inc,Mod,A,!IO),wr(ops+Ch*32+25,A,!IO),
         Bm=(if Alg=0;Alg=3;Alg=4;Alg=5;Alg=6 then A else 0),op(1,Ch,Base,Inc,Bm,B,!IO),
         Cm=(if Alg=0;Alg=2 then B else if Alg=1 then A+B else if Alg=5 then A else 0),
         op(2,Ch,Base,Inc,Cm,C,!IO),
         Dm=(if Alg=0;Alg=1;Alg=4 then C else if Alg=2 then A+C else if Alg=3 then B+C else if Alg=5 then A else 0),
         op(3,Ch,Base,Inc,Dm,D,!IO),
         V=(if Alg<4 then D else if Alg=4 then B+D else if Alg=7 then A+B+C+D else B+C+D))),
    fm_channels(Ch+1,LA+(if Pan /\ 128=0 then 0 else V),RA+(if Pan /\ 64=0 then 0 else V),L,R,!IO)).

:- pred samples(int::in,int::in,io::di,io::uo) is det.
samples(I,End,!IO) :- (if I<End then
    rd(55,Hw,!IO),
    ( if Hw=3 then sat_scsp_sample(L3,R3,!IO), LL=L3, RR=R3
      else psg_sample(0,0,P,!IO), fm_channels(0,0,0,L0,R0,!IO),
        ( if Hw=1 then rf_sample(EL,ER,!IO)
          else if Hw=2 then x32_pwm_sample(I,EL,ER,!IO)
          else EL=0,ER=0 ),
        LL=P+L0+EL, RR=P+R0+ER ),
    wr(audio+2*I,int.max(-32767,int.min(32767,LL)),!IO),
    wr(audio+2*I+1,int.max(-32767,int.min(32767,RR)),!IO),
    samples(I+1,End,!IO) else true).

:- pred cpu_budget(int::in,int::in,io::di,io::uo) is det.
cpu_budget(Cpu,N,!IO) :- Base=cpu_base(Cpu),
    (if N>0 then rd(Base+18,S,!IO), (if S=0 then rd(Base+16,P,!IO),wr(Base+50,P,!IO),
        fetch(Cpu,O,!IO),cpu(Cpu,O,!IO),cpu_budget(Cpu,N-1,!IO) else true) else true).
:- pred interrupt(int::in,int::in,io::di,io::uo) is det.
interrupt(Cpu,Level,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),rd(19,Bad,!IO),
    (if ((F>>8) /\ 7)<Level,Bad=0 then rd(Base+16,P,!IO),push(Cpu,4,P,!IO),push(Cpu,2,F,!IO),
       cpu_read(Cpu,(24+Level)*4,4,Handler,!IO),wr(Base+16,Handler,!IO),
       wr(Base+17,(F /\ 0xf8ff) \/ 0x2000 \/ (Level<<8),!IO),
       wr(Base+18,0,!IO) else true).

frame(Pad,!IO) :-
    wr(30,Pad,!IO),
    rd(55,Hw,!IO),
    (if Hw=2 then wr(x32+36,0,!IO),wr(x32+37,0,!IO) else true),
    scanlines(0,!IO),
    rd(22,F,!IO),wr(22,F+1,!IO),
    (if Hw=3 then rd(vdp2_reg+0,TV,!IO), wr(23,(if TV /\ 1=0 then 320 else 256),!IO)
     else rd(vr+12,W,!IO),wr(23,(if W /\ 1=1 then 320 else 256),!IO)).

:- pred scanlines(int::in,io::di,io::uo) is det.
scanlines(K,!IO) :- (if K<262 then Y=(K+224) rem 262,wr(33,Y,!IO),
    rd(55,Hw,!IO),
    ( if Hw=3 then sat_scanline(K,Y,!IO)
      else
        (if Y=224 then rd(28,St,!IO),wr(28,St \/ 0x88,!IO),rd(vr+1,IE,!IO),
            (if IE /\ 32 \= 0 then interrupt(0,6,!IO) else true),
            (if Hw=2 then
                rd(x32+21,FC0,!IO),rd(x32+22,FSP,!IO),
                wr(x32+21,(FC0 /\ 0xfffe) \/ (FSP /\ 1) \/ 0x8000,!IO),
                x32_fire_irq(0,3,!IO), x32_fire_irq(1,3,!IO)
             else true)
         else if Y=0 then wr(28,0,!IO),
            (if Hw=2 then rd(x32+21,FC1,!IO),wr(x32+21,FC1 /\ 0x7fff,!IO) else true)
         else true),
        (if Hw=2 then
            rd(x32+21,FBH,!IO),wr(x32+21,FBH /\ 0xbfff,!IO),
            cpu_budget(0,44,!IO),
            sh2_budget(0,145,!IO), sh2_budget(1,145,!IO)
         else cpu_budget(0,44,!IO)),
        (if Y<224 then draw_line(Y,!IO),
            (if Hw=2 then x32_draw_line(Y,!IO) else true),
            rd(53,HC,!IO),
            (if HC=0 then rd(vr+10,Reload,!IO),wr(53,Reload,!IO),rd(vr,HE,!IO),
                (if HE /\ 16 \= 0 then interrupt(0,4,!IO) else true),
                (if Hw=2 then x32_fire_irq(0,2,!IO), x32_fire_irq(1,2,!IO) else true)
             else wr(53,HC-1,!IO))
         else rd(vr+10,Reload,!IO),wr(53,Reload,!IO)),
        rd(28,Active,!IO),wr(28,Active \/ 4,!IO),
        (if Hw=2 then
            rd(x32+21,FBH2,!IO),wr(x32+21,FBH2 \/ 0x4000,!IO),
            cpu_budget(0,11,!IO),
            sh2_budget(0,35,!IO), sh2_budget(1,35,!IO)
         else cpu_budget(0,11,!IO)),
        rd(28,Blank,!IO),wr(28,Blank /\ 0xfffb,!IO),
        rd(41,Bus,!IO),rd(42,Run,!IO),
        (if Bus=0,Run=1 then (if Y=224 then rd(z+12,IFF,!IO),
           (if IFF=1 then rd(z+9,ZPC,!IO),zpush(ZPC,!IO),wr(z+9,56,!IO),wr(z+12,0,!IO),wr(z+11,0,!IO) else true)
           else true),zbudget(30,!IO) else true),
        (if Hw=1 then cd_step_line(Y,!IO) else true) ),
    samples((K*800)//262,((K+1)*800)//262,!IO),scanlines(K+1,!IO) else true).

% Z80 sound coprocessor.
:- func z = int.
z = 0x20900.
:- pred zread(int::in,int::out,io::di,io::uo) is det.
zread(Addr,V,!IO) :- A=Addr /\ 65535,
    (if A<0x4000 then rd(zram+(A /\ 8191),V,!IO)
     else if A>=0x8000 then rd(z+20,Bank,!IO),P=(Bank<<15)+(A /\ 32767),
        (if P>=0xa00000,P<0xa10000 then V=255 else bus_read(P,1,V,!IO))
     else V=0).
:- pred zwrite(int::in,int::in,io::di,io::uo) is det.
zwrite(Addr,V0,!IO) :- A=Addr /\ 65535,V=V0 /\ 255,
    (if A<0x4000 then wr(zram+(A /\ 8191),V,!IO)
     else if A>=0x4000,A<0x6000 then ym_write(A /\ 3,V,!IO)
     else if A>=0x6000,A<0x6100 then rd(z+20,B,!IO),wr(z+20,(B>>1) \/ ((V /\ 1)<<8),!IO)
     else if A=0x7f11 then psg_write(V,!IO)
     else if A>=0x8000 then rd(z+20,Bank,!IO),P=(Bank<<15)+(A /\ 32767),
        (if P>=0xe00000 then bus_write(P,1,V,!IO) else true)
     else true).
:- pred zfetch(int::out,io::di,io::uo) is det.
zfetch(V,!IO) :- rd(z+9,P,!IO),zread(P,V,!IO),wr(z+9,(P+1) /\ 65535,!IO).
:- pred zwfetch(int::out,io::di,io::uo) is det.
zwfetch(V,!IO) :- zfetch(L,!IO),zfetch(H,!IO),V=L \/ (H<<8).
:- pred zwread(int::in,int::out,io::di,io::uo) is det.
zwread(A,V,!IO) :- zread(A,L,!IO),zread(A+1,H,!IO),V=L \/ (H<<8).
:- pred zwwrite(int::in,int::in,io::di,io::uo) is det.
zwwrite(A,V,!IO) :- zwrite(A,V,!IO),zwrite(A+1,V>>8,!IO).
:- pred zp(int::in,int::out,io::di,io::uo) is det.
zp(P,V,!IO) :- (if P=3 then rd(z+10,V,!IO) else rd(z+2*P,H,!IO),rd(z+2*P+1,L,!IO),V=(H<<8) \/ L).
:- pred zpw(int::in,int::in,io::di,io::uo) is det.
zpw(P,V,!IO) :- (if P=3 then wr(z+10,V /\ 65535,!IO) else wr(z+2*P,(V>>8) /\ 255,!IO),wr(z+2*P+1,V /\ 255,!IO)).
:- pred zr(int::in,int::out,io::di,io::uo) is det.
zr(R,V,!IO) :- (if R=6 then zp(2,A,!IO),zread(A,V,!IO) else rd(z+R,V,!IO)).
:- pred zrw(int::in,int::in,io::di,io::uo) is det.
zrw(R,V,!IO) :- (if R=6 then zp(2,A,!IO),zwrite(A,V,!IO) else wr(z+R,V /\ 255,!IO)).
:- pred zpush(int::in,io::di,io::uo) is det.
zpush(V,!IO) :- rd(z+10,S,!IO),wr(z+10,(S-2) /\ 65535,!IO),zwwrite(S-2,V,!IO).
:- pred zpop(int::out,io::di,io::uo) is det.
zpop(V,!IO) :- rd(z+10,S,!IO),zwread(S,V,!IO),wr(z+10,(S+2) /\ 65535,!IO).
:- func zs(int) = int.
zs(V) = (V /\ 0xa8) \/ (if V /\ 255=0 then 64 else 0).
:- func parbit(int) = int.
parbit(V) = (if ((0x6996>>((V `xor` (V>>4)) /\ 15)) /\ 1)=0 then 4 else 0).
:- pred zcond(int::in,int::out,io::di,io::uo) is det.
zcond(C,T,!IO) :- rd(z+8,F,!IO),Mask=(if C<2 then 64 else if C<4 then 1 else if C<6 then 4 else 128),
    T=(if (F /\ Mask=0,C /\ 1=0;F /\ Mask\=0,C /\ 1=1) then 1 else 0).
:- pred zalu(int::in,int::in,io::di,io::uo) is det.
zalu(Y,B,!IO) :- rd(z+7,A,!IO),rd(z+8,F,!IO),
    (if Y<4;Y=7 then Carry=(if Y=1;Y=3 then F /\ 1 else 0),
        Sub=(if Y=2;Y=3;Y=7 then 1 else 0),V=(if Sub=1 then A-B-Carry else A+B+Carry),
        H=(A `xor` B `xor` V) /\ 16,
        Ov=(if Sub=1 then (A `xor` B) /\ (A `xor` V) else (\ (A `xor` B)) /\ (A `xor` V)),
        Flags=zs(V) \/ H \/ ((Ov>>5) /\ 4) \/ (Sub<<1) \/ (if V<0;V>255 then 1 else 0),
        (if Y=7 then true else wr(z+7,V /\ 255,!IO)),wr(z+8,Flags,!IO)
     else V=(if Y=4 then A /\ B else if Y=5 then A `xor` B else A \/ B),
        wr(z+7,V,!IO),wr(z+8,zs(V) \/ parbit(V) \/ (if Y=4 then 16 else 0),!IO)).
:- pred zstep(int::in,io::di,io::uo) is det.
zstep(O,!IO) :- X=O>>6,Y=(O>>3) /\ 7,K=O /\ 7,P=Y>>1,Q=Y /\ 1,
    (if X=1 then (if O=0x76 then wr(z+11,1,!IO) else zr(K,V,!IO),zrw(Y,V,!IO))
     else if X=2 then zr(K,V,!IO),zalu(Y,V,!IO)
     else if X=0 then
        (if K=0 then
            (if Y=0 then true else if Y=1 then zswap(7,2,!IO) else zfetch(D,!IO),rd(z+9,PC,!IO),
                (if Y=2 then rd(z,B,!IO),N=(B-1) /\ 255,wr(z,N,!IO),T=(if N=0 then 0 else 1)
                 else if Y=3 then T=1 else zcond(Y-4,T,!IO)),
                (if T=1 then wr(z+9,(PC+signed(D,1)) /\ 65535,!IO) else true))
         else if K=1 then (if Q=0 then zwfetch(V,!IO),zpw(P,V,!IO) else
             zp(P,B,!IO),zp(2,A,!IO),S=A+B,rd(z+8,F,!IO),
             wr(z+8,(F /\ 0xc4) \/ ((S>>8) /\ 40) \/ (((A `xor` B `xor` S)>>8) /\ 16) \/ (S>>16),!IO),zpw(2,S,!IO))
         else if K=2 then
            (if P<2 then zp(P,A,!IO) else zwfetch(A,!IO)),
            (if P=2 then (if Q=0 then zp(2,V,!IO),zwwrite(A,V,!IO) else zwread(A,V,!IO),zpw(2,V,!IO))
             else (if Q=0 then rd(z+7,V,!IO),zwrite(A,V,!IO) else zread(A,V,!IO),wr(z+7,V,!IO)))
         else if K=3 then zp(P,V,!IO),zpw(P,V+(if Q=0 then 1 else -1),!IO)
         else if K=4;K=5 then zr(Y,A,!IO),D=(if K=4 then 1 else -1),V=(A+D) /\ 255,
            rd(z+8,F,!IO),PV=(if (K=4,A=127;K=5,A=128) then 4 else 0),
            wr(z+8,(F /\ 1) \/ zs(V) \/ ((A `xor` V) /\ 16) \/ PV \/ (if K=5 then 2 else 0),!IO),zrw(Y,V,!IO)
         else if K=6 then zfetch(V,!IO),zrw(Y,V,!IO)
         else zacc(Y,!IO))
     else
        (if K=0 then zcond(Y,T,!IO),(if T=1 then zpop(PC,!IO),wr(z+9,PC,!IO) else true)
         else if K=1 then (if Q=0 then zpop(V,!IO),
             (if P=3 then wr(z+7,V>>8,!IO),wr(z+8,V /\ 255,!IO) else zpw(P,V,!IO))
           else if P=0 then zpop(PC,!IO),wr(z+9,PC,!IO) else if P=1 then zswap(0,6,!IO)
           else if P=2 then zp(2,PC,!IO),wr(z+9,PC,!IO) else zp(2,SP,!IO),wr(z+10,SP,!IO))
         else if K=2;K=4 then zwfetch(Target,!IO),zcond(Y,T,!IO),
            (if T=1 then (if K=4 then rd(z+9,PC,!IO),zpush(PC,!IO) else true),wr(z+9,Target,!IO) else true)
         else if K=3 then
            (if Y=0 then zwfetch(PC,!IO),wr(z+9,PC,!IO)
             else if Y=1 then zfetch(CB,!IO),zcb(CB,!IO)
             else if Y=2;Y=3 then zfetch(_,!IO),(if Y=3 then wr(z+7,255,!IO) else true)
             else if Y=4 then rd(z+10,SP,!IO),zwread(SP,W,!IO),zp(2,HL,!IO),zwwrite(SP,HL,!IO),zpw(2,W,!IO)
             else if Y=5 then zp(2,HL,!IO),zp(1,DE,!IO),zpw(2,DE,!IO),zpw(1,HL,!IO)
             else wr(z+12,Y /\ 1,!IO))
         else if K=5 then (if Q=0 then (if P=3 then rd(z+7,A,!IO),rd(z+8,F,!IO),V=(A<<8) \/ F else zp(P,V,!IO)),zpush(V,!IO)
            else if P=0 then zwfetch(PC,!IO),rd(z+9,Ret,!IO),zpush(Ret,!IO),wr(z+9,PC,!IO)
            else if P=2 then zfetch(E,!IO),zed(E,!IO) else zfetch(E,!IO),zindex(P,E,!IO))
         else if K=6 then zfetch(V,!IO),zalu(Y,V,!IO)
         else rd(z+9,PC,!IO),zpush(PC,!IO),wr(z+9,8*Y,!IO))).
:- pred zswap(int::in,int::in,io::di,io::uo) is det.
zswap(R,N,!IO) :- (if N>0 then rd(z+R,A,!IO),rd(z+32+R,B,!IO),wr(z+R,B,!IO),wr(z+32+R,A,!IO),
    zswap(R+1,N-1,!IO) else true).
:- pred rot(int::in,int::in,int::in,int::out,int::out) is det.
rot(Y,A,F,V,C) :-
    (if Y=0;Y=2;Y=4;Y=6 then C=A>>7,V=((A<<1) /\ 255) \/ (if Y=0 then C else if Y=2 then F /\ 1 else if Y=6 then 1 else 0)
     else C=A /\ 1,V=(A>>1) \/ (if Y=1 then C<<7 else if Y=3 then (F /\ 1)<<7 else if Y=5 then A /\ 128 else 0)).
:- pred zacc(int::in,io::di,io::uo) is det.
zacc(Y,!IO) :- rd(z+7,A,!IO),rd(z+8,F,!IO),
    (if Y<4 then rot(Y,A,F,V,C),Flags=(F /\ 0xc4) \/ (V /\ 40) \/ C
     else if Y=4 then
         Hi=(if F /\ 1\=0;(F /\ 2=0,A>0x99) then 0x60 else 0),
         Lo=(if F /\ 16\=0;(F /\ 2=0,A /\ 15>9) then 6 else 0),
         V=(if F /\ 2=0 then A+Hi+Lo else A-Hi-Lo) /\ 255,
         Flags=zs(V) \/ parbit(V) \/ ((A `xor` V) /\ 16) \/ (F /\ 2) \/ (if Hi=0 then 0 else 1)
     else if Y=5 then V=A `xor` 255,Flags=(F /\ 0xc5) \/ (V /\ 40) \/ 18
     else V=A,Flags=(F /\ 0xc4) \/ (A /\ 40) \/ (if Y=6 then 1 else if F /\ 1=0 then 1 else 16)),
    wr(z+7,V,!IO),wr(z+8,Flags,!IO).
:- pred zcb(int::in,io::di,io::uo) is det.
zcb(O,!IO) :- R=O /\ 7,Y=(O>>3) /\ 7,X=O>>6,zr(R,A,!IO),rd(z+8,F,!IO),
    (if X=0 then rot(Y,A,F,V,C),zrw(R,V,!IO),wr(z+8,zs(V) \/ parbit(V) \/ C,!IO)
     else if X=1 then Zero=(if A /\ (1<<Y)=0 then 68 else 0),
         wr(z+8,(F /\ 1) \/ 16 \/ (A /\ 40) \/ Zero \/ (if Y=7 then A /\ 128 else 0),!IO)
     else zrw(R,(if X=2 then A /\ (\ (1<<Y)) else A \/ (1<<Y)),!IO)).
:- pred zed(int::in,io::di,io::uo) is det.
zed(O,!IO) :- P=(O>>4) /\ 3,
    (if O /\ 0xcf=0x43 then zwfetch(A,!IO),zp(P,V,!IO),zwwrite(A,V,!IO)
     else if O /\ 0xcf=0x4b then zwfetch(A,!IO),zwread(A,V,!IO),zpw(P,V,!IO)
     else if O /\ 0xc7=0x44 then rd(z+7,A,!IO),wr(z+7,0,!IO),zalu(2,A,!IO)
     else if O /\ 0xc7=0x45 then zpop(A,!IO),wr(z+9,A,!IO)
     else if O=0x47 then rd(z+7,A,!IO),wr(z+13,A,!IO)
     else if O=0x57 then rd(z+13,A,!IO),wr(z+7,A,!IO)
     else if O /\ 0xe7=0xa0 then
         zp(2,HL,!IO),zp(1,DE,!IO),zp(0,BC,!IO),zread(HL,V,!IO),zwrite(DE,V,!IO),
         D=(if O /\ 8=0 then 1 else -1),zpw(2,HL+D,!IO),zpw(1,DE+D,!IO),zpw(0,BC-1,!IO),
         rd(z+8,F,!IO),wr(z+8,(F /\ 0xc1) \/ (if BC=1 then 0 else 4),!IO),
         (if O /\ 16\=0,BC\=1 then rd(z+9,PC,!IO),wr(z+9,(PC-2) /\ 65535,!IO) else true)
     else if O=0x46;O=0x56;O=0x5e then wr(z+14,(if O=0x5e then 2 else if O=0x56 then 1 else 0),!IO)
     else zfail(O,!IO)).
:- pred zindex(int::in,int::in,io::di,io::uo) is det.
zindex(P,O,!IO) :- Reg=z+(if P=1 then 15 else 16),rd(Reg,I,!IO),
    (if O=0x21 then zwfetch(V,!IO),wr(Reg,V,!IO)
     else if O=0x22 then zwfetch(A,!IO),zwwrite(A,I,!IO)
     else if O=0x2a then zwfetch(A,!IO),zwread(A,V,!IO),wr(Reg,V,!IO)
     else if O=0x23;O=0x2b then wr(Reg,(I+(if O=0x23 then 1 else -1)) /\ 65535,!IO)
     else if O=0xe5 then zpush(I,!IO) else if O=0xe1 then zpop(V,!IO),wr(Reg,V,!IO)
     else if O=0xe9 then wr(z+9,I,!IO) else if O=0xf9 then wr(z+10,I,!IO)
     else if O=0x36 then zfetch(D,!IO),zfetch(V,!IO),zwrite(I+signed(D,1),V,!IO)
     else if O /\ 0xc7=0x46 then zfetch(D,!IO),zread(I+signed(D,1),V,!IO),zrw((O>>3) /\ 7,V,!IO)
     else if O /\ 0xf8=0x70 then zfetch(D,!IO),zr(O /\ 7,V,!IO),zwrite(I+signed(D,1),V,!IO)
     else if O /\ 0xc7=0x86 then zfetch(D,!IO),zread(I+signed(D,1),V,!IO),zalu((O>>3) /\ 7,V,!IO)
     else zfail(O,!IO)).
:- pred zfail(int::in,io::di,io::uo) is det.
zfail(O,!IO) :- wr(19,0x10000+O+1,!IO),rd(z+9,PC,!IO),wr(20,(PC-1) /\ 65535,!IO),wr(z+11,1,!IO),wr(18,1,!IO).
:- pred zbudget(int::in,io::di,io::uo) is det.
zbudget(N,!IO) :- (if N>0 then rd(z+11,Stop,!IO),(if Stop=0 then zfetch(O,!IO),zstep(O,!IO),zbudget(N-1,!IO) else true) else true).

:- pred movem(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
movem(Cpu,O,M,N,!IO) :- Base=cpu_base(Cpu),fetch(Cpu,Bits,!IO),S=(if O /\ 64=0 then 2 else 4),Load=(O>>10) /\ 1,
    (if M=3;M=4 then rd(Base+8+N,Addr,!IO) else ea(Cpu,M,N,S,Addr,!IO)),
    movem_regs(Cpu,0,Bits,S,M,Load,Addr,End,!IO),
    (if M=3;M=4 then wr(Base+8+N,End,!IO) else true).
:- pred movem_regs(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
movem_regs(Cpu,I,B,S,M,L,A,End,!IO) :- Base=cpu_base(Cpu),
    (if I=16 then End=A else (if B /\ (1<<I)\=0 then
        (if M=4 then R=15-I,At=A-S,Next=At else R=I,At=A,Next=A+S),
        (if L=1 then cpu_read(Cpu,At,S,V,!IO),wr(Base+R,signed(V,S),!IO) else rd(Base+R,V,!IO),cpu_write(Cpu,At,S,V,!IO))
     else Next=A),movem_regs(Cpu,I+1,B,S,M,L,Next,End,!IO)).
:- pred exchange(int::in,int::in,io::di,io::uo) is det.
exchange(A,B,!IO) :- rd(A,X,!IO),rd(B,Y,!IO),wr(B,X,!IO),wr(A,Y,!IO).

% ============================================================================
% SEGA CD / MEGA-CD: Gate Array, Sub-CPU Bus, CDC DMA, ASIC Stamp Engine, PCM
% ============================================================================

:- pred cd_main_read(int::in,int::in,int::out,io::di,io::uo) is det.
cd_main_read(A,S,V,!IO) :-
    ( if A<0x20000 then
        rd(cd+88,MOff,!IO), rd(cd+89,MLen,!IO),
        ( if S=1 then V=(if A<MLen then cart(MOff+A) else 255)
          else H=(if A<MLen then cart(MOff+A) else 255), L=(if A+1<MLen then cart(MOff+A+1) else 255), V=(H<<8) \/ L )
    else if A>=0x020000,A<0x040000 then
        rd(cd+61,Mem,!IO), Bk=(Mem>>6) /\ 3, Off=((Bk<<17) \/ (A /\ 0x1ffff)) /\ 0x7ffff,
        rd(cd_prg+Off,B,!IO),
        (if S=1 then V=B else rd(cd_prg+((Off+1) /\ 0x7ffff),C,!IO),V=(B<<8) \/ C)
    else if A>=0x200000,A<0x240000 then
        rd(cd+61,Mem,!IO), Mode=(Mem>>2) /\ 1, Ret=Mem /\ 1,
        ( if Mode=0 then Off=A /\ 0x3ffff
          else Off=((1-Ret)<<17) \/ (A /\ 0x1ffff) ),
        rd(cd_word+Off,B,!IO),
        (if S=1 then V=B else rd(cd_word+((Off+1) /\ 0x3ffff),C,!IO),V=(B<<8) \/ C)
    else V=0xffff ).

:- pred cd_main_write(int::in,int::in,int::in,io::di,io::uo) is det.
cd_main_write(A,S,V,!IO) :-
    ( if A>=0x020000,A<0x040000 then
        rd(cd+61,Mem,!IO), Bk=(Mem>>6) /\ 3, Off=((Bk<<17) \/ (A /\ 0x1ffff)) /\ 0x7ffff,
        (if S=1 then wr(cd_prg+Off,V,!IO) else wr(cd_prg+Off,V>>8,!IO),wr(cd_prg+((Off+1) /\ 0x7ffff),V /\ 255,!IO))
    else if A>=0x200000,A<0x240000 then
        rd(cd+61,Mem,!IO), Mode=(Mem>>2) /\ 1, Ret=Mem /\ 1,
        ( if Mode=0 then Off=A /\ 0x3ffff
          else Off=((1-Ret)<<17) \/ (A /\ 0x1ffff) ),
        (if S=1 then wr(cd_word+Off,V,!IO) else wr(cd_word+Off,V>>8,!IO),wr(cd_word+((Off+1) /\ 0x3ffff),V /\ 255,!IO))
    else true ).

:- pred cd_ga_main_read(int::in,int::in,int::out,io::di,io::uo) is det.
cd_ga_main_read(A,S,V,!IO) :-
    Off=A /\ 0x3e,
    ( if Off=0 then rd(cd+60,R,!IO), W=(R /\ 3)
      else if Off=2 then rd(cd+61,M,!IO), rd(cd+62,WP,!IO), W=(WP<<8) \/ (M /\ 0xff)
      else if Off=0x0e then rd(cd+63,W,!IO)
      else if Off>=0x10,Off<0x20 then rd(cd+64+((Off-0x10)>>1),W,!IO)
      else if Off>=0x20,Off<0x30 then rd(cd+72+((Off-0x20)>>1),W,!IO)
      else W=0 ),
    V=(if S=1 then (if A /\ 1=0 then W>>8 else W /\ 255) else W).

:- pred cd_ga_main_write(int::in,int::in,int::in,io::di,io::uo) is det.
cd_ga_main_write(A,S,V,!IO) :-
    Off=A /\ 0x3e,
    ( if Off=0 then
        rd(cd+60,Old,!IO),
        (if S=1,A /\ 1=0 then (if V /\ 1 \= 0 then cd_raise_irq(2,!IO) else true)
         else (if S=2,V /\ 0x100 \= 0 then cd_raise_irq(2,!IO) else true),
            (if S=2 ; A /\ 1=1 then
                New=V /\ 3,
                (if Old /\ 1=0, New /\ 1=1 then cd_reset_subcpu(!IO) else true),
                wr(cd+60,(Old /\ 4) \/ New,!IO)
             else true))
      else if Off=2 then
        (if S=1,A /\ 1=0 then wr(cd+62,V,!IO)
         else (if S=2 then wr(cd+62,V>>8,!IO) else true),
            rd(cd+61,OldM,!IO),
            BK=V /\ 0xc0,
            (if OldM /\ 4=0,V /\ 2 \= 0 then wr(cd+61,(OldM /\ 0x3c) \/ BK \/ 2,!IO)
             else wr(cd+61,(OldM /\ 0x3f) \/ BK,!IO)))
      else if Off=0x0e then
        rd(cd+63,CF,!IO),
        F=(if S=1,A /\ 1=1 then V else if S=2 then V>>8 else V),
        wr(cd+63,(CF /\ 255) \/ ((F /\ 255)<<8),!IO)
      else if Off>=0x10,Off<0x20 then
        Idx=64+((Off-0x10)>>1),
        (if S=2 then wr(cd+Idx,V,!IO)
         else rd(cd+Idx,Old,!IO),
            (if A /\ 1=0 then wr(cd+Idx,(Old /\ 255) \/ (V<<8),!IO)
             else wr(cd+Idx,(Old /\ 0xff00) \/ V,!IO)))
      else true ).

:- pred cd_reset_subcpu(io::di,io::uo) is det.
cd_reset_subcpu(!IO) :-
    clear(cd,cd+21,!IO),
    sub_read(0,4,SP,!IO), sub_read(4,4,PC,!IO),
    wr(cd+15,SP,!IO), wr(cd+16,PC,!IO), wr(cd+17,0x2700,!IO), wr(cd+18,0,!IO).

:- pred sub_read(int::in,int::in,int::out,io::di,io::uo) is det.
sub_read(A0,S,V,!IO) :-
    A=A0 /\ 0xffffff,
    ( if S=4 then sub_read(A,2,H,!IO),sub_read(A+2,2,L,!IO),V=(H<<16) \/ L
    else rd(55,Hw,!IO),
        ( if Hw=3 then sat_snd_read(A,S,V,!IO)
          else if A<0x080000 then
              rd(cd_prg+A,B,!IO),
              (if S=1 then V=B else rd(cd_prg+((A+1) /\ 0x7ffff),C,!IO),V=(B<<8) \/ C)
          else if A>=0x080000,A<0x0e0000 then
              rd(cd+61,Mem,!IO), Mode=(Mem>>2) /\ 1, Ret=Mem /\ 1,
              ( if Mode=0,A<0x0c0000 then Off=A /\ 0x3ffff
                else Off=((Ret<<17) \/ (A /\ 0x1ffff)) /\ 0x3ffff ),
              rd(cd_word+Off,B,!IO),
              (if S=1 then V=B else rd(cd_word+((Off+1) /\ 0x3ffff),C,!IO),V=(B<<8) \/ C)
          else if A>=0xff0000,A<0xff4000 then rf_read(A,S,V,!IO)
          else if A>=0xff8000,A<0xff8080 then cd_ga_sub_read(A,S,V,!IO)
          else V=0xffff ) ).

:- pred sub_write(int::in,int::in,int::in,io::di,io::uo) is det.
sub_write(A0,S,V0,!IO) :-
    A=A0 /\ 0xffffff, V=V0 /\ mask(S),
    ( if S=4 then sub_write(A,2,V>>16,!IO),sub_write(A+2,2,V,!IO)
    else rd(55,Hw,!IO),
        ( if Hw=3 then sat_snd_write(A,S,V,!IO)
          else if A<0x080000 then
              (if S=1 then wr(cd_prg+A,V,!IO) else wr(cd_prg+A,V>>8,!IO),wr(cd_prg+((A+1) /\ 0x7ffff),V /\ 255,!IO))
          else if A>=0x080000,A<0x0e0000 then
              rd(cd+61,Mem,!IO), Mode=(Mem>>2) /\ 1, Ret=Mem /\ 1,
              ( if Mode=0,A<0x0c0000 then Off=A /\ 0x3ffff
                else Off=((Ret<<17) \/ (A /\ 0x1ffff)) /\ 0x3ffff ),
              (if S=1 then wr(cd_word+Off,V,!IO) else wr(cd_word+Off,V>>8,!IO),wr(cd_word+((Off+1) /\ 0x3ffff),V /\ 255,!IO))
          else if A>=0xff0000,A<0xff4000 then rf_write(A,S,V,!IO)
          else if A>=0xff8000,A<0xff8080 then cd_ga_sub_write(A,S,V,!IO)
          else true ) ).

:- pred cd_ga_sub_read(int::in,int::in,int::out,io::di,io::uo) is det.
cd_ga_sub_read(A,S,V,!IO) :-
    Off=A /\ 0x7e,
    ( if Off=0 then rd(cd+60,R,!IO), W=(R /\ 2) \/ 1
      else if Off=2 then rd(cd+61,W,!IO)
      else if Off=0x0c then rd(cd+83,W,!IO)
      else if Off=0x0e then rd(cd+63,W,!IO)
      else if Off>=0x10,Off<0x20 then rd(cd+64+((Off-0x10)>>1),W,!IO)
      else if Off>=0x20,Off<0x30 then rd(cd+72+((Off-0x20)>>1),W,!IO)
      else if Off=0x30 then rd(cd+80,W,!IO)
      else if Off=0x32 then rd(cd+82,W,!IO)
      else if Off>=0x58,Off=<0x66 then rd(cd+90+((Off-0x58)>>1),W,!IO)
      else W=0 ),
    V=(if S=1 then (if A /\ 1=0 then W>>8 else W /\ 255) else W).

:- pred cd_ga_sub_write(int::in,int::in,int::in,io::di,io::uo) is det.
cd_ga_sub_write(A,S,V,!IO) :-
    Off=A /\ 0x7e,
    ( if Off=2 then
        (if S=1,A /\ 1=0 then true else
            rd(cd+61,OldM,!IO),
            Mode=(V /\ 4), Ret=(V /\ 1),
            ( if Mode=0,Ret=1 then wr(cd+61,(OldM /\ 0xc0) \/ 1,!IO)
              else if Mode=4 then wr(cd+61,(OldM /\ 0xc0) \/ 4 \/ Ret,!IO)
              else wr(cd+61,(OldM /\ 0xc3) \/ Mode,!IO) ))
      else if Off=0x0c then wr(cd+83,0,!IO)
      else if Off=0x0e then
        rd(cd+63,CF,!IO),
        F=(if S=1,A /\ 1=0 then V else V /\ 255),
        wr(cd+63,(CF /\ 0xff00) \/ (F /\ 255),!IO)
      else if Off>=0x20,Off<0x30 then
        Idx=72+((Off-0x20)>>1),
        (if S=2 then wr(cd+Idx,V,!IO)
         else rd(cd+Idx,Old,!IO),
            (if A /\ 1=0 then wr(cd+Idx,(Old /\ 255) \/ (V<<8),!IO)
             else wr(cd+Idx,(Old /\ 0xff00) \/ V,!IO)))
      else if Off=0x30 then T=V /\ 255,wr(cd+80,T,!IO),wr(cd+81,T,!IO)
      else if Off=0x32 then wr(cd+82,V /\ 0xff,!IO)
      else if Off=0x40 then wr(cd+84,V,!IO)
      else if Off=0x42 then wr(cd+85,V,!IO)
      else if Off=0x44 then wr(cd+86,V,!IO)
      else if Off=0x46 then wr(cd+87,V,!IO)
      else if Off=0x48 then cd_cdc_dma(!IO)
      else if Off>=0x58,Off=<0x66 then
        Idx=90+((Off-0x58)>>1), wr(cd+Idx,V,!IO),
        (if Off=0x66 then cd_asic_render(!IO), cd_raise_irq(1,!IO) else true)
      else true ).

:- pred cd_raise_irq(int::in,io::di,io::uo) is det.
cd_raise_irq(Level,!IO) :-
    rd(cd+82,Mask,!IO),
    (if (Mask /\ (1<<Level)) \= 0 then
        rd(cd+98,Pend,!IO), wr(cd+98,Pend \/ (1<<Level),!IO)
     else true).

:- pred cd_step_line(int::in,io::di,io::uo) is det.
cd_step_line(Y,!IO) :-
    rd(cd+83,SW,!IO), wr(cd+83,(SW+1) /\ 0xfff,!IO),
    (if Y=224 then cd_raise_irq(2,!IO) else true),
    rd(cd+80,TRel,!IO),
    (if TRel>0 then rd(cd+81,TCur,!IO),
        (if TCur=<1 then wr(cd+81,TRel,!IO), cd_raise_irq(3,!IO)
         else wr(cd+81,TCur-1,!IO))
     else true),
    rd(cd+60,RB,!IO),
    ( if (RB /\ 3)=1 then
        cd_dispatch_irqs(!IO),
        cpu_budget(1,90,!IO)
      else true ).

:- pred cd_dispatch_irqs(io::di,io::uo) is det.
cd_dispatch_irqs(!IO) :-
    rd(cd+98,Pend,!IO),
    ( if Pend /\ 8 \= 0 then wr(cd+98,Pend /\ (\ 8),!IO), interrupt(1,3,!IO)
      else if Pend /\ 4 \= 0 then wr(cd+98,Pend /\ (\ 4),!IO), interrupt(1,2,!IO)
      else if Pend /\ 2 \= 0 then wr(cd+98,Pend /\ (\ 2),!IO), interrupt(1,1,!IO)
      else true ).

:- pred cd_cdc_dma(io::di,io::uo) is det.
cd_cdc_dma(!IO) :-
    rd(cd+84,LBA,!IO), rd(cd+85,Cnt,!IO), rd(cd+86,DHi,!IO), rd(cd+87,DLo,!IO),
    Dst=((DHi /\ 255)<<16) \/ (DLo /\ 65535),
    Bytes=Cnt*2048, Src=LBA*2048,
    ( if Dst>=0xff2000,Dst<0xff4000 then
        rd(rf+2,Bank,!IO), POff=((Bank /\ 15)<<12)+((Dst-0xff2000)>>1),
        cd_copy_pcm(Src,POff,Bytes,!IO)
      else if Dst>=0x080000,Dst<0x0e0000 then
        copy_cart_to_cells(Src,cd_word+(Dst /\ 0x3ffff),int.min(Bytes,0x40000-(Dst /\ 0x3ffff)),!IO)
      else if Dst<0x080000 then
        copy_cart_to_cells(Src,cd_prg+Dst,int.min(Bytes,0x80000-Dst),!IO)
      else true ).

:- pred cd_copy_pcm(int::in,int::in,int::in,io::di,io::uo) is det.
cd_copy_pcm(Src,Dst,N,!IO) :-
    (if N>0 then wr(cd_pcm+(Dst /\ 0xffff),cart(Src),!IO), cd_copy_pcm(Src+1,Dst+1,N-1,!IO) else true).

% Sega CD ASIC Stamp Rotation & Scaling Engine ($FF8058..$FF8066).
:- pred wrword_wordram(int::in,int::out,io::di,io::uo) is det.
wrword_wordram(Off,V,!IO) :-
    rd(cd_word+(Off /\ 0x3ffff),H,!IO),
    rd(cd_word+((Off+1) /\ 0x3ffff),L,!IO),
    V=(H<<8) \/ L.

:- pred cd_asic_render(io::di,io::uo) is det.
cd_asic_render(!IO) :-
    rd(cd+90,Ctrl,!IO), RPT=Ctrl /\ 1, STS=(Ctrl>>1) /\ 1, SMS=(Ctrl>>2) /\ 1,
    rd(cd+91,MB,!IO), MapBase=(MB<<2) /\ 0x3ffff,
    rd(cd+92,VC,!IO), VCells=(VC /\ 31)+1,
    rd(cd+93,IB,!IO), ImgBase=(IB<<2) /\ 0x3ffff,
    rd(cd+94,IOff,!IO), XOff=IOff /\ 7, YOff=(IOff>>3) /\ 7,
    rd(cd+95,W0,!IO), Width=W0 /\ 0x1ff,
    rd(cd+96,H0,!IO), Height=H0 /\ 0xff,
    rd(cd+97,TB,!IO), TraceBase=(TB<<2) /\ 0x3ffff,
    cd_asic_rows(0,Height,Width,RPT,STS,SMS,MapBase,VCells,ImgBase,XOff,YOff,TraceBase,!IO).

:- pred cd_asic_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cd_asic_rows(Row,Height,Width,RPT,STS,SMS,MapBase,VCells,ImgBase,XOff,YOff,TraceBase,!IO) :-
    (if Row<Height then
        TOff=TraceBase+Row*8,
        wrword_wordram(TOff,Xs0,!IO), wrword_wordram(TOff+2,Ys0,!IO),
        wrword_wordram(TOff+4,DX0,!IO), wrword_wordram(TOff+6,DY0,!IO),
        X0=Xs0<<8, Y0=Ys0<<8, DX=signed(DX0,2), DY=signed(DY0,2),
        cd_asic_cols(0,Width,Row+YOff,XOff,X0,Y0,DX,DY,RPT,STS,SMS,MapBase,VCells,ImgBase,!IO),
        cd_asic_rows(Row+1,Height,Width,RPT,STS,SMS,MapBase,VCells,ImgBase,XOff,YOff,TraceBase,!IO)
     else true).

:- pred cd_asic_cols(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cd_asic_cols(Col,Width,PY,XOff,X,Y,DX,DY,RPT,STS,SMS,MapBase,VCells,ImgBase,!IO) :-
    (if Col<Width then
        XI=X>>11, YI=Y>>11,
        MapDim=(if SMS=0 then 256 else 4096),
        (if RPT=0,(XI<0;XI>=MapDim;YI<0;YI>=MapDim) then Pix=0
         else
            MX=XI /\ (MapDim-1), MY=YI /\ (MapDim-1),
            SShift=(if STS=0 then 4 else 5), SSize=(if STS=0 then 16 else 32),
            STilesDim=(if STS=0 then 2 else 4),
            MapCols=MapDim>>SShift,
            MAddr=MapBase+(((MY>>SShift)*MapCols+(MX>>SShift))<<1),
            wrword_wordram(MAddr,Entry,!IO),
            StampId=Entry /\ 0x7ff,
            (if StampId=0 then Pix=0 else
                StampAddr=(if STS=0 then StampId<<7 else (StampId /\ 0x7fc)<<7),
                SX=MX /\ (SSize-1), SY=MY /\ (SSize-1),
                SX1=(if Entry /\ 0x8000 \= 0 then SSize-1-SX else SX),
                Rot=(Entry>>13) /\ 3,
                ( if Rot=0 then RX=SX1, RY=SY
                  else if Rot=1 then RX=SY, RY=SSize-1-SX1
                  else if Rot=2 then RX=SSize-1-SX1, RY=SSize-1-SY
                  else RX=SSize-1-SY, RY=SX1 ),
                TileIdx=(RX>>3)*STilesDim+(RY>>3),
                BAddr=(StampAddr+TileIdx*32+(RY /\ 7)*4+((RX /\ 7)>>1)) /\ 0x3ffff,
                rd(cd_word+BAddr,Pair,!IO),
                Pix=(if RX /\ 1=0 then Pair>>4 else Pair /\ 15))),
        PX=Col+XOff,
        DestTile=(PX>>3)*VCells+(PY>>3),
        DestByte=(ImgBase+DestTile*32+(PY /\ 7)*4+((PX /\ 7)>>1)) /\ 0x3ffff,
        rd(cd_word+DestByte,Old,!IO),
        New=(if PX /\ 1=0 then (Old /\ 0x0f) \/ (Pix<<4) else (Old /\ 0xf0) \/ Pix),
        wr(cd_word+DestByte,New,!IO),
        cd_asic_cols(Col+1,Width,PY,XOff,X+DX,Y+DY,DX,DY,RPT,STS,SMS,MapBase,VCells,ImgBase,!IO)
     else true).

% Ricoh RF5C164 8-channel 8-bit Sign-Magnitude Stereo PCM ($FF0001..$FF3FFF odd bytes).
:- pred rf_read(int::in,int::in,int::out,io::di,io::uo) is det.
rf_read(A,S,V,!IO) :-
    ( if S=2 then rf_read(A+1,1,Lo,!IO), V=0xff00 \/ (Lo /\ 255)
      else if A /\ 1=0 then V=255
      else if A>=0xff2000,A<0xff4000 then
        rd(rf+2,Bank,!IO), rd(cd_pcm+(((Bank /\ 15)<<12)+((A-0xff2000)>>1)),V,!IO)
      else if A /\ 0x1e=0x10 then rd(rf+1,V,!IO)
      else V=0 ).

:- pred rf_write(int::in,int::in,int::in,io::di,io::uo) is det.
rf_write(A,S,V0,!IO) :-
    ( if S=2 then rf_write(A+1,1,V0 /\ 255,!IO)
      else if A /\ 1=0 then true
      else V=V0 /\ 255,
        ( if A>=0xff2000,A<0xff4000 then
            rd(rf+2,Bank,!IO), wr(cd_pcm+(((Bank /\ 15)<<12)+((A-0xff2000)>>1)),V,!IO)
          else
            Reg=(A-0xff0000)>>1,
            ( if Reg=7 then wr(rf+0,V,!IO),
                (if V /\ 64=0 then wr(rf+2,V /\ 15,!IO) else true)
              else if Reg=8 then
                rd(rf+1,OldMask,!IO), wr(rf+1,V,!IO),
                rf_keyon(0,OldMask,V,!IO)
              else if Reg<7 then
                rd(rf+0,Ctl,!IO), Ch=Ctl /\ 7, Base=rf+16+Ch*8,
                ( if Reg=0 then wr(Base+0,V,!IO)
                  else if Reg=1 then wr(Base+1,V,!IO)
                  else if Reg=2 then rd(Base+2,Old,!IO),wr(Base+2,(Old /\ 0xff00) \/ V,!IO)
                  else if Reg=3 then rd(Base+2,Old,!IO),wr(Base+2,(Old /\ 255) \/ (V<<8),!IO)
                  else if Reg=4 then rd(Base+3,Old,!IO),wr(Base+3,(Old /\ 0xff00) \/ V,!IO)
                  else if Reg=5 then rd(Base+3,Old,!IO),wr(Base+3,(Old /\ 255) \/ (V<<8),!IO)
                  else wr(Base+4,V,!IO),wr(Base+5,V<<19,!IO) )
              else true ) ) ).

:- pred rf_keyon(int::in,int::in,int::in,io::di,io::uo) is det.
rf_keyon(Ch,OldMask,NewMask,!IO) :-
    (if Ch<8 then
        Bit=1<<Ch,
        (if (OldMask /\ Bit) \= 0, (NewMask /\ Bit) = 0 then
            rd(rf+16+Ch*8+4,St,!IO), wr(rf+16+Ch*8+5,St<<19,!IO)
         else true),
        rf_keyon(Ch+1,OldMask,NewMask,!IO)
     else true).

:- pred rf_sample(int::out,int::out,io::di,io::uo) is det.
rf_sample(L,R,!IO) :-
    rd(rf+0,Ctl,!IO),
    (if (Ctl /\ 128)=0 then L=0,R=0 else
        rd(rf+1,Mask,!IO),
        rf_mix(0,Mask,0,0,L0,R0,!IO),
        L=L0>>4, R=R0>>4).

:- pred rf_mix(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
rf_mix(Ch,Mask,LA,RA,L,R,!IO) :-
    (if Ch=8 then L=LA,R=RA else
        (if (Mask /\ (1<<Ch)) \= 0 then NL=LA,NR=RA else
            Base=rf+16+Ch*8,
            rd(Base+0,Env,!IO), rd(Base+1,Pan,!IO), rd(Base+2,Step,!IO),
            rd(Base+3,Loop,!IO), rd(Base+5,Phase0,!IO),
            Addr=(Phase0>>11) /\ 0xffff,
            rd(cd_pcm+Addr,B0,!IO),
            (if B0=255 then
                Phase1=(Loop /\ 0xffff)<<11,
                rd(cd_pcm+((Phase1>>11) /\ 0xffff),B1,!IO)
             else Phase1=Phase0, B1=B0),
            (if B1=255 then S=0, Phase2=Phase1
             else Mag=B1 /\ 127,
                S=(if (B1 /\ 128) \= 0 then Mag else 0-Mag),
                Inc48=(Step*32552)//48000,
                Phase2=(Phase1+Inc48) /\ 0x7ffffff),
            wr(Base+5,Phase2,!IO),
            Amp=S*Env,
            NL=LA+((Amp*(Pan /\ 15))>>5),
            NR=RA+((Amp*((Pan>>4) /\ 15))>>5)),
        rf_mix(Ch+1,Mask,NL,NR,L,R,!IO)).

% ============================================================================
% SEGA 32X: Dual Hitachi SH-2, SuperVDP Compositor, Auto-Fill, Divider & PWM
% ============================================================================

:- pred x32_update_cram(int::in,int::in,io::di,io::uo) is det.
x32_update_cram(Idx,W,!IO) :-
    wr(x32_cram+Idx,W /\ 0xffff,!IO),
    R=(W /\ 31)*255//31,
    G=((W>>5) /\ 31)*255//31,
    B=((W>>10) /\ 31)*255//31,
    wr(x32_pal+Idx,0xff000000 \/ (B<<16) \/ (G<<8) \/ R,!IO).

:- pred x32_68k_read_mid(int::in,int::in,int::out,io::di,io::uo) is det.
x32_68k_read_mid(A,S,V,!IO) :-
    ( if A<0x880000 then
        rd(x32+21,FC,!IO), DrawFB=1-(FC /\ 1), Off=(A /\ 0x1ffff)>>1,
        rd(x32_fb(DrawFB)+Off,W,!IO),
        V=(if S=1 then (if A /\ 1=0 then W>>8 else W /\ 255) else W)
      else Off=A /\ 0x7ffff, V=(if S=1 then cart(Off) else cart16(Off)) ).

:- pred x32_68k_write_fb(int::in,int::in,int::in,io::di,io::uo) is det.
x32_68k_write_fb(A,S,V,!IO) :-
    rd(x32+21,FC,!IO), DrawFB=1-(FC /\ 1),
    (if A>=0x860000 then x32_fb_write(DrawFB,1,A /\ 0x1ffff,S,V,!IO)
     else x32_fb_write(DrawFB,0,A /\ 0x1ffff,S,V,!IO)).

:- pred x32_68k_reg_write(int::in,int::in,int::in,io::di,io::uo) is det.
x32_68k_reg_write(A,S,V,!IO) :-
    Off=A-0xa15000,
    ( if S=2 then x32_reg_write16(2,Off /\ 0x3fe,V,!IO)
      else
        x32_reg_read16(Off /\ 0x3fe,Old,!IO),
        NW=(if A /\ 1=0 then (Old /\ 255) \/ ((V /\ 255)<<8) else (Old /\ 0xff00) \/ (V /\ 255)),
        x32_reg_write16(2,Off /\ 0x3fe,NW,!IO) ).

:- pred x32_reg_read16(int::in,int::out,io::di,io::uo) is det.
x32_reg_read16(Off,V,!IO) :-
    ( if Off=0x100 then rd(x32+0,V,!IO)
      else if Off=0x102 then rd(x32+1,V,!IO)
      else if Off=0x104 then rd(x32+2,V,!IO)
      else if Off>=0x120,Off<0x130 then rd(x32+8+((Off-0x120)>>1),V,!IO)
      else if Off=0x130 then rd(x32+32,V,!IO)
      else if Off=0x132 then rd(x32+33,V,!IO)
      else if Off=0x180 then rd(x32+16,V,!IO)
      else if Off=0x182 then rd(x32+17,V,!IO)
      else if Off=0x184 then rd(x32+18,V,!IO)
      else if Off=0x186 then rd(x32+19,V,!IO)
      else if Off=0x188 then rd(x32+20,V,!IO)
      else if Off=0x18a then rd(x32+21,V,!IO)
      else if Off>=0x200,Off<0x400 then rd(x32_cram+((Off-0x200)>>1),V,!IO)
      else V=0 ).

:- pred x32_reg_write16(int::in,int::in,int::in,io::di,io::uo) is det.
x32_reg_write16(Who,Off,V0,!IO) :-
    V=V0 /\ 0xffff,
    ( if Off=0x100 then
        rd(x32+0,Old,!IO),
        (if Who=2 then
            wr(x32+0,(Old /\ 0x00fc) \/ (V /\ 0x8003),!IO)
         else
            wr(x32+0,(Old /\ 0x00ff) \/ (V /\ 0x8000),!IO),
            wr(x32+3+Who,V /\ 15,!IO))
      else if Off=0x102 then
        wr(x32+1,V,!IO),
        (if Who=2 then
            (if V /\ 1 \= 0 then x32_fire_irq(0,1,!IO) else true),
            (if V /\ 2 \= 0 then x32_fire_irq(1,1,!IO) else true)
         else true)
      else if Off=0x104 then wr(x32+2,V /\ 3,!IO)
      else if Who<2,Off>=0x114,Off=<0x11c then
        Bit=(if Off=0x116 then 3 else if Off=0x118 then 2 else if Off=0x11a then 1 else 0),
        rd(x32+5+Who,P,!IO), wr(x32+5+Who,P /\ (\ (1<<Bit)),!IO)
      else if Off>=0x120,Off<0x130 then wr(x32+8+((Off-0x120)>>1),V,!IO)
      else if Off=0x130 then wr(x32+32,V,!IO)
      else if Off=0x132 then wr(x32+33,int.max(4,V /\ 0xfff),!IO)
      else if Off=0x134 then wr(x32+34,V,!IO), wr(x32+38,1,!IO), x32_pwm_commit(!IO)
      else if Off=0x136 then wr(x32+35,V,!IO), wr(x32+39,1,!IO), x32_pwm_commit(!IO)
      else if Off=0x138 then wr(x32+34,V,!IO), wr(x32+35,V,!IO), wr(x32+38,1,!IO), wr(x32+39,1,!IO), x32_pwm_commit(!IO)
      else if Off=0x180 then wr(x32+16,V,!IO)
      else if Off=0x182 then wr(x32+17,V,!IO)
      else if Off=0x184 then wr(x32+18,V /\ 255,!IO)
      else if Off=0x186 then wr(x32+19,V,!IO)
      else if Off=0x188 then wr(x32+20,V,!IO), x32_autofill(V,!IO)
      else if Off=0x18a then
        rd(x32+21,FC,!IO), rd(x32+16,Mode,!IO),
        wr(x32+22,V /\ 1,!IO),
        (if (FC /\ 0x8000) \= 0 ; (Mode /\ 3) = 0 then
            wr(x32+21,(FC /\ 0xfffe) \/ (V /\ 1),!IO)
         else true)
      else if Off>=0x200,Off<0x400 then x32_update_cram((Off-0x200)>>1,V,!IO)
      else true ).

:- pred x32_autofill(int::in,io::di,io::uo) is det.
x32_autofill(Data,!IO) :-
    rd(x32+18,Len0,!IO), rd(x32+19,Addr0,!IO), rd(x32+21,FC,!IO),
    DrawFB=1-(FC /\ 1),
    x32_autofill_loop(Len0+1,DrawFB,Addr0,Data,!IO),
    NextAddr=(Addr0 /\ 0xff00) \/ ((Addr0+Len0+1) /\ 0xff),
    wr(x32+19,NextAddr,!IO).

:- pred x32_autofill_loop(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_autofill_loop(N,FB,Addr,Data,!IO) :-
    (if N>0 then
        wr(x32_fb(FB)+(Addr /\ 0xffff),Data,!IO),
        Next=(Addr /\ 0xff00) \/ ((Addr+1) /\ 0xff),
        x32_autofill_loop(N-1,FB,Next,Data,!IO)
     else true).

:- pred x32_pwm_commit(io::di,io::uo) is det.
x32_pwm_commit(!IO) :-
    rd(x32+38,LP,!IO), rd(x32+39,RP,!IO),
    (if LP=1,RP=1 then
        wr(x32+38,0,!IO), wr(x32+39,0,!IO),
        rd(x32+36,Idx,!IO),
        (if Idx<4096 then
            rd(x32+34,L,!IO), rd(x32+35,R,!IO),
            wr(x32_pwmbuf+2*Idx,L,!IO), wr(x32_pwmbuf+2*Idx+1,R,!IO),
            wr(x32+36,Idx+1,!IO)
         else true)
     else true).

:- pred x32_pwm_sample(int::in,int::out,int::out,io::di,io::uo) is det.
x32_pwm_sample(SampleIdx,L,R,!IO) :-
    rd(x32+32,Ctl,!IO),
    (if (Ctl /\ 15)=0 then L=0,R=0 else
        rd(x32+33,Cycle,!IO), C=int.max(4,Cycle), Half=C>>1,
        rd(x32+36,Count,!IO),
        (if Count>0 then
            Pos=int.min(Count-1,(SampleIdx*Count)//800),
            rd(x32_pwmbuf+2*Pos,WL,!IO), rd(x32_pwmbuf+2*Pos+1,WR,!IO)
         else rd(x32+34,WL,!IO), rd(x32+35,WR,!IO)),
        L0=(if (Ctl /\ 3)=1 then ((WL-Half)*16384)//Half else if (Ctl /\ 3)=2 then ((WR-Half)*16384)//Half else 0),
        R0=(if ((Ctl>>2) /\ 3)=1 then ((WR-Half)*16384)//Half else if ((Ctl>>2) /\ 3)=2 then ((WL-Half)*16384)//Half else 0),
        L=L0, R=R0).

:- pred x32_fb_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
x32_fb_read(FB,Off,S,V,!IO) :-
    (if S=4 then x32_fb_read(FB,Off,2,H,!IO),x32_fb_read(FB,Off+2,2,L,!IO),V=(H<<16) \/ L
     else rd(x32_fb(FB)+((Off /\ 0x1ffff)>>1),W,!IO),
        V=(if S=1 then (if Off /\ 1=0 then W>>8 else W /\ 255) else W)).

:- pred x32_fb_write(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_fb_write(FB,Over,Off,S,V,!IO) :-
    (if S=4 then x32_fb_write(FB,Over,Off,2,(V>>16) /\ 65535,!IO),
                 x32_fb_write(FB,Over,Off+2,2,V /\ 65535,!IO)
     else
        WIdx=(Off /\ 0x1ffff)>>1,
        (if S=2 then
            (if Over=0 then wr(x32_fb(FB)+WIdx,V /\ 65535,!IO)
             else rd(x32_fb(FB)+WIdx,Old,!IO),
                HI=V /\ 0xff00, LO=V /\ 0x00ff,
                N1=(if HI=0 then Old /\ 0xff00 else HI),
                N2=(if LO=0 then Old /\ 0x00ff else LO),
                wr(x32_fb(FB)+WIdx,N1 \/ N2,!IO))
         else
            B=V /\ 255,
            (if Over=1,B=0 then true
             else rd(x32_fb(FB)+WIdx,Old,!IO),
                (if Off /\ 1=0 then wr(x32_fb(FB)+WIdx,(Old /\ 0x00ff) \/ (B<<8),!IO)
                 else wr(x32_fb(FB)+WIdx,(Old /\ 0xff00) \/ B,!IO))))).

% 32X SuperVDP Scanline Compositor (Packed Pixel, Direct Color, RLE, Priority).
:- func bgr555_rgba(int) = int.
bgr555_rgba(W) = 0xff000000 \/ (((W>>10) /\ 31)*255//31 << 16) \/ (((W>>5) /\ 31)*255//31 << 8) \/ ((W /\ 31)*255//31).

:- pred x32_mix_pixel(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_mix_pixel(P,RGBA,Prio,PRI,Trans,!IO) :-
    rd(layers+P,GenL,!IO),
    Front=(Prio `xor` PRI),
    ( if Trans=1,Front=0 then true
      else if GenL=0 ; Front=1 then wr(fb+P,RGBA,!IO)
      else true ).

:- pred x32_draw_line(int::in,io::di,io::uo) is det.
x32_draw_line(Y,!IO) :-
    rd(x32+16,ModeReg,!IO), M=ModeReg /\ 3,
    (if M=0 then true else
        PRI=(ModeReg>>7) /\ 1,
        rd(x32+21,FC,!IO), DispFB=FC /\ 1,
        rd(x32+17,Shift,!IO),
        rd(vr+12,MDMode,!IO), W=(if MDMode /\ 1=1 then 320 else 256),
        rd(x32_fb(DispFB)+Y,LineOff,!IO),
        ( if M=1 then x32_line_packed(0,W,Y*320,DispFB,LineOff,Shift /\ 1,PRI,!IO)
          else if M=2 then x32_line_direct(0,W,Y*320,DispFB,LineOff,PRI,!IO)
          else x32_line_rle(0,W,Y*320,DispFB,LineOff,PRI,!IO) )).

:- pred x32_line_packed(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_line_packed(X,W,Row,FB,LOff,Shift,PRI,!IO) :-
    (if X<W then
        BPos=X+Shift, WAddr=(LOff+(BPos>>1)) /\ 0xffff,
        rd(x32_fb(FB)+WAddr,Word,!IO),
        Idx=(if BPos /\ 1=0 then (Word>>8) /\ 255 else Word /\ 255),
        rd(x32_cram+Idx,CW,!IO), rd(x32_pal+Idx,RGBA,!IO),
        x32_mix_pixel(Row+X,RGBA,(CW>>15) /\ 1,PRI,(if Idx=0 then 1 else 0),!IO),
        x32_line_packed(X+1,W,Row,FB,LOff,Shift,PRI,!IO)
     else true).

:- pred x32_line_direct(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_line_direct(X,W,Row,FB,LOff,PRI,!IO) :-
    (if X<W then
        rd(x32_fb(FB)+((LOff+X) /\ 0xffff),CW,!IO),
        x32_mix_pixel(Row+X,bgr555_rgba(CW),(CW>>15) /\ 1,PRI,0,!IO),
        x32_line_direct(X+1,W,Row,FB,LOff,PRI,!IO)
     else true).

:- pred x32_line_rle(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_line_rle(X,W,Row,FB,WPtr,PRI,!IO) :-
    (if X<W then
        rd(x32_fb(FB)+(WPtr /\ 0xffff),RW,!IO),
        RunLen=((RW>>8) /\ 255)+1, Idx=RW /\ 255,
        rd(x32_cram+Idx,CW,!IO), rd(x32_pal+Idx,RGBA,!IO),
        XEnd=int.min(W,X+RunLen),
        x32_rle_span(X,XEnd,Row,RGBA,(CW>>15) /\ 1,PRI,(if Idx=0 then 1 else 0),!IO),
        x32_line_rle(XEnd,W,Row,FB,WPtr+1,PRI,!IO)
     else true).

:- pred x32_rle_span(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
x32_rle_span(X,XEnd,Row,RGBA,Prio,PRI,Trans,!IO) :-
    (if X<XEnd then x32_mix_pixel(Row+X,RGBA,Prio,PRI,Trans,!IO),
        x32_rle_span(X+1,XEnd,Row,RGBA,Prio,PRI,Trans,!IO) else true).

% ============================================================================
% HITACHI SH-2 32-BIT RISC INTERPRETER (Master=0, Slave=1)
% ============================================================================

:- pred x32_fire_irq(int::in,int::in,io::di,io::uo) is det.
x32_fire_irq(C,Bit,!IO) :-
    rd(x32+3+C,Mask,!IO),
    (if (Mask /\ (1<<Bit)) \= 0 then
        rd(x32+5+C,P,!IO), wr(x32+5+C,P \/ (1<<Bit),!IO)
     else true).

:- pred sh2_check_irq(int::in,io::di,io::uo) is det.
sh2_check_irq(C,!IO) :-
    rd(x32+5+C,P,!IO),
    (if P=0 then true else
        (if P /\ 8 \= 0 then IRL=12,Vec=70
         else if P /\ 4 \= 0 then IRL=10,Vec=69
         else if P /\ 2 \= 0 then IRL=8,Vec=68
         else IRL=6,Vec=67),
        Base=sh(C), rd(Base+22,SR,!IO),
        (if ((SR>>4) /\ 15)<IRL then
            wr(Base+23,0,!IO),
            rd(Base+15,SP0,!IO), rd(Base+16,PC,!IO), rd(Base+19,VBR,!IO),
            SP1=(SP0-4) /\ 0xffffffff, sh2_write(C,SP1,4,SR,!IO),
            SP2=(SP1-4) /\ 0xffffffff, sh2_write(C,SP2,4,PC,!IO),
            wr(Base+15,SP2,!IO),
            wr(Base+22,(SR /\ 0xffffff0f) \/ (IRL<<4),!IO),
            sh2_read(C,(VBR+Vec*4) /\ 0xffffffff,4,Handler,!IO),
            wr(Base+16,Handler,!IO)
         else true)).

:- pred sh2_budget(int::in,int::in,io::di,io::uo) is det.
sh2_budget(C,N,!IO) :-
    sh2_check_irq(C,!IO),
    sh2_run(C,N,!IO).

:- pred sh2_run(int::in,int::in,io::di,io::uo) is det.
sh2_run(C,N,!IO) :-
    (if N>0 then
        Base=sh(C), rd(Base+23,Slp,!IO), rd(19,Bad,!IO),
        (if Slp=0,Bad=0 then
            rd(Base+16,PC0,!IO), wr(Base+25,PC0,!IO),
            sh2_fetch16(C,O,!IO),
            sh2_exec(C,O,PC0,!IO),
            sh2_run(C,N-1,!IO)
         else true)
     else true).

:- pred sh2_slot(int::in,io::di,io::uo) is det.
sh2_slot(C,!IO) :-
    Base=sh(C), rd(Base+16,PC0,!IO), wr(Base+25,PC0,!IO),
    sh2_fetch16(C,O,!IO), sh2_exec(C,O,PC0,!IO).

:- pred sh2_fetch16(int::in,int::out,io::di,io::uo) is det.
sh2_fetch16(C,V,!IO) :-
    Base=sh(C), rd(Base+16,P,!IO), sh2_read(C,P,2,V,!IO), wr(Base+16,(P+2) /\ 0xffffffff,!IO).

:- pred sh2_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sh2_read(C,A0,S,V,!IO) :-
    A=A0 /\ 0xffffffff,
    ( if A>=0xffffff00,A<0xffffff20 then sh2_div_read(C,A,V,!IO)
      else if A>=0xfffffe00 then sat_sh_onchip_read(C,A,S,V,!IO)
      else rd(55,Hw,!IO),
        ( if Hw=3 then sat_sh2_read(C,A /\ 0x07ffffff,S,V,!IO)
          else P=A /\ 0x0fffffff,
            ( if P>=0x06000000,P<0x06040000 then
                Off=P /\ 0x3ffff,
                ( if S=1 then rd(x32_sdram+Off,V,!IO)
                  else if S=2 then rd(x32_sdram+Off,B0,!IO),rd(x32_sdram+((Off+1) /\ 0x3ffff),B1,!IO),V=(B0<<8) \/ B1
                  else rd(x32_sdram+Off,B0,!IO),rd(x32_sdram+((Off+1) /\ 0x3ffff),B1,!IO),
                       rd(x32_sdram+((Off+2) /\ 0x3ffff),B2,!IO),rd(x32_sdram+((Off+3) /\ 0x3ffff),B3,!IO),
                       V=(B0<<24) \/ (B1<<16) \/ (B2<<8) \/ B3 )
              else if P>=0x04000000,P<0x04040000 then
                rd(x32+21,FC,!IO), x32_fb_read(1-(FC /\ 1),P /\ 0x1ffff,S,V,!IO)
              else if P>=0x02000000,P<0x02400000 then
                Off=P /\ 0x3fffff,
                V=(if S=1 then cart(Off) else if S=2 then cart16(Off) else cart32(Off))
              else if P>=0x00004000,P<0x00004400 then
                Off=(P-0x4000) /\ 0x3ff,
                ( if S=4 then x32_sh_reg_read16(C,x32_sh_reg_off(Off /\ 0x3fc),H,!IO),
                              x32_sh_reg_read16(C,x32_sh_reg_off((Off /\ 0x3fc)+2),L,!IO),
                              V=(H<<16) \/ L
                  else x32_sh_reg_read16(C,x32_sh_reg_off(Off /\ 0x3fe),W,!IO),
                       V=(if S=1 then (if Off /\ 1=0 then W>>8 else W /\ 255) else W) )
              else if P<0x00400000 then
                V=(if S=1 then cart(P) else if S=2 then cart16(P) else cart32(P))
              else V=0 ) ) ).

:- func x32_sh_reg_off(int) = int.
x32_sh_reg_off(Off) =
    (if Off<0x100 then Off+0x100
     else if Off<0x200 then Off+0x80
     else Off).

:- pred x32_sh_reg_read16(int::in,int::in,int::out,io::di,io::uo) is det.
x32_sh_reg_read16(C,Off,V,!IO) :-
    (if Off=0x100 then
        rd(x32+0,Ad,!IO), rd(x32+3+C,M,!IO),
        V=(Ad /\ 0x8000) \/ ((Ad /\ 1)<<9) \/ (M /\ 15)
     else x32_reg_read16(Off,V,!IO)).

:- pred sh2_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_write(C,A0,S,V0,!IO) :-
    A=A0 /\ 0xffffffff, V=V0 /\ mask(S),
    ( if A>=0xffffff00,A<0xffffff20 then sh2_div_write(C,A,V,!IO)
      else if A>=0xfffffe00 then sat_sh_onchip_write(C,A,S,V,!IO)
      else rd(55,Hw,!IO),
        ( if Hw=3 then sat_sh2_write(C,A /\ 0x07ffffff,S,V,!IO)
          else P=A /\ 0x0fffffff,
            ( if P>=0x06000000,P<0x06040000 then
                Off=P /\ 0x3ffff,
                ( if S=1 then wr(x32_sdram+Off,V,!IO)
                  else if S=2 then wr(x32_sdram+Off,V>>8,!IO),wr(x32_sdram+((Off+1) /\ 0x3ffff),V /\ 255,!IO)
                  else wr(x32_sdram+Off,(V>>24) /\ 255,!IO),wr(x32_sdram+((Off+1) /\ 0x3ffff),(V>>16) /\ 255,!IO),
                       wr(x32_sdram+((Off+2) /\ 0x3ffff),(V>>8) /\ 255,!IO),wr(x32_sdram+((Off+3) /\ 0x3ffff),V /\ 255,!IO) )
              else if P>=0x04000000,P<0x04040000 then
                rd(x32+21,FC,!IO), Over=(if P>=0x04020000 then 1 else 0),
                x32_fb_write(1-(FC /\ 1),Over,P /\ 0x1ffff,S,V,!IO)
              else if P>=0x00004000,P<0x00004400 then
                Off=(P-0x4000) /\ 0x3ff,
                ( if S=4 then x32_reg_write16(C,x32_sh_reg_off(Off /\ 0x3fc),V>>16,!IO),
                              x32_reg_write16(C,x32_sh_reg_off((Off /\ 0x3fc)+2),V /\ 65535,!IO)
                  else if S=2 then x32_reg_write16(C,x32_sh_reg_off(Off /\ 0x3fe),V,!IO)
                  else RO=x32_sh_reg_off(Off /\ 0x3fe),
                       x32_sh_reg_read16(C,RO,Old,!IO),
                       NW=(if Off /\ 1=0 then (Old /\ 255) \/ (V<<8) else (Old /\ 0xff00) \/ V),
                       x32_reg_write16(C,RO,NW,!IO) )
              else true ) ) ).

% SH-2 On-Chip 32/64-bit Hardware Divider (0xFFFFFF00..0xFFFFFF1F).
:- pred sh2_div_read(int::in,int::in,int::out,io::di,io::uo) is det.
sh2_div_read(C,A,V,!IO) :-
    Base=sh(C), R=A /\ 0x1c,
    ( if R=0 then rd(Base+26,V,!IO)
      else if R=4 ; R=0x14 ; R=0x1c then rd(Base+29,V,!IO)
      else if R=0x10 ; R=0x18 then rd(Base+28,V,!IO)
      else V=0 ).

:- pred sh2_div_write(int::in,int::in,int::in,io::di,io::uo) is det.
sh2_div_write(C,A,V,!IO) :-
    Base=sh(C), R=A /\ 0x1c,
    ( if R=0 then wr(Base+26,V /\ 0xffffffff,!IO)
      else if R=4 then
        rd(Base+26,Dvsr0,!IO), Dvsr=signed(Dvsr0,4), Dvd=signed(V,4),
        (if Dvsr=0 then Q=0x7fffffff, Rem=0 else Q=(Dvd // Dvsr) /\ 0xffffffff, Rem=(Dvd rem Dvsr) /\ 0xffffffff),
        wr(Base+29,Q,!IO), wr(Base+28,Rem,!IO), wr(Base+27,Q,!IO)
      else if R=0x10 ; R=0x18 then wr(Base+28,V /\ 0xffffffff,!IO)
      else if R=0x14 ; R=0x1c then
        rd(Base+26,Dvsr0,!IO), rd(Base+28,Hi0,!IO),
        Dvsr=signed(Dvsr0,4), Hi=signed(Hi0,4),
        Num=(Hi<<32) \/ (V /\ 0xffffffff),
        (if Dvsr=0 then Q=0x7fffffff, Rem=0 else Q=(Num // Dvsr) /\ 0xffffffff, Rem=(Num rem Dvsr) /\ 0xffffffff),
        wr(Base+29,Q,!IO), wr(Base+28,Rem,!IO), wr(Base+27,Q,!IO)
      else true ).

:- pred sh2_fault(int::in,int::in,io::di,io::uo) is det.
sh2_fault(C,O,!IO) :-
    Base=sh(C), rd(Base+25,P,!IO),
    wr(19,((3+C)<<16)+O+1,!IO), wr(20,P,!IO), wr(Base+23,1,!IO), wr(18,1,!IO).

:- pred sh2_dmul(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_dmul(C,Sgn,A0,B0,!IO) :-
    Base=sh(C),
    (if Sgn=1 then SA=signed(A0,4),SB=signed(B0,4),
        UA=(if SA<0 then 0-SA else SA), UB=(if SB<0 then 0-SB else SB),
        Neg=(if (SA<0,SB>=0;SA>=0,SB<0) then 1 else 0)
     else UA=A0 /\ 0xffffffff, UB=B0 /\ 0xffffffff, Neg=0),
    A0L=UA /\ 65535, A1H=(UA>>16) /\ 65535, B0L=UB /\ 65535, B1H=(UB>>16) /\ 65535,
    P00=A0L*B0L, P01=A0L*B1H, P10=A1H*B0L, P11=A1H*B1H,
    Mid=(P00>>16)+(P01 /\ 65535)+(P10 /\ 65535),
    Lo0=((Mid /\ 65535)<<16) \/ (P00 /\ 65535),
    Hi0=(P11+(P01>>16)+(P10>>16)+(Mid>>16)) /\ 0xffffffff,
    (if Neg=1 then
        (if Lo0=0 then Lo=0, Hi=(0-Hi0) /\ 0xffffffff
         else Lo=(0-Lo0) /\ 0xffffffff, Hi=(\ Hi0) /\ 0xffffffff)
     else Lo=Lo0, Hi=Hi0),
    wr(Base+20,Hi,!IO), wr(Base+21,Lo,!IO).

:- pred sh2_exec(int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec(C,O,PC0,!IO) :-
    Base=sh(C), G=O>>12, N=(O>>8) /\ 15, M=(O>>4) /\ 15, K=O /\ 15,
    ( if G=14 then wr(Base+N,signed(O,1) /\ 0xffffffff,!IO)
    else if G=7 then rd(Base+N,V,!IO), wr(Base+N,(V+signed(O,1)) /\ 0xffffffff,!IO)
    else if G=13 then
        Addr=((PC0 /\ 0xfffffffc)+4+((O /\ 255)<<2)) /\ 0xffffffff,
        sh2_read(C,Addr,4,V,!IO), wr(Base+N,V,!IO)
    else if G=9 then
        Addr=(PC0+4+((O /\ 255)<<1)) /\ 0xffffffff,
        sh2_read(C,Addr,2,V,!IO), wr(Base+N,signed(V,2) /\ 0xffffffff,!IO)
    else if G=1 then
        rd(Base+M,VM,!IO), rd(Base+N,VN,!IO),
        sh2_write(C,(VN+(K<<2)) /\ 0xffffffff,4,VM,!IO)
    else if G=5 then
        rd(Base+M,VM,!IO),
        sh2_read(C,(VM+(K<<2)) /\ 0xffffffff,4,V,!IO), wr(Base+N,V,!IO)
    else if G=10 then
        Target=(PC0+4+(signed12(O) << 1)) /\ 0xffffffff,
        sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else if G=11 then
        wr(Base+17,(PC0+4) /\ 0xffffffff,!IO),
        Target=(PC0+4+(signed12(O) << 1)) /\ 0xffffffff,
        sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else if G=2 then sh2_exec_2(C,O,N,M,K,!IO)
    else if G=3 then sh2_exec_3(C,O,N,M,K,!IO)
    else if G=4 then sh2_exec_4(C,O,PC0,N,M,!IO)
    else if G=6 then sh2_exec_6(C,N,M,K,!IO)
    else if G=8 then sh2_exec_8(C,O,PC0,N,!IO)
    else if G=12 then sh2_exec_c(C,O,PC0,N,!IO)
    else if G=0 then sh2_exec_0(C,O,PC0,N,M,K,!IO)
    else sh2_fault(C,O,!IO) ).

:- pred sh2_exec_0(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_0(C,O,PC0,N,M,K,!IO) :-
    Base=sh(C),
    ( if O=0x0009 then true
    else if O=0x0008 then rd(Base+22,SR,!IO), wr(Base+22,SR /\ (\ 1),!IO)
    else if O=0x0018 then rd(Base+22,SR,!IO), wr(Base+22,SR \/ 1,!IO)
    else if O=0x0028 then wr(Base+20,0,!IO), wr(Base+21,0,!IO)
    else if O=0x0019 then rd(Base+22,SR,!IO), wr(Base+22,SR /\ (\ 0x301),!IO)
    else if O=0x000b then rd(Base+17,Target,!IO), sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else if O=0x001b then wr(Base+23,1,!IO)
    else if O=0x002b then
        rd(Base+15,SP0,!IO), sh2_read(C,SP0,4,Target,!IO),
        sh2_read(C,(SP0+4) /\ 0xffffffff,4,NewSR,!IO),
        wr(Base+15,(SP0+8) /\ 0xffffffff,!IO),
        sh2_slot(C,!IO),
        wr(Base+22,NewSR /\ 0x3f3,!IO), wr(Base+16,Target,!IO)
    else if K=4;K=5;K=6 then
        S=(if K=4 then 1 else if K=5 then 2 else 4),
        rd(Base+0,R0,!IO), rd(Base+N,RN,!IO), rd(Base+M,RM,!IO),
        sh2_write(C,(R0+RN) /\ 0xffffffff,S,RM,!IO)
    else if K=12;K=13;K=14 then
        S=(if K=12 then 1 else if K=13 then 2 else 4),
        rd(Base+0,R0,!IO), rd(Base+M,RM,!IO),
        sh2_read(C,(R0+RM) /\ 0xffffffff,S,V,!IO),
        wr(Base+N,(if S=4 then V else signed(V,S) /\ 0xffffffff),!IO)
    else if K=7 then
        rd(Base+N,VN,!IO), rd(Base+M,VM,!IO),
        sh2_dmul(C,0,VN,VM,!IO), rd(Base+21,Lo,!IO), wr(Base+21,Lo,!IO)
    else if K=2 then
        (if M=0 then rd(Base+22,V,!IO) else if M=1 then rd(Base+18,V,!IO)
         else if M=2 then rd(Base+19,V,!IO) else V=0), wr(Base+N,V,!IO)
    else if K=10 then
        (if M=0 then rd(Base+20,V,!IO) else if M=1 then rd(Base+21,V,!IO)
         else if M=2 then rd(Base+17,V,!IO) else V=0), wr(Base+N,V,!IO)
    else if (O /\ 0xf0ff)=0x0029 then rd(Base+22,SR,!IO), wr(Base+N,SR /\ 1,!IO)
    else if (O /\ 0xf0ff)=0x0023 then
        rd(Base+N,RN,!IO), Target=(PC0+4+RN) /\ 0xffffffff,
        sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else if (O /\ 0xf0ff)=0x0003 then
        rd(Base+N,RN,!IO), wr(Base+17,(PC0+4) /\ 0xffffffff,!IO),
        Target=(PC0+4+RN) /\ 0xffffffff,
        sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else sh2_fault(C,O,!IO) ).

:- pred sh2_exec_2(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_2(C,O,N,M,K,!IO) :-
    Base=sh(C),
    ( if K<3 then
        S=(if K=0 then 1 else if K=1 then 2 else 4),
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), sh2_write(C,RN,S,RM,!IO)
    else if K>=4,K=<6 then
        S=(if K=4 then 1 else if K=5 then 2 else 4),
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO),
        NewN=(RN-S) /\ 0xffffffff,
        sh2_write(C,NewN,S,RM,!IO),
        (if N\=M then wr(Base+N,NewN,!IO) else if K\=4 then wr(Base+N,NewN,!IO) else true)
    else if K=7 then
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), rd(Base+22,SR,!IO),
        Qn=(if (RN /\ 0x80000000) \= 0 then 1 else 0),
        Mn=(if (RM /\ 0x80000000) \= 0 then 1 else 0),
        T=(if Qn \= Mn then 1 else 0),
        wr(Base+22,(SR /\ (\ 0x301)) \/ (Qn<<8) \/ (Mn<<9) \/ T,!IO)
    else if K=8 then
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), rd(Base+22,SR,!IO),
        T=(if (RN /\ RM)=0 then 1 else 0), wr(Base+22,(SR /\ (\ 1)) \/ T,!IO)
    else if K=9 then rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), wr(Base+N,RN /\ RM,!IO)
    else if K=10 then rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), wr(Base+N,RN `xor` RM,!IO)
    else if K=11 then rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), wr(Base+N,RN \/ RM,!IO)
    else if K=12 then
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), Diff=RN `xor` RM, rd(Base+22,SR,!IO),
        T=(if ((Diff /\ 0xff)=0;((Diff>>8) /\ 0xff)=0;((Diff>>16) /\ 0xff)=0;((Diff>>24) /\ 0xff)=0) then 1 else 0),
        wr(Base+22,(SR /\ (\ 1)) \/ T,!IO)
    else if K=13 then
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO),
        wr(Base+N,(((RM /\ 0xffff)<<16) \/ ((RN>>16) /\ 0xffff)) /\ 0xffffffff,!IO)
    else if K=14 then
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), wr(Base+21,(RN /\ 0xffff)*(RM /\ 0xffff),!IO)
    else if K=15 then
        rd(Base+N,RN,!IO), rd(Base+M,RM,!IO), wr(Base+21,(signed(RN,2)*signed(RM,2)) /\ 0xffffffff,!IO)
    else sh2_fault(C,O,!IO) ).

:- pred sh2_exec_3(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_3(C,O,N,M,K,!IO) :-
    Base=sh(C), rd(Base+N,RN,!IO), rd(Base+M,RM,!IO),
    ( if K=0;K=2;K=3;K=6;K=7 then
        rd(Base+22,SR,!IO),
        ( if K=0 then T=(if RN=RM then 1 else 0)
          else if K=2 then T=(if RN>=RM then 1 else 0)
          else if K=3 then T=(if signed(RN,4)>=signed(RM,4) then 1 else 0)
          else if K=6 then T=(if RN>RM then 1 else 0)
          else T=(if signed(RN,4)>signed(RM,4) then 1 else 0) ),
        wr(Base+22,(SR /\ (\ 1)) \/ T,!IO)
    else if K=4 then sh2_div1(C,N,M,!IO)
    else if K=5 then sh2_dmul(C,0,RM,RN,!IO)
    else if K=13 then sh2_dmul(C,1,RM,RN,!IO)
    else if K=12 then wr(Base+N,(RN+RM) /\ 0xffffffff,!IO)
    else if K=14 then
        rd(Base+22,SR,!IO), Sum=RN+RM+(SR /\ 1),
        wr(Base+N,Sum /\ 0xffffffff,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ (if Sum>0xffffffff then 1 else 0),!IO)
    else if K=15 then
        S1=signed(RN,4), S2=signed(RM,4), Res=S1+S2,
        Ov=(if (Res < -0x80000000 ; Res > 0x7fffffff) then 1 else 0),
        wr(Base+N,Res /\ 0xffffffff,!IO),
        rd(Base+22,SR,!IO), wr(Base+22,(SR /\ (\ 1)) \/ Ov,!IO)
    else if K=8 then wr(Base+N,(RN-RM) /\ 0xffffffff,!IO)
    else if K=10 then
        rd(Base+22,SR,!IO), Cin=SR /\ 1,
        Borrow=(if RN < RM+Cin then 1 else 0),
        wr(Base+N,(RN-RM-Cin) /\ 0xffffffff,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ Borrow,!IO)
    else if K=11 then
        S1=signed(RN,4), S2=signed(RM,4), Res=S1-S2,
        Ov=(if (Res < -0x80000000 ; Res > 0x7fffffff) then 1 else 0),
        wr(Base+N,Res /\ 0xffffffff,!IO),
        rd(Base+22,SR,!IO), wr(Base+22,(SR /\ (\ 1)) \/ Ov,!IO)
    else sh2_fault(C,O,!IO) ).

:- pred sh2_div1(int::in,int::in,int::in,io::di,io::uo) is det.
sh2_div1(C,N,M,!IO) :-
    Base=sh(C), rd(Base+N,RN0,!IO), rd(Base+M,RM,!IO), rd(Base+22,SR,!IO),
    OldQ=(SR>>8) /\ 1, MBit=(SR>>9) /\ 1, T0=SR /\ 1,
    Q0=(RN0>>31) /\ 1,
    RN1=((RN0<<1) \/ T0) /\ 0xffffffff,
    (if OldQ=MBit then
        RN2=(RN1-RM) /\ 0xffffffff,
        Tmp1=(if RN1<RM then 1 else 0),
        Q1=(if MBit=0 then Q0 `xor` Tmp1 else (Q0 `xor` 1) `xor` Tmp1)
     else
        RN2=(RN1+RM) /\ 0xffffffff,
        Tmp1=(if (RN1+RM)>0xffffffff then 1 else 0),
        Q1=(if MBit=0 then (Q0 `xor` 1) `xor` Tmp1 else Q0 `xor` Tmp1)),
    T1=(if Q1=MBit then 1 else 0),
    wr(Base+N,RN2,!IO),
    wr(Base+22,(SR /\ (\ 0x101)) \/ (Q1<<8) \/ T1,!IO).

:- pred sh2_exec_4(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_4(C,O,PC0,N,M,!IO) :-
    Base=sh(C), Lo8=O /\ 0xff,
    ( if Lo8=0x0b then
        rd(Base+N,Target,!IO), wr(Base+17,(PC0+4) /\ 0xffffffff,!IO),
        sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else if Lo8=0x2b then
        rd(Base+N,Target,!IO), sh2_slot(C,!IO), wr(Base+16,Target,!IO)
    else if Lo8=0x10 then
        rd(Base+N,RN,!IO), V=(RN-1) /\ 0xffffffff, wr(Base+N,V,!IO),
        rd(Base+22,SR,!IO), wr(Base+22,(SR /\ (\ 1)) \/ (if V=0 then 1 else 0),!IO)
    else if Lo8=0x11 then
        rd(Base+N,RN,!IO), rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ (if signed(RN,4)>=0 then 1 else 0),!IO)
    else if Lo8=0x15 then
        rd(Base+N,RN,!IO), rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ (if signed(RN,4)>0 then 1 else 0),!IO)
    else if Lo8=0x1b then
        rd(Base+N,Addr,!IO), sh2_read(C,Addr,1,B,!IO),
        rd(Base+22,SR,!IO), wr(Base+22,(SR /\ (\ 1)) \/ (if B=0 then 1 else 0),!IO),
        sh2_write(C,Addr,1,B \/ 0x80,!IO)
    else if Lo8=0x00 ; Lo8=0x20 then
        rd(Base+N,RN,!IO), rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ ((RN>>31) /\ 1),!IO),
        wr(Base+N,(RN<<1) /\ 0xffffffff,!IO)
    else if Lo8=0x01 then
        rd(Base+N,RN,!IO), rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ (RN /\ 1),!IO),
        wr(Base+N,(RN>>1) /\ 0x7fffffff,!IO)
    else if Lo8=0x21 then
        rd(Base+N,RN,!IO), rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ (RN /\ 1),!IO),
        wr(Base+N,(signed(RN,4)>>1) /\ 0xffffffff,!IO)
    else if Lo8=0x04 then
        rd(Base+N,RN,!IO), Bit=(RN>>31) /\ 1, rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ Bit,!IO),
        wr(Base+N,((RN<<1) \/ Bit) /\ 0xffffffff,!IO)
    else if Lo8=0x05 then
        rd(Base+N,RN,!IO), Bit=RN /\ 1, rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ Bit,!IO),
        wr(Base+N,((RN>>1) \/ (Bit<<31)) /\ 0xffffffff,!IO)
    else if Lo8=0x24 then
        rd(Base+N,RN,!IO), Bit=(RN>>31) /\ 1, rd(Base+22,SR,!IO),
        wr(Base+N,((RN<<1) \/ (SR /\ 1)) /\ 0xffffffff,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ Bit,!IO)
    else if Lo8=0x25 then
        rd(Base+N,RN,!IO), Bit=RN /\ 1, rd(Base+22,SR,!IO),
        wr(Base+N,((RN>>1) \/ ((SR /\ 1)<<31)) /\ 0xffffffff,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ Bit,!IO)
    else if Lo8=0x08 then rd(Base+N,RN,!IO), wr(Base+N,(RN<<2) /\ 0xffffffff,!IO)
    else if Lo8=0x09 then rd(Base+N,RN,!IO), wr(Base+N,(RN>>2) /\ 0x3fffffff,!IO)
    else if Lo8=0x18 then rd(Base+N,RN,!IO), wr(Base+N,(RN<<8) /\ 0xffffffff,!IO)
    else if Lo8=0x19 then rd(Base+N,RN,!IO), wr(Base+N,(RN>>8) /\ 0xffffff,!IO)
    else if Lo8=0x28 then rd(Base+N,RN,!IO), wr(Base+N,(RN<<16) /\ 0xffffffff,!IO)
    else if Lo8=0x29 then rd(Base+N,RN,!IO), wr(Base+N,(RN>>16) /\ 0xffff,!IO)
    else if Lo8=0x0a ; Lo8=0x1a ; Lo8=0x2a then
        rd(Base+N,V,!IO),
        Reg=(if Lo8=0x0a then 20 else if Lo8=0x1a then 21 else 17),
        wr(Base+Reg,V,!IO)
    else if Lo8=0x06 ; Lo8=0x16 ; Lo8=0x26 then
        rd(Base+N,Addr,!IO), sh2_read(C,Addr,4,V,!IO), wr(Base+N,(Addr+4) /\ 0xffffffff,!IO),
        Reg=(if Lo8=0x06 then 20 else if Lo8=0x16 then 21 else 17),
        wr(Base+Reg,V,!IO)
    else if Lo8=0x02 ; Lo8=0x12 ; Lo8=0x22 then
        Reg=(if Lo8=0x02 then 20 else if Lo8=0x12 then 21 else 17),
        rd(Base+Reg,V,!IO), rd(Base+N,Addr0,!IO), Addr=(Addr0-4) /\ 0xffffffff,
        wr(Base+N,Addr,!IO), sh2_write(C,Addr,4,V,!IO)
    else if Lo8=0x0e ; Lo8=0x1e ; Lo8=0x2e then
        rd(Base+N,V,!IO),
        (if Lo8=0x0e then wr(Base+22,V /\ 0x3f3,!IO)
         else if Lo8=0x1e then wr(Base+18,V,!IO)
         else wr(Base+19,V,!IO))
    else if Lo8=0x07 ; Lo8=0x17 ; Lo8=0x27 then
        rd(Base+N,Addr,!IO), sh2_read(C,Addr,4,V,!IO), wr(Base+N,(Addr+4) /\ 0xffffffff,!IO),
        (if Lo8=0x07 then wr(Base+22,V /\ 0x3f3,!IO)
         else if Lo8=0x17 then wr(Base+18,V,!IO)
         else wr(Base+19,V,!IO))
    else if Lo8=0x03 ; Lo8=0x13 ; Lo8=0x23 then
        (if Lo8=0x03 then rd(Base+22,V,!IO) else if Lo8=0x13 then rd(Base+18,V,!IO) else rd(Base+19,V,!IO)),
        rd(Base+N,Addr0,!IO), Addr=(Addr0-4) /\ 0xffffffff,
        wr(Base+N,Addr,!IO), sh2_write(C,Addr,4,V,!IO)
    else if (O /\ 0x0f)=0x0f then
        rd(Base+N,AN,!IO), rd(Base+M,AM,!IO),
        sh2_read(C,AN,2,W1,!IO), sh2_read(C,AM,2,W2,!IO),
        wr(Base+N,(AN+2) /\ 0xffffffff,!IO), wr(Base+M,(AM+2) /\ 0xffffffff,!IO),
        rd(Base+21,ML0,!IO), wr(Base+21,(ML0+signed(W1,2)*signed(W2,2)) /\ 0xffffffff,!IO)
    else sh2_fault(C,O,!IO) ).

:- pred sh2_exec_6(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_6(C,N,M,K,!IO) :-
    Base=sh(C),
    ( if K<3 then
        S=(if K=0 then 1 else if K=1 then 2 else 4),
        rd(Base+M,RM,!IO), sh2_read(C,RM,S,V,!IO),
        wr(Base+N,(if S=4 then V else signed(V,S) /\ 0xffffffff),!IO)
    else if K>=4,K=<6 then
        S=(if K=4 then 1 else if K=5 then 2 else 4),
        rd(Base+M,RM,!IO), sh2_read(C,RM,S,V,!IO),
        (if N\=M then wr(Base+M,(RM+S) /\ 0xffffffff,!IO) else true),
        wr(Base+N,(if S=4 then V else signed(V,S) /\ 0xffffffff),!IO)
    else if K=3 then rd(Base+M,RM,!IO), wr(Base+N,RM,!IO)
    else if K=7 then rd(Base+M,RM,!IO), wr(Base+N,(\ RM) /\ 0xffffffff,!IO)
    else if K=8 then rd(Base+M,RM,!IO), wr(Base+N,(RM /\ 0xffff0000) \/ ((RM /\ 255)<<8) \/ ((RM>>8) /\ 255),!IO)
    else if K=9 then rd(Base+M,RM,!IO), wr(Base+N,(((RM /\ 0xffff)<<16) \/ ((RM>>16) /\ 0xffff)) /\ 0xffffffff,!IO)
    else if K=10 then
        rd(Base+M,RM,!IO), rd(Base+22,SR,!IO), Cin=SR /\ 1,
        B=(if (RM \/ Cin) \= 0 then 1 else 0),
        wr(Base+N,(0-RM-Cin) /\ 0xffffffff,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ B,!IO)
    else if K=11 then rd(Base+M,RM,!IO), wr(Base+N,(0-RM) /\ 0xffffffff,!IO)
    else if K=12 then rd(Base+M,RM,!IO), wr(Base+N,RM /\ 255,!IO)
    else if K=13 then rd(Base+M,RM,!IO), wr(Base+N,RM /\ 65535,!IO)
    else if K=14 then rd(Base+M,RM,!IO), wr(Base+N,signed(RM,1) /\ 0xffffffff,!IO)
    else rd(Base+M,RM,!IO), wr(Base+N,signed(RM,2) /\ 0xffffffff,!IO) ).

:- pred sh2_exec_8(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_8(C,O,PC0,N,!IO) :-
    Base=sh(C),
    ( if N=0;N=1 then
        S=(if N=0 then 1 else 2), Rm=(O>>4) /\ 15, D=(O /\ 15)*S,
        rd(Base+Rm,RM,!IO), rd(Base+0,R0,!IO), sh2_write(C,(RM+D) /\ 0xffffffff,S,R0,!IO)
    else if N=4;N=5 then
        S=(if N=4 then 1 else 2), Rm=(O>>4) /\ 15, D=(O /\ 15)*S,
        rd(Base+Rm,RM,!IO), sh2_read(C,(RM+D) /\ 0xffffffff,S,V,!IO),
        wr(Base+0,signed(V,S) /\ 0xffffffff,!IO)
    else if N=8 then
        rd(Base+0,R0,!IO), rd(Base+22,SR,!IO),
        T=(if signed(R0,4)=signed(O,1) then 1 else 0),
        wr(Base+22,(SR /\ (\ 1)) \/ T,!IO)
    else if N=9;N=11 then
        rd(Base+22,SR,!IO), Want=(if N=9 then 1 else 0),
        (if (SR /\ 1)=Want then wr(Base+16,(PC0+4+(signed(O,1)<<1)) /\ 0xffffffff,!IO) else true)
    else if N=13;N=15 then
        rd(Base+22,SR,!IO), Want=(if N=13 then 1 else 0),
        (if (SR /\ 1)=Want then
            Target=(PC0+4+(signed(O,1)<<1)) /\ 0xffffffff,
            sh2_slot(C,!IO), wr(Base+16,Target,!IO)
         else true)
    else sh2_fault(C,O,!IO) ).

:- pred sh2_exec_c(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_c(C,O,PC0,N,!IO) :-
    Base=sh(C), Imm=O /\ 255,
    ( if N<3 then
        S=(if N=0 then 1 else if N=1 then 2 else 4),
        rd(Base+18,GBR,!IO), rd(Base+0,R0,!IO), sh2_write(C,(GBR+Imm*S) /\ 0xffffffff,S,R0,!IO)
    else if N>=4,N=<6 then
        S=(if N=4 then 1 else if N=5 then 2 else 4),
        rd(Base+18,GBR,!IO), sh2_read(C,(GBR+Imm*S) /\ 0xffffffff,S,V,!IO),
        wr(Base+0,(if S=4 then V else signed(V,S) /\ 0xffffffff),!IO)
    else if N=7 then
        wr(Base+0,((PC0 /\ 0xfffffffc)+4+(Imm<<2)) /\ 0xffffffff,!IO)
    else if N=8 then
        rd(Base+0,R0,!IO), rd(Base+22,SR,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ (if (R0 /\ Imm)=0 then 1 else 0),!IO)
    else if N=9 then rd(Base+0,R0,!IO), wr(Base+0,R0 /\ Imm,!IO)
    else if N=10 then rd(Base+0,R0,!IO), wr(Base+0,R0 `xor` Imm,!IO)
    else if N=11 then rd(Base+0,R0,!IO), wr(Base+0,R0 \/ Imm,!IO)
    else if N>=12 then
        rd(Base+18,GBR,!IO), rd(Base+0,R0,!IO), Addr=(GBR+R0) /\ 0xffffffff,
        sh2_read(C,Addr,1,B,!IO),
        ( if N=12 then rd(Base+22,SR,!IO), wr(Base+22,(SR /\ (\ 1)) \/ (if (B /\ Imm)=0 then 1 else 0),!IO)
          else if N=13 then sh2_write(C,Addr,1,B /\ Imm,!IO)
          else if N=14 then sh2_write(C,Addr,1,B `xor` Imm,!IO)
          else sh2_write(C,Addr,1,B \/ Imm,!IO) )
    else if N=3 then
        rd(Base+15,SP0,!IO), rd(Base+16,PC,!IO), rd(Base+22,SR,!IO), rd(Base+19,VBR,!IO),
        SP1=(SP0-4) /\ 0xffffffff, sh2_write(C,SP1,4,SR,!IO),
        SP2=(SP1-4) /\ 0xffffffff, sh2_write(C,SP2,4,PC,!IO),
        wr(Base+15,SP2,!IO),
        sh2_read(C,(VBR+Imm*4) /\ 0xffffffff,4,Handler,!IO),
        wr(Base+16,Handler,!IO)
    else sh2_fault(C,O,!IO) ).


% ============================================================================
% SEGA SATURN: Dual SH-2, Sound 68EC000, SMPC, SCU, VDP1 Quads, VDP2 RBG0, SCSP
% ============================================================================

:- pred sat_reset(io::di,io::uo) is det.
sat_reset(!IO) :-
    clear(sat_cram,sat_wram_h,!IO),
    copy_cart_to_cells(0,sat_wram_h+0x2000,0x1000,!IO),
    (if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30,cart(0x8004)=0x30,cart(0x8005)=0x31 then
        RL0=cart32(0x8000+156+6), RootLBA=(if RL0=0 then 18 else RL0)
     else RootLBA=18),
    sat_iso_file(RootLBA*2048,0,BootLBA,BootSize,!IO),
    FA0=cart32(0xf0),
    FirstAddr=(if FA0>=0x06000000,FA0<0x06080000 then FA0 else 0x06004000),
    DstOff=FirstAddr /\ 0x7ffff,
    (if BootSize>0 then copy_cart_to_cells(BootLBA*2048,sat_wram_h+DstOff,int.min(BootSize,0x80000-DstOff),!IO) else true),
    wr(sh(0)+15,0x0607ff00,!IO), wr(sh(0)+16,FirstAddr,!IO), wr(sh(0)+19,0x06000000,!IO), wr(sh(0)+22,0xf0,!IO),
    wr(sh(1)+15,0x0607df00,!IO), wr(sh(1)+16,FirstAddr,!IO), wr(sh(1)+19,0x06000000,!IO), wr(sh(1)+22,0xf0,!IO),
    wr(sh(1)+23,1,!IO),
    wr(cd+18,1,!IO),
    wr(vdp1_reg+19,319,!IO), wr(vdp1_reg+20,223,!IO),
    wr(vdp1_reg+21,0,!IO), wr(vdp1_reg+22,0,!IO), wr(vdp1_reg+23,319,!IO), wr(vdp1_reg+24,223,!IO),
    wr(sat+30,0xffffffff,!IO),
    sat_vdp1_erase(0,0,!IO),
    sat_vdp1_erase(1,0,!IO).

:- pred sat_iso_file(int::in,int::in,int::out,int::out,io::di,io::uo) is det.
sat_iso_file(Rec,Want,LBA,Size,!IO) :-
    RLen=cart(Rec),
    ( if RLen=0 then LBA=20, Size=0
      else Flags=cart(Rec+25),
        ( if (Flags /\ 2) \= 0 then sat_iso_file(Rec+RLen,Want,LBA,Size,!IO)
          else if Want=0 then LBA=cart32(Rec+6), Size=cart32(Rec+14)
          else sat_iso_file(Rec+RLen,Want-1,LBA,Size,!IO) ) ).

:- pred sat_wr_word_be(int::in,int::in,int::out,io::di,io::uo) is det.
sat_wr_word_be(CellBase,A,V,!IO) :-
    rd(CellBase+A,B0,!IO), rd(CellBase+A+1,B1,!IO), V=(B0<<8) \/ B1.

:- pred sat_wr_long_be(int::in,int::in,int::out,io::di,io::uo) is det.
sat_wr_long_be(CellBase,A,V,!IO) :-
    rd(CellBase+A,B0,!IO), rd(CellBase+A+1,B1,!IO),
    rd(CellBase+A+2,B2,!IO), rd(CellBase+A+3,B3,!IO),
    V=(B0<<24) \/ (B1<<16) \/ (B2<<8) \/ B3.

:- pred sat_write_bytes_4(int::in,int::in,int::in,io::di,io::uo) is det.
sat_write_bytes_4(Base,A,V,!IO) :-
    wr(Base+A,(V>>24) /\ 255,!IO), wr(Base+A+1,(V>>16) /\ 255,!IO),
    wr(Base+A+2,(V>>8) /\ 255,!IO), wr(Base+A+3,V /\ 255,!IO).

:- pred sat_wordram_r16(int::in,int::in,int::out,io::di,io::uo) is det.
sat_wordram_r16(Base,WIdx,V,!IO) :- rd(Base+WIdx,V,!IO).

:- pred sat_wordram_w8(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_wordram_w8(Base,ByteOff,S,V,!IO) :-
    WIdx=ByteOff>>1,
    (if S=2 then wr(Base+WIdx,V /\ 65535,!IO)
     else rd(Base+WIdx,Old,!IO),
        (if (ByteOff /\ 1)=0 then wr(Base+WIdx,(Old /\ 255) \/ ((V /\ 255)<<8),!IO)
         else wr(Base+WIdx,(Old /\ 0xff00) \/ (V /\ 255),!IO))).

:- pred sat_sh2_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_sh2_read(C,P,S,V,!IO) :-
    ( if S=4 then sat_sh2_read(C,P,2,H,!IO), sat_sh2_read(C,(P+2) /\ 0x07ffffff,2,L,!IO), V=(H<<16) \/ L
      else if P>=0x06000000,P<0x06100000 then
        Off=P /\ 0x7ffff,
        (if S=1 then rd(sat_wram_h+Off,V,!IO)
         else rd(sat_wram_h+Off,B0,!IO), rd(sat_wram_h+((Off+1) /\ 0x7ffff),B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x00200000,P<0x00300000 then
        Off=P /\ 0x1ffff,
        (if S=1 then rd(sat_wram_l+Off,V,!IO)
         else rd(sat_wram_l+Off,B0,!IO), rd(sat_wram_l+((Off+1) /\ 0x1ffff),B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x00180000,P<0x00190000 then
        Off=P /\ 0xffff,
        (if S=1 then rd(ram+Off,V,!IO)
         else rd(ram+Off,B0,!IO), rd(ram+((Off+1) /\ 0xffff),B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x00100000,P<0x00100080 then sat_smpc_read(P /\ 0x7f,S,V,!IO)
      else if P>=0x05890000,P<0x05890040 then sat_cdblock_read(P /\ 0x3f,S,V,!IO)
      else if P>=0x05a00000,P<0x05a80000 then
        Off=P /\ 0x7ffff,
        (if S=1 then rd(sat_snd_ram+Off,V,!IO)
         else rd(sat_snd_ram+Off,B0,!IO), rd(sat_snd_ram+((Off+1) /\ 0x7ffff),B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x05b00000,P<0x05b01000 then sat_scsp_read(P /\ 0xfff,S,V,!IO)
      else if P>=0x05c00000,P<0x05c80000 then
        rd(sat_vdp1_vram+((P /\ 0x7ffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05c80000,P<0x05cc0000 then
        rd(vdp1_reg+16,DFB,!IO),
        rd(sat_vdp1_fb(1-DFB)+((P /\ 0x3ffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05d00000,P<0x05d00020 then sat_vdp1_reg_read(P /\ 0x1e,V,!IO)
      else if P>=0x05e00000,P<0x05e80000 then
        rd(sat_vdp2_vram+((P /\ 0x7ffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05f00000,P<0x05f01000 then
        rd(sat_cram+((P /\ 0xffe)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05f80000,P<0x05f80140 then
        rd(vdp2_reg+((P /\ 0x1fe)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05fe0000,P<0x05fe00d0 then sat_scu_read(P /\ 0xff,S,V,!IO)
      else V=0 ).

:- pred sat_sh2_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_sh2_write(C,P,S,V,!IO) :-
    ( if S=4 then
        ( if P>=0x06000000,P<0x06100000 then sat_write_bytes_4(sat_wram_h,P /\ 0x7ffff,V,!IO)
          else if P>=0x05fe0000,P<0x05fe00d0 then sat_scu_write32(P /\ 0xfc,V,!IO)
          else if P>=0x05890000,P<0x05890040 then sat_cdblock_write32(P /\ 0x3c,V,!IO)
          else sat_sh2_write(C,P,2,(V>>16) /\ 65535,!IO),
               sat_sh2_write(C,(P+2) /\ 0x07ffffff,2,V /\ 65535,!IO) )
      else if P>=0x06000000,P<0x06100000 then
        Off=P /\ 0x7ffff,
        (if S=1 then wr(sat_wram_h+Off,V /\ 255,!IO)
         else wr(sat_wram_h+Off,(V>>8) /\ 255,!IO), wr(sat_wram_h+((Off+1) /\ 0x7ffff),V /\ 255,!IO))
      else if P>=0x00200000,P<0x00300000 then
        Off=P /\ 0x1ffff,
        (if S=1 then wr(sat_wram_l+Off,V /\ 255,!IO)
         else wr(sat_wram_l+Off,(V>>8) /\ 255,!IO), wr(sat_wram_l+((Off+1) /\ 0x1ffff),V /\ 255,!IO))
      else if P>=0x00180000,P<0x00190000 then
        Off=P /\ 0xffff,
        (if S=1 then wr(ram+Off,V /\ 255,!IO)
         else wr(ram+Off,(V>>8) /\ 255,!IO), wr(ram+((Off+1) /\ 0xffff),V /\ 255,!IO))
      else if P>=0x00100000,P<0x00100080 then sat_smpc_write(P /\ 0x7f,V,!IO)
      else if P=0x01000000 then rd(sh(1)+23,_,!IO), wr(sh(1)+23,0,!IO)
      else if P=0x01800000 then wr(sh(0)+23,0,!IO)
      else if P>=0x05890000,P<0x05890040 then sat_cdblock_write32(P /\ 0x3c,V,!IO)
      else if P>=0x05a00000,P<0x05a80000 then
        Off=P /\ 0x7ffff,
        (if S=1 then wr(sat_snd_ram+Off,V /\ 255,!IO)
         else wr(sat_snd_ram+Off,(V>>8) /\ 255,!IO), wr(sat_snd_ram+((Off+1) /\ 0x7ffff),V /\ 255,!IO))
      else if P>=0x05b00000,P<0x05b01000 then sat_scsp_write(P /\ 0xfff,S,V,!IO)
      else if P>=0x05c00000,P<0x05c80000 then sat_wordram_w8(sat_vdp1_vram,P /\ 0x7ffff,S,V,!IO)
      else if P>=0x05c80000,P<0x05cc0000 then
        rd(vdp1_reg+16,DFB,!IO), sat_wordram_w8(sat_vdp1_fb(1-DFB),P /\ 0x3ffff,S,V,!IO)
      else if P>=0x05d00000,P<0x05d00020 then sat_vdp1_reg_write(P /\ 0x1e,V,!IO)
      else if P>=0x05e00000,P<0x05e80000 then sat_wordram_w8(sat_vdp2_vram,P /\ 0x7ffff,S,V,!IO)
      else if P>=0x05f00000,P<0x05f01000 then
        Idx=(P /\ 0xffe)>>1, W=V /\ 0xffff,
        (if S=2 then wr(sat_cram+Idx,W,!IO), wr(sat_pal+Idx,bgr555_rgba(W) \/ 0xff000000,!IO) else true)
      else if P>=0x05f80000,P<0x05f80140 then wr(vdp2_reg+((P /\ 0x1fe)>>1),V /\ 0xffff,!IO)
      else if P>=0x05fe0000,P<0x05fe00d0 then sat_scu_write32(P /\ 0xfc,V,!IO)
      else true ).

:- pred sat_sh_onchip_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_sh_onchip_read(C,A,S,V,!IO) :-
    R=A /\ 0x1ff,
    ( if R=0x12 ; R=0x13 then rd(sat+27,FRC,!IO),
        (if S=2 then V=FRC /\ 0xffff else V=(if R=0x12 then (FRC>>8)/\255 else FRC/\255))
      else if R>=0x180,R<0x1b4 then rd(sh(C)+32+((R-0x180)>>2),V,!IO)
      else V=0 ).

:- pred sat_sh_onchip_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_sh_onchip_write(C,A,_,V,!IO) :-
    R=A /\ 0x1ff,
    ( if R=0x12 then wr(sat+27,(V /\ 255)<<8,!IO)
      else if R=0x13 then rd(sat+27,F,!IO), wr(sat+27,(F /\ 0xff00) \/ (V /\ 255),!IO)
      else if R>=0x180,R<0x1c0 then
        Idx=(R-0x180)>>2, wr(sh(C)+32+Idx,V,!IO),
        ( if Idx=3, (V /\ 1) \= 0 then sat_sh_dma(C,0,!IO)
          else if Idx=7, (V /\ 1) \= 0 then sat_sh_dma(C,1,!IO)
          else true )
      else true ).

:- pred sat_sh_dma(int::in,int::in,io::di,io::uo) is det.
sat_sh_dma(C,Ch,!IO) :-
    Base=sh(C)+32+Ch*4,
    rd(Base+0,Src,!IO), rd(Base+1,Dst,!IO), rd(Base+2,Cnt,!IO), rd(Base+3,Ctl,!IO),
    TS=(Ctl>>10) /\ 3, Unit=(if TS=0 then 1 else if TS=1 then 2 else 4),
    Bytes=(if Cnt=0 then 0 else Cnt*Unit),
    sat_dma_copy(Src,Dst,Bytes,!IO),
    wr(Base+3,Ctl \/ 2,!IO).

% SMPC: Dual SH-2 / Sound 68EC000 Reset & Standard Digital Controller INTBACK.
:- pred sat_smpc_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_smpc_read(Off,S,V,!IO) :-
    ( if Off>=0x20,Off<0x40 then rd(sat+8+((Off-0x20)>>1),B,!IO)
      else if Off>=0x00,Off<0x0e then rd(sat+(Off>>1),B,!IO)
      else if Off=0x62 ; Off=0x63 then B=0
      else B=0 ),
    V=(if S=2 then (if (Off /\ 1)=0 then B else B) else B /\ 255).

:- pred sat_smpc_write(int::in,int::in,io::di,io::uo) is det.
sat_smpc_write(Off,V,!IO) :-
    B=V /\ 255,
    ( if Off=0x01;Off=0x03;Off=0x05;Off=0x07;Off=0x09;Off=0x0b;Off=0x0d then wr(sat+(Off>>1),B,!IO)
      else if Off=0x1f then sat_smpc_cmd(B,!IO)
      else true ).

:- pred sat_smpc_cmd(int::in,io::di,io::uo) is det.
sat_smpc_cmd(Cmd,!IO) :-
    ( if Cmd=0x00 then wr(sh(0)+23,0,!IO)
      else if Cmd=0x02 then
        sat_wr_long_be(sat_wram_h,0x0250,PC0,!IO),
        PC=(if PC0>=0x06000000,PC0<0x06080000 then PC0 else 0x06004040),
        wr(sh(1)+15,0x0607df00,!IO), wr(sh(1)+16,PC,!IO),
        wr(sh(1)+19,0x06000000,!IO), wr(sh(1)+22,0xf0,!IO),
        wr(sh(1)+23,0,!IO), wr(sat+25,1,!IO)
      else if Cmd=0x03 then wr(sh(1)+23,1,!IO), wr(sat+25,0,!IO)
      else if Cmd=0x06 then
        clear(cd,cd+21,!IO),
        sat_wr_long_be(sat_snd_ram,0,SSP,!IO),
        sat_wr_long_be(sat_snd_ram,4,PC68,!IO),
        wr(cd+15,SSP,!IO), wr(cd+16,PC68,!IO), wr(cd+17,0x2700,!IO), wr(cd+18,0,!IO),
        wr(sat+26,1,!IO)
      else if Cmd=0x07 then wr(cd+18,1,!IO), wr(sat+26,0,!IO)
      else if Cmd=0x10 then
        rd(30,Pad,!IO),
        P7=(if Pad /\ 8 \= 0 then 128 else 0),  P6=(if Pad /\ 4 \= 0 then 64 else 0),
        P5=(if Pad /\ 2 \= 0 then 32 else 0),   P4=(if Pad /\ 1 \= 0 then 16 else 0),
        P3=(if Pad /\ 128 \= 0 then 8 else 0),  P2=(if Pad /\ 64 \= 0 then 4 else 0),
        P1=(if Pad /\ 32 \= 0 then 2 else 0),   P0=(if Pad /\ 16 \= 0 then 1 else 0),
        B2 = 255 `xor` (P7 \/ P6 \/ P5 \/ P4 \/ P3 \/ P2 \/ P1 \/ P0),
        wr(sat+8,0xf1,!IO), wr(sat+9,0x02,!IO), wr(sat+10,B2,!IO), wr(sat+11,0xff,!IO)
      else true ).

% CD-Block ISO9660 Root Directory Lookup & Sector DMA ($05890000).
:- pred sat_cdblock_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_cdblock_read(Off,_,V,!IO) :-
    R=(Off /\ 0x3c)>>2,
    ( if R=0 then V=1
      else if R>=1,R=<4 then rd(sat+40+R,V,!IO)
      else V=0 ).

:- pred sat_cdblock_write32(int::in,int::in,io::di,io::uo) is det.
sat_cdblock_write32(Off,V,!IO) :-
    R=(Off /\ 0x3c)>>2,
    ( if R=1 then
        (if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30 then
            RL0=cart32(0x8000+156+6), RootLBA=(if RL0=0 then 18 else RL0)
         else RootLBA=18),
        sat_iso_file(RootLBA*2048,V,LBA,Size,!IO),
        wr(sat+41,LBA,!IO), wr(sat+42,Size,!IO)
      else if R=2 ; R=3 ; R=4 then wr(sat+40+R,V,!IO)
      else if R=5 then
        rd(sat+41,LBA,!IO), rd(sat+42,Len,!IO), rd(sat+44,Dst,!IO),
        sat_dma_disc(LBA*2048,Dst,Len,!IO)
      else true ).

:- pred sat_dma_disc(int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_disc(SrcOff,Dst,N,!IO) :-
    sat_dma_disc_loop(0,N,SrcOff,Dst,!IO).

:- pred sat_dma_disc_loop(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_disc_loop(I,N,SrcOff,Dst,!IO) :-
    (if I<N then
        sat_sh2_write(0,(Dst+I) /\ 0x07ffffff,1,cart(SrcOff+I),!IO),
        sat_dma_disc_loop(I+1,N,SrcOff,Dst,!IO)
     else true).

% SCU DMA (Channels 0..2) & Interrupt Controller ($05FE0000).
:- pred sat_scu_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_scu_read(Off,S,V,!IO) :-
    ( if Off>=0xa0,Off<0xa4 then rd(sat+30,V,!IO)
      else if Off>=0xa4,Off<0xa8 then rd(sat+31,V,!IO)
      else V=0 ),
    _ = S.

:- pred sat_scu_write32(int::in,int::in,io::di,io::uo) is det.
sat_scu_write32(Off,V,!IO) :-
    ( if Off<0x60 then
        Ch=Off>>5, Reg=(Off /\ 0x1c)>>2, Base=sat+32+Ch*4,
        ( if Reg=0 then wr(Base+0,V,!IO)
          else if Reg=1 then wr(Base+1,V,!IO)
          else if Reg=2 then wr(Base+2,V /\ 0xfffff,!IO)
          else if Reg=4, (V /\ 1) \= 0 then
            rd(Base+0,Src,!IO), rd(Base+1,Dst,!IO), rd(Base+2,Cnt,!IO),
            sat_dma_copy(Src,Dst,Cnt,!IO)
          else true )
      else if Off=0xa0 then wr(sat+30,V,!IO)
      else if Off=0xa4 then rd(sat+31,IST,!IO), wr(sat+31,IST /\ V,!IO)
      else true ).

:- pred sat_dma_copy(int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_copy(Src,Dst,Cnt,!IO) :-
    (if Cnt>0 then
        ( if Cnt>=4, (Src /\ 3)=0, (Dst /\ 3)=0 then
            sat_sh2_read(0,Src /\ 0x07ffffff,4,W,!IO),
            sat_sh2_write(0,Dst /\ 0x07ffffff,4,W,!IO),
            sat_dma_copy(Src+4,Dst+4,Cnt-4,!IO)
          else if Cnt>=2, (Src /\ 1)=0, (Dst /\ 1)=0 then
            sat_sh2_read(0,Src /\ 0x07ffffff,2,W,!IO),
            sat_sh2_write(0,Dst /\ 0x07ffffff,2,W,!IO),
            sat_dma_copy(Src+2,Dst+2,Cnt-2,!IO)
          else
            sat_sh2_read(0,Src /\ 0x07ffffff,1,B,!IO),
            sat_sh2_write(0,Dst /\ 0x07ffffff,1,B,!IO),
            sat_dma_copy(Src+1,Dst+1,Cnt-1,!IO) )
     else true).

% Sega Saturn Scanline Execution, SCU Interrupts & VDP1/VDP2 Coordination.
:- pred sat_scanline(int::in,int::in,io::di,io::uo) is det.
sat_scanline(_,Y,!IO) :-
    ( if Y<224 then sat_vdp2_line(Y,!IO) else true ),
    ( if Y=224 then
        rd(vdp1_reg+2,PTMR,!IO), rd(vdp1_reg+9,Drawn,!IO), rd(vdp1_reg+16,DFB,!IO),
        ( if PTMR=2 then
            NewDFB=1-DFB, wr(vdp1_reg+16,NewDFB,!IO),
            rd(vdp1_reg+3,EWDR,!IO), sat_vdp1_erase(1-NewDFB,EWDR,!IO),
            sat_vdp1_render(1-NewDFB,!IO)
          else if Drawn=1 then
            NewDFB=1-DFB, wr(vdp1_reg+16,NewDFB,!IO), wr(vdp1_reg+9,0,!IO),
            rd(vdp1_reg+3,EWDR,!IO), sat_vdp1_erase(1-NewDFB,EWDR,!IO)
          else true ),
        rd(sat+31,IST,!IO), wr(sat+31,IST \/ 1,!IO),
        sat_fire_scu_irq(0,0x40,15,!IO)
      else if Y=0 then
        rd(sat+31,IST,!IO), wr(sat+31,IST \/ 2,!IO),
        sat_fire_scu_irq(1,0x41,14,!IO)
      else true ),
    rd(sat+27,FRC,!IO), wr(sat+27,(FRC+32) /\ 0xffff,!IO),
    sh2_budget(0,180,!IO),
    rd(sat+25,SSH,!IO), (if SSH=1 then sh2_budget(1,180,!IO) else true),
    rd(sat+26,SND,!IO), (if SND=1 then cpu_budget(1,45,!IO) else true).

:- pred sat_fire_scu_irq(int::in,int::in,int::in,io::di,io::uo) is det.
sat_fire_scu_irq(Bit,Vec,IRL,!IO) :-
    rd(sat+30,IMS,!IO),
    (if (IMS /\ (1<<Bit))=0 then
        Base=sh(0), rd(Base+22,SR,!IO),
        (if ((SR>>4) /\ 15)<IRL then
            wr(Base+23,0,!IO),
            rd(Base+15,SP0,!IO), rd(Base+16,PC,!IO), rd(Base+19,VBR,!IO),
            SP1=(SP0-4) /\ 0xffffffff, sh2_write(0,SP1,4,SR,!IO),
            SP2=(SP1-4) /\ 0xffffffff, sh2_write(0,SP2,4,PC,!IO),
            wr(Base+15,SP2,!IO),
            wr(Base+22,(SR /\ 0xffffff0f) \/ (IRL<<4),!IO),
            sh2_read(0,(VBR+Vec*4) /\ 0xffffffff,4,Handler,!IO),
            wr(Base+16,Handler,!IO)
         else true)
     else true).

% VDP1 Hardware Rasterizer (Quads, Distorted Sprites, Polygons, Gouraud, Mesh, Blending).
:- pred sat_vdp1_reg_read(int::in,int::out,io::di,io::uo) is det.
sat_vdp1_reg_read(Off,V,!IO) :-
    ( if Off=0x10 then rd(vdp1_reg+8,V,!IO)
      else rd(vdp1_reg+(Off>>1),V,!IO) ).

:- pred sat_vdp1_reg_write(int::in,int::in,io::di,io::uo) is det.
sat_vdp1_reg_write(Off,V0,!IO) :-
    V=V0 /\ 0xffff,
    wr(vdp1_reg+(Off>>1),V,!IO),
    (if Off=0x04,(V /\ 3)=1 then
        rd(vdp1_reg+16,DFB,!IO),
        sat_vdp1_render(1-DFB,!IO),
        wr(vdp1_reg+9,1,!IO),
        wr(vdp1_reg+8,2,!IO)
     else true).

:- pred sat_vdp1_erase(int::in,int::in,io::di,io::uo) is det.
sat_vdp1_erase(FB,Color,!IO) :- sat_vdp1_erase_row(0,FB,Color,!IO).

:- pred sat_vdp1_erase_row(int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_erase_row(Y,FB,Color,!IO) :-
    (if Y<224 then sat_vdp1_erase_col(0,sat_vdp1_fb(FB)+(Y<<9),Color,!IO),
        sat_vdp1_erase_row(Y+1,FB,Color,!IO)
     else true).

:- pred sat_vdp1_erase_col(int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_erase_col(X,Row,Color,!IO) :-
    (if X<320 then wr(Row+X,Color,!IO), sat_vdp1_erase_col(X+1,Row,Color,!IO) else true).

:- pred sat_vdp1_render(int::in,io::di,io::uo) is det.
sat_vdp1_render(FB,!IO) :-
    wr(vdp1_reg+17,0,!IO), wr(vdp1_reg+18,0,!IO),
    sat_vdp1_walk(0,0,512,-1,FB,!IO),
    wr(vdp1_reg+8,2,!IO).

:- pred sat_vdp1_walk(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_walk(Idx,Steps,Limit,RetIdx,FB,!IO) :-
    (if Steps<Limit,Idx>=0,Idx<16384 then
        B=sat_vdp1_vram+Idx*16,
        rd(B+0,Ctrl,!IO),
        (if (Ctrl /\ 0x8000) \= 0 then true else
            JP=(Ctrl>>12) /\ 7,
            (if (JP /\ 4)=0 then sat_vdp1_exec(B,Ctrl,FB,!IO) else true),
            JM=JP /\ 3,
            ( if JM=0 then Next=Idx+1, NRet=RetIdx
              else if JM=1 then rd(B+1,Lnk,!IO), Next=Lnk>>2, NRet=RetIdx
              else if JM=2 then rd(B+1,Lnk,!IO), Next=Lnk>>2, NRet=Idx+1
              else Next=RetIdx, NRet= -1 ),
            (if Next>=0 then sat_vdp1_walk(Next,Steps+1,Limit,NRet,FB,!IO) else true))
     else true).

:- pred sat_vdp1_exec(int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_exec(B,Ctrl,FB,!IO) :-
    Comm=Ctrl /\ 15,
    rd(B+2,PMod,!IO), rd(B+3,Colr,!IO), rd(B+4,Srca,!IO), rd(B+5,Size,!IO),
    rd(B+6,XA0,!IO), rd(B+7,YA0,!IO), rd(B+8,XB0,!IO), rd(B+9,YB0,!IO),
    rd(B+10,XC0,!IO), rd(B+11,YC0,!IO), rd(B+12,XD0,!IO), rd(B+13,YD0,!IO),
    rd(B+14,Grda,!IO),
    rd(vdp1_reg+17,LX,!IO), rd(vdp1_reg+18,LY,!IO),
    XA=signed(XA0,2), YA=signed(YA0,2), XB=signed(XB0,2), YB=signed(YB0,2),
    XC=signed(XC0,2), YC=signed(YC0,2), XD=signed(XD0,2), YD=signed(YD0,2),
    W=((Size>>8) /\ 0x3f)*8, H=Size /\ 0xff,
    ( if Comm=8 then
        wr(vdp1_reg+21,int.max(0,XA),!IO), wr(vdp1_reg+22,int.max(0,YA),!IO),
        wr(vdp1_reg+23,int.min(319,XC),!IO), wr(vdp1_reg+24,int.min(223,YC),!IO)
      else if Comm=9 then
        wr(vdp1_reg+19,int.min(319,XC),!IO), wr(vdp1_reg+20,int.min(223,YC),!IO)
      else if Comm=10 then
        wr(vdp1_reg+17,XA,!IO), wr(vdp1_reg+18,YA,!IO)
      else if Comm=0 ; Comm=1 then
        W1=(if W=0 then 8 else W), H1=(if H=0 then 8 else H),
        (if Comm=0 then X0=XA+LX,Y0=YA+LY,X1=X0+W1-1,Y1=Y0+H1-1
         else ZP=(Ctrl>>8) /\ 15, X0=XA+LX,Y0=YA+LY,
            (if ZP=0 then X1=XC+LX, Y1=YC+LY else X1=X0+XB-1, Y1=Y0+YB-1)),
        sat_vdp1_quad(FB,1,Ctrl,PMod,Colr,Srca,W1,H1,Grda,X0,Y0,X1,Y0,X1,Y1,X0,Y1,!IO)
      else if Comm=2 ; Comm=4 then
        W1=(if W=0 then 8 else W), H1=(if H=0 then 8 else H),
        IsTex=(if Comm=2 then 1 else 0),
        sat_vdp1_quad(FB,IsTex,Ctrl,PMod,Colr,Srca,W1,H1,Grda,XA+LX,YA+LY,XB+LX,YB+LY,XC+LX,YC+LY,XD+LX,YD+LY,!IO)
      else if Comm=5 then
        sat_vdp1_line(FB,XA+LX,YA+LY,XB+LX,YB+LY,Colr,PMod,!IO),
        sat_vdp1_line(FB,XB+LX,YB+LY,XC+LX,YC+LY,Colr,PMod,!IO),
        sat_vdp1_line(FB,XC+LX,YC+LY,XD+LX,YD+LY,Colr,PMod,!IO),
        sat_vdp1_line(FB,XD+LX,YD+LY,XA+LX,YA+LY,Colr,PMod,!IO)
      else if Comm=6 then
        sat_vdp1_line(FB,XA+LX,YA+LY,XB+LX,YB+LY,Colr,PMod,!IO)
      else true ).

:- pred sat_vdp1_clip_bounds(int::in,int::out,int::out,int::out,int::out,io::di,io::uo) is det.
sat_vdp1_clip_bounds(PMod,X0,Y0,X1,Y1,!IO) :-
    rd(vdp1_reg+19,SX1,!IO), rd(vdp1_reg+20,SY1,!IO),
    CMod=(PMod>>9) /\ 3,
    (if (CMod /\ 2) \= 0 then
        rd(vdp1_reg+21,UX0,!IO), rd(vdp1_reg+22,UY0,!IO),
        rd(vdp1_reg+23,UX1,!IO), rd(vdp1_reg+24,UY1,!IO),
        X0=int.max(0,UX0), Y0=int.max(0,UY0),
        X1=int.min(SX1,UX1), Y1=int.min(SY1,UY1)
     else X0=0, Y0=0, X1=int.min(319,SX1), Y1=int.min(223,SY1)).

:- pred sat_vdp1_plot(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_plot(FB,X,Y,BasePix,DR,DG,DB,PMod,!IO) :-
    Mesh=(PMod>>8) /\ 1,
    (if Mesh=1, ((X `xor` Y) /\ 1) \= 0 then true else
        PAddr=sat_vdp1_fb(FB)+(Y<<9)+X,
        Gour=(PMod>>2) /\ 1,
        ( if Gour=1, (BasePix /\ 0x8000) \= 0 then
            R=int.max(0,int.min(31,(BasePix /\ 31)+DR)),
            G=int.max(0,int.min(31,((BasePix>>5) /\ 31)+DG)),
            B=int.max(0,int.min(31,((BasePix>>10) /\ 31)+DB)),
            Col=0x8000 \/ (B<<10) \/ (G<<5) \/ R
          else Col=BasePix ),
        CC=PMod /\ 3,
        ( if CC=3 then
            rd(PAddr,Old,!IO),
            (if Old=0 then
                rd(vdp2_reg+0x80,CCCTL,!IO),
                Fin=(if (CCCTL /\ 0x40) \= 0 then 0x10000 \/ Col else Col)
             else R2=(((Col /\ 31)+(Old /\ 31))>>1),
                  G2=((((Col>>5) /\ 31)+((Old>>5) /\ 31))>>1),
                  B2=((((Col>>10) /\ 31)+((Old>>10) /\ 31))>>1),
                  Fin=(Old /\ 0x10000) \/ 0x8000 \/ (B2<<10) \/ (G2<<5) \/ R2)
          else if CC=1 then
            rd(PAddr,Old,!IO),
            Fin=(if Old=0 then 0 else (Old /\ 0x7bde)>>1 \/ 0x8000)
          else Fin=Col ),
        wr(PAddr,Fin,!IO) ).

:- pred sat_vdp1_sample_tex(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_vdp1_sample_tex(Srca,Colr,PMod,W,H,UU,VV,U,V,Pix,!IO) :-
    Base=Srca<<2, CM=(PMod>>3) /\ 7,
    UX=int.max(0,int.min(W-1,U)), VX=int.max(0,int.min(H-1,V)),
    _ = UU, _ = VV,
    ( if CM=5 then rd(sat_vdp1_vram+((Base+VX*W+UX) /\ 0x3ffff),Pix,!IO)
      else if CM>=2,CM=<4 then
        Off=Base+((VX*W+UX)>>1), rd(sat_vdp1_vram+(Off /\ 0x3ffff),Word,!IO),
        Idx=(if ((VX*W+UX) /\ 1)=0 then (Word>>8) /\ 255 else Word /\ 255),
        Pix=(if Idx=0 then 0 else (Colr+Idx) /\ 0x7ff)
      else if CM=1 then
        Off=Base+((VX*W+UX)>>2), rd(sat_vdp1_vram+(Off /\ 0x3ffff),Word,!IO),
        Sh=(3-((VX*W+UX) /\ 3))*4, Idx=(Word>>Sh) /\ 15,
        (if Idx=0 then Pix=0 else rd(sat_vdp1_vram+(((Colr<<2)+Idx) /\ 0x3ffff),Pix,!IO))
      else
        Off=Base+((VX*W+UX)>>2), rd(sat_vdp1_vram+(Off /\ 0x3ffff),Word,!IO),
        Sh=(3-((VX*W+UX) /\ 3))*4, Idx=(Word>>Sh) /\ 15,
        Pix=(if Idx=0 then 0 else (Colr+Idx) /\ 0x7ff) ).

:- func sat_gour_ch(int,int) = int.
sat_gour_ch(W,Sh) = (((W>>Sh) /\ 31) - 16).

:- pred sat_vdp1_gour(int::in,int::in,int::in,int::out,int::out,int::out,io::di,io::uo) is det.
sat_vdp1_gour(PMod,Grda,Idx,DR,DG,DB,!IO) :-
    (if (PMod /\ 4)=0 then DR=0,DG=0,DB=0
     else rd(sat_vdp1_vram+(((Grda<<2)+Idx) /\ 0x3ffff),GW,!IO),
          DR=sat_gour_ch(GW,0), DG=sat_gour_ch(GW,5), DB=sat_gour_ch(GW,10)).

:- pred sat_vdp1_quad(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_quad(FB,IsTex,Ctrl,PMod,Colr,Srca,W,H,Grda,XA,YA,XB,YB,XC,YC,XD,YD,!IO) :-
    sat_vdp1_clip_bounds(PMod,CX0,CY0,CX1,CY1,!IO),
    DIR=(Ctrl>>4) /\ 3,
    U0=(if (DIR /\ 1)=0 then 0 else W-1), U1=(if (DIR /\ 1)=0 then W-1 else 0),
    V0=(if (DIR /\ 2)=0 then 0 else H-1), V1=(if (DIR /\ 2)=0 then H-1 else 0),
    sat_vdp1_gour(PMod,Grda,0,RA,GA,BA,!IO), sat_vdp1_gour(PMod,Grda,1,RB,GB,BB,!IO),
    sat_vdp1_gour(PMod,Grda,2,RC,GC,BC,!IO), sat_vdp1_gour(PMod,Grda,3,RD,GD,BD,!IO),
    sat_vdp1_tri(FB,IsTex,PMod,Colr,Srca,W,H,CX0,CY0,CX1,CY1,
        XA,YA,U0,V0,RA,GA,BA, XB,YB,U1,V0,RB,GB,BB, XC,YC,U1,V1,RC,GC,BC,!IO),
    sat_vdp1_tri(FB,IsTex,PMod,Colr,Srca,W,H,CX0,CY0,CX1,CY1,
        XA,YA,U0,V0,RA,GA,BA, XC,YC,U1,V1,RC,GC,BC, XD,YD,U0,V1,RD,GD,BD,!IO).

:- pred sat_vdp1_tri(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_tri(FB,IsTex,PMod,Colr,Srca,W,H,CX0,CY0,CX1,CY1,
    AX,AY,AU,AV,AR,AG,AB, BX,BY,BU,BV,BR,BG,BB, CX,CY,CU,CV,CR,CG,CB,!IO) :-
    (if AY>BY then
        sat_vdp1_tri(FB,IsTex,PMod,Colr,Srca,W,H,CX0,CY0,CX1,CY1,
            BX,BY,BU,BV,BR,BG,BB, AX,AY,AU,AV,AR,AG,AB, CX,CY,CU,CV,CR,CG,CB,!IO)
     else if BY>CY then
        sat_vdp1_tri(FB,IsTex,PMod,Colr,Srca,W,H,CX0,CY0,CX1,CY1,
            AX,AY,AU,AV,AR,AG,AB, CX,CY,CU,CV,CR,CG,CB, BX,BY,BU,BV,BR,BG,BB,!IO)
     else
        YS=int.max(CY0,AY), YE=int.min(CY1,CY),
        (if YS=<YE,CY>AY then
            sat_vdp1_tri_rows(YS,YE,FB,IsTex,PMod,Colr,Srca,W,H,CX0,CX1,
                AX,AY,AU,AV,AR,AG,AB, BX,BY,BU,BV,BR,BG,BB, CX,CY,CU,CV,CR,CG,CB,!IO)
         else true)).

:- func sat_lerp16(int,int,int,int) = int.
sat_lerp16(A,B,Num,Den) = ((A<<16) + (((B-A)*Num)<<16) // Den).

:- pred sat_vdp1_tri_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_tri_rows(Y,YE,FB,IsTex,PMod,Colr,Srca,W,H,CX0,CX1,
    AX,AY,AU,AV,AR,AG,AB, BX,BY,BU,BV,BR,BG,BB, CX,CY,CU,CV,CR,CG,CB,!IO) :-
    (if Y=<YE then
        D0=CY-AY, N0=Y-AY,
        X0F=sat_lerp16(AX,CX,N0,D0), U0F=sat_lerp16(AU,CU,N0,D0), V0F=sat_lerp16(AV,CV,N0,D0),
        R0F=sat_lerp16(AR,CR,N0,D0), G0F=sat_lerp16(AG,CG,N0,D0), B0F=sat_lerp16(AB,CB,N0,D0),
        (if Y<BY,BY>AY then
            D1=BY-AY, N1=Y-AY,
            X1F=sat_lerp16(AX,BX,N1,D1), U1F=sat_lerp16(AU,BU,N1,D1), V1F=sat_lerp16(AV,BV,N1,D1),
            R1F=sat_lerp16(AR,BR,N1,D1), G1F=sat_lerp16(AG,BG,N1,D1), B1F=sat_lerp16(AB,BB,N1,D1)
         else D1=int.max(1,CY-BY), N1=Y-BY,
            X1F=sat_lerp16(BX,CX,N1,D1), U1F=sat_lerp16(BU,CU,N1,D1), V1F=sat_lerp16(BV,CV,N1,D1),
            R1F=sat_lerp16(BR,CR,N1,D1), G1F=sat_lerp16(BG,CG,N1,D1), B1F=sat_lerp16(BB,CB,N1,D1)),
        X0=X0F>>16, X1=X1F>>16,
        (if X0=<X1 then
            sat_vdp1_span(Y,X0,X1,U0F,V0F,R0F,G0F,B0F, U1F,V1F,R1F,G1F,B1F,
                FB,IsTex,PMod,Colr,Srca,W,H,CX0,CX1,!IO)
         else
            sat_vdp1_span(Y,X1,X0,U1F,V1F,R1F,G1F,B1F, U0F,V0F,R0F,G0F,B0F,
                FB,IsTex,PMod,Colr,Srca,W,H,CX0,CX1,!IO)),
        sat_vdp1_tri_rows(Y+1,YE,FB,IsTex,PMod,Colr,Srca,W,H,CX0,CX1,
            AX,AY,AU,AV,AR,AG,AB, BX,BY,BU,BV,BR,BG,BB, CX,CY,CU,CV,CR,CG,CB,!IO)
     else true).

:- pred sat_vdp1_span(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_span(Y,XL,XR,UL,VL,RL,GL,BL, UR,VR,RR,GR,BR, FB,IsTex,PMod,Colr,Srca,W,H,CX0,CX1,!IO) :-
    XS=int.max(CX0,XL), XE=int.min(CX1,XR),
    (if XS=<XE then
        Span=int.max(1,XR-XL),
        DU=(UR-UL)//Span, DV=(VR-VL)//Span, DR=(RR-RL)//Span, DG=(GR-GL)//Span, DB=(BR-BL)//Span,
        Skip=XS-XL,
        sat_vdp1_pixels(Y,XS,XE,UL+Skip*DU,VL+Skip*DV,RL+Skip*DR,GL+Skip*DG,BL+Skip*DB,
            DU,DV,DR,DG,DB, FB,IsTex,PMod,Colr,Srca,W,H,!IO)
     else true).

:- pred sat_vdp1_pixels(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_pixels(Y,X,XE,U,V,R,G,B, DU,DV,DR,DG,DB, FB,IsTex,PMod,Colr,Srca,W,H,!IO) :-
    (if X=<XE then
        (if IsTex=1 then sat_vdp1_sample_tex(Srca,Colr,PMod,W,H,U>>16,V>>16,U>>16,V>>16,Pix,!IO)
         else Pix=Colr),
        (if Pix \= 0 then sat_vdp1_plot(FB,X,Y,Pix,R>>16,G>>16,B>>16,PMod,!IO) else true),
        sat_vdp1_pixels(Y,X+1,XE,U+DU,V+DV,R+DR,G+DG,B+DB, DU,DV,DR,DG,DB, FB,IsTex,PMod,Colr,Srca,W,H,!IO)
     else true).

:- pred sat_vdp1_line(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_line(FB,X0,Y0,X1,Y1,Colr,PMod,!IO) :-
    sat_vdp1_clip_bounds(PMod,CX0,CY0,CX1,CY1,!IO),
    DX=X1-X0, DY=Y1-Y0,
    AX=(if DX<0 then 0-DX else DX), AY=(if DY<0 then 0-DY else DY),
    Steps=int.max(1,int.max(AX,AY)),
    sat_vdp1_line_step(0,Steps,FB,X0<<16,Y0<<16,(DX<<16)//Steps,(DY<<16)//Steps,CX0,CY0,CX1,CY1,Colr,PMod,!IO).

:- pred sat_vdp1_line_step(int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp1_line_step(I,Steps,FB,X,Y,DX,DY,CX0,CY0,CX1,CY1,Colr,PMod,!IO) :-
    (if I=<Steps then
        XI=X>>16, YI=Y>>16,
        (if XI>=CX0,XI=<CX1,YI>=CY0,YI=<CY1,Colr \= 0 then sat_vdp1_plot(FB,XI,YI,Colr,0,0,0,PMod,!IO) else true),
        sat_vdp1_line_step(I+1,Steps,FB,X+DX,Y+DY,DX,DY,CX0,CY0,CX1,CY1,Colr,PMod,!IO)
     else true).

% VDP2 Multi-Plane Compositor (Backdrop, NBG1, RBG0 3D Affine/KAst, VDP1 FB, NBG0 HUD).
:- pred sat_vdp2_r32(int::in,int::out,io::di,io::uo) is det.
sat_vdp2_r32(WOff,V,!IO) :-
    rd(sat_vdp2_vram+(WOff /\ 0x3ffff),H,!IO),
    rd(sat_vdp2_vram+((WOff+1) /\ 0x3ffff),L,!IO),
    V=signed((H<<16) \/ L,4).

:- pred sat_vdp2_line(int::in,io::di,io::uo) is det.
sat_vdp2_line(Y,!IO) :-
    rd(vdp2_reg+0,TVMD,!IO), W=(if (TVMD /\ 1)=0 then 320 else 256),
    rd(vdp2_reg+0x10,BGON,!IO),
    rd(vdp2_reg+0x14,CHCTLA,!IO),
    % Backdrop color
    rd(vdp2_reg+0x56,BKTAU,!IO), rd(vdp2_reg+0x57,BKTAL,!IO),
    BKWordOff=((BKTAU /\ 7)<<15) \/ ((BKTAL /\ 0xffff)>>1),
    BKAt=(if (BKTAU /\ 0x8000) \= 0 then BKWordOff+Y else BKWordOff),
    rd(sat_vdp2_vram+(BKAt /\ 0x3ffff),BKCol,!IO),
    BKRGBA=bgr555_rgba(BKCol),
    % NBG1 params
    (if (BGON /\ 2) \= 0 then
        rd(vdp2_reg+0x19,PNCN1,!IO), N1Char=((PNCN1 /\ 255)<<9),
        rd(vdp2_reg+0x22,MPABN1,!IO), N1Map=((MPABN1 /\ 0x3f)<<10),
        N1Bpp8=(if (CHCTLA /\ 0x1000) \= 0 then 1 else 0),
        rd(vdp2_reg+0x40,N1SX,!IO), rd(vdp2_reg+0x42,N1SY,!IO), N1On=1
     else N1Char=0,N1Map=0,N1Bpp8=0,N1SX=0,N1SY=0,N1On=0),
    % RBG0 params
    (if (BGON /\ 16) \= 0 then
        rd(vdp2_reg+0x5a,RPTAU,!IO), rd(vdp2_reg+0x5b,RPTAL,!IO),
        RP=((RPTAU /\ 7)<<15) \/ ((RPTAL /\ 0xffff)>>1),
        sat_vdp2_r32(RP+0,Mx,!IO), sat_vdp2_r32(RP+2,My,!IO),
        sat_vdp2_r32(RP+4,AA,!IO), sat_vdp2_r32(RP+6,BB,!IO),
        sat_vdp2_r32(RP+8,DD,!IO), sat_vdp2_r32(RP+10,EE,!IO),
        rd(sat_vdp2_vram+((RP+12) /\ 0x3ffff),Cx0,!IO), Cx=signed(Cx0,2),
        rd(sat_vdp2_vram+((RP+13) /\ 0x3ffff),Cy0,!IO), Cy=signed(Cy0,2),
        rd(sat_vdp2_vram+((RP+14) /\ 0x3ffff),RMap0,!IO), RMap=RMap0<<3,
        rd(sat_vdp2_vram+((RP+15) /\ 0x3ffff),KAst0,!IO),
        (if KAst0=0 then KVal=1024 else rd(sat_vdp2_vram+(((KAst0<<2)+Y) /\ 0x3ffff),KVal,!IO)),
        (if (KVal /\ 0x8000) \= 0 then RBOn=0,U0=0,V0=0,DU=0,DV=0
         else RBOn=1, SY=Y-Cy,
              DX0=(AA*KVal)//1024, DY0=(DD*KVal)//1024,
              BXK=(BB*KVal)//1024, EXK=(EE*KVal)//1024,
              U0=Mx + (0-Cx)*DX0 + SY*BXK,
              V0=My + (0-Cx)*DY0 + SY*EXK,
              DU=DX0, DV=DY0)
     else RBOn=0,RMap=0,U0=0,V0=0,DU=0,DV=0),
    % NBG0 HUD params
    (if (BGON /\ 1) \= 0 then
        rd(vdp2_reg+0x18,PNCN0,!IO), N0Char=((PNCN0 /\ 255)<<9),
        rd(vdp2_reg+0x20,MPABN0,!IO), N0Map=((MPABN0 /\ 0x3f)<<10),
        N0Bpp8=(if (CHCTLA /\ 0x10) \= 0 then 1 else 0),
        rd(vdp2_reg+0x38,N0SX,!IO), rd(vdp2_reg+0x3a,N0SY,!IO), N0On=1
     else N0Char=0,N0Map=0,N0Bpp8=0,N0SX=0,N0SY=0,N0On=0),
    rd(vdp1_reg+16,DFB,!IO),
    sat_vdp2_cols(0,W,Y*320,sat_vdp1_fb(DFB)+(Y<<9),BKRGBA,
        N1On,N1Char,N1Map,N1Bpp8,N1SX,(Y+N1SY) /\ 255,
        RBOn,RMap,U0,V0,DU,DV,
        N0On,N0Char,N0Map,N0Bpp8,N0SX,(Y+N0SY) /\ 255,!IO).

:- pred sat_vdp2_tile_px(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_vdp2_tile_px(CharWOff,MapWOff,Bpp8,TX,TY,RGBA,!IO) :-
    Row=(TY>>3) /\ 31, Col=(TX>>3) /\ 63,
    rd(sat_vdp2_vram+((MapWOff+Row*64+Col) /\ 0x3ffff),Entry,!IO),
    Tile=Entry /\ 0x7ff, Pal=(Entry>>12) /\ 15,
    (if Tile=0 then RGBA=0 else
        PX=TX /\ 7, PY=TY /\ 7,
        (if Bpp8=1 then
            WOff=CharWOff+Tile*32+PY*4+(PX>>1),
            rd(sat_vdp2_vram+(WOff /\ 0x3ffff),Word,!IO),
            Idx=(if (PX /\ 1)=0 then (Word>>8) /\ 255 else Word /\ 255),
            (if Idx=0 then RGBA=0 else rd(sat_pal+Idx,RGBA,!IO))
         else
            WOff=CharWOff+Tile*16+PY*2+(PX>>2),
            rd(sat_vdp2_vram+(WOff /\ 0x3ffff),Word,!IO),
            Sh=(3-(PX /\ 3))*4, Idx=(Word>>Sh) /\ 15,
            (if Idx=0 then RGBA=0 else rd(sat_pal+((Pal<<4)+Idx),RGBA,!IO)))).

:- pred sat_vdp2_cols(int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp2_cols(X,W,FBPtr,VDP1Row,C0,
    N1On,N1C,N1M,N1B,N1X,N1Y,
    RBOn,RMap,U,V,DU,DV,
    N0On,N0C,N0M,N0B,N0X,N0Y,!IO) :-
    (if X<W then
        (if N1On=1 then sat_vdp2_tile_px(N1C,N1M,N1B,(X+N1X) /\ 511,N1Y,P1,!IO),
            C1=(if P1=0 then C0 else P1)
         else C1=C0),
        (if RBOn=1 then
            RX=(U>>16) /\ 255, RY=(V>>16) /\ 255,
            rd(sat_vdp2_vram+((RMap+RY*128+(RX>>1)) /\ 0x3ffff),RW,!IO),
            RIdx=(if (RX /\ 1)=0 then (RW>>8) /\ 255 else RW /\ 255),
            (if RIdx=0 then C2=C1 else rd(sat_pal+RIdx,C2,!IO))
         else C2=C1),
        rd(VDP1Row+X,S1,!IO),
        (if S1=0 then C3=C2
         else if (S1 /\ 0x10000) \= 0 then
              SC=bgr555_rgba(S1 /\ 0xffff),
              C3=((((SC /\ 0xfefefe)+(C2 /\ 0xfefefe))>>1) \/ 0xff000000)
         else if (S1 /\ 0x8000) \= 0 then C3=bgr555_rgba(S1)
         else rd(sat_pal+(S1 /\ 0x7ff),C3,!IO)),
        (if N0On=1 then sat_vdp2_tile_px(N0C,N0M,N0B,(X+N0X) /\ 511,N0Y,P0,!IO),
            Fin=(if P0=0 then C3 else P0)
         else Fin=C3),
        wr(fb+FBPtr+X,Fin,!IO),
        sat_vdp2_cols(X+1,W,FBPtr,VDP1Row,C0,
            N1On,N1C,N1M,N1B,N1X,N1Y,
            RBOn,RMap,U+DU,V+DV,DU,DV,
            N0On,N0C,N0M,N0B,N0X,N0Y,!IO)
     else true).

% Sega Saturn 68EC000 + SCSP 32-Slot 16-bit/8-bit Synthesizer ($05B00000 / $100000).
:- pred sat_snd_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_snd_read(A,S,V,!IO) :-
    ( if A<0x080000 then
        rd(sat_snd_ram+A,B,!IO),
        (if S=1 then V=B else rd(sat_snd_ram+((A+1) /\ 0x7ffff),C,!IO), V=(B<<8) \/ C)
      else if A>=0x100000,A<0x101000 then sat_scsp_read(A /\ 0xfff,S,V,!IO)
      else V=0 ).

:- pred sat_snd_write(int::in,int::in,int::in,io::di,io::uo) is det.
sat_snd_write(A,S,V,!IO) :-
    ( if A<0x080000 then
        (if S=1 then wr(sat_snd_ram+A,V /\ 255,!IO)
         else wr(sat_snd_ram+A,(V>>8) /\ 255,!IO), wr(sat_snd_ram+((A+1) /\ 0x7ffff),V /\ 255,!IO))
      else if A>=0x100000,A<0x101000 then sat_scsp_write(A /\ 0xfff,S,V,!IO)
      else true ).

:- pred sat_scsp_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_scsp_read(Off,S,V,!IO) :-
    ( if Off<0x400 then rd(scsp_reg+(Off>>1),W,!IO)
      else if Off<0x480 then rd(scsp_common+((Off-0x400)>>1),W,!IO)
      else W=0 ),
    V=(if S=1 then (if (Off /\ 1)=0 then (W>>8) /\ 255 else W /\ 255) else W /\ 0xffff).

:- pred sat_scsp_write(int::in,int::in,int::in,io::di,io::uo) is det.
sat_scsp_write(Off,S,V,!IO) :-
    ( if Off<0x400 then
        Idx=Off>>1,
        (if S=2 then W=V /\ 0xffff
         else rd(scsp_reg+Idx,Old,!IO),
              W=(if (Off /\ 1)=0 then (Old /\ 255) \/ ((V /\ 255)<<8) else (Old /\ 0xff00) \/ (V /\ 255))),
        wr(scsp_reg+Idx,W,!IO),
        (if (Idx /\ 15)=0, (W /\ 0x1000) \= 0 then sat_scsp_kyonex(0,!IO) else true)
      else if Off<0x480 then
        Idx=(Off-0x400)>>1,
        (if S=2 then wr(scsp_common+Idx,V /\ 0xffff,!IO)
         else rd(scsp_common+Idx,Old,!IO),
              W=(if (Off /\ 1)=0 then (Old /\ 255) \/ ((V /\ 255)<<8) else (Old /\ 0xff00) \/ (V /\ 255)),
              wr(scsp_common+Idx,W,!IO))
      else true ).

:- pred sat_scsp_kyonex(int::in,io::di,io::uo) is det.
sat_scsp_kyonex(Slot,!IO) :-
    (if Slot<32 then
        rd(scsp_reg+Slot*16,W0,!IO),
        SB=scsp_state+Slot*4,
        rd(SB+0,WasActive,!IO),
        Want=(if (W0 /\ 0x0800) \= 0 then 1 else 0),
        ( if Want=1, WasActive=0 then wr(SB+0,1,!IO), wr(SB+1,0,!IO)
          else if Want=0 then wr(SB+0,0,!IO)
          else true ),
        (if (W0 /\ 0x1000) \= 0 then wr(scsp_reg+Slot*16,W0 /\ 0xefff,!IO) else true),
        sat_scsp_kyonex(Slot+1,!IO)
     else true).

:- pred sat_scsp_sample(int::out,int::out,io::di,io::uo) is det.
sat_scsp_sample(L,R,!IO) :-
    sat_scsp_mix(0,0,0,L0,R0,!IO),
    rd(scsp_common+0,C0,!IO), MVol=(C0 /\ 15)+1,
    L=(L0*MVol)>>5, R=(R0*MVol)>>5.

:- pred sat_scsp_mix(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
sat_scsp_mix(Slot,LA,RA,L,R,!IO) :-
    (if Slot=32 then L=LA, R=RA else
        SB=scsp_state+Slot*4,
        rd(SB+0,Act,!IO),
        (if Act=0 then NL=LA, NR=RA, sat_scsp_mix(Slot+1,NL,NR,L,R,!IO)
         else
            RB=scsp_reg+Slot*16,
            rd(RB+0,W0,!IO), rd(RB+1,W1,!IO), rd(RB+2,LSA,!IO), rd(RB+3,LEA,!IO),
            rd(RB+9,W9,!IO), rd(RB+12,W12,!IO), rd(RB+13,W13,!IO),
            SA=((W0 /\ 15)<<16) \/ (W1 /\ 0xffff),
            PCM8B=(W0>>9) /\ 1, LPCTL=(W0>>5) /\ 3,
            rd(SB+1,Phase0,!IO),
            SIdx=Phase0>>18,
            LEA1=(if LEA>LSA then LEA else LSA+1),
            ( if SIdx>=LEA1 then
                (if LPCTL=0 then wr(SB+0,0,!IO), SVal=0, NextAct=0, Phase2=Phase0
                 else Span=LEA1-LSA, SIdx2=LSA+((SIdx-LSA) rem Span),
                      Phase1=(SIdx2<<18) \/ (Phase0 /\ 0x3ffff),
                      sat_scsp_pcm(SA,SIdx2,PCM8B,SVal,!IO),
                      NextAct=1, Phase2=Phase1)
              else sat_scsp_pcm(SA,SIdx,PCM8B,SVal,!IO), NextAct=1, Phase2=Phase0 ),
            (if NextAct=1 then
                OctRaw=(W12>>11) /\ 15,
                Oct=(if OctRaw>=8 then OctRaw-16 else OctRaw),
                FNS=W12 /\ 1023,
                Sh=int.max(0,int.min(18,8+Oct)),
                Inc48=(((1024+FNS)<<Sh)*44100)//48000,
                wr(SB+1,Phase2+Inc48,!IO)
             else true),
            TL=W9 /\ 255, Vol=255-TL,
            DISDL=(W13>>5) /\ 7,
            DIPAN=W13 /\ 31, Att=DIPAN /\ 15,
            (if (DIPAN /\ 16)=0 then LG=15-Att, RG=15 else LG=15, RG=15-Att),
            Gain=(DISDL*Vol)>>8,
            Amp=(SVal*Gain)>>6,
            NL=LA+((Amp*LG)>>3), NR=RA+((Amp*RG)>>3),
            sat_scsp_mix(Slot+1,NL,NR,L,R,!IO))).

:- pred sat_scsp_pcm(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_scsp_pcm(SA,SIdx,PCM8B,SVal,!IO) :-
    (if PCM8B=1 then
        Addr=(SA+SIdx) /\ 0x7ffff,
        rd(sat_snd_ram+Addr,B,!IO),
        SVal=(if B>=128 then (B-256)<<8 else B<<8)
     else
        Addr=(SA+(SIdx<<1)) /\ 0x7ffff,
        rd(sat_snd_ram+Addr,B0,!IO), rd(sat_snd_ram+((Addr+1) /\ 0x7ffff),B1,!IO),
        SVal=signed((B0<<8) \/ B1,2)).
