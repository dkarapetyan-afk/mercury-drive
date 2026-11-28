% A cartridge-driven NTSC Mega Drive emulator. Addresses in this section are
% private indices in the portable machine store, distinct from 68000 addresses.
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
% D0..7 and A0..7 = 0..15, PC=16, SR=17, stopped=18, fault=19.
% VDP address=24, command=25, pending=26, first word=27, status=28.
% Pad buttons=30, port output=31, direction=32, scanline=33.
:- func mask(int) = int.
mask(S) = (if S = 1 then 255 else if S = 2 then 65535 else 0xffffffff).
:- func signbit(int) = int.
signbit(S) = (if S = 1 then 128 else if S = 2 then 32768 else 0x80000000).
:- func signed(int,int) = int.
signed(V,S) = ((V /\ mask(S)) `xor` signbit(S)) - signbit(S).
:- func siz(int) = int.
siz(N) = (if N=0 then 1 else if N=1 then 2 else 4).
:- pred vrword(int::in,int::out,io::di,io::uo) is det.
vrword(A,V,!IO) :- rd(vram+(A /\ 65535),H,!IO), rd(vram+((A+1) /\ 65535),L,!IO), V=(H<<8) \/ L.
:- pred clear(int::in,int::in,io::di,io::uo) is det.
clear(I,E,!IO) :- (if I<E then wr(I,0,!IO),clear(I+1,E,!IO) else true).
reset(!IO) :-
    clear(0,audio+1600,!IO),
    bus_read(0,4,SP,!IO), bus_read(4,4,PC,!IO), wr(15,SP,!IO),wr(16,PC,!IO),
    wr(17,0x2700,!IO), wr(31,0x40,!IO),wr(vr+15,2,!IO),
    wr(psg+1,15,!IO),wr(psg+3,15,!IO),wr(psg+5,15,!IO),wr(psg+7,15,!IO),
    wr(psg+14,0x8000,!IO).
:- pred bus_read(int::in,int::in,int::out,io::di,io::uo) is det.
bus_read(A0,S,V,!IO) :-
    A=A0 /\ 0xffffff,
    ( if S=4 then bus_read(A,2,H,!IO),bus_read(A+2,2,L,!IO),V=(H<<16) \/ L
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
    else V=0 ).
:- pred bus_write(int::in,int::in,int::in,io::di,io::uo) is det.
bus_write(A0,S,V0,!IO) :-
    A=A0 /\ 0xffffff,V=V0 /\ mask(S),
    ( if S=4 then bus_write(A,2,V>>16,!IO),bus_write(A+2,2,V,!IO)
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
    else true ).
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
    % 68K-to-VDP DMA reads the cartridge or work RAM bus, never VDP ports.
    (if A /\ 0xffffff<0x400000 then W=(cart(A /\ 0xffffff)<<8) \/ cart((A+1) /\ 0xffffff)
     else if A /\ 0xffffff>=0xe00000 then bus_read(A,2,W,!IO) else W=0),
    vdp_data(W,!IO),dma_words(N-1,A+2,!IO) else true).

% The address decoder returns a bus address, a register reference, or an
% immediate reference. Mode 3 and 4 update the address register exactly once.
:- pred fetch(int::out,io::di,io::uo) is det.
fetch(V,!IO) :- rd(16,P,!IO),bus_read(P,2,V,!IO),wr(16,(P+2) /\ 0xffffff,!IO).
:- pred fetchlong(int::out,io::di,io::uo) is det.
fetchlong(V,!IO) :- fetch(H,!IO),fetch(L,!IO),V=(H<<16) \/ L.
:- pred index_addr(int::in,int::out,io::di,io::uo) is det.
index_addr(Base,A,!IO) :- fetch(E,!IO),rd((E>>12) /\ 15,X,!IO),
    I=(if E /\ 2048=0 then signed(X,2) else signed(X,4)),A=(Base+I+signed(E,1)) /\ 0xffffff.
:- pred ea(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ea(M,R,S,E,!IO) :-
    ( if M<2 then E=0x1000000+(M<<3)+R
    else if M<7 then rd(8+R,B,!IO),Step=(if R=7,S=1 then 2 else S),
        ( if M=2 then E=B /\ 0xffffff
          else if M=3 then E=B /\ 0xffffff,wr(8+R,B+Step,!IO)
          else if M=4 then E=(B-Step) /\ 0xffffff,wr(8+R,B-Step,!IO)
          else if M=5 then fetch(D,!IO),E=(B+signed(D,2)) /\ 0xffffff
          else index_addr(B,E,!IO))
    else if R=0 then fetch(D,!IO),E=signed(D,2) /\ 0xffffff
    else if R=1 then fetchlong(D,!IO),E=D /\ 0xffffff
    else if R=2 then rd(16,P,!IO),fetch(D,!IO),E=(P+signed(D,2)) /\ 0xffffff
    else if R=3 then rd(16,P,!IO),index_addr(P,E,!IO)
    else (if S=4 then fetchlong(D,!IO) else fetch(D,!IO)),wr(49,D,!IO),E=0x1000000+49 ).
:- pred src(int::in,int::in,int::out,io::di,io::uo) is det.
src(E,S,V,!IO) :- (if E>=0x1000000 then rd(E-0x1000000,T,!IO),V=T /\ mask(S) else bus_read(E,S,V,!IO)).
:- pred dst(int::in,int::in,int::in,io::di,io::uo) is det.
dst(E,S,V,!IO) :- (if E>=0x1000000 then R=E-0x1000000,rd(R,T,!IO),
    wr(R,(T /\ (\ mask(S))) \/ (V /\ mask(S)),!IO) else bus_write(E,S,V,!IO)).
:- pred operand(int::in,int::in,int::out,int::out,io::di,io::uo) is det.
operand(O,S,E,V,!IO) :- ea((O>>3) /\ 7,O /\ 7,S,E,!IO),src(E,S,V,!IO).
:- func nz(int,int) = int.
nz(S,V) = (if V /\ mask(S)=0 then 4 else if V /\ signbit(S) \= 0 then 8 else 0).
:- pred flags(int::in,int::in,io::di,io::uo) is det.
flags(S,V,!IO) :- rd(17,F,!IO),wr(17,(F /\ 0xfff0) \/ nz(S,V),!IO).
:- pred mathflags(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
mathflags(Sub,S,A0,B0,V,X,!IO) :-
    A=A0 /\ mask(S),B=B0 /\ mask(S),
    ( if Sub=1 then C=(if B>A then 1 else 0), O=(A `xor` B) /\ (A `xor` V)
      else C=(if A+B>mask(S) then 1 else 0),O=(\ (A `xor` B)) /\ (A `xor` V) ),
    OV=(if O /\ signbit(S) \= 0 then 2 else 0),rd(17,F,!IO),
    XF=(if X=1 then C<<4 else F /\ 16),
    wr(17,(F /\ 0xffe0) \/ XF \/ nz(S,V) \/ OV \/ C,!IO).
:- pred cond(int::in,int::out,io::di,io::uo) is det.
cond(K,T,!IO) :- rd(17,F,!IO),C=F /\ 1,V=(F>>1) /\ 1,Z=(F>>2) /\ 1,N=(F>>3) /\ 1,
    (if K<2 then T=1-K else
      (if K<4 then Pos=1-(C \/ Z) else if K<6 then Pos=1-C
       else if K<8 then Pos=1-Z else if K<10 then Pos=1-V
       else if K<12 then Pos=1-N else if K<14 then Pos=1-(N `xor` V)
       else Pos=1-(Z \/ (N `xor` V))),T=Pos `xor` (K /\ 1)).
:- pred push(int::in,int::in,io::di,io::uo) is det.
push(S,V,!IO) :- rd(15,P,!IO),wr(15,P-S,!IO),bus_write(P-S,S,V,!IO).
:- pred pop(int::in,int::out,io::di,io::uo) is det.
pop(S,V,!IO) :- rd(15,P,!IO),bus_read(P,S,V,!IO),wr(15,P+S,!IO).
:- pred fault(int::in,io::di,io::uo) is det.
fault(O,!IO) :- wr(19,O+1,!IO),rd(50,P,!IO),wr(20,P,!IO),wr(18,1,!IO).
:- pred cpu(int::in,io::di,io::uo) is det.
cpu(O,!IO) :-
    G=O>>12,R=(O>>9) /\ 7,M=(O>>3) /\ 7,N=O /\ 7,Q=(O>>6) /\ 3,
    ( if G>=1,G=<3 then
        S=(if G=1 then 1 else if G=2 then 4 else 2), operand(O,S,_,V,!IO),
        DM=(O>>6) /\ 7,
        (if DM=1 then wr(8+R,signed(V,S),!IO)
         else ea(DM,R,S,E,!IO),dst(E,S,V,!IO),flags(S,V,!IO))
    else if G=7 then V=signed(O,1),wr(R,V,!IO),flags(4,V,!IO)
    else if G=6 then rd(16,P,!IO),K=(O>>8) /\ 15,
        (if O /\ 255=0 then fetch(D,!IO),Off=signed(D,2) else Off=signed(O,1)),
        (if K=1 then rd(16,Ret,!IO),push(4,Ret,!IO),wr(16,P+Off,!IO)
         else cond(K,T,!IO),(if T=1 then wr(16,P+Off,!IO) else true))
    else if G=5 then
        (if Q=3 then K=(O>>8) /\ 15,cond(K,T,!IO),
            (if M=1 then rd(16,P,!IO),fetch(D,!IO),
                (if T=0 then rd(N,V,!IO),New=(V-1) /\ 65535,dst(0x1000000+N,2,New,!IO),
                    (if New\=65535 then wr(16,P+signed(D,2),!IO) else true) else true)
             else ea(M,N,1,E,!IO),dst(E,1,(if T=1 then 255 else 0),!IO))
         else B=(if R=0 then 8 else R),S=(if M=1 then 4 else siz(Q)),
            operand(O,S,E,A,!IO),Sub=(O>>8) /\ 1,V=(if Sub=1 then A-B else A+B),
            dst(E,S,V,!IO),(if M=1 then true else mathflags(Sub,S,A,B,V,1,!IO)))
    else if G=0 then
        ( if O=0x003c;O=0x023c;O=0x0a3c then fetch(I,!IO),rd(17,F,!IO),
            V=(if O=0x003c then F \/ I else if O=0x023c then F /\ I else F `xor` I),
            wr(17,(F /\ 0xffe0) \/ (V /\ 31),!IO)
          else if O=0x0a7c then fetch(I,!IO),rd(17,F,!IO),wr(17,F `xor` I,!IO)
          else if O=0x007c then fetch(I,!IO),rd(17,F,!IO),wr(17,F \/ I,!IO)
          else if O=0x027c then fetch(I,!IO),rd(17,F,!IO),wr(17,F /\ I,!IO)
          else if O /\ 0xf100=0x0100 ; O /\ 0xff00=0x0800 then
             (if O /\ 0x100=0 then fetch(BN,!IO) else rd(R,BN,!IO)),
             S=(if M=0 then 4 else 1),operand(O,S,E,A,!IO),Bit=1<<(BN /\ (S*8-1)),
             rd(17,F,!IO),wr(17,(F /\ 0xfffb) \/ (if A /\ Bit=0 then 4 else 0),!IO),
             (if Q=1 then dst(E,S,A `xor` Bit,!IO) else if Q=2 then dst(E,S,A /\ (\ Bit),!IO)
              else if Q=3 then dst(E,S,A \/ Bit,!IO) else true)
          else S=siz(Q),(if S=4 then fetchlong(B,!IO) else fetch(B,!IO)),
             operand(O,S,E,A,!IO),K=(O>>8) /\ 15,
             (if K=0 then V=A \/ B,dst(E,S,V,!IO),flags(S,V,!IO)
              else if K=2 then V=A /\ B,dst(E,S,V,!IO),flags(S,V,!IO)
              else if K=10 then V=A `xor` B,dst(E,S,V,!IO),flags(S,V,!IO)
              else if K=4 then V=A-B,dst(E,S,V,!IO),mathflags(1,S,A,B,V,1,!IO)
              else if K=6 then V=A+B,dst(E,S,V,!IO),mathflags(0,S,A,B,V,1,!IO)
              else if K=12 then mathflags(1,S,A,B,A-B,0,!IO) else fault(O,!IO)))
    else if G=4 then misc(O,M,N,R,Q,!IO)
    else if O /\ 0xf1f8=0xc140 then exchange(R,N,!IO)
    else if O /\ 0xf1f8=0xc148 then exchange(8+R,8+N,!IO)
    else if O /\ 0xf1f8=0xc188 then exchange(R,8+N,!IO)
    else if G=14 then shifts(O,R,N,Q,!IO)
    else if G=8 ; G=9 ; G=11 ; G=12 ; G=13 then
        Op=(O>>6) /\ 7,
        (if Q=3 then
            (if G=8 ; G=12 then operand(O,2,_,B,!IO),rd(R,A,!IO),
                (if G=12 then V=(if Op=7 then signed(A,2)*signed(B,2) else (A /\ 65535)*B),
                    wr(R,V,!IO),flags(4,V,!IO)
                 else if B=0 then fault(O,!IO)
                 else (if Op=7 then D=signed(A,4)//signed(B,2),Rem=signed(A,4) rem signed(B,2)
                       else D=A//B,Rem=A rem B),
                      (if (Op=7,(D< -32768;D>32767);Op=3,D>65535) then
                         rd(17,F,!IO),wr(17,(F /\ 0xfff0) \/ 2,!IO)
                       else wr(R,(Rem<<16) \/ (D /\ 65535),!IO),flags(2,D,!IO)))
             else S=(if Op=3 then 2 else 4),operand(O,S,_,B0,!IO),B=signed(B0,S),rd(8+R,A,!IO),
                (if G=11 then mathflags(1,4,A,B,A-B,0,!IO)
                 else wr(8+R,(if G=9 then A-B else A+B),!IO)))
         else S=siz(Q),operand(O,S,E,EA,!IO),DR=0x1000000+R,src(DR,S,D,!IO),
            (if Op<4 then A=D,B=EA,Dest=DR else A=EA,B=D,Dest=E),
            (if G=8 then V=A \/ B,dst(Dest,S,V,!IO),flags(S,V,!IO)
             else if G=12 then V=A /\ B,dst(Dest,S,V,!IO),flags(S,V,!IO)
             else if G=11,Op>=4 then V=A `xor` B,dst(Dest,S,V,!IO),flags(S,V,!IO)
             else if G=11 then mathflags(1,S,A,B,A-B,0,!IO)
             else Sub=(if G=9 then 1 else 0),V=(if Sub=1 then A-B else A+B),
                  dst(Dest,S,V,!IO),mathflags(Sub,S,A,B,V,1,!IO)))
    else fault(O,!IO)).
:- pred misc(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
misc(O,M,N,R,Q,!IO) :-
    ( if O=0x4e71 then true
    else if O=0x4e72 then fetch(F,!IO),wr(17,F,!IO),wr(18,1,!IO)
    else if O=0x4e73 then pop(2,F,!IO),pop(4,P,!IO),wr(17,F,!IO),wr(16,P,!IO)
    else if O=0x4e75 then pop(4,P,!IO),wr(16,P,!IO)
    else if O /\ 0xfff8=0x4e50 then fetch(D,!IO),rd(8+N,Old,!IO),push(4,Old,!IO),rd(15,SP,!IO),wr(8+N,SP,!IO),wr(15,SP+signed(D,2),!IO)
    else if O /\ 0xfff8=0x4e58 then rd(8+N,SP,!IO),wr(15,SP,!IO),pop(4,Old,!IO),wr(8+N,Old,!IO)
    else if O /\ 0xfff0=0x4e60 then
        (if O /\ 8=0 then rd(8+N,A,!IO),wr(51,A,!IO) else rd(51,A,!IO),wr(8+N,A,!IO))
    else if O /\ 0xfb80=0x4880,M>=2 then movem(O,M,N,!IO)
    else if O /\ 0xfff0=0x4e40 then rd(16,P,!IO),rd(17,F,!IO),push(4,P,!IO),push(2,F,!IO),
        bus_read((32+(O /\ 15))*4,4,Handler,!IO),wr(16,Handler,!IO),wr(17,F \/ 0x2000,!IO)
    else if O=0x4e77 then pop(2,C,!IO),pop(4,P,!IO),rd(17,F,!IO),wr(17,(F /\ 0xff00) \/ (C /\ 31),!IO),wr(16,P,!IO)
    else if O /\ 0xffc0=0x44c0 then operand(O,2,_,C,!IO),rd(17,F,!IO),wr(17,(F /\ 0xff00) \/ (C /\ 31),!IO)
    else if O /\ 0xffc0=0x4e80 ; O /\ 0xffc0=0x4ec0 then
       ea(M,N,4,E,!IO),(if O /\ 64=0 then rd(16,P,!IO),push(4,P,!IO) else true),wr(16,E,!IO)
    else if O /\ 0xf1c0=0x41c0 then ea(M,N,4,E,!IO),wr(8+R,E,!IO)
    else if O /\ 0xfff8=0x4840 then rd(N,A,!IO),V=((A<<16) \/ (A>>16)) /\ 0xffffffff,wr(N,V,!IO),flags(4,V,!IO)
    else if O /\ 0xffc0=0x4840 then ea(M,N,4,E,!IO),push(4,E,!IO)
    else if O /\ 0xfff8=0x4880 ; O /\ 0xfff8=0x48c0 then
       S=(if O /\ 64=0 then 2 else 4),rd(N,A,!IO),V=signed(A,S//2),dst(0x1000000+N,S,V,!IO),flags(S,V,!IO)
    else if O /\ 0xffc0=0x46c0 then operand(O,2,_,V,!IO),wr(17,V,!IO)
    else if O /\ 0xffc0=0x40c0 then ea(M,N,2,E,!IO),rd(17,F,!IO),dst(E,2,F,!IO)
    else if O /\ 0xff00=0x4200 then ea(M,N,siz(Q),E,!IO),dst(E,siz(Q),0,!IO),flags(siz(Q),0,!IO)
    else if O /\ 0xff00=0x4a00 then operand(O,siz(Q),_,V,!IO),flags(siz(Q),V,!IO)
    else if O /\ 0xff00=0x4400 then S=siz(Q),operand(O,S,E,V,!IO),dst(E,S,0-V,!IO),mathflags(1,S,0,V,0-V,1,!IO)
    else if O /\ 0xff00=0x4600 then S=siz(Q),operand(O,S,E,V,!IO),dst(E,S,\ V,!IO),flags(S,\ V,!IO)
    else fault(O,!IO)).
:- pred shifts(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
shifts(O,R,N,Q,!IO) :-
    (if Q=3 then operand(O,2,E,A,!IO),S=2,K=(O>>9) /\ 3,Count=1
     else S=siz(Q),E=0x1000000+N,src(E,S,A,!IO),K=(O>>3) /\ 3,
          (if O /\ 32=0 then Count=(if R=0 then 8 else R) else rd(R,C0,!IO),Count=C0 /\ 63)),
    rd(17,F,!IO),Dir=(O>>8) /\ 1,shift_n(Count,Dir,K,S,A,(F>>4) /\ 1,0,0,V,C,X,OV),
    dst(E,S,V,!IO),XF=(if K=3 ; Count=0 then F /\ 16 else X<<4),
    CF=(if Count=0,K=2 then (F>>4) /\ 1 else C),
    wr(17,(F /\ 0xffe0) \/ XF \/ nz(S,V) \/ (OV<<1) \/ CF,!IO).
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
/* Each active scanline samples its own register, palette and sprite state.
   The cartridge can change colors and scroll values between rows. */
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
% SAT links determine sprite priority. The hardware limits both the number
% of sprites and the fetched sprite pixels on each individual scanline.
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

% TI-compatible PSG: latch/data protocol, three tone counters and 16-bit
% periodic/white noise. Phase is accumulated at the 48 kHz output rate.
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
% YM2612 register banks, key-on, frequency block, four independently phased
% operators, eight routings, stereo enable and PCM DAC. Envelopes are an
% integer approximation; the analog ladder and LFO are outside this model.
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
samples(I,End,!IO) :- (if I<End then psg_sample(0,0,P,!IO),fm_channels(0,0,0,L,R,!IO),
    wr(audio+2*I,int.max(-32767,int.min(32767,P+L)),!IO),
    wr(audio+2*I+1,int.max(-32767,int.min(32767,P+R)),!IO),samples(I+1,End,!IO) else true).
:- pred cpu_budget(int::in,io::di,io::uo) is det.
cpu_budget(N,!IO) :- (if N>0 then rd(18,S,!IO), (if S=0 then rd(16,P,!IO),wr(50,P,!IO),
    fetch(O,!IO),cpu(O,!IO),cpu_budget(N-1,!IO) else true) else true).
:- pred interrupt(int::in,io::di,io::uo) is det.
interrupt(Level,!IO) :- rd(17,F,!IO),rd(19,Bad,!IO),
    (if ((F>>8) /\ 7)<Level,Bad=0 then rd(16,P,!IO),push(4,P,!IO),push(2,F,!IO),
       bus_read((24+Level)*4,4,Handler,!IO),wr(16,Handler,!IO),wr(17,(F /\ 0xf8ff) \/ 0x2000 \/ (Level<<8),!IO),
       wr(18,0,!IO) else true).
frame(Pad,!IO) :- wr(30,Pad,!IO),scanlines(0,!IO),rd(22,F,!IO),wr(22,F+1,!IO),
    rd(vr+12,W,!IO),wr(23,(if W /\ 1=1 then 320 else 256),!IO).
:- pred scanlines(int::in,io::di,io::uo) is det.
scanlines(K,!IO) :- (if K<262 then Y=(K+224) rem 262,wr(33,Y,!IO),
    (if Y=224 then rd(28,St,!IO),wr(28,St \/ 0x88,!IO),rd(vr+1,IE,!IO),
        (if IE /\ 32 \= 0 then interrupt(6,!IO) else true)
     else if Y=0 then wr(28,0,!IO) else true),
    cpu_budget(44,!IO),
    (if Y<224 then draw_line(Y,!IO),rd(53,HC,!IO),
        (if HC=0 then rd(vr+10,Reload,!IO),wr(53,Reload,!IO),rd(vr,HE,!IO),
           (if HE /\ 16 \= 0 then interrupt(4,!IO) else true)
         else wr(53,HC-1,!IO))
     else rd(vr+10,Reload,!IO),wr(53,Reload,!IO)),
    rd(28,Active,!IO),wr(28,Active \/ 4,!IO),cpu_budget(11,!IO),rd(28,Blank,!IO),wr(28,Blank /\ 0xfffb,!IO),
    rd(41,Bus,!IO),rd(42,Run,!IO),
    (if Bus=0,Run=1 then (if Y=224 then rd(z+12,IFF,!IO),
       (if IFF=1 then rd(z+9,ZPC,!IO),zpush(ZPC,!IO),wr(z+9,56,!IO),wr(z+12,0,!IO),wr(z+11,0,!IO) else true)
       else true),zbudget(30,!IO) else true),
    samples((K*800)//262,((K+1)*800)//262,!IO),scanlines(K+1,!IO) else true).

% Z80 sound coprocessor. Registers follow the B,C,D,E,H,L,(HL),A encoding.
% The 68K and Z80 share only the sound RAM, the YM, PSG and banked bus window.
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

% 68000 block register transfers. In predecrement mode the register mask is
% reversed. In postincrement mode the final effective address takes precedence.
:- pred movem(int::in,int::in,int::in,io::di,io::uo) is det.
movem(O,M,N,!IO) :- fetch(Bits,!IO),S=(if O /\ 64=0 then 2 else 4),Load=(O>>10) /\ 1,
    (if M=3;M=4 then rd(8+N,Addr,!IO) else ea(M,N,S,Addr,!IO)),
    movem_regs(0,Bits,S,M,Load,Addr,End,!IO),
    (if M=3;M=4 then wr(8+N,End,!IO) else true).
:- pred movem_regs(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
movem_regs(I,B,S,M,L,A,End,!IO) :-
    (if I=16 then End=A else (if B /\ (1<<I)\=0 then
        (if M=4 then R=15-I,At=A-S,Next=At else R=I,At=A,Next=A+S),
        (if L=1 then bus_read(At,S,V,!IO),wr(R,signed(V,S),!IO) else rd(R,V,!IO),bus_write(At,S,V,!IO))
     else Next=A),movem_regs(I+1,B,S,M,L,Next,End,!IO)).
:- pred exchange(int::in,int::in,io::di,io::uo) is det.
exchange(A,B,!IO) :- rd(A,X,!IO),rd(B,Y,!IO),wr(B,X,!IO),wr(A,Y,!IO).
