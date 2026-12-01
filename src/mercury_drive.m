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
    "V = md_cart_byte((uint64_t)(uint32_t)I);").
:- func cart_le16(int) = int.
:- pragma foreign_proc("C", cart_le16(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = md_cart_le16((uint64_t)(uint32_t)I);").
:- func cart_le32(int) = int.
:- pragma foreign_proc("C", cart_le32(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = md_cart_le32((uint64_t)(uint32_t)I);").
:- func cart_sec_byte(int, int) = int.
:- pragma foreign_proc("C", cart_sec_byte(LBA::in, Off::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = md_cart_byte(((uint64_t)(uint32_t)LBA << 11) + (uint32_t)Off);").
:- func raw_byte(int, int) = int.
:- pragma foreign_proc("C", raw_byte(LBA::in, Off::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = md_raw_byte((uint32_t)LBA, (uint32_t)Off);").
:- func rom_size = int.
:- pragma foreign_proc("C", rom_size = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = (MR_Integer)md_rom_size;").
:- func hw_hint = int.          % the machine the host says the image is for, plus one; 0 when it leaves it to detect_hw
:- pragma foreign_proc("C", hw_hint = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = (MR_Integer)md_hw_hint();").
:- func toc_word(int) = int.
:- pragma foreign_proc("C", toc_word(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe],
    "V = (MR_Integer)md_toc_entry((uint32_t)I);").
:- pred dbg_pc(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", dbg_pc(C::in,P::in,IO0::di,IO::uo),
    [will_not_call_mercury,promise_pure,thread_safe], "MD_DBG_PC(C,P); IO = IO0;").
:- pred dbg_w(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", dbg_w(C::in,A::in,S::in,V::in,IO0::di,IO::uo),
    [will_not_call_mercury,promise_pure,thread_safe], "MD_DBG_W(C,A,S,V); IO = IO0;").
:- func sine(int) = int.
:- pragma foreign_proc("C", sine(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe], "V = md_sine[(unsigned)I & 1023];").

% Processors that run beside the main CPU on real hardware are handed to the host as tasks. par_begin
% starts task T with argument A; par_join waits until it has finished. A host without threads runs
% the task inside par_begin, so the result is the same either way: whatever a running task reads is
% only written after a par_join (see the video writes in sat_sh2_write), and nothing a task writes is
% read before one.
:- pred par_begin(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", par_begin(T::in,A::in,IO0::di,IO::uo),
    [may_call_mercury,promise_pure,thread_safe], "MD_PAR_BEGIN(T,A); IO = IO0;").
:- pred par_join(int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", par_join(T::in,IO0::di,IO::uo),
    [may_call_mercury,promise_pure,thread_safe], "MD_PAR_JOIN(T); IO = IO0;").
:- pragma foreign_export("C", task(in,in,di,uo), "md_task").
% Task 0: the Saturn video processor composes one display line.
:- pred task(int::in,int::in,io::di,io::uo) is det.
task(T,A,!IO) :- (if T=0 then sat_vdp2_line(A,!IO) else true).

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
:- func sat_ext = int.      sat_ext = 0x49900.
:- func sat_wram_h_hi = int. sat_wram_h_hi = 0x230000.
:- func sat_wram_l_hi = int. sat_wram_l_hi = 0x2b0000.
:- func sat_cart_ram = int.  sat_cart_ram = 0x390000.
:- func sat_bios_rom = int.  sat_bios_rom = 0x590000.
:- func sat_cache_ram(int) = int. sat_cache_ram(C) = 0x598000 + C*0x800.
:- func sat_cd_buf = int.    sat_cd_buf = 0x599000.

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

% A Master System / Game Gear header ("TMR SEGA") at H whose region nibble says Game Gear.
:- func gg_header(int) = int.
gg_header(H) = (if cart(H)=0x54,cart(H+1)=0x4d,cart(H+2)=0x52,cart(H+3)=0x20,cart(H+4)=0x53,cart(H+5)=0x45,
                   cart(H+6)=0x47,cart(H+7)=0x41,(cart(H+15)>>4)>=5,(cart(H+15)>>4)=<7 then 1 else 0).
% Hardware detection from Genesis, Sega CD, Sega 32X, and Sega Saturn headers.
:- func detect_hw = int.
:- func ga_hsum(int,int) = int.
ga_hsum(I,Acc) = (if I>0xbc then Acc else ga_hsum(I+1,Acc+cart(I))).
detect_hw = (
    if hw_hint>0 then hw_hint-1
    else if ng_is_cart=1 then 6
    else if cart(0)=0x53,cart(1)=0x45,cart(2)=0x47,cart(3)=0x41,cart(4)=0x20,
       cart(5)=0x53,cart(6)=0x45,cart(7)=0x47,cart(8)=0x41,cart(9)=0x53,
       cart(10)=0x41,cart(11)=0x54,cart(12)=0x55,cart(13)=0x52,cart(14)=0x4e
    then 3
    else if cd_boot_rom=1 then 1
    else if (cart(0)=0x53,cart(1)=0x45,cart(2)=0x47,cart(3)=0x41,
             cart(4)=0x44,cart(5)=0x49,cart(6)=0x53,cart(7)=0x43) ;
            (cart(0x100)=0x53,cart(0x101)=0x45,cart(0x102)=0x47,cart(0x103)=0x41,
             cart(0x105)=0x4d,cart(0x106)=0x45,cart(0x107)=0x47,cart(0x108)=0x41,cart(0x10a)=0x43,cart(0x10b)=0x44)
    then 1
    else if (cart(0x100)=0x53,cart(0x101)=0x45,cart(0x102)=0x47,cart(0x103)=0x41,
             cart(0x105)=0x33,cart(0x106)=0x32,cart(0x107)=0x58) ;
            (cart(0x3c0)=0x4d,cart(0x3c1)=0x41,cart(0x3c2)=0x52,cart(0x3c3)=0x53)
    then 2
    else if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30,cart(0x8004)=0x30,cart(0x8005)=0x31,
            cart(0x8008)=0x50,cart(0x8009)=0x4c,cart(0x800a)=0x41,cart(0x800b)=0x59,cart(0x800c)=0x53,
            cart(0x800d)=0x54,cart(0x800e)=0x41,cart(0x800f)=0x54,cart(0x8010)=0x49,cart(0x8011)=0x4f,cart(0x8012)=0x4e
    then 4
    else if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30,cart(0x8004)=0x30,cart(0x8005)=0x31,
            ng_ipl(cart32le(0x809e)*2048,cart32le(0x809e)*2048+int.min(cart32le(0x80a6),0x8000))=1
    then 6
    % a Game Boy Advance cartridge: the header's fixed byte, a branch at the entry point and the header's checksum
    else if cart(0xb2)=0x96,cart(3)=0xea,((0-ga_hsum(0xa0,0)-0x19) /\ 0xff)=cart(0xbd) then 8
    else if (gg_header(0x7ff0)=1 ; gg_header(0x3ff0)=1 ; gg_header(0x1ff0)=1) then 5
    % a Genesis cartridge that says so is one, whatever its other bytes look like
    else if cart(0x100)=0x53,cart(0x101)=0x45,cart(0x102)=0x47,cart(0x103)=0x41 then 0
    else if cart(0x101)=0x53,cart(0x102)=0x45,cart(0x103)=0x47,cart(0x104)=0x41 then 0
    % a Super NES cartridge: the header's checksum and its complement agree, it says which of the two layouts
    % it has, and it resets into the ROM. The header is at $7FC0 in the one layout and at $FFC0 in the other.
    else if sn_hdr(0x7fc0)=1,(cart(0x7fd5) /\ 0xef)=0x20 then 7
    else if sn_hdr(0xffc0)=1,(cart(0xffd5) /\ 0xef)=0x21 then 7
    else 0 ).
:- func sn_hdr(int) = int.
sn_hdr(H) = (if ((cart(H+0x1c) \/ (cart(H+0x1d)<<8)) `xor` (cart(H+0x1e) \/ (cart(H+0x1f)<<8)))=0xffff,cart(H+0x3d)>=0x80,rom_size>H+0x3f then 1 else 0).

% An image of a Sega CD's own boot ROM (its header calls its kind "BR"): the machine starts from it with
% no disc in the drive, on the hardware as it really is (see cdb_reset) rather than through the
% start-up the core does itself for a disc.
:- func cd_boot_rom = int.
cd_boot_rom = (if cart(0x100)=0x53,cart(0x101)=0x45,cart(0x102)=0x47,cart(0x103)=0x41,cart(0x180)=0x42,cart(0x181)=0x52 then 1 else 0).
reset(!IO) :-
    clear(0,audio+1600,!IO),
    clear(cd,cd+256,!IO),
    clear(sh(0),sh(0)+128,!IO),
    clear(x32,x32+128,!IO),
    clear(x32_cram,x32_cram+512,!IO),
    clear(sat,scsp_state+128,!IO),
    Hw=detect_hw, wr(55,Hw,!IO), wr(58,224,!IO),
    ( if Hw=1 then cd_reset(!IO)
      else if Hw=2 then x32_reset(!IO)
      else if Hw=3 then sat_reset(!IO)
      else if Hw=4 then ps_reset(!IO)
      else if Hw=5 then gg_reset(!IO)
      else if Hw=6 then ng_reset(!IO)
      else if Hw=7 then sn_reset(!IO)
      else if Hw=8 then ga_reset(!IO)
      else true ),
    ( if (Hw=3 ; Hw=4 ; Hw=5 ; Hw=7 ; Hw=8) then wr(18,1,!IO)
      else bus_read(0,4,SP,!IO), bus_read(4,4,PC,!IO), wr(15,SP,!IO),wr(16,PC,!IO),
           Boot=(if Hw=1 then cd_boot_rom else 0),
           Region=(if (Hw=0 ; Boot=1) then region_code else 0x80),
           wr(57,Region \/ (if Boot=1 then 0 else 0x20),!IO), wr(56,(Region>>6) /\ 1,!IO),      % (bit 5 clear: a CD unit is attached)
           wr(17,0x2700,!IO), wr(31,0x40,!IO),wr(vr+15,2,!IO),
           wr(psg+1,15,!IO),wr(psg+3,15,!IO),wr(psg+5,15,!IO),wr(psg+7,15,!IO),
           wr(psg+14,0x8000,!IO), fm_reset(0,!IO), wr(ym+534,262,!IO) ).

:- pred cd_reset(io::di,io::uo) is det.
cd_reset(!IO) :- ( if cd_boot_rom=1 then cdb_reset(!IO) else cd_reset_disc(!IO) ).
:- pred cd_reset_disc(io::di,io::uo) is det.
cd_reset_disc(!IO) :-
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
        ( if Hw=6 then ng_read(A,S,V,!IO)
          else if Hw=1,A<0x400000 then rd(cds+6,Boot,!IO), (if Boot=1 then cdb_main_mem_r(A,S,V,!IO) else cd_main_read(A,S,V,!IO))
          else if Hw=1,A>=0xa12000,A<0xa12030 then rd(cds+6,Boot,!IO), (if Boot=1 then cdb_main_r(A,S,V,!IO) else cd_ga_main_read(A,S,V,!IO))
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
              ( if P=4 then rd(28,T,!IO),wr(26,0,!IO),wr(28,T /\ 0xff9f,!IO),vdp_busy(Bz,!IO),
                  rd(vr+1,R1,!IO),rd(56,Pal,!IO),
                  W=T \/ 0x3600 \/ Bz \/ (if R1 /\ 64=0 then 8 else 0) \/ Pal
                else if P=0 then vdp_read(W,!IO)
                else if P=8 ; P=12 then hv_counter(W,!IO) else W=0xffff),
              (if S=1 then (if A /\ 1=0 then V=W>>8 else V=W /\ 255) else V=W)
          else if A=0xa10003 ; A=0xa10002 then
              rd(30,B,!IO),rd(31,O,!IO),rd(32,D,!IO),
              (if (O \/ (\ D)) /\ 64=0 then P=((B /\ 3) \/ ((B>>2) /\ 48)) `xor` 0x33
               else P=(B /\ 63) `xor` 63), BY=(P /\ (\ D)) \/ (O /\ D),
              V=(if S=1 then BY else (BY<<8) \/ BY)
          else if A=0xa10001 ; A=0xa10000 then
              rd(57,Reg,!IO),
              V=(if S=1 then Reg else (Reg<<8) \/ Reg)
          else if A=0xa10004 ; A=0xa10005 then V=(if S=1 then 0x7f else 0x7f7f)
          % the three ports' direction registers read back as written: a program started by another (a
          % cartridge of several games) tells from them that the machine has already been set up
          % (cell 32 is the first port's; cell 44 holds the second's in its low byte and the third's above it)
          else if A>=0xa10008,A<0xa1000e then
              rd(32,D1,!IO),rd(44,D23,!IO),
              Dir=(if A<0xa1000a then D1 else if A<0xa1000c then D23 /\ 255 else (D23>>8) /\ 255),
              V=(if S=1 then Dir else (Dir<<8) \/ Dir)
          else if A>=0xa00000,A<0xa02000 then rd(zram+(A /\ 8191),V,!IO)
          else if A>=0xa04000,A=<0xa04003 then rd(ym+512,V,!IO)
          else if A=0xa11100 then rd(41,G,!IO),V=(if G=0 then (if S=1 then 1 else 0x100) else 0)
          else if A=0xa11200 then rd(42,R,!IO),V=(if S=1 then R else (R<<8) \/ R)
          else V=0 ) ).

% HV counter. A line is 488 or 489 CPU cycles: 390 of active display, then horizontal blanking.
:- pred hv_counter(int::out,io::di,io::uo) is det.
hv_counter(W,!IO) :-
    rd(33,Y,!IO),rd(43,Slice,!IO),rd(52,Bal,!IO),rd(56,Pal,!IO),rd(vr+12,M,!IO),rd(vr+1,R1,!IO),
    P=int.max(0,int.min(487,Slice+signed(Bal,4))),
    (if M /\ 1=1 then I=(P*211)//488,H=(if I=<0xb6 then I else I-0xb7+0xe4)
     else I=(P*171)//488,H=(if I=<0x93 then I else I-0x94+0xe9)),
    (if Pal=0 then V=(if Y=<0xea then Y else Y-6)
     else if R1 /\ 8=0 then V=(if Y=<0x102 then Y else Y-0x39)
     else V=(if Y=<0x10a then Y else Y-0x39)),
    W=((V /\ 255)<<8) \/ (H /\ 255).

% Console region from the cartridge header: USA, then Japan, then Europe (PAL).
:- func region_bits(int,int) = int.
region_bits(I,Acc) = (if I=4 then Acc else region_bits(I+1,Acc \/ region_char(cart(0x1f0+I)))).
:- func region_char(int) = int.
region_char(C0) = R :- C=(if C0>=0x61,C0=<0x7a then C0-32 else C0),
    R=(if C=0x55 then 4 else if C=0x4a then 1 else if C=0x45 then 8 else if C=0x4b then 1
       else if C<16 then C else if C>=0x30,C=<0x39 then C-0x30
       else if C>=0x41,C=<0x46 then C-0x41+10 else 0).
:- func region_code = int.
region_code = R :- B=region_bits(0,0),
    R=(if B /\ 4 \= 0 then 0x80 else if B /\ 1 \= 0 then 0x00 else if B /\ 8 \= 0 then 0xc0
       else if B /\ 2 \= 0 then 0x40 else 0x80).

:- func cart_mars(int) = int.
cart_mars(I) = (if I=0 then 0x4d else if I=1 then 0x41 else if I=2 then 0x52 else 0x53).

:- pred bus_write(int::in,int::in,int::in,io::di,io::uo) is det.
bus_write(A0,S,V0,!IO) :-
    A=A0 /\ 0xffffff,V=V0 /\ mask(S),
    ( if S=4 then bus_write(A,2,V>>16,!IO),bus_write(A+2,2,V,!IO)
    else dbg_w(0,A,S,V,!IO),rd(55,Hw,!IO),
        ( if Hw=6 then ng_write(A,S,V,!IO)
          else if Hw=1,A<0x400000 then rd(cds+6,Boot,!IO), (if Boot=1 then cdb_main_mem_w(A,S,V,!IO) else cd_main_write(A,S,V,!IO))
          else if Hw=1,A>=0xa12000,A<0xa12030 then rd(cds+6,Boot,!IO), (if Boot=1 then cdb_main_w(A,S,V,!IO) else cd_ga_main_write(A,S,V,!IO))
          else if Hw=2,A>=0x840000,A<0x880000 then x32_68k_write_fb(A,S,V,!IO)
          else if Hw=2,A>=0xa15100,A<0xa15400 then x32_68k_reg_write(A,S,V,!IO)
          else if A>=0xe00000 then
              (if S=1 then wr(ram+(A /\ 65535),V,!IO)
               else wr(ram+(A /\ 65535),V>>8,!IO),wr(ram+((A+1) /\ 65535),V /\ 255,!IO))
          else if A>=0xc00000,A<0xe00000 then
              P=A /\ 0x1f,W=(if S=1 then (V<<8) \/ V else V),
              ( if P<4 then vdp_data(W,!IO) else if P<8 then vdp_control(W,!IO)
                else if P>=0x10,P=<0x17 then psg_write(V /\ 255,!IO) else true)
          else if A=0xa10003 ; A=0xa10002 then wr(31,V /\ 127,!IO)
          else if A=0xa10009 ; A=0xa10008 then wr(32,V /\ 255,!IO)
          else if A=0xa1000b ; A=0xa1000a then rd(44,D23,!IO),wr(44,(D23 /\ 0xff00) \/ (V /\ 255),!IO)
          else if A=0xa1000d ; A=0xa1000c then rd(44,D23,!IO),wr(44,(D23 /\ 255) \/ ((V /\ 255)<<8),!IO)
          else if A=0xa11100 then wr(41,(if V=0 then 0 else 1),!IO)
          else if A=0xa11200 then wr(42,(if V=0 then 0 else 1),!IO),
              (if V=0 then clear(z,z+41,!IO),wr(z+10,65535,!IO) else true)
          else if A>=0xa00000,A<0xa02000 then wr(zram+(A /\ 8191),(if S=2 then V>>8 else V),!IO)
          else if A>=0xa04000,A=<0xa04003 then
              rd(43,Slice,!IO),rd(52,Bal,!IO),fm_time(Line,_,_,!IO),
              wr(ym+544,int.min(Line,int.max(0,Slice+signed(Bal,4))*7*(Line//3420)),!IO),
              ym_write(A /\ 3,V /\ 255,!IO)
          else true ) ).

% Unified CPU bus interface selecting Main 68000 (Cpu=0) or Sega CD Sub-CPU (Cpu=1).
:- pred cpu_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
cpu_read(Cpu,A,S,V,!IO) :- bus_time(Cpu,S,!IO),
    (if Cpu=0 then bus_read(A,S,V,!IO) else sub_read(A,S,V,!IO)).
:- pred cpu_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cpu_write(Cpu,A,S,V,!IO) :- bus_time(Cpu,S,!IO),
    (if Cpu=0 then bus_write(A,S,V,!IO) else sub_write(A,S,V,!IO)).
% A bus cycle is four clocks. Cell Base+46 adds them up over an instruction.
:- pred bus_time(int::in,int::in,io::di,io::uo) is det.
bus_time(Cpu,S,!IO) :- N=(if S=4 then 8 else 4), Base=cpu_base(Cpu),
    rd(Base+52,C,!IO), wr(Base+52,C+N,!IO), rd(Base+46,W,!IO), wr(Base+46,W+N,!IO).
% Cell Base+52 is the CPU's cycle balance: negative while it still has time to run in this slice.
:- pred cyc(int::in,int::in,io::di,io::uo) is det.
cyc(Cpu,N,!IO) :- Base=cpu_base(Cpu),rd(Base+52,C,!IO),wr(Base+52,C+N,!IO).
% A 68000 instruction takes its own time, from Motorola's tables (the same for the main processor, the Sega
% CD's second one and the Saturn's sound processor). Cell Base+47 holds what
% the instruction reported about its run (branch taken, shift count, registers moved, multiply or
% divide time), Base+48 is set when it ended in an exception, whose time the stacking already gave.
:- pred m68k_settle(int::in,int::in,io::di,io::uo) is det.
m68k_settle(Cpu,O,!IO) :-
    Base=cpu_base(Cpu), rd(Base+48,Exc,!IO),
    ( if Exc=0 then rd(Base+46,W,!IO), rd(Base+47,X,!IO), cyc(Cpu,m68k_time(O,X)-W,!IO) else true ).
% Time to work out an operand's address and fetch it (L=1 for a long operand).
:- func ea_time(int,int,int) = int.
ea_time(M,R,L) = (if M<2 then 0 else if M<4 then 4+4*L else if M=4 then 6+4*L else if M=5 then 8+4*L
    else if M=6 then 10+4*L else if R=0 then 8+4*L else if R=1 then 12+4*L else if R=2 then 8+4*L
    else if R=3 then 10+4*L else 4+4*L).
:- func move_dst_time(int,int,int) = int.
move_dst_time(M,R,L) = (if M<2 then 0 else if M<5 then 4+4*L else if M=5 then 8+4*L else if M=6 then 10+4*L
    else if R=0 then 8+4*L else 12+4*L).
:- func lea_time(int,int) = int.
lea_time(M,R) = (if M=2 then 4 else if M=5 then 8 else if M=6 then 12 else if R=0 then 8 else if R=1 then 12
    else if R=2 then 8 else 12).
:- func jmp_time(int,int) = int.
jmp_time(M,R) = (if M=2 then 8 else if M=5 then 10 else if M=6 then 14 else if R=0 then 10 else if R=1 then 12
    else if R=2 then 10 else 14).
:- func movem_time(int,int) = int.
movem_time(M,R) = (if M<5 then 8 else if M=5 then 12 else if M=6 then 14 else if R=0 then 12 else if R=1 then 16
    else if R=2 then 12 else 14).
:- func m68k_time(int,int) = int.
m68k_time(O,X) = T :-
    G=O>>12, R=(O>>9) /\ 7, M=(O>>3) /\ 7, N=O /\ 7, Q=(O>>6) /\ 3, Op=(O>>6) /\ 7, L=(if Q=2 then 1 else 0),
    Quick=(if (M<2 ; (M=7,N=4)) then 2 else 0),
    ( if G=0 then
        ( if (O /\ 0x100)\=0 then
            ( if M=1 then T=(if (O /\ 0x40)=0 then 16 else 24)
              else if M=0 then T=(if Q=0 then 6 else if Q=2 then 8+2*X else 6+2*X)
              else T=(if Q=0 then 4 else 8)+ea_time(M,N,0) )
          else if R=4 then
            ( if M=0 then T=(if Q=0 then 10 else if Q=2 then 12+2*X else 10+2*X)
              else T=(if Q=0 then 8 else 12)+ea_time(M,N,0) )
          else if (M=7,N=4) then T=20
          else if M=0 then T=(if L=0 then 8 else if R=6 then 14 else 16)
          else if R=6 then T=8+4*L+ea_time(M,N,L)
          else T=12+8*L+ea_time(M,N,L) )
      else if G<4 then Lm=(if G=2 then 1 else 0), T=4+ea_time(M,N,Lm)+move_dst_time(Op,R,Lm)
      else if G=4 then
        ( if (O /\ 0x100)\=0 then T=(if Q=3 then lea_time(M,N) else 10+ea_time(M,N,0))
          else if R<4 then
            ( if Q=3 then T=(if R=0 then (if M=0 then 6 else 8+ea_time(M,N,0)) else 12+ea_time(M,N,0))
              else if M=0 then T=4+2*L else T=8+4*L+ea_time(M,N,L) )
          else if R=4 then
            ( if Q=0 then T=(if M=0 then 6 else 8+ea_time(M,N,0))
              else if Q=1 then T=(if M=0 then 4 else lea_time(M,N)+8)
              else if M=0 then T=4
              else T=movem_time(M,N)+X*(if Q=3 then 8 else 4) )
          else if R=5 then
            ( if Q=3 then T=(if M=0 then 4 else 10+ea_time(M,N,0)) else T=4+ea_time(M,N,L) )
          else if R=6 then T=movem_time(M,N)+4+X*(if Q=3 then 8 else 4)
          else if Q=2 then T=jmp_time(M,N)+8
          else if Q=3 then T=jmp_time(M,N)
          else if M=2 then T=16 else if M=3 then T=12
          else if O=0x4e70 then T=132 else if O=0x4e73 then T=20 else if O=0x4e75 then T=16 else if O=0x4e77 then T=20
          else T=4 )
      else if G=5 then
        ( if Q=3 then
            ( if M=1 then T=(if X=1 then 12 else if X=2 then 14 else 10)
              else if M=0 then T=4+2*X else T=8+ea_time(M,N,0) )
          else if M=0 then T=4+4*L else if M=1 then T=8 else T=8+4*L+ea_time(M,N,L) )
      else if G=6 then T=(if ((O>>8) /\ 15)=1 then 18 else if X=1 then 10 else if (O /\ 255)=0 then 12 else 8)
      else if G=7 then T=4
      else if G=14 then T=(if Q=3 then 8+ea_time(M,N,0) else 6+2*L+2*X)
      else if Q=3 then
        ( if (G=8 ; G=12) then T=X+ea_time(M,N,0)
          else if G=11 then T=6+ea_time(M,N,(if Op=7 then 1 else 0))
          else if Op=3 then T=8+ea_time(M,N,0) else T=6+Quick+ea_time(M,N,1) )
      else if Op>=4,M<2,(G=9 ; G=13) then T=(if M=0 then 4+4*L else 18+12*L)
      else if Op=4,M<2,(G=8 ; G=12) then T=(if M=0 then 6 else 18)
      else if G=12,(Op=5 ; Op=6),M<2 then T=6
      else if G=11,Op>=4 then T=(if M=1 then 12+8*L else if M=0 then 4+4*L else 8+4*L+ea_time(M,N,L))
      else if G=11 then T=4+2*L+ea_time(M,N,L)
      else if Op<4 then T=(if L=1 then 6+Quick else 4)+ea_time(M,N,L)
      else T=8+4*L+ea_time(M,N,L) ).
% Multiply: 38 clocks and two more for every 1 in the multiplier (unsigned) or every change between
% neighbouring bits of it (signed). Divide: the processor's shift-and-subtract loop, step by step.
:- func bits16(int) = int.
bits16(V) = (if V=0 then 0 else (V /\ 1)+bits16(V>>1)).
:- func divu_time(int,int) = int.
divu_time(A,B) = (if (A>>16)>=B then 10 else 2*divu_steps(0,A,B<<16,38)).
:- func divu_steps(int,int,int,int) = int.
divu_steps(I,A,HB,T) = (if I=15 then T else
    (if (A /\ 0x80000000)\=0 then divu_steps(I+1,((A<<1)-HB) /\ 0xffffffff,HB,T)
     else (if ((A<<1) /\ 0xffffffff)>=HB then divu_steps(I+1,((A<<1)-HB) /\ 0xffffffff,HB,T+1)
           else divu_steps(I+1,(A<<1) /\ 0xffffffff,HB,T+2)))).
:- func divs_time(int,int) = int.
divs_time(A,B) = T :- AA=(if A<0 then 0-A else A), AB=(if B<0 then 0-B else B), T0=6+(if A<0 then 1 else 0),
    ( if (AA>>16)>=AB then T=2*(T0+2)
      else T=2*(T0+55+(if B>=0 then (if A>=0 then -1 else 1) else 0)+divs_zeros(0,AA//AB,0)) ).
:- func divs_zeros(int,int,int) = int.
divs_zeros(I,Q,N) = (if I=15 then N else divs_zeros(I+1,Q<<1,N+(if (Q /\ 0x8000)=0 then 1 else 0))).
:- pred vdp_control(int::in,io::di,io::uo) is det.
% A command is two words, and each takes effect as it arrives: the first gives the low 14 bits of the
% address and the low two of the code at once, keeping the top address bits of the last complete
% command (cell 27) and the rest of the code; the second gives those. A program may send only a first
% word to move within the 16 KB it last addressed, and write its data straight after.
vdp_control(W,!IO) :-
    rd(26,P,!IO),
    ( if P=0 then
        ( if W /\ 0xc000=0x8000 then R=(W>>8) /\ 31,wr(vr+R,W /\ 255,!IO) else wr(26,1,!IO) ),
        rd(27,Top,!IO),rd(25,C0,!IO),
        wr(24,(Top /\ 0xc000) \/ (W /\ 0x3fff),!IO),wr(25,(C0 /\ 0x3c) \/ ((W>>14) /\ 3),!IO)
      else rd(24,A0,!IO),rd(25,C0,!IO),Top=(W /\ 3)<<14,
        A=Top \/ (A0 /\ 0x3fff),C=(C0 /\ 3) \/ ((W>>2) /\ 0x3c),
        wr(27,Top,!IO),wr(24,A,!IO),wr(25,C,!IO),wr(26,0,!IO),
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
    vdp_advance(A,!IO),
    rd(54,FillPend,!IO),
    (if FillPend=1,Code=1 then
        wr(54,0,!IO),
        rd(vr+19,N0,!IO),rd(vr+20,N1,!IO),N=(N1<<8) \/ N0,
        Count=(if N=0 then 65536 else N),
        rd(24,CurA,!IO),rd(vr+15,Step,!IO),
        vdp_dma_fill_loop(Count,CurA,(V>>8) /\ 255,Step,EndA,!IO),
        wr(24,EndA,!IO),wr(vr+19,0,!IO),wr(vr+20,0,!IO),vdp_busy_from(2,Count,!IO)
     else if FillPend=1 then wr(54,0,!IO)      % (data for another memory begins the fill too; video memory is left alone)
     else true).
:- pred vdp_dma_fill_loop(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
vdp_dma_fill_loop(K,A,Byte,Step,EndA,!IO) :-
    (if K>0 then wr(vram+(A `xor` 1),Byte,!IO),
        vdp_dma_fill_loop(K-1,(A+Step) /\ 65535,Byte,Step,EndA,!IO)
     else EndA=A).
:- pred vdp_dma_copy_loop(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
vdp_dma_copy_loop(K,Src,Dst,Step,EndDst,!IO) :-
    (if K>0 then rd(vram+(Src `xor` 1),B,!IO), wr(vram+(Dst `xor` 1),B,!IO),
        vdp_dma_copy_loop(K-1,(Src+1) /\ 65535,(Dst+Step) /\ 65535,Step,EndDst,!IO)
     else EndDst=Dst).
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
        Count0=(if N=0 then 65536 else N),
        % From a Sega CD's word RAM the data comes one bus cycle late: the first word of the destination is
        % not this transfer's, the rest follow shifted by one, and the last source word is never written.
        rd(55,HwD,!IO), (if HwD=1 then rd(cds+6,BootD,!IO) else BootD=0),
        ( if BootD=1,(H /\ 0x70)=0x10 then rd(24,Ad0,!IO), vdp_advance(Ad0,!IO), Count=Count0-1 else Count=Count0 ),
        dma_words(Count,Src<<1,!IO),
        rd(28,DSt,!IO),rd(vr+12,DW,!IO),
        cyc(0,Count*(if (DSt /\ 8 \= 0 ; En /\ 64=0) then (if DW /\ 1=1 then 5 else 6)
                     else (if DW /\ 1=1 then 54 else 61)),!IO),
        End=Src+Count0,wr(vr+21,End /\ 255,!IO),wr(vr+22,(End>>8) /\ 255,!IO),
        wr(vr+19,0,!IO),wr(vr+20,0,!IO)
     else if (H /\ 0xc0)=0x80,En /\ 16 \= 0 then wr(54,1,!IO)
     else if (H /\ 0xc0)=0xc0,En /\ 16 \= 0 then
        rd(vr+21,L,!IO),rd(vr+22,M,!IO),rd(vr+19,N0,!IO),rd(vr+20,N1,!IO),
        rd(24,Dst,!IO),rd(vr+15,Step,!IO),N=(N1<<8) \/ N0,
        Count=(if N=0 then 65536 else N),
        vdp_dma_copy_loop(Count,(M<<8) \/ L,Dst,Step,EndDst,!IO),
        wr(24,EndDst,!IO),wr(vr+19,0,!IO),wr(vr+20,0,!IO),vdp_busy_from(3,Count,!IO)
     else true).
% A fill or a copy inside video memory is done at once here, but the chip goes about it a number of bytes
% a line while the 68000 runs on, and says it is busy (status bit 1) until it has finished: programs
% wait for that, and clearing all 64 KB takes over a frame. vr+64 is what is left, in bytes times a line's
% 488 clocks, as of clock vr+65 of this line; vr+66 is 2 for a fill, 3 for a copy.
:- pred vdp_busy_from(int::in,int::in,io::di,io::uo) is det.
vdp_busy_from(Kind,Count,!IO) :-
    rd(43,Slice,!IO),rd(52,Bal,!IO),wr(vr+64,Count*488,!IO),wr(vr+65,max(0,Slice+signed(Bal,4)),!IO),wr(vr+66,Kind,!IO).
:- pred vdp_fill_rate(int::out,io::di,io::uo) is det.
vdp_fill_rate(Rate,!IO) :-
    rd(28,St,!IO),rd(vr+1,R1,!IO),rd(vr+12,Mode,!IO),rd(vr+66,Kind,!IO),Wide=Mode /\ 1,
    ( if (St /\ 8 \= 0 ; R1 /\ 64=0) then Rate=(if Kind=3 then (if Wide=1 then 102 else 83) else if Wide=1 then 204 else 166)
      else Rate=(if Kind=3 then (if Wide=1 then 9 else 8) else if Wide=1 then 17 else 15) ).
% What is left of it at the 68000's present clock, and at the end of a line.
:- pred vdp_busy(int::out,io::di,io::uo) is det.
vdp_busy(Busy,!IO) :-
    rd(vr+64,Left,!IO),rd(54,Pend,!IO),
    ( if Pend=1 then Busy=2      % (a fill that has not been given its data yet)
      else if Left=0 then Busy=0
      else
        rd(43,Slice,!IO),rd(52,Bal,!IO),rd(vr+65,From,!IO),vdp_fill_rate(Rate,!IO),
        Busy=(if Left>Rate*max(0,Slice+signed(Bal,4)-From) then 2 else 0) ).
:- pred vdp_busy_line(io::di,io::uo) is det.
vdp_busy_line(!IO) :-
    rd(vr+64,Left,!IO),
    ( if Left=0 then true
      else
        rd(vr+65,From,!IO),vdp_fill_rate(Rate,!IO),
        wr(vr+64,max(0,Left-Rate*max(0,488-From)),!IO),wr(vr+65,max(0,From-488),!IO) ).
:- pred dma_words(int::in,int::in,io::di,io::uo) is det.
dma_words(N,A,!IO) :- (if N>0 then
    % 68K-to-VDP DMA reads the cartridge, Sega CD Word-RAM, or work RAM bus.
    AA=A /\ 0xffffff, rd(55,Hw,!IO),
    (if Hw=1,AA<0x400000 then bus_read(AA,2,W,!IO)
     else if AA<0x400000 then W=(cart(AA)<<8) \/ cart((A+1) /\ 0xffffff)
     else if AA>=0xe00000 then bus_read(AA,2,W,!IO) else W=0),
    vdp_data(W,!IO),dma_words(N-1,A+2,!IO) else true).

% Parameterized 68000 decoder/executor (Cpu=0 Main, Cpu=1 Sega CD Sub-CPU or Saturn sound CPU).
% An operand is a 32-bit bus address or, from regtag upward, a register cell of that CPU.
:- func regtag = int.
regtag = 0x100000000.
:- func m32(int) = int.
m32(V) = V /\ 0xffffffff.
:- pred fetch(int::in,int::out,io::di,io::uo) is det.
fetch(Cpu,V,!IO) :- Base=cpu_base(Cpu),rd(Base+16,P,!IO),cpu_read(Cpu,P,2,V,!IO),wr(Base+16,P+2,!IO).
:- pred fetchlong(int::in,int::out,io::di,io::uo) is det.
fetchlong(Cpu,V,!IO) :- fetch(Cpu,H,!IO),fetch(Cpu,L,!IO),V=(H<<16) \/ L.
:- pred index_addr(int::in,int::in,int::out,io::di,io::uo) is det.
index_addr(Cpu,BaseAddr,A,!IO) :- Base=cpu_base(Cpu),fetch(Cpu,E,!IO),rd(Base+((E>>12) /\ 15),X,!IO),
    I=(if E /\ 2048=0 then signed(X,2) else signed(X,4)),A=m32(BaseAddr+I+signed(E,1)).
:- pred ea(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ea(Cpu,M,R,S,E,!IO) :- Base=cpu_base(Cpu),
    ( if M<2 then E=regtag+(M<<3)+R
    else if M<7 then rd(Base+8+R,B,!IO),Step=(if R=7,S=1 then 2 else S),
        ( if M=2 then E=B
          else if M=3 then E=B,wr(Base+8+R,B+Step,!IO)
          else if M=4 then E=m32(B-Step),wr(Base+8+R,B-Step,!IO)
          else if M=5 then fetch(Cpu,D,!IO),E=m32(B+signed(D,2))
          else index_addr(Cpu,B,E,!IO))
    else if R=0 then fetch(Cpu,D,!IO),E=m32(signed(D,2))
    else if R=1 then fetchlong(Cpu,D,!IO),E=D
    else if R=2 then rd(Base+16,P,!IO),fetch(Cpu,D,!IO),E=m32(P+signed(D,2))
    else if R=3 then rd(Base+16,P,!IO),index_addr(Cpu,P,E,!IO)
    else (if S=4 then fetchlong(Cpu,D,!IO) else fetch(Cpu,D,!IO)),wr(Base+49,D,!IO),E=regtag+49 ).
:- pred src(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
src(Cpu,E,S,V,!IO) :-
    (if E>=regtag then rd(cpu_base(Cpu)+E-regtag,T,!IO),V=T /\ mask(S)
     else cpu_read(Cpu,E,S,V,!IO)).
:- pred dst(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dst(Cpu,E,S,V,!IO) :-
    (if E>=regtag then R=cpu_base(Cpu)+E-regtag,rd(R,T,!IO),
        wr(R,(T /\ (\ mask(S))) \/ (V /\ mask(S)),!IO)
     else cpu_write(Cpu,E,S,V,!IO)).
:- pred operand(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
operand(Cpu,O,S,E,V,!IO) :- ea(Cpu,(O>>3) /\ 7,O /\ 7,S,E,!IO),src(Cpu,E,S,V,!IO).
:- func nz(int,int) = int.
nz(S,V) = (if V /\ mask(S)=0 then 4 else if V /\ signbit(S) \= 0 then 8 else 0).
:- pred flags(int::in,int::in,int::in,io::di,io::uo) is det.
flags(Cpu,S,V,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfff0) \/ nz(S,V),!IO).
% Carry and overflow of V = A+B(+x) or V = A-B(-x), from the operand and result sign bits.
:- pred mathflags(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
mathflags(Cpu,Sub,S,A0,B0,V0,X,!IO) :-
    Base=cpu_base(Cpu),Mk=mask(S),A=A0 /\ Mk,B=B0 /\ Mk,V=V0 /\ Mk,NA=Mk `xor` A,
    ( if Sub=1 then Cy=(NA /\ B) \/ (V /\ NA) \/ (B /\ V), O=(A `xor` B) /\ (A `xor` V)
      else Cy=(A /\ B) \/ ((Mk `xor` V) /\ (A \/ B)), O=(Mk `xor` (A `xor` B)) /\ (A `xor` V) ),
    C=(if Cy /\ signbit(S) \= 0 then 1 else 0),
    OV=(if O /\ signbit(S) \= 0 then 2 else 0),rd(Base+17,F,!IO),
    XF=(if X=1 then C<<4 else F /\ 16),
    wr(Base+17,(F /\ 0xffe0) \/ XF \/ nz(S,V) \/ OV \/ C,!IO).
% Extended arithmetic leaves Z alone for a zero result and clears it otherwise.
:- pred xmathflags(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
xmathflags(Cpu,Sub,S,A,B,V,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F0,!IO),
    mathflags(Cpu,Sub,S,A,B,V,1,!IO),rd(Base+17,F1,!IO),
    wr(Base+17,(F1 /\ 0xfffb) \/ (if V /\ mask(S)=0 then F0 /\ 4 else 0),!IO).
:- pred cond(int::in,int::in,int::out,io::di,io::uo) is det.
cond(Cpu,K,T,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),C=F /\ 1,V=(F>>1) /\ 1,Z=(F>>2) /\ 1,N=(F>>3) /\ 1,
    (if K<2 then T=1-K else
      (if K<4 then Pos=1-(C \/ Z) else if K<6 then Pos=1-C
       else if K<8 then Pos=1-Z else if K<10 then Pos=1-V
       else if K<12 then Pos=1-N else if K<14 then Pos=1-(N `xor` V)
       else Pos=1-(Z \/ (N `xor` V))),T=Pos `xor` (K /\ 1)).
:- pred push(int::in,int::in,int::in,io::di,io::uo) is det.
push(Cpu,S,V,!IO) :- Base=cpu_base(Cpu),rd(Base+15,P,!IO),wr(Base+15,P-S,!IO),cpu_write(Cpu,m32(P-S),S,V,!IO).
:- pred pop(int::in,int::in,int::out,io::di,io::uo) is det.
pop(Cpu,S,V,!IO) :- Base=cpu_base(Cpu),rd(Base+15,P,!IO),cpu_read(Cpu,P,S,V,!IO),wr(Base+15,P+S,!IO).
% SR writes keep only implemented bits and swap A7 with the inactive stack pointer on a mode change.
:- pred set_sr(int::in,int::in,io::di,io::uo) is det.
set_sr(Cpu,New0,!IO) :- Base=cpu_base(Cpu),New=New0 /\ 0xa71f,rd(Base+17,Old,!IO),
    (if (Old `xor` New) /\ 0x2000 \= 0 then exchange(Base+15,Base+51,!IO) else true),
    wr(Base+17,New,!IO).
:- pred exception(int::in,int::in,io::di,io::uo) is det.
exception(Cpu,Vec,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),wr(Base+48,1,!IO),
    set_sr(Cpu,(F /\ 0x7fff) \/ 0x2000,!IO),
    rd(Base+16,P,!IO),push(Cpu,4,P,!IO),push(Cpu,2,F,!IO),
    cpu_read(Cpu,Vec*4,4,H,!IO),wr(Base+16,H,!IO),cyc(Cpu,10,!IO).
% Illegal, line-A, line-F and privilege exceptions stack the address of the offending opcode.
% Cells 38..40 count them and keep the last address and vector for diagnostics.
:- pred illegal(int::in,int::in,io::di,io::uo) is det.
illegal(Cpu,Vec,!IO) :- Base=cpu_base(Cpu),rd(Base+50,P,!IO),wr(Base+16,P,!IO),
    rd(38,K,!IO),wr(38,K+1,!IO),wr(39,P,!IO),wr(40,Vec,!IO),exception(Cpu,Vec,!IO).

:- pred cpu(int::in,int::in,io::di,io::uo) is det.
cpu(Cpu,O,!IO) :-
    Base=cpu_base(Cpu),G=O>>12,R=(O>>9) /\ 7,M=(O>>3) /\ 7,N=O /\ 7,Q=(O>>6) /\ 3,
    ( if G=0 then cpu0(Cpu,O,R,M,N,Q,!IO)
    else if G<4 then
        S=(if G=1 then 1 else if G=2 then 4 else 2), operand(Cpu,O,S,_,V,!IO),
        DM=(O>>6) /\ 7,
        (if DM=1 then wr(Base+8+R,signed(V,S),!IO)
         else ea(Cpu,DM,R,S,E,!IO),dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO))
    else if G=4 then misc(Cpu,O,M,N,R,Q,!IO)
    else if G=5 then
        (if Q=3 then K=(O>>8) /\ 15,cond(Cpu,K,T,!IO),wr(Base+47,T,!IO),
            (if M=1 then rd(Base+16,P,!IO),fetch(Cpu,D,!IO),
                (if T=0 then rd(Base+N,V,!IO),New=(V-1) /\ 65535,dst(Cpu,regtag+N,2,New,!IO),
                    (if New\=65535 then wr(Base+16,P+signed(D,2),!IO) else wr(Base+47,2,!IO)) else true)
             else ea(Cpu,M,N,1,E,!IO),dst(Cpu,E,1,(if T=1 then 255 else 0),!IO))
         else B=(if R=0 then 8 else R),S=(if M=1 then 4 else siz(Q)),
            operand(Cpu,O,S,E,A,!IO),Sub=(O>>8) /\ 1,V=(if Sub=1 then A-B else A+B),
            dst(Cpu,E,S,V,!IO),(if M=1 then true else mathflags(Cpu,Sub,S,A,B,V,1,!IO)))
    else if G=6 then rd(Base+16,P,!IO),K=(O>>8) /\ 15,
        (if O /\ 255=0 then fetch(Cpu,D,!IO),Off=signed(D,2) else Off=signed(O,1)),
        (if K=1 then rd(Base+16,Ret,!IO),push(Cpu,4,Ret,!IO),wr(Base+16,P+Off,!IO)
         else cond(Cpu,K,T,!IO),wr(Base+47,T,!IO),(if T=1 then wr(Base+16,P+Off,!IO) else true))
    else if G=7 then
        (if O /\ 0x100=0 then V=signed(O,1),wr(Base+R,V,!IO),flags(Cpu,4,V,!IO) else illegal(Cpu,4,!IO))
    else if G=10 then illegal(Cpu,10,!IO)
    else if G=15 then illegal(Cpu,11,!IO)
    else if G=14 then shifts(Cpu,O,R,N,Q,!IO)
    else arith(Cpu,O,G,R,M,N,Q,!IO) ).

% Group 0: bit operations, MOVEP and immediate arithmetic/logic.
:- pred cpu0(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cpu0(Cpu,O,R,M,N,Q,!IO) :- Base=cpu_base(Cpu),
    ( if O /\ 0x100 \= 0 then
        (if M=1 then movep(Cpu,O,R,N,!IO) else rd(Base+R,BN,!IO),bitop(Cpu,M,N,Q,BN,!IO))
      else if R=4 then fetch(Cpu,BN,!IO),bitop(Cpu,M,N,Q,BN,!IO)
      else if (O=0x003c ; O=0x023c ; O=0x0a3c) then fetch(Cpu,I,!IO),rd(Base+17,F,!IO),
        V=(if O=0x003c then F \/ I else if O=0x023c then F /\ I else F `xor` I),
        wr(Base+17,(F /\ 0xff00) \/ (V /\ 31),!IO)
      else if (O=0x007c ; O=0x027c ; O=0x0a7c) then rd(Base+17,F,!IO),
        (if F /\ 0x2000=0 then illegal(Cpu,8,!IO)
         else fetch(Cpu,I,!IO),
            set_sr(Cpu,(if O=0x007c then F \/ I else if O=0x027c then F /\ I else F `xor` I),!IO))
      else if (R=7 ; Q=3) then illegal(Cpu,4,!IO)
      else S=siz(Q),(if S=4 then fetchlong(Cpu,B,!IO) else fetch(Cpu,B0,!IO),B=B0 /\ mask(S)),
        operand(Cpu,O,S,E,A,!IO),
        (if R=0 then V=A \/ B,dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO)
         else if R=1 then V=A /\ B,dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO)
         else if R=5 then V=A `xor` B,dst(Cpu,E,S,V,!IO),flags(Cpu,S,V,!IO)
         else if R=2 then V=A-B,dst(Cpu,E,S,V,!IO),mathflags(Cpu,1,S,A,B,V,1,!IO)
         else if R=3 then V=A+B,dst(Cpu,E,S,V,!IO),mathflags(Cpu,0,S,A,B,V,1,!IO)
         else mathflags(Cpu,1,S,A,B,A-B,0,!IO)) ).
:- pred bitop(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
bitop(Cpu,M,N,Q,BN,!IO) :- Base=cpu_base(Cpu),
    S=(if M=0 then 4 else 1),ea(Cpu,M,N,S,E,!IO),src(Cpu,E,S,A,!IO),Bit=1<<(BN /\ (S*8-1)),
    wr(Base+47,(if (BN /\ (S*8-1))>=16 then 1 else 0),!IO),
    rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfffb) \/ (if A /\ Bit=0 then 4 else 0),!IO),
    (if Q=1 then dst(Cpu,E,S,A `xor` Bit,!IO) else if Q=2 then dst(Cpu,E,S,A /\ (\ Bit),!IO)
     else if Q=3 then dst(Cpu,E,S,A \/ Bit,!IO) else true).
:- pred movep(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
movep(Cpu,O,R,N,!IO) :- Base=cpu_base(Cpu),
    fetch(Cpu,D,!IO),rd(Base+8+N,AN,!IO),A=m32(AN+signed(D,2)),
    ( if O /\ 0x80=0 then
        cpu_read(Cpu,A,1,B0,!IO),cpu_read(Cpu,m32(A+2),1,B1,!IO),
        ( if O /\ 0x40=0 then rd(Base+R,Old,!IO),wr(Base+R,(Old /\ 0xffff0000) \/ (B0<<8) \/ B1,!IO)
          else cpu_read(Cpu,m32(A+4),1,B2,!IO),cpu_read(Cpu,m32(A+6),1,B3,!IO),
            wr(Base+R,(B0<<24) \/ (B1<<16) \/ (B2<<8) \/ B3,!IO) )
      else rd(Base+R,V,!IO),
        ( if O /\ 0x40=0 then cpu_write(Cpu,A,1,(V>>8) /\ 255,!IO),cpu_write(Cpu,m32(A+2),1,V /\ 255,!IO)
          else cpu_write(Cpu,A,1,(V>>24) /\ 255,!IO),cpu_write(Cpu,m32(A+2),1,(V>>16) /\ 255,!IO),
            cpu_write(Cpu,m32(A+4),1,(V>>8) /\ 255,!IO),cpu_write(Cpu,m32(A+6),1,V /\ 255,!IO) ) ).

% Groups 8, 9, B, C and D: OR/DIV/SBCD, SUB, CMP/EOR, AND/MUL/ABCD/EXG and ADD.
:- pred arith(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
arith(Cpu,O,G,R,M,N,Q,!IO) :- Base=cpu_base(Cpu),Op=(O>>6) /\ 7,
    ( if Q=3 then
        ( if (G=8 ; G=12) then operand(Cpu,O,2,_,B,!IO),rd(Base+R,A,!IO),
            ( if G=12 then V=(if Op=7 then signed(A,2)*signed(B,2) else (A /\ 65535)*B),
                wr(Base+R,V,!IO),flags(Cpu,4,V,!IO),
                wr(Base+47,38+2*bits16((if Op=7 then (B `xor` (B<<1)) /\ 0xffff else B)),!IO)
              else if B=0 then rd(Base+17,F,!IO),wr(Base+17,F /\ 0xfffe,!IO),exception(Cpu,5,!IO)
              else if Op=7 then SA=signed(A,4),SB=signed(B,2),wr(Base+47,divs_time(SA,SB),!IO),
                ( if SA= -0x80000000,SB= -1 then wr(Base+R,0,!IO),flags(Cpu,2,0,!IO)
                  else D=SA//SB,Rem=SA rem SB,
                    (if (D< -32768 ; D>32767) then rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfffe) \/ 10,!IO)
                     else wr(Base+R,((Rem /\ 65535)<<16) \/ (D /\ 65535),!IO),flags(Cpu,2,D,!IO)) )
              else D=A//B,Rem=A rem B,wr(Base+47,divu_time(A,B),!IO),
                (if D>65535 then rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xfffe) \/ 10,!IO)
                 else wr(Base+R,(Rem<<16) \/ D,!IO),flags(Cpu,2,D,!IO)) )
          else S=(if Op=3 then 2 else 4),operand(Cpu,O,S,_,B0,!IO),B=signed(B0,S),rd(Base+8+R,A,!IO),
            (if G=11 then mathflags(Cpu,1,4,A,B,A-B,0,!IO)
             else wr(Base+8+R,(if G=9 then A-B else A+B),!IO)) )
      else if Op>=4,M<2,(G=9 ; G=13) then
        S=siz(Q),Sub=(if G=9 then 1 else 0),
        (if M=0 then E1=regtag+N,E2=regtag+R else ea(Cpu,4,N,S,E1,!IO),ea(Cpu,4,R,S,E2,!IO)),
        src(Cpu,E1,S,B,!IO),src(Cpu,E2,S,A,!IO),
        rd(Base+17,F0,!IO),XB=(F0>>4) /\ 1,
        V=(if Sub=1 then A-B-XB else A+B+XB),
        dst(Cpu,E2,S,V,!IO),xmathflags(Cpu,Sub,S,A,B,V,!IO)
      else if Op>=4,M=1,G=11 then
        S=siz(Q),ea(Cpu,3,N,S,E1,!IO),src(Cpu,E1,S,B,!IO),
        ea(Cpu,3,R,S,E2,!IO),src(Cpu,E2,S,A,!IO),mathflags(Cpu,1,S,A,B,A-B,0,!IO)
      else if Op=4,M<2,(G=8 ; G=12) then
        (if M=0 then E1=regtag+N,E2=regtag+R else ea(Cpu,4,N,1,E1,!IO),ea(Cpu,4,R,1,E2,!IO)),
        src(Cpu,E1,1,B,!IO),src(Cpu,E2,1,A,!IO),
        rd(Base+17,F0,!IO),XB=(F0>>4) /\ 1,
        bcd((if G=12 then 0 else 1),A,B,XB,VR,C,OV),dst(Cpu,E2,1,VR,!IO),
        wr(Base+17,(F0 /\ 0xffe0) \/ (C<<4) \/ (if VR /\ 0x80 \= 0 then 8 else 0)
            \/ (if VR=0 then F0 /\ 4 else 0) \/ (OV<<1) \/ C,!IO)
      else if G=12,Op=5,M=0 then exchange(Base+R,Base+N,!IO)
      else if G=12,Op=5,M=1 then exchange(Base+8+R,Base+8+N,!IO)
      else if G=12,Op=6,M=1 then exchange(Base+R,Base+8+N,!IO)
      else S=siz(Q),operand(Cpu,O,S,E,EA,!IO),DR=regtag+R,src(Cpu,DR,S,D,!IO),
        (if Op<4 then A=D,B=EA,Dest=DR else A=EA,B=D,Dest=E),
        (if G=8 then V=A \/ B,dst(Cpu,Dest,S,V,!IO),flags(Cpu,S,V,!IO)
         else if G=12 then V=A /\ B,dst(Cpu,Dest,S,V,!IO),flags(Cpu,S,V,!IO)
         else if G=11,Op>=4 then V=A `xor` B,dst(Cpu,Dest,S,V,!IO),flags(Cpu,S,V,!IO)
         else if G=11 then mathflags(Cpu,1,S,A,B,A-B,0,!IO)
         else Sub=(if G=9 then 1 else 0),V=(if Sub=1 then A-B else A+B),
              dst(Cpu,Dest,S,V,!IO),mathflags(Cpu,Sub,S,A,B,V,1,!IO)) ).

% Packed-decimal add (Sub=0: A+B+X) and subtract (Sub=1: A-B-X): a binary result plus a
% per-nibble correction, with carry and overflow taken from the corrected result.
:- pred bcd(int::in,int::in,int::in,int::in,int::out,int::out,int::out) is det.
bcd(Sub,A,B,X,RR,C,V) :-
    ( if Sub=0 then SS=(A+B+X) /\ 255,NS=SS `xor` 255,
        BC=((A /\ B) \/ (NS /\ A) \/ (NS /\ B)) /\ 0x88,
        DC=(((SS+0x66) `xor` SS) /\ 0x110)>>1,
        CD=(BC \/ DC) /\ 255,Corf=(CD-(CD>>2)) /\ 255,
        RR=(SS+Corf) /\ 255,
        C=((BC \/ (SS /\ (RR `xor` 255)))>>7) /\ 1,
        V=((NS /\ RR)>>7) /\ 1
      else DD=(A-B-X) /\ 255,NA=(A `xor` 255) /\ 255,
        BC=((NA /\ B) \/ (DD /\ NA) \/ (DD /\ B)) /\ 0x88,
        Corf=BC-(BC>>2),
        RR=(DD-Corf) /\ 255,
        C=((BC \/ ((DD `xor` 255) /\ RR))>>7) /\ 1,
        V=((DD /\ (RR `xor` 255))>>7) /\ 1 ).

% Group 4: miscellaneous.
:- pred misc(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
misc(Cpu,O,M,N,R,Q,!IO) :- Base=cpu_base(Cpu),
    ( if O /\ 0x100 \= 0 then
        ( if Q=3 then ea(Cpu,M,N,4,E,!IO),wr(Base+8+R,E,!IO)
          else if Q=2 then operand(Cpu,O,2,_,B0,!IO),rd(Base+R,A0,!IO),A=signed(A0,2),B=signed(B0,2),
            rd(Base+17,F,!IO),F1=(F /\ 0xfff8) \/ (if A=0 then 4 else 0),
            (if (A<0 ; A>B) then wr(Base+17,(F1 /\ 0xfff7) \/ (if A<0 then 8 else 0),!IO),exception(Cpu,6,!IO)
             else wr(Base+17,F1,!IO))
          else illegal(Cpu,4,!IO) )
      else if R=0 then
        ( if Q=3 then ea(Cpu,M,N,2,E,!IO),rd(Base+17,F,!IO),dst(Cpu,E,2,F,!IO)
          else S=siz(Q),operand(Cpu,O,S,E,V,!IO),rd(Base+17,F0,!IO),
            Res=0-V-((F0>>4) /\ 1),dst(Cpu,E,S,Res,!IO),xmathflags(Cpu,1,S,0,V,Res,!IO) )
      else if R=1 then
        (if Q=3 then illegal(Cpu,4,!IO) else ea(Cpu,M,N,siz(Q),E,!IO),dst(Cpu,E,siz(Q),0,!IO),flags(Cpu,siz(Q),0,!IO))
      else if R=2 then
        ( if Q=3 then operand(Cpu,O,2,_,C,!IO),rd(Base+17,F,!IO),wr(Base+17,(F /\ 0xff00) \/ (C /\ 31),!IO)
          else S=siz(Q),operand(Cpu,O,S,E,V,!IO),dst(Cpu,E,S,0-V,!IO),mathflags(Cpu,1,S,0,V,0-V,1,!IO) )
      else if R=3 then
        ( if Q=3 then rd(Base+17,F,!IO),
            (if F /\ 0x2000=0 then illegal(Cpu,8,!IO) else operand(Cpu,O,2,_,V,!IO),set_sr(Cpu,V,!IO))
          else S=siz(Q),operand(Cpu,O,S,E,V,!IO),dst(Cpu,E,S,\ V,!IO),flags(Cpu,S,\ V,!IO) )
      else if R=4 then
        ( if Q=0 then operand(Cpu,O,1,E,A,!IO),rd(Base+17,F0,!IO),
            bcd(1,0,A,(F0>>4) /\ 1,VR,C,OV),dst(Cpu,E,1,VR,!IO),
            wr(Base+17,(F0 /\ 0xffe0) \/ (C<<4) \/ (if VR /\ 0x80 \= 0 then 8 else 0)
                \/ (if VR=0 then F0 /\ 4 else 0) \/ (OV<<1) \/ C,!IO)
          else if Q=1 then
            (if M=0 then rd(Base+N,A,!IO),V=m32((A<<16) \/ (A>>16)),wr(Base+N,V,!IO),flags(Cpu,4,V,!IO)
             else ea(Cpu,M,N,4,E,!IO),push(Cpu,4,E,!IO))
          else if M=0 then S=(if Q=2 then 2 else 4),rd(Base+N,A,!IO),V=signed(A,S//2),
            dst(Cpu,regtag+N,S,V,!IO),flags(Cpu,S,V,!IO)
          else movem(Cpu,O,M,N,!IO) )
      else if R=5 then
        ( if O=0x4afc then illegal(Cpu,4,!IO)
          else if Q=3 then ea(Cpu,M,N,1,E,!IO),src(Cpu,E,1,V,!IO),flags(Cpu,1,V,!IO),
            % The Mega Drive bus does not complete the write half of a TAS cycle to memory.
            (if (E>=regtag ; Cpu=1) then dst(Cpu,E,1,V \/ 0x80,!IO) else true)
          else operand(Cpu,O,siz(Q),_,V,!IO),flags(Cpu,siz(Q),V,!IO) )
      else if R=6 then (if Q>=2 then movem(Cpu,O,M,N,!IO) else illegal(Cpu,4,!IO))
      else if Q=2 then ea(Cpu,M,N,4,E,!IO),rd(Base+16,P,!IO),push(Cpu,4,P,!IO),wr(Base+16,E,!IO)
      else if Q=3 then ea(Cpu,M,N,4,E,!IO),wr(Base+16,E,!IO)
      else if Q=0 then illegal(Cpu,4,!IO)
      else if M<2 then exception(Cpu,32+(O /\ 15),!IO)
      else if M=2 then fetch(Cpu,D,!IO),rd(Base+8+N,Old,!IO),push(Cpu,4,Old,!IO),rd(Base+15,SP,!IO),
        wr(Base+8+N,SP,!IO),wr(Base+15,SP+signed(D,2),!IO)
      else if M=3 then rd(Base+8+N,SP,!IO),wr(Base+15,SP,!IO),pop(Cpu,4,Old,!IO),wr(Base+8+N,Old,!IO)
      else if (M=4 ; M=5) then rd(Base+17,F,!IO),
        (if F /\ 0x2000=0 then illegal(Cpu,8,!IO)
         else if M=4 then rd(Base+8+N,A,!IO),wr(Base+51,A,!IO) else rd(Base+51,A,!IO),wr(Base+8+N,A,!IO))
      else if O=0x4e71 then true
      else if (O=0x4e70 ; O=0x4e72 ; O=0x4e73) then rd(Base+17,F,!IO),
        (if F /\ 0x2000=0 then illegal(Cpu,8,!IO)
         else if O=0x4e70 then true
         else if O=0x4e72 then fetch(Cpu,I,!IO),set_sr(Cpu,I,!IO),wr(Base+18,1,!IO)
         else pop(Cpu,2,NF,!IO),pop(Cpu,4,P,!IO),wr(Base+16,P,!IO),set_sr(Cpu,NF,!IO))
      else if O=0x4e75 then pop(Cpu,4,P,!IO),wr(Base+16,P,!IO)
      else if O=0x4e76 then rd(Base+17,F,!IO),(if F /\ 2 \= 0 then exception(Cpu,7,!IO) else true)
      else if O=0x4e77 then pop(Cpu,2,C,!IO),pop(Cpu,4,P,!IO),rd(Base+17,F,!IO),
        wr(Base+17,(F /\ 0xff00) \/ (C /\ 31),!IO),wr(Base+16,P,!IO)
      else illegal(Cpu,4,!IO) ).
:- pred shifts(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
shifts(Cpu,O,R,N,Q,!IO) :- Base=cpu_base(Cpu),
    (if Q=3 then operand(Cpu,O,2,E,A,!IO),S=2,K=(O>>9) /\ 3,Count=1
     else S=siz(Q),E=regtag+N,src(Cpu,E,S,A,!IO),K=(O>>3) /\ 3,
          (if O /\ 32=0 then Count=(if R=0 then 8 else R) else rd(Base+R,C0,!IO),Count=C0 /\ 63),
          wr(Base+47,Count,!IO)),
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
       shift_n(N-1,Dir,K,S,B,(if K=2 then Carry else if K=3 then X else Carry),Carry,O1,V,C,XF,OV)).

% Mode 5 renderer. The priority cell also records the first opaque sprite
% pixel, independently of whether a high-priority tile covers that sprite.
:- func table_dim(int) = int.
table_dim(V) = (if V /\ 3=1 then 64 else if V /\ 3=3 then 128 else 32).
:- pred draw_line(int::in,int::in,io::di,io::uo) is det.
draw_line(Y,PB,!IO) :- rd(vr+7,B,!IO),rd(palette+(B /\ 63),BG,!IO),
    fill_line(PB,PB+320,BG \/ 0xff000000,!IO),rd(vr+1,D,!IO),
    (if D /\ 64 \= 0 then rd(vr+12,M,!IO),W=(if M /\ 1=1 then 320 else 256),
        tile_line(Y,PB,W,!IO),sprite_line(0,0,Y,PB,W,0,0,!IO) else true).
:- pred fill_line(int::in,int::in,int::in,io::di,io::uo) is det.
fill_line(I,End,C,!IO) :- (if I<End then wr(fb+I,C,!IO),wr(layers+I,0,!IO),
    fill_line(I+1,End,C,!IO) else true).
:- pred tile_line(int::in,int::in,int::in,io::di,io::uo) is det.
tile_line(Y,PB,W,!IO) :-
    rd(vr+16,PS,!IO),NW=table_dim(PS),NH=table_dim(PS>>4),
    rd(vr+13,HB,!IO),rd(vr+11,Mode,!IO),SC=Mode /\ 3,
    HS=((HB /\ 63)<<10)+(if SC=3 then 4*Y else if SC=2 then 4*(Y /\ 0xf8) else 0),
    vrword(HS,SA,!IO),vrword(HS+2,SB,!IO),rd(vsram,VA,!IO),rd(vsram+1,VB,!IO),
    rd(vr+4,B,!IO),plane_line(0,W,PB,0-SB,Y+VB,NW,NH,(B /\ 7)<<13,1,!IO),
    rd(vr+2,A,!IO),rd(vr+17,WH,!IO),rd(vr+18,WV,!IO),
    (if (WV /\ 128=0,Y<(WV /\ 31)*8; WV /\ 128 \= 0,Y>=(WV /\ 31)*8) then
        window_line(0,W,Y,PB,W,!IO)
     else Cut=int.min(W,(WH /\ 31)*16),
        (if WH /\ 128=0 then window_line(0,Cut,Y,PB,W,!IO),
            plane_line(Cut,W,PB,0-SA,Y+VA,NW,NH,(A /\ 56)<<10,2,!IO)
         else plane_line(0,Cut,PB,0-SA,Y+VA,NW,NH,(A /\ 56)<<10,2,!IO),
            window_line(Cut,W,Y,PB,W,!IO))).
:- pred window_line(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
window_line(X,End,Y,PB,W,!IO) :- rd(vr+3,R,!IO),
    (if W=320 then NW=64,Base=(R /\ 60)<<10 else NW=32,Base=(R /\ 62)<<10),
    plane_line(X,End,PB,0,Y,NW,32,Base,2,!IO).
:- pred plane_line(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
plane_line(X,End,PB,Scroll,SY,NW,NH,Base,Order,!IO) :-
    (if X<End then SX=X+Scroll,Col=(SX>>3) /\ (NW-1),Row=(SY>>3) /\ (NH-1),
        vrword(Base+((Row*NW+Col)<<1),Tile,!IO),
        In=SX /\ 7,Width=int.min(8-In,End-X),
        (TY=(if Tile /\ 4096=0 then SY /\ 7 else 7-(SY /\ 7)),
             Addr=((Tile /\ 2047)<<5)+TY*4,Pr=Order+(if Tile /\ 32768=0 then 0 else 3),
             pal_pixels(0,Width,In,PB+X,Addr,(Tile>>13 /\ 3)<<4,Tile /\ 2048,Pr,0,!IO)),
        plane_line(X+Width,End,PB,Scroll,SY,NW,NH,Base,Order,!IO) else true).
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
:- pred sprite_line(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sprite_line(I,Seen,Y,PB,W,Count,Dots,!IO) :- Limit=(if W=320 then 80 else 64),
    (if Seen<Limit,I<Limit then rd(vr+5,B,!IO),Base=((B /\ (if W=320 then 126 else 127))<<9)+8*I,
        vrword(Base,Y0,!IO),vrword(Base+2,SL,!IO),WT=((SL>>10) /\ 3)+1,HT=((SL>>8) /\ 3)+1,
        DY=Y-((Y0 /\ 511)-128),
        (if DY>=0,DY<HT*8 then C=Count+1,N=Dots+WT*8,
            (if C>Limit//4 then rd(28,St,!IO),wr(28,St \/ 64,!IO)
             else if Dots<W then vrword(Base+4,T,!IO),vrword(Base+6,X0,!IO),X=(X0 /\ 511)-128,
                 TY=(if T /\ 4096=0 then DY else HT*8-1-DY),
                 sprite_cols(0,WT,HT,X,PB,int.min(W,X+W-Dots),TY,T,!IO) else true)
         else C=Count,N=Dots),
        Link=SL /\ 127,(if Link=0 then true else sprite_line(Link,Seen+1,Y,PB,W,C,N,!IO))
     else true).
:- pred sprite_cols(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sprite_cols(I,WT,HT,X,PB,W,TY,T,!IO) :- (if I<WT then SX=X+I*8,
    Left=int.max(0,0-SX),Right=int.min(8,W-SX),Flip=T /\ 2048,
    (if Left<Right then Col=(if Flip=0 then I else WT-1-I),
        A=(((T /\ 2047)+Col*HT+(TY>>3))*32)+(TY /\ 7)*4,
        Pr=(if T /\ 32768=0 then 3 else 6),
        pal_pixels(0,Right-Left,Left,PB+SX+Left,A,(T>>13 /\ 3)<<4,Flip,Pr,1,!IO) else true),
    sprite_cols(I+1,WT,HT,X,PB,W,TY,T,!IO) else true).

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

% Yamaha YM2612 FM synthesizer: six channels of four operators. The chip makes one sample for every
% 144 of its clocks; a sample runs the channels in turn and the envelopes move on every third sample.
% Operator cells at ops+Ch*32+I*6, I being the operator number less one: phase (20 bits), envelope
% attenuation (0 loudest, 1023 silent), envelope stage (4 attack, 3 decay, 2 sustain, 1 release,
% 0 off), key, SSG inversion. Channel cells at ops+Ch*32+24: operator 1's last two outputs, the
% sample held back for the next one, block and f-number. ym+520.. holds what belongs to the chip.
:- func fm(int) = int.
:- pragma foreign_proc("C", fm(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe], "V = md_fm[I];").
:- func fm_level = int.   fm_level = 1024.
:- func fm_eginc = int.   fm_eginc = 7680.
:- func fm_egrow = int.   fm_egrow = 7832.
:- func fm_egshift = int. fm_egshift = 7960.
:- func fm_detune = int.  fm_detune = 8088.
:- func fm_vib = int.     fm_vib = 8344.
:- func fm_keycode = int. fm_keycode = 8408.
:- func fm_lfo = int.     fm_lfo = 8424.
:- func fm_trem = int.    fm_trem = 8432.
:- func fm_sustain = int. fm_sustain = 8436.
:- pred ym_write(int::in,int::in,io::di,io::uo) is det.
ym_write(P,B,!IO) :-
    ( if P /\ 1=0 then wr(45,B \/ ((P>>1)<<8),!IO)      % one address latch for both halves of the chip
      else rd(45,Adr,!IO), R=Adr /\ 255, Bank=Adr>>8,
        ( if Bank=1,R<0x30 then true
          else
            % A stream of samples is written several times a line: what was there plays up to this moment.
            ( if (R=0x2a ; R=0x2b) then rd(ym+544,Now,!IO), fm_run_to(Now,!IO) else true ),
            wr(ym+Bank*256+R,B,!IO),
            ( if R=0x27 then
                rd(ym+512,St0,!IO),
                St1=(if (B /\ 0x10) \= 0 then St0 /\ (\ 1) else St0),
                St2=(if (B /\ 0x20) \= 0 then St1 /\ (\ 2) else St1),
                wr(ym+512,St2,!IO)
              else if R=0x28 then
                ( if B /\ 3<3 then Ch=(B /\ 3)+(if B /\ 4=0 then 0 else 3),
                    fm_key(Ch,0,(B>>4) /\ 1,!IO), fm_key(Ch,1,(B>>5) /\ 1,!IO),
                    fm_key(Ch,2,(B>>6) /\ 1,!IO), fm_key(Ch,3,(B>>7) /\ 1,!IO)
                  else true )
              else if R=0x22 then
                ( if (B /\ 8)=0 then wr(ym+527,0,!IO), wr(ym+528,0,!IO) else true )
              else if R>=0xa0,R<0xb0,(R /\ 3)<3 then
                % The high byte waits in a latch until the low byte is written.
                ( if R<0xa4 then rd(ym+523,Hi,!IO), wr(ops+((R /\ 3)+Bank*3)*32+27,(Hi<<8) \/ B,!IO)
                  else if R<0xa8 then wr(ym+523,B /\ 0x3f,!IO)
                  else if Bank=1 then true
                  else if R<0xac then rd(ym+524,Hi3,!IO), Slot=R /\ 3,
                    wr(ym+520+(if Slot=0 then 2 else Slot-1),(Hi3<<8) \/ B,!IO)
                  else wr(ym+524,B /\ 0x3f,!IO) )
              else if R>=0x80,R<0x90,(R /\ 3)<3 then
                Ch8=(R /\ 3)+Bank*3, Sl=(R>>2) /\ 3, I8=(if Sl=1 then 2 else if Sl=2 then 1 else Sl),
                A8=ops+Ch8*32+I8*6, rd(A8+1,Vol,!IO), rd(A8+2,Stage,!IO),
                ( if Stage=3,Vol>=fm(fm_sustain+(B>>4)) then wr(A8+2,2,!IO) else true )
              else true ) ) ).
:- pred ym_tick(io::di,io::uo) is det.
ym_tick(!IO) :-
    rd(ym+0x27,Ctrl,!IO),
    (if (Ctrl /\ 3) \= 0 then
        rd(ym+512,St0,!IO),
        (if (Ctrl /\ 1) \= 0 then
            rd(ym+0x24,TAl,!IO), rd(ym+0x25,TAh,!IO),
            TA=((TAl<<2) \/ (TAh /\ 3)),
            PerA=int.max(1,(1024-TA)*187735),
            rd(ym+513,AccA0,!IO), AccA=AccA0+635556,
            (if AccA>=PerA then
                wr(ym+513,AccA rem PerA,!IO),
                St1=(if (Ctrl /\ 4) \= 0 then St0 \/ 1 else St0)
             else wr(ym+513,AccA,!IO), St1=St0)
         else St1=St0),
        (if (Ctrl /\ 2) \= 0 then
            rd(ym+0x26,TB,!IO), PerB=int.max(1,(256-TB)*3003750),
            rd(ym+514,AccB0,!IO), AccB=AccB0+635556,
            (if AccB>=PerB then
                wr(ym+514,AccB rem PerB,!IO),
                St2=(if (Ctrl /\ 8) \= 0 then St1 \/ 2 else St1)
             else wr(ym+514,AccB,!IO), St2=St1)
         else St2=St1),
        wr(ym+512,St2,!IO)
     else true).
:- pred fm_reg(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
fm_reg(Ch,I,R,V,!IO) :- rd(ym+(Ch//3)*256+(Ch rem 3)+R+(if I=1 then 8 else if I=2 then 4 else I*4),V,!IO).
% Block and f-number of an operator and the key code made from them. The third channel can give its
% first three operators a pitch each.
:- pred fm_pitch(int::in,int::in,int::out,int::out,io::di,io::uo) is det.
fm_pitch(Ch,I,BF,KC,!IO) :-
    rd(ym+0x27,Mode,!IO),
    ( if Ch=2,I<3,(Mode /\ 0xc0)\=0 then rd(ym+520+I,BF,!IO) else rd(ops+Ch*32+27,BF,!IO) ),
    KC=((BF>>11)<<2) \/ fm(fm_keycode+((BF>>7) /\ 15)).
:- func fm_rate(int) = int.
fm_rate(R) = (if R=0 then 0 else 32+2*R).
% Start of a note: with the attack rate at its limit the envelope is at once fully open.
:- pred fm_attack(int::in,int::in,io::di,io::uo) is det.
fm_attack(Ch,I,!IO) :-
    A=ops+Ch*32+I*6, fm_reg(Ch,I,0x50,AR,!IO), fm_reg(Ch,I,0x80,SLRR,!IO), fm_pitch(Ch,I,_,KC,!IO),
    rd(A+1,Vol,!IO), After=(if (SLRR>>4)=0 then 2 else 3),
    ( if fm_rate(AR /\ 31)+(KC>>(3-(AR>>6)))<94 then wr(A+2,(if Vol=<0 then After else 4),!IO)
      else wr(A+1,0,!IO), wr(A+2,After,!IO) ).
:- pred fm_key(int::in,int::in,int::in,io::di,io::uo) is det.
fm_key(Ch,I,On,!IO) :-
    A=ops+Ch*32+I*6, rd(A+3,Old,!IO), wr(A+3,On,!IO),
    ( if On=1,Old=0 then wr(A,0,!IO), wr(A+4,0,!IO), fm_attack(Ch,I,!IO)
      else if On=0,Old=1 then
        rd(A+2,St,!IO),
        ( if St>1 then
            fm_reg(Ch,I,0x90,SSG,!IO),
            ( if (SSG /\ 8)\=0 then
                rd(A+1,Vol,!IO), rd(A+4,Inv,!IO),
                V1=(if (Inv `xor` (SSG /\ 4))\=0 then (0x200-Vol) /\ 0x3ff else Vol),
                ( if V1>=0x200 then wr(A+1,1023,!IO), wr(A+2,0,!IO) else wr(A+1,V1,!IO), wr(A+2,1,!IO) )
              else wr(A+2,1,!IO) )
          else true )
      else true ).
% SSG envelopes repeat or hold when the attenuation passes half way; looked at before every sample.
:- pred fm_ssg(int::in,io::di,io::uo) is det.
fm_ssg(N,!IO) :- (if N<24 then Ch=N//4, I=N rem 4,
    fm_reg(Ch,I,0x90,SSG,!IO),
    ( if (SSG /\ 8)\=0 then
        A=ops+Ch*32+I*6, rd(A+1,Vol,!IO), rd(A+2,St,!IO),
        ( if Vol>=0x200,St>1 then
            ( if (SSG /\ 1)\=0 then
                (if (SSG /\ 2)\=0 then wr(A+4,4,!IO) else true),
                rd(A+4,Inv,!IO),
                (if St\=4,(Inv `xor` (SSG /\ 4))=0 then wr(A+1,1023,!IO) else true)
              else
                (if (SSG /\ 2)\=0 then rd(A+4,Inv0,!IO), wr(A+4,Inv0 `xor` 4,!IO) else wr(A,0,!IO)),
                (if St\=4 then fm_attack(Ch,I,!IO) else true) )
          else true )
      else true ),
    fm_ssg(N+1,!IO) else true).
% One envelope step for every operator. Cnt is the envelope counter; a rate acts when the counter's low
% bits (as many as its shift) are clear, by the amount its row gives for this phase of the cycle.
:- pred fm_eg(int::in,int::in,io::di,io::uo) is det.
fm_eg(N,Cnt,!IO) :- (if N<24 then Ch=N//4, I=N rem 4, A=ops+Ch*32+I*6, rd(A+2,St,!IO),
    ( if St=0 then true else
        fm_pitch(Ch,I,_,KC,!IO), fm_reg(Ch,I,0x50,AR,!IO), KSR=KC>>(3-(AR>>6)),
        ( if St=4 then Rate0=fm_rate(AR /\ 31)
          else if St=3 then fm_reg(Ch,I,0x60,DR,!IO), Rate0=fm_rate(DR /\ 31)
          else if St=2 then fm_reg(Ch,I,0x70,SR,!IO), Rate0=fm_rate(SR /\ 31)
          else fm_reg(Ch,I,0x80,RR,!IO), Rate0=34+((RR /\ 15)<<2) ),
        Rate=Rate0+KSR,
        ( if St=4,Rate>=94 then true else
            Sh=fm(fm_egshift+Rate),
            ( if (Cnt /\ ((1<<Sh)-1))=0 then
                Inc=fm(fm_eginc+fm(fm_egrow+Rate)+((Cnt>>Sh) /\ 7)),
                rd(A+1,Vol,!IO), fm_reg(Ch,I,0x90,SSG,!IO), fm_reg(Ch,I,0x80,SLRR,!IO),
                ( if St=4 then V=Vol+(((\ Vol)*Inc)>>4),
                    ( if V=<0 then wr(A+1,0,!IO), wr(A+2,(if (SLRR>>4)=0 then 2 else 3),!IO) else wr(A+1,V,!IO) )
                  else if (SSG /\ 8)\=0 then
                    V=(if Vol<0x200 then Vol+4*Inc else Vol),
                    ( if St=1 then (if V>=0x200 then wr(A+1,1023,!IO), wr(A+2,0,!IO) else wr(A+1,V,!IO))
                      else wr(A+1,V,!IO), (if St=3,V>=fm(fm_sustain+(SLRR>>4)) then wr(A+2,2,!IO) else true) )
                  else V=Vol+Inc,
                    ( if St=3 then wr(A+1,V,!IO), (if V>=fm(fm_sustain+(SLRR>>4)) then wr(A+2,2,!IO) else true)
                      else if St=2 then wr(A+1,int.min(V,1023),!IO)
                      else (if V>=1023 then wr(A+1,1023,!IO), wr(A+2,0,!IO) else wr(A+1,V,!IO)) ) )
              else true ) ) ),
    fm_eg(N+1,Cnt,!IO) else true).
% Attenuation of an operator: envelope (turned over while an SSG envelope is inverted), total level, tremolo.
:- pred fm_att(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
fm_att(Ch,I,AM,Att,!IO) :-
    A=ops+Ch*32+I*6, rd(A+1,Vol,!IO), rd(A+2,St,!IO), rd(A+4,Inv,!IO),
    fm_reg(Ch,I,0x40,TL,!IO), fm_reg(Ch,I,0x90,SSG,!IO), fm_reg(Ch,I,0x60,DR,!IO),
    Lev=(if (SSG /\ 8)\=0,(Inv `xor` (SSG /\ 4))\=0,St>1 then (0x200-Vol) /\ 0x3ff else Vol),
    Att=Lev+((TL /\ 127)<<3)+(if (DR /\ 128)\=0 then AM else 0).
% Operator output for a place on the sine and an attenuation. Operators that feed the output give
% nine bits to the chip's converter.
:- func fm_wave(int,int,int) = int.
fm_wave(Idx,Att,Carrier) = V :- P=(Att<<3)+fm(Idx /\ 1023),
    ( if Att>=832 ; P>=6656 then V=0 else W=fm(fm_level+P), V=(if Carrier=1 then W /\ (\ 31) else W) ).
% Vibrato: what the low-frequency oscillator adds to the f-number at one of its 32 steps.
:- func fm_vibrato(int,int,int) = int.
fm_vibrato(Fn,Depth,Step) = (if (Step /\ 16)=0 then V else 0-V) :-
    V=fm_vib_bits(0,(Fn>>4) /\ 0x7f,fm_vib+Depth*8+(if (Step /\ 8)=0 then Step /\ 7 else 7-(Step /\ 7)),0).
:- func fm_vib_bits(int,int,int,int) = int.
fm_vib_bits(B,Bits,At,Acc) = (if B=7 then Acc else
    fm_vib_bits(B+1,Bits,At,Acc+(if ((Bits>>B) /\ 1)=1 then fm(At)>>(6-B) else 0))).
:- pred fm_advance(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
fm_advance(Ch,I,Depth,Step,!IO) :-
    fm_pitch(Ch,I,BF,KC,!IO), fm_reg(Ch,I,0x30,DM,!IO),
    Fn=BF /\ 0x7ff, Vib=(if Depth=0 then 0 else fm_vibrato(Fn,Depth,Step)),
    FC=((((Fn<<1)+Vib) /\ 0xfff)<<(BF>>11))>>2,
    F2=(FC+fm(fm_detune+((DM>>4) /\ 7)*32+KC)) /\ 0x1ffff, Mul=DM /\ 15,
    A=ops+Ch*32+I*6, rd(A,P,!IO), wr(A,(P+(if Mul=0 then F2>>1 else F2*Mul)) /\ 0xfffff,!IO).
% One sample of a channel. Operators are worked in the chip's order 1, 3, 2, 4, so where operator 2
% feeds operator 3 the sample is one late.
:- pred fm_channel(int::in,int::out,io::di,io::uo) is det.
fm_channel(Ch,Out,!IO) :-
    C=ops+Ch*32, Base=(Ch//3)*256+(Ch rem 3),
    rd(ym+Base+0xb0,AF,!IO), Alg=AF /\ 7, FB=(AF>>3) /\ 7,
    rd(ym+Base+0xb4,LR,!IO), rd(ym+528,Cnt,!IO),
    AM=(if Cnt<64 then (Cnt `xor` 63)<<1 else (Cnt /\ 63)<<1)>>fm(fm_trem+((LR>>4) /\ 3)),
    rd(C+24,Old0,!IO), rd(C+25,Old1,!IO), rd(C+26,Mem0,!IO), Held=signed(Mem0,4),
    fm_att(Ch,0,AM,E1,!IO), rd(C,P1,!IO),
    Fb=(if FB=0 then 0 else (signed(Old0,4)+signed(Old1,4))>>(10-FB)),
    O1=fm_wave((P1>>10)+Fb,E1,(if Alg=7 then 1 else 0)),
    wr(C+24,Old1,!IO), wr(C+25,O1 /\ 0xffffffff,!IO),
    fm_att(Ch,2,AM,E3,!IO), rd(C+12,P3,!IO),
    In3=(if (Alg<3 ; Alg=5) then Held else 0),
    O3=fm_wave((P3>>10)+(In3>>1),E3,(if Alg>=5 then 1 else 0)),
    fm_att(Ch,1,AM,E2,!IO), rd(C+6,P2,!IO),
    In2=(if (Alg=1 ; Alg=2 ; Alg=7) then 0 else O1),
    O2=fm_wave((P2>>10)+(In2>>1),E2,(if Alg>=4 then 1 else 0)),
    fm_att(Ch,3,AM,E4,!IO), rd(C+18,P4,!IO),
    In4=(if Alg=2 then O1+O3 else if Alg=3 then Held+O3 else if Alg=5 then O1 else if Alg>5 then 0 else O3),
    O4=fm_wave((P4>>10)+(In4>>1),E4,1),
    Hold=(if (Alg=0 ; Alg=2 ; Alg=3) then O2 else if Alg=1 then O1+O2 else if Alg=5 then O1 else Held),
    wr(C+26,Hold /\ 0xffffffff,!IO),
    Sum=(if Alg<4 then O4 else if Alg=4 then O2+O4 else if Alg=7 then O1+O2+O3+O4 else O2+O3+O4),
    Out=int.max(-8192,int.min(8191,Sum)),
    Depth=LR /\ 7, Step=Cnt>>2,
    fm_advance(Ch,0,Depth,Step,!IO), fm_advance(Ch,1,Depth,Step,!IO),
    fm_advance(Ch,2,Depth,Step,!IO), fm_advance(Ch,3,Depth,Step,!IO).
% The six channels (the sixth gives way to the 8-bit sample register when that is switched on),
% panned and summed. The chip's converter is not linear around zero: each channel adds a step whose
% size depends on its sign and on whether it is panned to that side.
:- pred fm_mix(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
fm_mix(Ch,LA,RA,L,R,!IO) :- (if Ch=6 then L=LA,R=RA else
    rd(ym+0x2b,DAC,!IO),
    ( if Ch=5,(DAC /\ 128)\=0 then rd(ym+0x2a,PCM,!IO), V=(PCM-128)*64 else fm_channel(Ch,V,!IO) ),
    rd(ym+(Ch//3)*256+(Ch rem 3)+0xb4,Pan,!IO), PL=(Pan>>7) /\ 1, PR=(Pan>>6) /\ 1,
    LO=(if V<0 then (PL-4)*32 else 128), RO=(if V<0 then (PR-4)*32 else 128),
    fm_mix(Ch+1,LA+PL*V+LO,RA+PR*V+RO,L,R,!IO)).
:- pred fm_step(int::out,int::out,io::di,io::uo) is det.
fm_step(L,R,!IO) :-
    fm_ssg(0,!IO), fm_mix(0,0,0,L,R,!IO),
    rd(ym+0x22,LFO,!IO),
    ( if (LFO /\ 8)\=0 then rd(ym+527,T,!IO),
        ( if T+1>=fm(fm_lfo+(LFO /\ 7)) then wr(ym+527,0,!IO), rd(ym+528,Cn,!IO), wr(ym+528,(Cn+1) /\ 127,!IO)
          else wr(ym+527,T+1,!IO) )
      else true ),
    rd(ym+525,ET,!IO),
    ( if ET>=2 then wr(ym+525,0,!IO), rd(ym+526,EC,!IO), EC1=(if EC>=4095 then 1 else EC+1),
        wr(ym+526,EC1,!IO), fm_eg(0,EC1,!IO)
      else wr(ym+525,ET+1,!IO) ).
% The chip keeps real time: its clock divided by 144 samples a second (53,267 on an NTSC console),
% whatever the host's frame rate does to the processors. fm_time gives, in one unit, the length of a
% line as the host runs them (262 a sixtieth of a second, or 313 a fiftieth), of a chip sample, and what
% each line of a frame adds to an output sample. The chip is run to a point in the line (ym+540 is when
% its next sample falls due) and its samples wait in a short queue at ym+560 for the output side.
:- pred fm_time(int::out,int::out,int::out,io::di,io::uo) is det.
fm_time(Line,Chip,Out,!IO) :- rd(56,Pal,!IO), rd(55,Hw,!IO),
    ( if Hw=6 then Line=38400, Chip=10800, Out=48       % a Neo Geo line is 1536 of its 24 MHz clocks, a YM2610 sample 432
      else if Pal=0 then Line=53693175*32, Chip=1008*15720*32, Out=2147727
      else Line=53203424*32, Chip=1008*15650*32, Out=2128137 ).
:- pred fm_run_to(int::in,io::di,io::uo) is det.
fm_run_to(T,!IO) :- rd(ym+540,Due,!IO),
    ( if Due=<T then fm_step(L,R,!IO), rd(ym+542,W,!IO), fm_time(_,Chip,_,!IO),
        wr(ym+560+2*W,L /\ 0xffffffff,!IO), wr(ym+561+2*W,R /\ 0xffffffff,!IO), wr(ym+542,(W+1) /\ 15,!IO),
        wr(ym+540,Due+Chip,!IO), fm_run_to(T,!IO)
      else true ).
:- pred fm_line_end(io::di,io::uo) is det.
fm_line_end(!IO) :- fm_time(Line,_,_,!IO), fm_run_to(Line,!IO), rd(ym+540,Due,!IO), wr(ym+540,Due-Line,!IO).
:- pred fm_next(int::out,int::out,io::di,io::uo) is det.
fm_next(L,R,!IO) :- rd(ym+543,Rd,!IO), rd(ym+542,W,!IO),
    ( if Rd=W then fm_step(L,R,!IO), fm_time(_,Chip,_,!IO), rd(ym+540,Due,!IO), wr(ym+540,Due+Chip,!IO)
      else rd(ym+560+2*Rd,L0,!IO), rd(ym+561+2*Rd,R0,!IO), L=signed(L0,4), R=signed(R0,4), wr(ym+543,(Rd+1) /\ 15,!IO) ).
% One output sample is the chip's output averaged over the sample's time.
:- pred fm_sample(int::out,int::out,io::di,io::uo) is det.
fm_sample(L,R,!IO) :- rd(ym+534,NL,!IO), fm_time(_,_,Out,!IO), Span=int.max(1,NL)*Out, fm_fill(Span,0,0,SL,SR,!IO), L=SL//Span, R=SR//Span.
:- pred fm_fill(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
fm_fill(Need,LA,RA,L,R,!IO) :- (if Need=<0 then L=LA,R=RA else
    rd(ym+529,Left0,!IO),
    ( if Left0=0 then fm_next(CL,CR,!IO), wr(ym+530,CL /\ 0xffffffff,!IO), wr(ym+531,CR /\ 0xffffffff,!IO), fm_time(_,Left,_,!IO)
      else rd(ym+530,CL0,!IO), rd(ym+531,CR0,!IO), CL=signed(CL0,4), CR=signed(CR0,4), Left=Left0 ),
    Take=int.min(Need,Left), wr(ym+529,Left-Take,!IO),
    fm_fill(Need-Take,LA+CL*Take,RA+CR*Take,L,R,!IO)).
% The console's output is AC coupled: a slow leak (time constant about 12 ms) takes any steady level away.
:- pred dc_block(int::in,int::in,int::out,io::di,io::uo) is det.
dc_block(A,X,Y,!IO) :- rd(A,PX,!IO), rd(A+1,PY,!IO), Y0=signed(PY,4),
    Y1=Y0-(Y0//557)+((X-signed(PX,4))*4096),
    wr(A,X /\ 0xffffffff,!IO), wr(A+1,Y1 /\ 0xffffffff,!IO), Y=Y1//4096.
% Power-on state: every envelope closed, both outputs of every channel switched on, the sample register at rest.
:- pred fm_reset(int::in,io::di,io::uo) is det.
fm_reset(N,!IO) :- (if N<24 then wr(ops+(N//4)*32+(N rem 4)*6+1,1023,!IO), wr(ym+0x2a,0x80,!IO),
    (if N<6 then wr(ym+(N//3)*256+(N rem 3)+0xb4,0xc0,!IO) else true), fm_reset(N+1,!IO) else true).

:- pred samples(int::in,int::in,io::di,io::uo) is det.
samples(I,End,!IO) :- (if I<End then
    rd(55,Hw,!IO),
    ( if Hw=3 then sat_scsp_sample(L3,R3,!IO), LL=L3, RR=R3
      else if Hw=4 then ps_spu_out(LL,RR,!IO)
      else if Hw=5 then gg_psg_sample(0,0,0,LL,RR,!IO)
      else if Hw=6 then ng_sample(LL,RR,!IO)
      else if Hw=7 then sn_audio(LL,RR,!IO)
      else if Hw=8 then rd(ga_au+2*I,L8,!IO), rd(ga_au+2*I+1,R8,!IO), LL=signed(L8,4), RR=signed(R8,4)
      else psg_sample(0,0,P,!IO), fm_sample(L0,R0,!IO),
        ( if Hw=1 then rf_sample(EL,ER,!IO)
          else if Hw=2 then x32_pwm_sample(I,EL,ER,!IO)
          else EL=0,ER=0 ),
        dc_block(ym+535,P+L0+EL,LL,!IO), dc_block(ym+537,P+R0+ER,RR,!IO) ),
    wr(audio+2*I,int.max(-32767,int.min(32767,LL)),!IO),
    wr(audio+2*I+1,int.max(-32767,int.min(32767,RR)),!IO),
    samples(I+1,End,!IO) else true).

:- pred irq_poll(io::di,io::uo) is det.
irq_poll(!IO) :-
    rd(34,VP,!IO),rd(35,HP,!IO),
    (if VP=0,HP=0 then true else rd(55,Hw,!IO), (if Hw=6 then ng_irq_take(!IO) else
        rd(vr+1,R1,!IO),rd(vr,R0,!IO),rd(17,F,!IO),Mask=(F>>8) /\ 7,
        (if VP=1,R1 /\ 32 \= 0 then
            (if Mask<6 then wr(34,0,!IO),rd(28,St,!IO),wr(28,St /\ 0xff7f,!IO),interrupt(0,6,!IO) else true)
         else if HP=1,R0 /\ 16 \= 0,Mask<4 then wr(35,0,!IO),interrupt(0,4,!IO)
         else true))).
:- pred cpu_budget(int::in,int::in,io::di,io::uo) is det.
cpu_budget(Cpu,N,!IO) :- Base=cpu_base(Cpu),
    (if N>0 then (if Cpu=0 then wr(36,N,!IO),irq_poll(!IO) else true),
        rd(Base+18,S,!IO), (if S=0 then rd(Base+16,P,!IO),wr(Base+50,P,!IO),
        dbg_pc((if Cpu=0 then 0 else 2),P,!IO),
        fetch(Cpu,O,!IO),cpu(Cpu,O,!IO),cpu_budget(Cpu,N-1,!IO) else true) else true).
:- pred interrupt(int::in,int::in,io::di,io::uo) is det.
interrupt(Cpu,Level,!IO) :- Base=cpu_base(Cpu),rd(Base+17,F,!IO),rd(19,Bad,!IO),
    (if ((F>>8) /\ 7)<Level,Bad=0 then
       set_sr(Cpu,(F /\ 0x78ff) \/ 0x2000 \/ (Level<<8),!IO),
       rd(Base+16,P,!IO),push(Cpu,4,P,!IO),push(Cpu,2,F,!IO),
       cpu_read(Cpu,(24+Level)*4,4,Handler,!IO),wr(Base+16,Handler,!IO),
       wr(Base+18,0,!IO),cyc(Cpu,24,!IO) else true).
% Run a 68000 for a slice of clock cycles; overshoot carries into the next slice.
:- pred cpu_run(int::in,int::in,io::di,io::uo) is det.
cpu_run(Cpu,Budget,!IO) :- cyc(Cpu,0-Budget,!IO),cpu_loop(Cpu,!IO).
:- pred cpu_loop(int::in,io::di,io::uo) is det.
cpu_loop(Cpu,!IO) :- Base=cpu_base(Cpu),rd(Base+52,C,!IO),
    (if signed(C,4)<0 then (if Cpu=0 then irq_poll(!IO) else true),rd(Base+18,S,!IO),
        (if S=0 then rd(Base+16,P,!IO),wr(Base+50,P,!IO),dbg_pc((if Cpu=0 then 0 else 2),P,!IO),
            wr(Base+46,0,!IO),wr(Base+47,0,!IO),wr(Base+48,0,!IO),
            % a Neo Geo CD's 68000 arriving in the system ROM's space gets the ROM's service done for it
            (if Cpu=0,(P /\ 0xf80000)=0xc00000 then rd(55,Hw,!IO) else Hw=0),
            (if Hw=6 then ng_bios(P /\ 0xffffff,!IO),cyc(Cpu,96,!IO) else fetch(Cpu,O,!IO),cpu(Cpu,O,!IO),m68k_settle(Cpu,O,!IO)),
            cpu_loop(Cpu,!IO)
         else wr(Base+52,0,!IO))
     else true).

% A pad's direction control is one piece: it cannot be pushed left and right, or up and down, at once. A
% keyboard can ask for that, and a program that finds its way by the four direction bits then reads past
% the end of a table (Metal Slug Advance ends up running data); so neither of the two is passed on.
:- func pad_directions(int) = int.
pad_directions(P) = P2 :- P1=(if (P /\ 3)=3 then P /\ 0x3ffc else P), P2=(if (P1 /\ 12)=12 then P1 /\ 0x3ff3 else P1).
frame(Pad,!IO) :-
    wr(30,pad_directions(Pad),!IO),
    rd(55,Hw,!IO),
    (if Hw=2 then wr(x32+36,0,!IO),wr(x32+37,0,!IO) else true),
    rd(56,Pal,!IO),
    rd(ps_gpu+18,PsMode,!IO),
    (if Hw=4,(PsMode /\ 8)\=0 then
        rd(59,PsAcc0,!IO), PsAcc=PsAcc0+1570, wr(59,PsAcc rem 6,!IO), scanlines(0,PsAcc//6,314,!IO)
     else if Hw=5 then rd(58,GgY,!IO), scanlines(0,((453-GgY) rem 262)+1,262,!IO)
     else if Hw=6 then scanlines(0,264,264,!IO)
     % a Super NES frame for the host likewise ends when the picture is complete, at the vertical blank
     else if Hw=7 then rd(sv+38,SnOn,!IO), (if SnOn=0 then wr(sv+38,1,!IO), scanlines(0,225,262,!IO) else scanlines(0,262,262,!IO))
     % a Game Boy Advance frame for the host ends when the picture is complete: the first one is the 160
     % picture lines alone, the rest a vertical blank and then a picture
     else if Hw=8 then rd(ga+0x1f7,GaOn,!IO), (if GaOn=0 then wr(ga+0x1f7,1,!IO), scanlines(0,160,228,!IO) else scanlines(0,228,228,!IO))
     else if (Hw=3 ; Hw=4 ; Pal=0) then scanlines(0,262,262,!IO)
     else rd(62,Whole,!IO),rd(59,Acc0,!IO),Acc=Acc0+1565,
        NL=(if Whole=1 then 313 else Acc//6),wr(59,(if Whole=1 then 0 else Acc rem 6),!IO),
        wr(ym+534,NL,!IO),scanlines(0,NL,313,!IO)),
    rd(22,F,!IO),wr(22,F+1,!IO),
    (if Hw=3 then rd(sat+56,Std,!IO),
        (if Std=1 then wr(23,320,!IO)
         else rd(vdp2_reg+0,TV,!IO), wr(23,(if TV /\ 1=0 then 320 else 256),!IO))
     else if Hw=4 then true              % set with the picture, in ps_gpu_show
     else if Hw=5 then wr(23,160,!IO)
     else if Hw=6 then wr(23,320,!IO)
     else if Hw=7 then wr(23,256,!IO)
     else if Hw=8 then wr(23,240,!IO)
     else rd(vr+12,W,!IO),wr(23,(if W /\ 1=1 then 320 else 256),!IO)).

% Off-screen frame used while a PAL frame is being drawn (fb and layers shifted by the same amount).
:- func pal_shadow = int.
pal_shadow = 0x5a0000.
:- pred copy_cells(int::in,int::in,int::in,io::di,io::uo) is det.
copy_cells(Src,Dst,N,!IO) :- (if N>0 then rd(Src,V,!IO),wr(Dst,V,!IO),copy_cells(Src+1,Dst+1,N-1,!IO) else true).
:- pred scanlines(int::in,int::in,int::in,io::di,io::uo) is det.
scanlines(K,NL,Lines,!IO) :- (if K<NL then rd(58,Y0,!IO),Y=Y0 rem Lines,wr(58,(Y+1) rem Lines,!IO),wr(33,Y,!IO),
    rd(55,Hw,!IO),
    ( if Hw=3 then sat_scanline(K,Y,!IO)
      else if Hw=4 then ps_scanline(Y,!IO)
      else if Hw=5 then gg_scanline(Y,!IO)
      else if Hw=6 then ng_scanline(Y,!IO)
      else if Hw=7 then sn_scanline(Y,!IO)
      else if Hw=8 then ga_scanline(Y,!IO)
      else
        rd(vr+1,VMode,!IO),VS=(if Lines=313,VMode /\ 8 \= 0 then 240 else 224),
        (if Y=VS then rd(28,St,!IO),wr(28,St \/ 8,!IO),
            (if Hw=2 then
                rd(x32+21,FC0,!IO),rd(x32+22,FSP,!IO),
                wr(x32+21,(FC0 /\ 0xfffe) \/ (FSP /\ 1) \/ 0x8000,!IO),
                x32_fire_irq(0,3,!IO), x32_fire_irq(1,3,!IO)
             else true)
         else if Y=0 then rd(28,St0,!IO),wr(28,St0 /\ 0xfff7,!IO),
            (if Hw=2 then rd(x32+21,FC1,!IO),wr(x32+21,FC1 /\ 0x7fff,!IO) else true)
         else true),
        (if Hw=2 then rd(x32+21,FBH,!IO),wr(x32+21,FBH /\ 0xbfff,!IO) else true),
        % The vertical interrupt follows the blanking flag by about 112 CPU cycles.
        (if Y=VS then wr(43,112,!IO),cpu_run(0,112,!IO),
            rd(28,St1,!IO),wr(28,St1 \/ 0x80,!IO),wr(34,1,!IO),wr(37,1,!IO),
            wr(43,390,!IO),cpu_run(0,278,!IO)
         else wr(43,390,!IO),cpu_run(0,390,!IO)),
        (if Hw=2 then sh2_budget(0,145,!IO), sh2_budget(1,145,!IO) else true),
        (if Y<VS then Row=(if VS=240 then Y-8 else Y),
            (if Row>=0,Row<224 then
                draw_line(Y,Row*320+(if Lines=313 then pal_shadow else 0),!IO),
                (if Row=223,Lines=313 then copy_cells(fb+pal_shadow,fb,71680,!IO) else true)
             else true),
            (if Hw=2 then x32_draw_line(Y,!IO) else true),
            rd(53,HC,!IO),
            (if HC=0 then rd(vr+10,Reload,!IO),wr(53,Reload,!IO),wr(35,1,!IO),
                (if Hw=2 then x32_fire_irq(0,2,!IO), x32_fire_irq(1,2,!IO) else true)
             else wr(53,HC-1,!IO))
         else rd(vr+10,Reload,!IO),wr(53,Reload,!IO)),
        rd(28,Active,!IO),wr(28,Active \/ 4,!IO),
        (if Hw=2 then rd(x32+21,FBH2,!IO),wr(x32+21,FBH2 \/ 0x4000,!IO) else true),
        % A line is 3420 master clocks and the 68000 takes seven for each of its own: 488 clocks, and a 489th
        % on four lines of seven (cell 60 carries the remainder).
        rd(60,MC0,!IO),MC=MC0+3420,Odd=(MC//7)-488,wr(60,MC rem 7,!IO),
        wr(43,488+Odd,!IO),cpu_run(0,98+Odd,!IO),vdp_busy_line(!IO),
        (if Hw=2 then sh2_budget(0,35,!IO), sh2_budget(1,35,!IO) else true),
        rd(28,Blank,!IO),wr(28,Blank /\ 0xfffb,!IO),
        rd(41,Bus,!IO),rd(42,Run,!IO),
        ym_tick(!IO),
        (if Bus=0,Run=1 then zrun(228,!IO) else true),
        wr(37,0,!IO),
        (if Hw=1 then cd_step_line(Y,!IO) else true),
        fm_line_end(!IO) ),
    samples((K*800)//NL,((K+1)*800)//NL,!IO),scanlines(K+1,NL,Lines,!IO)
    else par_join(0,!IO)).   % the picture is complete before the host reads it

% Z80 sound coprocessor.
:- func z = int.
z = 0x20900.
:- pred zread(int::in,int::out,io::di,io::uo) is det.
zread(Addr,V,!IO) :- A=Addr /\ 65535,rd(z+24,ZT,!IO),wr(z+24,ZT+3,!IO),rd(55,Hw,!IO),
    (if Hw=5 then gg_read(A,V,!IO)
     else if Hw=6 then ng_zread(A,V,!IO)
     else if A<0x4000 then rd(zram+(A /\ 8191),V,!IO)
     else if A>=0x4000,A<0x6000 then rd(ym+512,V,!IO)
     else if A>=0x8000 then rd(z+20,Bank,!IO),P=(Bank<<15)+(A /\ 32767),
        (if P>=0xa00000,P<0xa10000 then V=255 else bus_read(P,1,V,!IO))
     else V=0).
:- pred zwrite(int::in,int::in,io::di,io::uo) is det.
zwrite(Addr,V0,!IO) :- A=Addr /\ 65535,V=V0 /\ 255,dbg_w(1,A,1,V,!IO),rd(z+24,ZT,!IO),wr(z+24,ZT+3,!IO),rd(55,Hw,!IO),
    (if Hw=5 then gg_write(A,V,!IO)
     else if Hw=6 then (if A>=0xf800 then wr(ng_z80+A,V,!IO) else true)      % the program part is read-only while it runs
     else if A<0x4000 then wr(zram+(A /\ 8191),V,!IO)
     else if A>=0x4000,A<0x6000 then
        rd(z+24,ZB,!IO),fm_time(ZLine,_,_,!IO),wr(ym+544,int.max(0,int.min(228,228+signed(ZB,4)))*(ZLine//228),!IO),ym_write(A /\ 3,V,!IO)
     else if A>=0x6000,A<0x6100 then rd(z+20,B,!IO),wr(z+20,(B>>1) \/ ((V /\ 1)<<8),!IO)
     else if A=0x7f11 then psg_write(V,!IO)
     else if A>=0x8000 then rd(z+20,Bank,!IO),P=(Bank<<15)+(A /\ 32767),
        (if P>=0xe00000 then bus_write(P,1,V,!IO) else true)
     else true).
% Port I/O. Only the Game Gear has anything on the Z80's ports; the Genesis sound Z80 reads 255.
:- pred zin(int::in,int::out,io::di,io::uo) is det.
zin(Port,V,!IO) :- rd(55,Hw,!IO),(if Hw=5 then gg_in(Port /\ 255,V,!IO) else if Hw=6 then ng_zin(Port,V,!IO) else V=255).
:- pred zout(int::in,int::in,io::di,io::uo) is det.
zout(Port,V,!IO) :- rd(55,Hw,!IO),(if Hw=5 then gg_out(Port /\ 255,V /\ 255,!IO) else if Hw=6 then ng_zout(Port /\ 255,V /\ 255,!IO) else true).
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
        Flags=(zs(V) /\ 0xd7) \/ ((if Y=7 then B else V) /\ 0x28) \/ H \/ ((Ov>>5) /\ 4) \/ (Sub<<1) \/ (if V<0;V>255 then 1 else 0),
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
             else if Y=2 then zfetch(N,!IO),rd(z+7,A,!IO),zout(N,A,!IO)
             else if Y=3 then zfetch(N,!IO),rd(z+7,A0,!IO),zin(N \/ (A0<<8),V,!IO),wr(z+7,V,!IO)        % the accumulator goes out on the upper address lines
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
         Hi=(if F /\ 1\=0;A>0x99 then 0x60 else 0),
         Lo=(if F /\ 16\=0;A /\ 15>9 then 6 else 0),
         V=(if F /\ 2=0 then A+Hi+Lo else A-Hi-Lo) /\ 255,
         Flags=zs(V) \/ parbit(V) \/ ((A `xor` V) /\ 16) \/ (F /\ 2) \/ (if Hi=0 then 0 else 1)
     else if Y=5 then V=A `xor` 255,Flags=(F /\ 0xc5) \/ (V /\ 40) \/ 18
     else V=A,Flags=(F /\ 0xc4) \/ ((F \/ A) /\ 40) \/ (if Y=6 then 1 else if F /\ 1=0 then 1 else 16)),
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
     else if O /\ 0xc7=0x42 then
         zp(2,HL,!IO),zp(P,SS,!IO),rd(z+8,F,!IO),Cin=F /\ 1,Sbc=(if (O /\ 8)=0 then 1 else 0),
         (if Sbc=1 then Res=HL-SS-Cin, C=(if Res<0 then 1 else 0),
             H=(if ((HL /\ 0xfff)-(SS /\ 0xfff)-Cin)<0 then 16 else 0),
             OV=(if ((HL `xor` SS) /\ (HL `xor` Res) /\ 0x8000) \= 0 then 4 else 0), N=2
          else Res=HL+SS+Cin, C=(if Res>0xffff then 1 else 0),
             H=(if ((HL /\ 0xfff)+(SS /\ 0xfff)+Cin)>0xfff then 16 else 0),
             OV=(if ((\ (HL `xor` SS)) /\ (HL `xor` Res) /\ 0x8000) \= 0 then 4 else 0), N=0),
         W=Res /\ 0xffff, zpw(2,W,!IO),
         SBit=(W>>8) /\ 0xa8, ZBit=(if W=0 then 64 else 0),
         wr(z+8,SBit \/ ZBit \/ H \/ OV \/ N \/ C,!IO)
     else if O /\ 0xc7=0x44 then rd(z+7,A,!IO),wr(z+7,0,!IO),zalu(2,A,!IO)
     else if O /\ 0xc7=0x45 then zpop(A,!IO),wr(z+9,A,!IO)
     else if O=0x47 then rd(z+7,A,!IO),wr(z+13,A,!IO)
     else if O=0x57 then rd(z+13,A,!IO),wr(z+7,A,!IO)
     else if O=0x4f then rd(z+7,A,!IO),wr(z+17,A,!IO)
     else if O=0x5f then rd(z+17,R,!IO),rd(z+8,F,!IO),rd(z+12,IFF,!IO),
         wr(z+7,R,!IO),wr(z+8,(F /\ 1) \/ zs(R) \/ (IFF<<2),!IO)
     else if O=0x67 ; O=0x6f then
         zp(2,HL,!IO),zread(HL,M,!IO),rd(z+7,A,!IO),rd(z+8,F,!IO),
         (if O=0x67 then NA=(A /\ 0xf0) \/ (M /\ 15), NM=((A /\ 15)<<4) \/ (M>>4)
          else NA=(A /\ 0xf0) \/ (M>>4), NM=((M /\ 15)<<4) \/ (A /\ 15)),
         zwrite(HL,NM,!IO),wr(z+7,NA,!IO),wr(z+8,(F /\ 1) \/ zs(NA) \/ parbit(NA),!IO)
     else if O /\ 0xc7=0x40 then rd(z+8,F,!IO),rd(z+1,Port,!IO),rd(z,PortHi,!IO),zin(Port \/ (PortHi<<8),V,!IO),R=(O>>3) /\ 7,
         (if R \= 6 then zrw(R,V,!IO) else true), wr(z+8,(F /\ 1) \/ zs(V) \/ parbit(V),!IO)
     else if O /\ 0xc7=0x41 then rd(z+1,Port,!IO),R=(O>>3) /\ 7,(if R=6 then V=0 else rd(z+R,V,!IO)),zout(Port,V,!IO)
     else if O /\ 0xe6=0xa2 then
         % block input and output: one byte between port C and (HL), B counts down
         zp(2,HL,!IO),rd(z,B0,!IO),rd(z+1,Port,!IO),D=(if O /\ 8=0 then 1 else -1),B=(B0-1) /\ 255,
         (if O /\ 1=0 then zin(Port,Io,!IO),zwrite(HL,Io,!IO),T=((Port+D) /\ 255)+Io
          else zread(HL,Io,!IO),zout(Port,Io,!IO),T=((HL+D) /\ 255)+Io),
         wr(z,B,!IO),zpw(2,HL+D,!IO),
         wr(z+8,zs(B) \/ (if Io /\ 128\=0 then 2 else 0) \/ (if T>255 then 17 else 0) \/ parbit((T /\ 7) `xor` B),!IO),
         (if O /\ 16\=0,B\=0 then rd(z+9,PC,!IO),wr(z+9,(PC-2) /\ 65535,!IO) else true)
     else if O /\ 0xe7=0xa0 then
         zp(2,HL,!IO),zp(1,DE,!IO),zp(0,BC,!IO),zread(HL,V,!IO),zwrite(DE,V,!IO),
         D=(if O /\ 8=0 then 1 else -1),zpw(2,HL+D,!IO),zpw(1,DE+D,!IO),zpw(0,BC-1,!IO),
         rd(z+8,F,!IO),rd(z+7,Acc,!IO),
         wr(z+8,(F /\ 0xc1) \/ (if BC=1 then 0 else 4) \/ ((Acc+V) /\ 8) \/ (((Acc+V) /\ 2)<<4),!IO),
         (if O /\ 16\=0,BC\=1 then rd(z+9,PC,!IO),wr(z+9,(PC-2) /\ 65535,!IO) else true)
     else if O /\ 0xe7=0xa1 then
         zp(2,HL,!IO),zp(0,BC,!IO),rd(z+7,A,!IO),rd(z+8,F,!IO),zread(HL,B,!IO),
         Res=(A-B) /\ 255,D=(if O /\ 8=0 then 1 else -1),
         zpw(2,HL+D,!IO),zpw(0,BC-1,!IO),
         H=(A `xor` B `xor` Res) /\ 16, PV=(if BC=1 then 0 else 4),
         R2=Res-(H>>4),
         wr(z+8,(F /\ 1) \/ (zs(Res) /\ 0xd7) \/ H \/ PV \/ 2 \/ (R2 /\ 8) \/ ((R2 /\ 2)<<4),!IO),
         (if O /\ 16 \= 0, BC \= 1, Res \= 0 then rd(z+9,PC,!IO),wr(z+9,(PC-2) /\ 65535,!IO) else true)
     else if O=0x46;O=0x56;O=0x5e then wr(z+14,(if O=0x5e then 2 else if O=0x56 then 1 else 0),!IO)
     else zfail(O,!IO)).
:- pred zindex(int::in,int::in,io::di,io::uo) is det.
zindex(P,O,!IO) :- Reg=z+(if P=1 then 15 else 16),rd(Reg,I,!IO),
    (if O=0x21 then zwfetch(V,!IO),wr(Reg,V,!IO)
     else if O=0x22 then zwfetch(A,!IO),zwwrite(A,I,!IO)
     else if O=0x2a then zwfetch(A,!IO),zwread(A,V,!IO),wr(Reg,V,!IO)
     else if O=0x23;O=0x2b then wr(Reg,(I+(if O=0x23 then 1 else -1)) /\ 65535,!IO)
     else if O /\ 0xcf=0x09 then P0=(O>>4) /\ 3,
         (if P0=2 then B=I else zp(P0,B,!IO)), S=I+B, rd(z+8,F,!IO),
         wr(z+8,(F /\ 0xc4) \/ ((S>>8) /\ 40) \/ (((I `xor` B `xor` S)>>8) /\ 16) \/ (S>>16),!IO),
         wr(Reg,S /\ 65535,!IO)
     else if O=0x34;O=0x35 then zfetch(D,!IO),MA=(I+signed(D,1)) /\ 65535,zread(MA,A,!IO),
         Inc=(if O=0x34 then 1 else -1),V=(A+Inc) /\ 255,rd(z+8,F,!IO),
         PV=(if (O=0x34,A=127;O=0x35,A=128) then 4 else 0),
         wr(z+8,(F /\ 1) \/ zs(V) \/ ((A `xor` V) /\ 16) \/ PV \/ (if O=0x35 then 2 else 0),!IO),
         zwrite(MA,V,!IO)
     else if O=0x24;O=0x25;O=0x2c;O=0x2d;O=0x26;O=0x2e then
         IsL=(if (O /\ 8) \= 0 then 1 else 0),
         Cur=(if IsL=0 then (I>>8) /\ 255 else I /\ 255),
         (if O=0x26;O=0x2e then zfetch(V,!IO)
          else Inc=(if (O /\ 1)=0 then 1 else -1), V=(Cur+Inc) /\ 255, rd(z+8,F,!IO),
             PV=(if ((O /\ 1)=0,Cur=127;(O /\ 1)=1,Cur=128) then 4 else 0),
             wr(z+8,(F /\ 1) \/ zs(V) \/ ((Cur `xor` V) /\ 16) \/ PV \/ (if (O /\ 1)=1 then 2 else 0),!IO)),
         wr(Reg,(if IsL=0 then ((V /\ 255)<<8) \/ (I /\ 255) else (I /\ 0xff00) \/ (V /\ 255)),!IO)
     else if O=0xe5 then zpush(I,!IO) else if O=0xe1 then zpop(V,!IO),wr(Reg,V,!IO)
     else if O=0xe9 then wr(z+9,I,!IO) else if O=0xf9 then wr(z+10,I,!IO)
     else if O=0xe3 then rd(z+10,SP,!IO),zwread(SP,W,!IO),zwwrite(SP,I,!IO),wr(Reg,W,!IO)
     else if O=0x36 then zfetch(D,!IO),zfetch(V,!IO),zwrite(I+signed(D,1),V,!IO)
     else if O=0xcb then zfetch(D,!IO),zfetch(CB,!IO),MA=(I+signed(D,1)) /\ 65535,
         zread(MA,A,!IO),rd(z+8,F,!IO),Y=(CB>>3) /\ 7,X=CB>>6,
         (if X=0 then rot(Y,A,F,V,C),zwrite(MA,V,!IO),wr(z+8,zs(V) \/ parbit(V) \/ C,!IO)
          else if X=1 then Zero=(if A /\ (1<<Y)=0 then 68 else 0),
             wr(z+8,(F /\ 1) \/ 16 \/ ((MA>>8) /\ 40) \/ Zero \/ (if Y=7 then A /\ 128 else 0),!IO)
          else V=(if X=2 then A /\ (\ (1<<Y)) else A \/ (1<<Y)),zwrite(MA,V,!IO))
     else if O /\ 0xc7=0x46 then zfetch(D,!IO),zread(I+signed(D,1),V,!IO),zrw((O>>3) /\ 7,V,!IO)
     else if O /\ 0xf8=0x70 then zfetch(D,!IO),zr(O /\ 7,V,!IO),zwrite(I+signed(D,1),V,!IO)
     else if O /\ 0xc7=0x86 then zfetch(D,!IO),zread(I+signed(D,1),V,!IO),zalu((O>>3) /\ 7,V,!IO)
     % Without a memory operand, H and L in an instruction stand for the two halves of the index register.
     else if O>=0x40,O<0x80,(((O>>3) /\ 7)=4 ; ((O>>3) /\ 7)=5 ; (O /\ 7)=4 ; (O /\ 7)=5) then
         Src=O /\ 7,Dst=(O>>3) /\ 7,
         (if Src=4 then V=(I>>8) /\ 255 else if Src=5 then V=I /\ 255 else rd(z+Src,V,!IO)),
         (if Dst=4 then wr(Reg,((V /\ 255)<<8) \/ (I /\ 255),!IO)
          else if Dst=5 then wr(Reg,(I /\ 0xff00) \/ (V /\ 255),!IO)
          else wr(z+Dst,V /\ 255,!IO))
     else if O>=0x80,O<0xc0,((O /\ 7)=4 ; (O /\ 7)=5) then
         zalu((O>>3) /\ 7,(if (O /\ 7)=4 then (I>>8) /\ 255 else I /\ 255),!IO)
     else if O=0xdd;O=0xfd then zfetch(E2,!IO),zindex((if O=0xdd then 1 else 3),E2,!IO)
     else if O=0xed then zfetch(E2,!IO),zed(E2,!IO)
     else zstep(O,!IO)).
:- pred zfail(int::in,io::di,io::uo) is det.
zfail(O,!IO) :- wr(19,0x10000+O+1,!IO),rd(z+9,PC,!IO),wr(20,(PC-1) /\ 65535,!IO),wr(z+11,1,!IO),wr(18,1,!IO).
% Z80 time: three T-states per bus access plus what gg_extra adds to reach each instruction's exact length.
% Cell z+24 is the T-state balance, negative while the CPU still has time in this slice.
:- pred zrun(int::in,io::di,io::uo) is det.
zrun(T,!IO) :- rd(z+24,C,!IO),wr(z+24,C-T,!IO),zbudget(1,!IO).
:- pred zbudget(int::in,io::di,io::uo) is det.
zbudget(N,!IO) :- rd(z+24,Bal,!IO),(if signed(Bal,4)<0,N>0 then
    rd(37,Int,!IO),
    (if Int=1 then rd(z+12,IFF,!IO),rd(19,Bad,!IO),
        (if IFF=1,Bad=0 then rd(z+9,ZPC,!IO),zpush(ZPC,!IO),wr(z+9,56,!IO),wr(z+12,0,!IO),wr(z+11,0,!IO),wr(37,0,!IO),
            rd(z+24,TI,!IO),wr(z+24,(signed(TI,4)+7) /\ 0xffffffff,!IO)
         else true)
     else true),
    rd(z+11,Stop,!IO),
    (if Stop=0 then rd(z+9,ZP,!IO),dbg_pc(1,ZP,!IO),
        rd(z+24,T0,!IO),zread((ZP+1) /\ 65535,O2,!IO),wr(z+24,T0,!IO),     % a look at the next byte, not a bus cycle
        zfetch(O,!IO),zstep(O,!IO),
        rd(z+9,ZP1,!IO),rd(z+24,T1,!IO),wr(z+24,(signed(T1,4)+gg_extra(O,O2,ZP,ZP1)) /\ 0xffffffff,!IO),zbudget(N,!IO)
     else wr(z+24,0,!IO)) else true).

:- pred movem(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
movem(Cpu,O,M,N,!IO) :- Base=cpu_base(Cpu),fetch(Cpu,Bits,!IO),S=(if O /\ 64=0 then 2 else 4),Load=(O>>10) /\ 1,
    (if M=3;M=4 then rd(Base+8+N,Addr,!IO) else ea(Cpu,M,N,S,Addr,!IO)),
    movem_regs(Cpu,0,Bits,S,M,Load,Addr,End,!IO),wr(Base+47,bits16(Bits),!IO),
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
    else rd(55,Hw,!IO), (if Hw=1 then rd(cds+6,Boot,!IO) else Boot=0),
        ( if Hw=3 then sat_snd_read(A,S,V,!IO)
          else if Boot=1 then cdb_sub_mem_r(A,S,V,!IO)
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
    else rd(55,Hw,!IO), (if Hw=1 then rd(cds+6,Boot,!IO) else Boot=0),
        ( if Hw=3 then sat_snd_write(A,S,V,!IO)
          else if Boot=1 then cdb_sub_mem_w(A,S,V,!IO)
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
cd_step_line(Y,!IO) :- rd(cds+6,Boot,!IO), ( if Boot=1 then cdb_line(!IO) else cd_step_line_disc(Y,!IO) ).
:- pred cd_step_line_disc(int::in,io::di,io::uo) is det.
cd_step_line_disc(Y,!IO) :-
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
        cpu_run(1,795,!IO)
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

% ============================================================================
% SEGA CD started from an image of its own boot ROM (cds+6 = 1), no disc in the drive.
% ============================================================================
% Here the hardware is as the boot ROM expects it, where the start-up the core does itself for a
% disc (above) takes short cuts. The gate array's registers are kept as the 16-bit words both
% processors see: cdr+(R>>1) is the register at $FF8000+R, and the main processor has the first $30
% of them at $A12000. Cells at cds: +0 interrupts waiting (bit n for level n), +1 sub-processor clocks
% until the timer fires (0: off), +2 clocks towards the stopwatch's next count, +3 the main processor
% has asked for the word RAM, +4 clocks towards the drive's next report, +5 the drive's status,
% +6 this mode is on, +7 the horizontal-interrupt vector's low word, +16.. the data decoder's registers.
:- func cdr = int.      cdr = 0x49400.
:- func cds = int.      cds = 0x49500.
:- func cd_bram = int.  cd_bram = 0x11a000.     % 8 KB of backup RAM
:- pred cdb_reset(io::di,io::uo) is det.
cdb_reset(!IO) :-
    wr(cds+6,1,!IO), wr(cds+7,0xffff,!IO),
    wr(cdr,0x0002,!IO), wr(cdr+1,0x0001,!IO),      % the sub-processor held; the word RAM with the main processor
    cdb_sub_defaults(!IO), wr(cds+5,0x0b,!IO),      % drive status: no disc
    wr(rf+1,255,!IO), rf_init_pan(0,!IO).
:- pred cdb_sub_defaults(io::di,io::uo) is det.
cdb_sub_defaults(!IO) :-
    wr(cdr+4,0xffff,!IO), wr(cdr+5,0xffff,!IO), wr(cdr+0x1b,0x0100,!IO), wr(cdr+0x20,0x000f,!IO),
    wr(cdr+0x21,0xffff,!IO), wr(cdr+0x22,0xffff,!IO), wr(cdr+0x23,0xffff,!IO), wr(cdr+0x24,0xffff,!IO), wr(cdr+0x25,0xffff,!IO),
    rd(cdr+3,R3,!IO), wr(cdr+3,(R3 /\ 0xff00) \/ 1,!IO),
    wr(cds+1,0,!IO), wr(cds,0,!IO),
    clear(cds+16,cds+48,!IO), wr(cds+16+15,0x80,!IO), wr(cds+16+7,1,!IO).
% The sub-processor clearing its reset bit puts its own side of the registers back.
:- pred cdb_soft_reset(io::di,io::uo) is det.
cdb_soft_reset(!IO) :- wr(cdr+2,0,!IO), wr(cdr+6,0,!IO), clear(cdr+0x18,cdr+0x100,!IO), cdb_sub_defaults(!IO), wr(cds+5,0x0b,!IO).

% --- memory -------------------------------------------------------------------------
% The word RAM is one 256 KB block that one processor has at a time, or (bit 2 of the memory mode)
% two 128 KB halves, one to each processor, made of alternate words of the block. The cell of a byte
% for the main processor (Who=0, $200000-$23FFFF) or the sub-processor (Who=1, $080000-$0DFFFF), or -1.
:- pred cdb_word_cell(int::in,int::in,int::out,io::di,io::uo) is det.
cdb_word_cell(Who,A,C,!IO) :-
    rd(cdr+1,M,!IO),
    ( if (M /\ 4)=0 then (if (Who=0 ; A<0xc0000) then C=cd_word+(A /\ 0x3ffff) else C = -1)
      else if (Who=0 ; A>=0xc0000) then
        Bank=(if Who=0 then M /\ 1 else 1-(M /\ 1)), X=A /\ 0x1ffff,
        C=cd_word+(((X>>1)<<2)+(Bank<<1)+(X /\ 1))
      else C = -1 ).
:- pred cdb_main_mem_r(int::in,int::in,int::out,io::di,io::uo) is det.
cdb_main_mem_r(A,S,V,!IO) :-
    ( if S=2 then cdb_main_mem_r(A,1,H,!IO), cdb_main_mem_r(A+1,1,L,!IO), V=(H<<8) \/ L
      else if A<0x20000 then
        % the boot ROM, but for the horizontal-interrupt vector, whose low word is a register
        ( if A>=0x70,A<0x74 then rd(cds+7,Hv,!IO), V=(if A<0x72 then 0xff else if A=0x72 then Hv>>8 else Hv /\ 255) else V=cart(A) )
      else if A<0x40000 then rd(cdr+1,M,!IO), rd(cd_prg+((((M>>6) /\ 3)<<17) \/ (A /\ 0x1ffff)),V,!IO)
      else if A>=0x200000,A<0x240000 then cdb_word_cell(0,A,C,!IO), (if C<0 then V=0xff else rd(C,V,!IO))
      else V=0xff ).
:- pred cdb_main_mem_w(int::in,int::in,int::in,io::di,io::uo) is det.
cdb_main_mem_w(A,S,V,!IO) :-
    ( if S=2 then cdb_main_mem_w(A,1,V>>8,!IO), cdb_main_mem_w(A+1,1,V /\ 255,!IO)
      else if A>=0x20000,A<0x40000 then rd(cdr+1,M,!IO), wr(cd_prg+((((M>>6) /\ 3)<<17) \/ (A /\ 0x1ffff)),V,!IO)
      else if A>=0x200000,A<0x240000 then cdb_word_cell(0,A,C,!IO), (if C<0 then true else wr(C,V,!IO))
      else true ).
% Only address lines 1-19 reach the sub-processor, so its megabyte repeats: the backup memory at $0E0000
% and the registers at $0F0000 are known by their addresses in the last one.
:- func cdb_sub_addr(int) = int.
cdb_sub_addr(A) = (if X>=0xe0000 then X \/ 0xf00000 else X) :- X=A /\ 0xfffff.
% In the two-halves mode the sub-processor also sees its half as one dot a byte at $080000-$0BFFFF.
:- pred cdb_sub_mem_r(int::in,int::in,int::out,io::di,io::uo) is det.
cdb_sub_mem_r(A0,S,V,!IO) :-
    A=cdb_sub_addr(A0),
    ( if A>=0xff8000 then cdb_sub_r(A,S,V,!IO)
      else if S=2 then cdb_sub_mem_r(A,1,H,!IO), cdb_sub_mem_r(A+1,1,L,!IO), V=(H<<8) \/ L
      else if A<0x80000 then rd(cd_prg+A,V,!IO)
      else if A<0xe0000 then
        rd(cdr+1,M,!IO),
        ( if (M /\ 4)\=0,A<0xc0000 then
            X=(A>>1) /\ 0x1ffff, rd(cd_word+(((X>>1)<<2)+((1-(M /\ 1))<<1)+(X /\ 1)),B,!IO),
            V=(if (A /\ 1)=1 then B /\ 15 else (B>>4) /\ 15)
          else cdb_word_cell(1,A,C,!IO), (if C<0 then V=0xff else rd(C,V,!IO)) )
      else if A>=0xfe0000,A<0xff0000 then (if (A /\ 1)=1 then rd(cd_bram+((A>>1) /\ 0x1fff),V,!IO) else V=0xff)
      else if A>=0xff0000 then rf_read(0xff0000+(A /\ 0x3fff),1,V,!IO)
      else V=0xff ).
:- pred cdb_sub_mem_w(int::in,int::in,int::in,io::di,io::uo) is det.
cdb_sub_mem_w(A0,S,V,!IO) :-
    A=cdb_sub_addr(A0), dbg_w(2,A,S,V,!IO),
    ( if A>=0xff8000 then cdb_sub_w(A,S,V,!IO)
      else if S=2 then cdb_sub_mem_w(A,1,V>>8,!IO), cdb_sub_mem_w(A+1,1,V /\ 255,!IO)
      else if A<0x80000 then rd(cdr+1,M,!IO), (if A>=((M>>8)<<9) then wr(cd_prg+A,V,!IO) else true)      % (the start is write-protected)
      else if A<0xe0000 then
        rd(cdr+1,M,!IO),
        ( if (M /\ 4)\=0,A<0xc0000 then
            X=(A>>1) /\ 0x1ffff, C=cd_word+(((X>>1)<<2)+((1-(M /\ 1))<<1)+(X /\ 1)), rd(C,B,!IO),
            Old=(if (A /\ 1)=1 then B /\ 15 else (B>>4) /\ 15), New0=V /\ 15, Pm=(M>>3) /\ 3,
            % (priority modes: 1 writes only where there is no dot yet, 2 only dots that are not 0)
            New=(if Pm=1,Old\=0 then Old else if Pm=2,New0=0 then Old else New0),
            wr(C,(if (A /\ 1)=1 then (B /\ 0xf0) \/ New else (B /\ 15) \/ (New<<4)),!IO)
          else cdb_word_cell(1,A,C,!IO), (if C<0 then true else wr(C,V,!IO)) )
      else if A>=0xfe0000,A<0xff0000 then (if (A /\ 1)=1 then wr(cd_bram+((A>>1) /\ 0x1fff),V,!IO) else true)
      else if A>=0xff0000 then rf_write(0xff0000+(A /\ 0x3fff),1,V,!IO)
      else true ).

% --- the main processor's registers ($A12000-$A1202F) ---------------------------------
:- pred cdb_main_r(int::in,int::in,int::out,io::di,io::uo) is det.
cdb_main_r(A,S,V,!IO) :-
    Off=A /\ 0x3e,
    ( if Off=0 then rd(cdr,W,!IO)
      else if Off=2 then rd(cdr+1,R,!IO), W=R /\ 0xffc7
      else if Off=4 then rd(cdr+2,R,!IO), W=R /\ 0xff00
      else if Off=6 then rd(cds+7,W,!IO)
      else if Off=8 then W=0xffff
      else if Off<0x30 then rd(cdr+(Off>>1),W,!IO)
      else W=0xffff ),
    V=(if S=1 then (if (A /\ 1)=0 then W>>8 else W /\ 255) else W).
:- pred cdb_main_w(int::in,int::in,int::in,io::di,io::uo) is det.
cdb_main_w(A,S,V,!IO) :-
    Off=A /\ 0x3e, Odd=A /\ 1,
    ( if Off=0 then
        (if (S=2 ; Odd=1) then cdb_sub_ctl(V /\ 3,!IO) else true),
        % bit 8: interrupt the sub-processor at level 2, if it allows that
        ( if (S=2,(V /\ 0x100)\=0 ; S=1,Odd=0,(V /\ 1)\=0) then
            rd(cdr+0x19,Mk,!IO),
            (if (Mk /\ 4)\=0 then rd(cdr,R0,!IO), wr(cdr,R0 \/ 0x100,!IO), rd(cds,P,!IO), wr(cds,P \/ 4,!IO) else true)
          else true )
      else if Off=2 then
        rd(cdr+1,R,!IO),
        ( if S=2 then cdb_mem_main(V,!IO)
          else if Odd=0 then wr(cdr+1,(R /\ 0xff) \/ (V<<8),!IO)
          else cdb_mem_main((R /\ 0xff00) \/ V,!IO) )
      else if Off=6 then rd(cds+7,H,!IO), wr(cds+7,(if S=2 then V else if Odd=0 then (H /\ 0xff) \/ (V<<8) else (H /\ 0xff00) \/ V),!IO)
      else if Off=0x0e then rd(cdr+7,F,!IO), wr(cdr+7,(F /\ 0xff) \/ ((V /\ 0xff)<<8),!IO)      % its flags are the high byte, however written
      else if Off>=0x10,Off<0x20 then
        rd(cdr+(Off>>1),Old,!IO),
        wr(cdr+(Off>>1),(if S=2 then V else if Odd=0 then (Old /\ 0xff) \/ (V<<8) else (Old /\ 0xff00) \/ V),!IO)
      else true ).
% Bit 0 lets the sub-processor run (a 0 holds it in reset, and it starts afresh when the bit comes
% back), bit 1 asks for its bus, which stops it too.
:- pred cdb_sub_ctl(int::in,io::di,io::uo) is det.
cdb_sub_ctl(D,!IO) :-
    rd(cdr,R,!IO),
    ( if (D /\ 1)\=0 then (if (R /\ 1)=0 then cd_reset_subcpu(!IO) else true), wr(cdr,(R /\ 0xff00) \/ D,!IO)
      else wr(cdr,(R /\ 0xff00) \/ 2,!IO) ).
% The memory mode as the main processor writes it: the write-protect byte and the bank of program RAM
% it sees always; and it gives the word RAM away (one block) or asks for the halves to be swapped.
:- pred cdb_mem_main(int::in,io::di,io::uo) is det.
cdb_mem_main(D,!IO) :-
    rd(cdr+1,R,!IO),
    ( if (R /\ 4)\=0 then
        ( if (D /\ 2)\=0 then wr(cds+3,1,!IO), wr(cdr+1,(R /\ 0x3f) \/ (D /\ 0xffc0),!IO)
          else wr(cdr+1,(R /\ 0x3d) \/ ((D \/ 2) /\ 0xffc2),!IO) )
      else if (D /\ 2)\=0 then wr(cds+3,1,!IO), wr(cdr+1,(R /\ 0x3c) \/ (D /\ 0xffc2),!IO)
      else wr(cdr+1,(R /\ 0x3f) \/ (D /\ 0xffc0),!IO) ).
% And as the sub-processor writes it: the mode, the priority mode of dot writes, and handing the
% word RAM back (one block) or choosing which half it has.
:- pred cdb_mem_sub(int::in,io::di,io::uo) is det.
cdb_mem_sub(D0,!IO) :-
    rd(cdr+1,R,!IO), L=R /\ 0xff, H=R /\ 0xff00,
    ( if ((D0 `xor` L) /\ 5)=0 then wr(cdr+1,H \/ (L /\ 0xe3) \/ (D0 /\ 0x1c),!IO)
      else if (D0 /\ 4)\=0 then
        (if (D0 /\ 1)\=0 then wr(cds+3,0,!IO) else true),
        wr(cdr+1,H \/ (L /\ 0xe0) \/ (D0 /\ 0x1d),!IO)
      else
        rd(cds+3,Dm,!IO),
        D1=(if (L /\ 4)\=0 then D0 \/ (1-Dm) else D0),
        ( if (L /\ 4)\=0,(D1 /\ 1)=0 then wr(cdr+1,H \/ (L /\ 0xe0) \/ ((D1 \/ 2) /\ 0x1f),!IO)
          else if (D1 /\ 1)\=0 then wr(cds+3,0,!IO), wr(cdr+1,H \/ (L /\ 0xe0) \/ (D1 /\ 0x1d),!IO)
          else wr(cdr+1,H \/ (L /\ 0xe3) \/ (D1 /\ 0x1c),!IO) ) ).

% --- the sub-processor's registers ($FF8000-$FF81FF) ----------------------------------
:- pred cdb_sub_r(int::in,int::in,int::out,io::di,io::uo) is det.
cdb_sub_r(A,S,V,!IO) :-
    Off=A /\ 0x1fe,
    ( if Off=0 then rd(cdr+3,W,!IO)
      else if Off=2 then rd(cdr+1,R,!IO), W=R /\ 0xff1f
      else if Off=6 then (if (S=2 ; (A /\ 1)=1) then cdb_cdc_r(W,!IO) else W=0)
      else if Off=8 then W=0xffff
      else if Off>=0x50,Off=<0x56 then
        % the font register: its sixteen bits come back four at a time, each as one of two colours
        rd(cdr+0x27,Bits,!IO), rd(cdr+0x26,Col,!IO), Code=Col /\ 0xff,
        B0=((Bits>>(((Off /\ 6) `xor` 6)<<1))<<2) /\ 0xff, B1=B0>>1, B2=B1>>1, B3=B2>>1,
        W=((Code>>(B0 /\ 4)) /\ 15) \/ (((Code>>(B1 /\ 4))<<4) /\ 0xf0) \/ (((Code>>(B2 /\ 4))<<8) /\ 0xf00) \/ (((Code>>(B3 /\ 4))<<12) /\ 0xf000)
      else if Off=0x58 then rd(cdr+0x2c,G0,!IO), rd(cds+8,Gf,!IO), W=(if Gf>0 then G0 \/ 0x8000 else G0)
      else rd(cdr+((if (Off /\ 0x100)\=0 then Off /\ 0x17e else Off)>>1),W,!IO) ),
    V=(if S=1 then (if (A /\ 1)=0 then W>>8 else W /\ 255) else W).
:- pred cdb_sub_w(int::in,int::in,int::in,io::di,io::uo) is det.
cdb_sub_w(A,S,V,!IO) :-
    R=A /\ 0x1ff, Off=A /\ 0x1fe,
    ( if S=1 then
        ( if R=0 then rd(cdr+3,X,!IO), wr(cdr+3,(X /\ 0xff) \/ (V<<8),!IO)
          else if R=1 then (if (V /\ 1)=0 then cdb_soft_reset(!IO) else true)
          else if (R=2 ; R=3) then cdb_mem_sub(V,!IO)
          else if R=4 then rd(cdr+2,X,!IO), wr(cdr+2,(X /\ 0xff) \/ ((V /\ 7)<<8),!IO)
          else if R=5 then rd(cdr+2,X,!IO), wr(cdr+2,(X /\ 0xff00) \/ (V /\ 0x0f),!IO)
          else if R=7 then cdb_cdc_w(V,!IO)
          else if (R=0x0e ; R=0x0f) then rd(cdr+7,X,!IO), wr(cdr+7,(X /\ 0xff00) \/ V,!IO)
          else if (R=0x30 ; R=0x31) then cdb_timer(V,!IO)
          else if R=0x33 then cdb_mask(V,!IO)
          else if (R=0x4c ; R=0x4d) then rd(cdr+0x26,X,!IO), wr(cdr+0x26,(X /\ 0xff00) \/ V,!IO)
          else if Off>=0x10,Off<0x20 then true
          else if (Off>=0x08,Off=<0x0c ; Off=0x34 ; Off>=0x5a,Off=<0x66) then cdb_sub_w(0xff8000+Off,2,(V<<8) \/ V,!IO)
          else rd(cdr+(Off>>1),X,!IO), wr(cdr+(Off>>1),(if (A /\ 1)=1 then (X /\ 0xff00) \/ V else (X /\ 0xff) \/ (V<<8)),!IO) )
      else
        ( if Off=0 then rd(cdr+3,X,!IO), wr(cdr+3,(X /\ 0xff) \/ (V /\ 0xff00),!IO), (if (V /\ 1)=0 then cdb_soft_reset(!IO) else true)
          else if Off=2 then cdb_mem_sub(V /\ 0xff,!IO)
          else if Off=4 then wr(cdr+2,V /\ 0x070f,!IO)
          else if Off=6 then cdb_cdc_w(V /\ 0xff,!IO)
          else if Off=8 then true
          else if Off=0x0c then wr(cdr+6,0,!IO), wr(cds+2,0,!IO)
          else if Off=0x0e then rd(cdr+7,X,!IO), wr(cdr+7,(X /\ 0xff00) \/ (V /\ 0xff),!IO)
          else if Off=0x30 then cdb_timer(V /\ 0xff,!IO)
          else if Off=0x32 then cdb_mask(V /\ 0xff,!IO)
          else if Off=0x36 then rd(cdr+0x1b,X,!IO), wr(cdr+0x1b,(X /\ 0xff00) \/ (V /\ 4),!IO)
          else if Off=0x4a then wr(cdr+0x25,0,!IO), cdb_cdd(!IO)
          else if Off=0x66 then
            % The last of the picture-transform registers starts the transform. The picture is drawn here
            % and now, but it is reported busy, and its interrupt comes, after the time the chip takes: for
            % each line two reads of the stamps a dot and a write of the buffer every four dots, three
            % clocks each, and four more to begin.
            wr(cdr+0x33,V,!IO), cdb_gfx_regs(0,!IO), cd_asic_render(!IO),
            rd(cdr+0x31,Dots0,!IO), Dots=Dots0 /\ 0x1ff, rd(cdr+0x30,Hof,!IO), rd(cdr+0x32,Lines,!IO),
            wr(cds+8,max(1,(Lines /\ 0xff)*3*(4+2*Dots+((Dots+(Hof /\ 3)+3)>>2))),!IO)
          else if Off=0x58 then wr(cdr+0x2c,V /\ 7,!IO)
          else if Off>=0x10,Off<0x20 then true
          else wr(cdr+(Off>>1),V,!IO) ) ).
:- pred cdb_gfx_regs(int::in,io::di,io::uo) is det.
cdb_gfx_regs(I,!IO) :- (if I<8 then rd(cdr+0x2c+I,V,!IO), wr(cd+90+I,V,!IO), cdb_gfx_regs(I+1,!IO) else true).
% The timer counts down in units of 384 clocks and interrupts at level 3.
:- pred cdb_timer(int::in,io::di,io::uo) is det.
cdb_timer(D,!IO) :- rd(cdr+0x18,X,!IO), wr(cdr+0x18,(X /\ 0xff00) \/ D,!IO), wr(cds+1,(if D=0 then 0 else (D+1)*384),!IO).
:- pred cdb_mask(int::in,io::di,io::uo) is det.
cdb_mask(D,!IO) :-
    rd(cdr+0x19,X,!IO), wr(cdr+0x19,(X /\ 0xff00) \/ D,!IO),
    rd(cdr,R0,!IO), wr(cdr,(R0 /\ 0x7fff) \/ ((D /\ 4)<<13),!IO),
    rd(cds,P,!IO), wr(cds,P /\ (0xfd \/ (D /\ 2)),!IO).
% The highest waiting interrupt the mask register allows is given to the sub-processor when its own
% mask lets it in; being taken is what clears it.
:- pred cdb_irq(io::di,io::uo) is det.
cdb_irq(!IO) :-
    rd(cds,P,!IO), rd(cdr+0x19,Mk,!IO), Act=P /\ Mk /\ 0x7e,
    ( if Act=0 then true
      else
        L=(if (Act /\ 0x40)\=0 then 6 else if (Act /\ 0x20)\=0 then 5 else if (Act /\ 0x10)\=0 then 4 else if (Act /\ 8)\=0 then 3 else if (Act /\ 4)\=0 then 2 else 1),
        rd(cd+17,F,!IO),
        ( if ((F>>8) /\ 7)<L then
            interrupt(1,L,!IO), wr(cds,P /\ (0xff `xor` (1<<L)),!IO),
            (if L=2 then rd(cdr,R0,!IO), wr(cdr,R0 /\ 0xfeff,!IO) else true)
          else true ) ).
% A display line: 796 clocks of the sub-processor (804 on a European machine) in four parts, with the timer, the stopwatch and the
% drive's 75 reports a second kept going between them.
:- pred cdb_line(io::di,io::uo) is det.
cdb_line(!IO) :- rd(56,Pal,!IO), N=(if Pal=0 then 199 else 201), cdb_slice(N,!IO), cdb_slice(N,!IO), cdb_slice(N,!IO), cdb_slice(N,!IO).
:- pred cdb_slice(int::in,io::di,io::uo) is det.
cdb_slice(N,!IO) :-
    rd(cdr,R0,!IO),
    ( if (R0 /\ 3)=1 then cdb_irq(!IO), cpu_run(1,N,!IO) else true ),
    rd(cds+1,T,!IO),
    ( if T>0 then
        ( if T=<N then
            rd(cdr+0x18,Tr,!IO), wr(cds+1,T-N+((Tr /\ 0xff)+1)*384,!IO),
            rd(cdr+0x19,Mk,!IO), (if (Mk /\ 8)\=0 then rd(cds,P,!IO), wr(cds,P \/ 8,!IO) else true)
          else wr(cds+1,T-N,!IO) )
      else true ),
    rd(cds+8,Gf,!IO),
    % (a drawing stands still while the word RAM is one block and the main processor's)
    rd(cdr+1,Gown,!IO),
    ( if (Gf=0 ; (Gown /\ 5)=1) then true
      else if Gf>N then wr(cds+8,Gf-N,!IO)
      else
        wr(cds+8,0,!IO), wr(cdr+0x32,0,!IO),
        rd(cdr+0x19,Gm,!IO), (if (Gm /\ 2)\=0 then rd(cds,P3,!IO), wr(cds,P3 \/ 2,!IO) else true) ),
    rd(cds+2,Sw,!IO), Sw1=Sw+N, rd(cdr+6,Cnt,!IO), wr(cdr+6,(Cnt+Sw1//384) /\ 0xfff,!IO), wr(cds+2,Sw1 rem 384,!IO),
    rd(cds+4,Cd,!IO), Cd1=Cd+N*3,
    ( if Cd1>=500000 then
        wr(cds+4,Cd1-500000,!IO), rd(cdr+0x1b,Hk,!IO),
        (if (Hk /\ 4)\=0 then rd(cds,P2,!IO), wr(cds,P2 \/ 0x10,!IO) else true)
      else wr(cds+4,Cd1,!IO) ).
% --- the drive -----------------------------------------------------------------------
% The boot ROM writes a command of ten 4-bit digits and reads a status of ten; the last digit of each is
% a checksum. With no disc: status asks get the drive's state, table-of-contents asks get an empty
% table, stop and close-tray leave it at "no disc", open-tray at "tray open". The second status digit
% says what the six after it report; after a stop it is 0, the position on the disc, and a status ask
% then reports the place a stopped drive rests at, 00:02:00. (This is the answer of the reference
% release the tests use, of 2022; its later ones leave the digit at 15 after a stop or a tray command.)
:- pred cdb_cdd(io::di,io::uo) is det.
cdb_cdd(!IO) :-
    rd(cdr+0x21,C0,!IO), Cmd=(C0>>8) /\ 15, rd(cds+5,St,!IO), rd(cdr+0x22,DbgC,!IO), dbg_w(2,0xff8042,4,(C0<<16) \/ DbgC,!IO),
    ( if (Cmd=1 ; Cmd=0x0c) then wr(cds+5,0x0b,!IO), cdb_cdd_fixed(0,!IO)
      else if Cmd=0x0d then wr(cds+5,5,!IO), cdb_cdd_fixed(5,!IO)
      else if Cmd=2 then
        rd(cdr+0x22,C3,!IO), Sub=C3 /\ 0xff,
        ( if Sub=0 then cdb_cdd_set((St<<8) \/ 0,0,2,0,!IO)
          else if Sub=1 then cdb_cdd_set((St<<8) \/ 1,0,0,0,!IO)
          else if Sub=2 then cdb_cdd_set((St<<8) \/ 2,0x0a0a,0,0,!IO)
          else if Sub=3 then cdb_cdd_set((St<<8) \/ 3,0,2,0,!IO)
          else if Sub=4 then cdb_cdd_set((St<<8) \/ 4,1,0,0,!IO)
          else if Sub=6 then cdb_cdd_set((St<<8) \/ 6,0,0,0,!IO)
          else cdb_cdd_set((St<<8) \/ 0x0f,0,0,0,!IO) ),
        cdb_cdd_sum(!IO)
      else if Cmd=0 then
        rd(cdr+0x1c,X,!IO), Rep=X /\ 0xff,
        ( if (Rep=0 ; Rep=0x0f) then cdb_cdd_set(St<<8,0,2,0,!IO)
          else if Rep=1 then cdb_cdd_set((St<<8) \/ 1,0,0,0,!IO)
          else if Rep=2 then wr(cdr+0x1c,(St<<8) \/ 2,!IO), wr(cdr+0x1d,0x0a0a,!IO)
          else wr(cdr+0x1c,(St<<8) \/ Rep,!IO) ),
        cdb_cdd_sum(!IO)
      else rd(cdr+0x1c,X,!IO), wr(cdr+0x1c,(X /\ 0xff) \/ (St<<8),!IO), cdb_cdd_sum(!IO) ).
:- pred cdb_cdd_set(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cdb_cdd_set(W0,W1,W2,W3,!IO) :- wr(cdr+0x1c,W0,!IO), wr(cdr+0x1d,W1,!IO), wr(cdr+0x1e,W2,!IO), wr(cdr+0x1f,W3,!IO), rd(cdr+0x20,X,!IO), wr(cdr+0x20,X /\ 0xff,!IO).
:- pred cdb_cdd_fixed(int::in,io::di,io::uo) is det.
cdb_cdd_fixed(S0,!IO) :-
    rd(cdr+0x1b,X,!IO), wr(cdr+0x1b,(X /\ 0xff) \/ 0x100,!IO),
    wr(cdr+0x1c,S0<<8,!IO), wr(cdr+0x1d,0,!IO), wr(cdr+0x1e,0,!IO), wr(cdr+0x1f,0,!IO), wr(cdr+0x20,(0xff `xor` S0) /\ 0x0f,!IO).
:- pred cdb_cdd_sum(io::di,io::uo) is det.
cdb_cdd_sum(!IO) :-
    rd(cdr+0x1c,A,!IO), rd(cdr+0x1d,B,!IO), rd(cdr+0x1e,C,!IO), rd(cdr+0x1f,D,!IO), rd(cdr+0x20,E,!IO),
    Sum=(A>>8)+(A /\ 255)+(B>>8)+(B /\ 255)+(C>>8)+(C /\ 255)+(D>>8)+(D /\ 255)+(E>>8),
    wr(cdr+0x20,(E /\ 0xff00) \/ ((0xff `xor` Sum) /\ 0x0f),!IO).
% --- the data decoder chip, as far as a drive without a disc needs it: its registers answer, the address
% register steps on after each access but the first register's.
:- pred cdb_cdc_r(int::out,io::di,io::uo) is det.
cdb_cdc_r(V,!IO) :-
    rd(cdr+2,X,!IO), Ar=X /\ 0x0f,
    ( if Ar=1 then V=0xff else if Ar=0 then V=0xff else if Ar=0x0d then V=0 else rd(cds+16+Ar,V,!IO) ),
    (if Ar\=0 then wr(cdr+2,(X /\ 0xff00) \/ ((Ar+1) /\ 0x0f),!IO) else true).
:- pred cdb_cdc_w(int::in,io::di,io::uo) is det.
cdb_cdc_w(D,!IO) :-
    rd(cdr+2,X,!IO), Ar=X /\ 0x0f,
    % (the byte counter is read back where it is written; the write address and the block pointer at other numbers)
    ( if (Ar=2 ; Ar=3) then wr(cds+16+Ar,D,!IO)
      else if (Ar=8 ; Ar=9) then wr(cds+16+Ar+2,D,!IO)
      else if (Ar=0x0c ; Ar=0x0d) then wr(cds+16+Ar-4,D,!IO)
      else true ),
    (if Ar\=0 then wr(cdr+2,(X /\ 0xff00) \/ ((Ar+1) /\ 0x0f),!IO) else true).

% Sega CD ASIC Stamp Rotation & Scaling Engine ($FF8058..$FF8066).
:- pred wrword_wordram(int::in,int::out,io::di,io::uo) is det.
wrword_wordram(Off,V,!IO) :-
    rd(cd_word+(Off /\ 0x3ffff),H,!IO),
    rd(cd_word+((Off+1) /\ 0x3ffff),L,!IO),
    V=(H<<8) \/ L.

:- pred cd_asic_render(io::di,io::uo) is det.
cd_asic_render(!IO) :-
    rd(cd+90,Ctrl,!IO), RPT=Ctrl /\ 1, STS=(Ctrl>>1) /\ 1, SMS=(Ctrl>>2) /\ 1,
    % (run from a boot ROM, the stamp map starts on a boundary of its own size; see cd_asic_cols)
    rd(cds+6,Boot,!IO), rd(cd+91,MB,!IO), MapBase=(MB<<2) /\ (if Boot=0 then 0x3ffff else if SMS=0 then (if STS=0 then 0x3fe00 else 0x3ff80) else (if STS=0 then 0x20000 else 0x38000)),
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
cd_asic_cols(Col,Width,PY,XOff,X0,Y0,DX,DY,RPT,STS,SMS,MapBase,VCells,ImgBase,!IO) :-
    (if Col<Width then
        % Run from a boot ROM, positions are 24 bits and wrap there (a start left of the map is a large
        % number), or wrap at the map's own size when it repeats, and a stamp's quarter turns go the
        % hardware's way. Started by the disc loader of this core's own the renderer keeps to what it
        % did when the bundled Sega CD titles were drawn with it.
        rd(cds+6,Boot,!IO),
        MapDim=(if SMS=0 then 256 else 4096), Wrap=(if RPT=1 then (MapDim<<11)-1 else 0xffffff),
        X=(if Boot=1 then X0 /\ Wrap else X0), Y=(if Boot=1 then Y0 /\ Wrap else Y0),
        XI=X>>11, YI=Y>>11,
        (if (if Boot=1 then (XI>=MapDim;YI>=MapDim) else RPT=0,(XI<0;XI>=MapDim;YI<0;YI>=MapDim)) then Pix=0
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
                  else if Rot=2 then RX=SSize-1-SX1, RY=SSize-1-SY
                  else if (if Boot=1 then Rot=1 else Rot=3) then RX=SSize-1-SY, RY=SX1
                  else RX=SY, RY=SSize-1-SX1 ),
                TileIdx=(RX>>3)*STilesDim+(RY>>3),
                BAddr=(StampAddr+TileIdx*32+(RY /\ 7)*4+((RX /\ 7)>>1)) /\ 0x3ffff,
                rd(cd_word+BAddr,Pair,!IO),
                Pix=(if RX /\ 1=0 then Pair>>4 else Pair /\ 15))),
        PX=Col+XOff,
        DestTile=(PX>>3)*VCells+(PY>>3),
        DestByte=(ImgBase+DestTile*32+(PY /\ 7)*4+((PX /\ 7)>>1)) /\ 0x3ffff,
        rd(cd_word+DestByte,Old,!IO),
        % (the memory mode's priority setting: 1 keeps a dot already there, 2 does not write an empty dot)
        (if Boot=1 then rd(cdr+1,Mm,!IO), Pm=(Mm>>3) /\ 3 else Pm=0),
        Was=(if PX /\ 1=0 then Old>>4 else Old /\ 15),
        Put=(if Pm=1,Was\=0 then Was else if Pm=2,Pix=0 then Was else if Pm=3 then Was else Pix),
        New=(if PX /\ 1=0 then (Old /\ 0x0f) \/ (Put<<4) else (Old /\ 0xf0) \/ Put),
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
      else
        rd(cds+6,Boot,!IO), X=A /\ 0x1fff,
        ( if Boot=1,X>=0x20,X<0x40 then
            % the place a channel has got to in the wave memory
            rd(rf+16+((X>>2) /\ 7)*8+5,Ph,!IO), V=(if X /\ 2=0 then (Ph>>11) /\ 255 else (Ph>>19) /\ 255)
          else if Boot=1 then V=255
          else if A /\ 0x1e=0x10 then rd(rf+1,V,!IO)
          else V=0 ) ).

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
                (if V /\ 64=0 then wr(rf+2,V /\ 15,!IO) else wr(rf+3,V /\ 7,!IO))     % (either a bank or a channel is chosen)
              else if Reg=8 then
                rd(rf+1,OldMask,!IO), wr(rf+1,V,!IO),
                rf_keyon(0,OldMask,V,!IO)
              else if Reg<7 then
                rd(rf+3,Ch,!IO), Base=rf+16+Ch*8,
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
        % (run from a boot ROM the mix is at the hardware's level; the titles bundled here, started by this
        % core's own disc loader, were balanced against a sixteenth of it)
        rd(cds+6,Boot,!IO),
        ( if Boot=1 then L=int.max(-32768,int.min(32767,L0)), R=int.max(-32768,int.min(32767,R0)) else L=L0>>4, R=R0>>4 )).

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
            (if C=0 then rd(sat+56,Std,!IO),
                (if Std=1 then
                    sat_scu_check_pending(!IO),
                    rd(Base+16,TPC,!IO),
                    rd(sat_ext+1120,TPIdx,!IO),
                    wr(sat_ext+1121+(TPIdx /\ 31),TPC,!IO),
                    wr(sat_ext+1120,TPIdx+1,!IO)
                 else true)
             else true),
            rd(Base+16,PC0,!IO), wr(Base+25,PC0,!IO), dbg_pc(3+C,PC0,!IO),
            ( if PC0>=0x00000810,PC0<0x00000900 then
                rd(Base+17,PR,!IO), wr(Base+16,PR,!IO),
                rd(Base+4,DbgR4,!IO), dbg_w(5,PC0,4,DbgR4,!IO),
                sat_bios_hle(C,PC0,!IO),
                sh2_run(C,N-1,!IO)
              else
                sh2_fetch16(C,O,!IO),
                sh2_exec(C,O,PC0,!IO),
                sh2_run(C,N-1,!IO) )
         else true)
     else true).

% The instruction after a delayed branch. The program counter has already left for the branch target
% when it runs, so what it addresses relative to the program counter (a literal load, MOVA) is found
% from the target: target + 2 stands where its own address + 4 would.
:- pred sh2_slot(int::in,int::in,io::di,io::uo) is det.
sh2_slot(C,Target,!IO) :-
    Base=sh(C), rd(Base+16,PC0,!IO), wr(Base+25,PC0,!IO),
    sh2_fetch16(C,O,!IO), sh2_exec(C,O,(Target-2) /\ 0xffffffff,!IO).

:- pred sh2_fetch16(int::in,int::out,io::di,io::uo) is det.
sh2_fetch16(C,V,!IO) :-
    Base=sh(C), rd(Base+16,P,!IO), sh2_read(C,P,2,V,!IO), wr(Base+16,(P+2) /\ 0xffffffff,!IO).

:- pred sh2_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sh2_read(C,A0,S,V,!IO) :-
    A=A0 /\ 0xffffffff,
    ( if A>=0xffffff00,A<0xffffff20 then sh2_div_read(C,A,V,!IO)
      else if A>=0xfffffe00 then sat_sh_onchip_read(C,A,S,V,!IO)
      else rd(55,Hw,!IO),
        ( if Hw=3 then
            Area=(A>>29) /\ 7,
            ( if Area=6 then sat_cache_read(C,A /\ 0xfff,S,V,!IO)
              else if Area>=2,Area=<5 then V=0
              else sat_sh2_read(C,A /\ 0x07ffffff,S,V,!IO) )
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
        ( if Hw=3 then
            Area=(A>>29) /\ 7,
            ( if Area=6 then sat_cache_write(C,A /\ 0xfff,S,V,!IO)
              else if Area>=2,Area=<5 then true
              else sat_sh2_write(C,A /\ 0x07ffffff,S,V,!IO) )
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
        sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
    else if G=11 then
        wr(Base+17,(PC0+4) /\ 0xffffffff,!IO),
        Target=(PC0+4+(signed12(O) << 1)) /\ 0xffffffff,
        sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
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
    else if O=0x000b then rd(Base+17,Target,!IO), sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
    else if O=0x001b then wr(Base+23,1,!IO)
    else if O=0x002b then
        rd(Base+15,SP0,!IO), sh2_read(C,SP0,4,Target,!IO),
        sh2_read(C,(SP0+4) /\ 0xffffffff,4,NewSR,!IO),
        wr(Base+15,(SP0+8) /\ 0xffffffff,!IO),
        sh2_slot(C,Target,!IO),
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
        rd(Base+20,KeepH,!IO), sh2_dmul(C,0,VN,VM,!IO), wr(Base+20,KeepH,!IO)
    else if K=2 then
        (if M=0 then rd(Base+22,V,!IO) else if M=1 then rd(Base+18,V,!IO)
         else if M=2 then rd(Base+19,V,!IO) else V=0), wr(Base+N,V,!IO)
    else if K=10 then
        (if M=0 then rd(Base+20,V,!IO) else if M=1 then rd(Base+21,V,!IO)
         else if M=2 then rd(Base+17,V,!IO) else V=0), wr(Base+N,V,!IO)
    else if (O /\ 0xf0ff)=0x0029 then rd(Base+22,SR,!IO), wr(Base+N,SR /\ 1,!IO)
    else if (O /\ 0xf0ff)=0x0023 then
        rd(Base+N,RN,!IO), Target=(PC0+4+RN) /\ 0xffffffff,
        sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
    else if (O /\ 0xf0ff)=0x0003 then
        rd(Base+N,RN,!IO), wr(Base+17,(PC0+4) /\ 0xffffffff,!IO),
        Target=(PC0+4+RN) /\ 0xffffffff,
        sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
    else if K=15 then
        rd(Base+N,AN,!IO), rd(Base+M,AM,!IO),
        sh2_read(C,AN,4,W1,!IO), sh2_read(C,AM,4,W2,!IO),
        wr(Base+N,(AN+4) /\ 0xffffffff,!IO), wr(Base+M,(AM+4) /\ 0xffffffff,!IO),
        rd(Base+20,MH0,!IO), rd(Base+21,ML0,!IO),
        sh2_dmul(C,1,W1,W2,!IO),
        rd(Base+20,PH,!IO), rd(Base+21,PL,!IO),
        L0=(ML0 /\ 65535)+(PL /\ 65535),
        L1=((ML0>>16) /\ 65535)+((PL>>16) /\ 65535)+(L0>>16),
        NML=((L1 /\ 65535)<<16) \/ (L0 /\ 65535),
        NMH=(MH0+PH+(L1>>16)) /\ 0xffffffff,
        wr(Base+20,NMH,!IO), wr(Base+21,NML,!IO)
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
        HN=(RN>>16) /\ 65535, HM=(RM>>16) /\ 65535, LN=RN /\ 65535, LM=RM /\ 65535,
        ( if K=0 then T=(if RN=RM then 1 else 0)
          else if K=2 then T=(if (HN>HM ; (HN=HM, LN>=LM)) then 1 else 0)
          else if K=3 then T=(if signed(RN,4)>=signed(RM,4) then 1 else 0)
          else if K=6 then T=(if (HN>HM ; (HN=HM, LN>LM)) then 1 else 0)
          else T=(if signed(RN,4)>signed(RM,4) then 1 else 0) ),
        wr(Base+22,(SR /\ (\ 1)) \/ T,!IO)
    else if K=4 then sh2_div1(C,N,M,!IO)
    else if K=5 then sh2_dmul(C,0,RM,RN,!IO)
    else if K=13 then sh2_dmul(C,1,RM,RN,!IO)
    else if K=12 then wr(Base+N,(RN+RM) /\ 0xffffffff,!IO)
    else if K=14 then
        rd(Base+22,SR,!IO),
        SL=(RN /\ 65535)+(RM /\ 65535)+(SR /\ 1),
        SH=((RN>>16) /\ 65535)+((RM>>16) /\ 65535)+(SL>>16),
        wr(Base+N,(((SH /\ 65535)<<16) \/ (SL /\ 65535)) /\ 0xffffffff,!IO),
        wr(Base+22,(SR /\ (\ 1)) \/ ((SH>>16) /\ 1),!IO)
    else if K=15 then
        S1=signed(RN,4), S2=signed(RM,4), Res=S1+S2,
        Ov=(if (Res < -0x80000000 ; Res > 0x7fffffff) then 1 else 0),
        wr(Base+N,Res /\ 0xffffffff,!IO),
        rd(Base+22,SR,!IO), wr(Base+22,(SR /\ (\ 1)) \/ Ov,!IO)
    else if K=8 then wr(Base+N,(RN-RM) /\ 0xffffffff,!IO)
    else if K=10 then
        rd(Base+22,SR,!IO), Cin=SR /\ 1,
        SL=(RN /\ 65535)-(RM /\ 65535)-Cin, B0=(if SL<0 then 1 else 0),
        SH=((RN>>16) /\ 65535)-((RM>>16) /\ 65535)-B0, Borrow=(if SH<0 then 1 else 0),
        wr(Base+N,(((SH /\ 65535)<<16) \/ (SL /\ 65535)) /\ 0xffffffff,!IO),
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
        Tmp1=(if RN1<RM then 1 else 0)
     else
        RN2=(RN1+RM) /\ 0xffffffff,
        Tmp1=(if (RN1+RM)>0xffffffff then 1 else 0)),
    Q1=(Q0 `xor` Tmp1) `xor` MBit,
    T1=(if Q1=MBit then 1 else 0),
    wr(Base+N,RN2,!IO),
    wr(Base+22,(SR /\ (\ 0x101)) \/ (Q1<<8) \/ T1,!IO).

:- pred sh2_exec_4(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sh2_exec_4(C,O,PC0,N,M,!IO) :-
    Base=sh(C), Lo8=O /\ 0xff,
    ( if Lo8=0x0b then
        rd(Base+N,Target,!IO), wr(Base+17,(PC0+4) /\ 0xffffffff,!IO),
        sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
    else if Lo8=0x2b then
        rd(Base+N,Target,!IO), sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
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
        rd(Base+20,MH0,!IO), rd(Base+21,ML0,!IO),
        Acc=((signed(MH0,4)<<32) \/ ML0)+signed(W1,2)*signed(W2,2),
        wr(Base+20,(Acc>>32) /\ 0xffffffff,!IO), wr(Base+21,Acc /\ 0xffffffff,!IO)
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
            sh2_slot(C,Target,!IO), wr(Base+16,Target,!IO)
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
    clear(sat_ext,sat_ext+1120,!IO),
    StdSat=(if cart32(0x100) \= 0, cart32(0xe00) \= 0 then 1 else 0),
    wr(sat+56,StdSat,!IO),
    copy_cart_to_cells(0,sat_wram_h+0x2000,0x1000,!IO),
    (if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30,cart(0x8004)=0x30,cart(0x8005)=0x31 then
        RL0=cart32(0x8000+156+6), RLN0=cart32(0x8000+156+14),
        RootLBA=(if RL0=0 then 18 else RL0),
        RootLen=(if RLN0=0 then 2048 else RLN0)
     else RootLBA=18, RootLen=2048),
    sat_iso_file_n(RootLBA,0,RootLen,0,BootLBA,BootSize,!IO),
    ( if StdSat=1 then
        IPSize0=cart32(0xe0),
        IPSize=(if IPSize0>=0x1000,IPSize0=<0x10000 then IPSize0 else 0x3000),
        copy_cart_to_cells(0,sat_wram_h+0x2000,IPSize,!IO),
        FA0=cart32(0xf0),
        FirstAddr=(if FA0>=0x06000000,FA0<0x06100000 then FA0 else 0x06004000),
        DstOff=FirstAddr /\ 0xfffff,
        (if BootSize>0 then sat_load_wram_h(BootLBA,0,int.min(BootSize,0x100000-DstOff),DstOff,!IO) else true),
        SP0=cart32(0xe8),
        SP=(if SP0>=0x06000000,SP0<0x06100000 then SP0 else 0x06002000),
        SSP0=cart32(0xec),
        SSP=(if SSP0>=0x06000000,SSP0<0x06100000 then SSP0 else 0x0607df00),
        wr(sh(0)+15,SP,!IO), wr(sh(0)+16,0x06002e00,!IO), wr(sh(0)+19,0x06000000,!IO), wr(sh(0)+22,0x00,!IO),
        wr(sh(1)+15,SSP,!IO), wr(sh(1)+16,0x00000800,!IO), wr(sh(1)+19,0x06000400,!IO), wr(sh(1)+22,0xf0,!IO),
        wr(sh(1)+23,1,!IO),
        wr(sat_ext+601,0x5a,!IO),
        sat_init_bios(!IO),
        sat_init_backup(0,!IO),
        sat_onchip_init(0,!IO), sat_onchip_init(1,!IO),
        sat_cdb_reset(!IO)
      else
        FA0=cart32(0xf0),
        FirstAddr=(if FA0>=0x06000000,FA0<0x06080000 then FA0 else 0x06004000),
        DstOff=FirstAddr /\ 0x7ffff,
        (if BootSize>0 then copy_cart_to_cells(BootLBA*2048,sat_wram_h+DstOff,int.min(BootSize,0x80000-DstOff),!IO) else true),
        wr(sh(0)+15,0x0607ff00,!IO), wr(sh(0)+16,FirstAddr,!IO), wr(sh(0)+19,0x06000000,!IO), wr(sh(0)+22,0xf0,!IO),
        wr(sh(1)+15,0x0607df00,!IO), wr(sh(1)+16,FirstAddr,!IO), wr(sh(1)+19,0x06000000,!IO), wr(sh(1)+22,0xf0,!IO),
        wr(sh(1)+23,1,!IO) ),
    wr(cd+18,1,!IO),
    wr(vdp1_reg+8,3,!IO),
    wr(vdp1_reg+19,319,!IO), wr(vdp1_reg+20,223,!IO),
    wr(vdp1_reg+21,0,!IO), wr(vdp1_reg+22,0,!IO), wr(vdp1_reg+23,319,!IO), wr(vdp1_reg+24,223,!IO),
    wr(sat+30,0xffffffff,!IO),
    sat_vdp1_erase(0,0,!IO),
    sat_vdp1_erase(1,0,!IO).

:- pred sat_load_wram_h(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_load_wram_h(LBA,Off,N,Dst,!IO) :-
    (if N>0 then
        B=cart_sec_byte(LBA+(Off>>11),Off /\ 2047),
        sat_wram_h_wb(Dst,B,!IO),
        sat_load_wram_h(LBA,Off+1,N-1,(Dst+1) /\ 0xfffff,!IO)
     else true).

:- pred sat_wram_h_rb(int::in,int::out,io::di,io::uo) is det.
sat_wram_h_rb(Off,B,!IO) :-
    O=Off /\ 0xfffff,
    (if O<0x80000 then rd(sat_wram_h+O,B,!IO) else rd(sat_wram_h_hi+(O-0x80000),B,!IO)).

:- pred sat_wram_h_wb(int::in,int::in,io::di,io::uo) is det.
sat_wram_h_wb(Off,B,!IO) :-
    O=Off /\ 0xfffff,
    (if O<0x80000 then wr(sat_wram_h+O,B /\ 255,!IO) else wr(sat_wram_h_hi+(O-0x80000),B /\ 255,!IO)).

:- pred sat_wram_l_rb(int::in,int::out,io::di,io::uo) is det.
sat_wram_l_rb(Off,B,!IO) :-
    O=Off /\ 0xfffff,
    (if O<0x20000 then rd(sat_wram_l+O,B,!IO) else rd(sat_wram_l_hi+(O-0x20000),B,!IO)).

:- pred sat_wram_l_wb(int::in,int::in,io::di,io::uo) is det.
sat_wram_l_wb(Off,B,!IO) :-
    O=Off /\ 0xfffff,
    (if O<0x20000 then wr(sat_wram_l+O,B /\ 255,!IO) else wr(sat_wram_l_hi+(O-0x20000),B /\ 255,!IO)).

:- pred sat_iso_file_n(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
sat_iso_file_n(BaseLBA,Pos,RootLen,Want,LBA,Size,!IO) :-
    (if Pos>=RootLen then LBA=20, Size=0 else
        Sec=BaseLBA+(Pos>>11), InSec=Pos /\ 2047,
        RLen=cart_sec_byte(Sec,InSec),
        ( if RLen=0 then
            NextPos=((Pos>>11)+1)<<11,
            sat_iso_file_n(BaseLBA,NextPos,RootLen,Want,LBA,Size,!IO)
          else
            Flags=cart_sec_byte(Sec,InSec+25),
            ( if (Flags /\ 2) \= 0 then
                sat_iso_file_n(BaseLBA,Pos+RLen,RootLen,Want,LBA,Size,!IO)
              else if Want=0 then
                L0=cart_sec_byte(Sec,InSec+6), L1=cart_sec_byte(Sec,InSec+7),
                L2=cart_sec_byte(Sec,InSec+8), L3=cart_sec_byte(Sec,InSec+9),
                S0=cart_sec_byte(Sec,InSec+14), S1=cart_sec_byte(Sec,InSec+15),
                S2=cart_sec_byte(Sec,InSec+16), S3=cart_sec_byte(Sec,InSec+17),
                LBA=(L0<<24) \/ (L1<<16) \/ (L2<<8) \/ L3,
                Size=(S0<<24) \/ (S1<<16) \/ (S2<<8) \/ S3
              else
                sat_iso_file_n(BaseLBA,Pos+RLen,RootLen,Want-1,LBA,Size,!IO) ))).

:- pred sat_init_backup(int::in,io::di,io::uo) is det.
sat_init_backup(I,!IO) :-
    (if I<64 then
        M=I /\ 15,
        Ch=(if M=0 then 0x42 else if M=1 then 0x61 else if M=2 then 0x63 else if M=3 then 0x6b
            else if M=4 then 0x55 else if M=5 then 0x70 else if M=6 then 0x52 else if M=7 then 0x61
            else if M=8 then 0x6d else if M=9 then 0x20 else if M=10 then 0x46 else if M=11 then 0x6f
            else if M=12 then 0x72 else if M=13 then 0x6d else if M=14 then 0x61 else 0x74),
        wr(ram+I*2,0,!IO), wr(ram+I*2+1,Ch,!IO),
        sat_init_backup(I+1,!IO)
     else true).

:- pred sat_bios_w16(int::in,int::in,io::di,io::uo) is det.
sat_bios_w16(ByteAddr,W,!IO) :- wr(sat_bios_rom+((ByteAddr /\ 0xffff)>>1),W /\ 0xffff,!IO).

:- pred sat_bios_w32(int::in,int::in,io::di,io::uo) is det.
sat_bios_w32(ByteAddr,V,!IO) :-
    sat_bios_w16(ByteAddr,(V>>16) /\ 0xffff,!IO),
    sat_bios_w16(ByteAddr+2,V /\ 0xffff,!IO).

:- pred sat_wram_h_w32(int::in,int::in,io::di,io::uo) is det.
sat_wram_h_w32(Off,V,!IO) :-
    sat_wram_h_wb(Off,(V>>24) /\ 255,!IO), sat_wram_h_wb(Off+1,(V>>16) /\ 255,!IO),
    sat_wram_h_wb(Off+2,(V>>8) /\ 255,!IO), sat_wram_h_wb(Off+3,V /\ 255,!IO).

:- pred sat_init_bios(io::di,io::uo) is det.
sat_init_bios(!IO) :-
    sat_bios_w16(0x0800,0x002b,!IO), sat_bios_w16(0x0802,0x0009,!IO),
    sat_bios_w16(0x0804,0x000b,!IO), sat_bios_w16(0x0806,0x0009,!IO),
    sat_init_trampolines_at(0,0x1000,!IO),
    sat_init_vec_table(0,!IO),
    sat_init_bup_table(0,!IO),
    sat_wram_h_w32(0x0248,0x00000000,!IO),
    sat_wram_h_w32(0x0260,0x06001e00,!IO),
    sat_wram_h_w32(0x026c,0x00000838,!IO),
    sat_wram_h_w32(0x0284,0x00000804,!IO),
    sat_wram_h_w32(0x029c,0x0000083c,!IO),
    sat_wram_h_w32(0x02dc,0x00000804,!IO),
    sat_wram_h_w32(0x0300,0x00000810,!IO),
    sat_wram_h_w32(0x0304,0x00000814,!IO),
    sat_wram_h_w32(0x0310,0x00000818,!IO),
    sat_wram_h_w32(0x0314,0x0000081c,!IO),
    sat_wram_h_w32(0x0320,0x00000820,!IO),
    sat_wram_h_w32(0x0324,0x00000000,!IO),
    sat_wram_h_w32(0x0340,0x00000828,!IO),
    sat_wram_h_w32(0x0344,0x0000082c,!IO),
    sat_wram_h_w32(0x0348,0xffffffff,!IO),
    sat_wram_h_w32(0x0354,0x00000900,!IO),
    sat_wram_h_w32(0x0358,0x00000840,!IO).

:- pred sat_bios_hle(int::in,int::in,io::di,io::uo) is det.
sat_bios_hle(C,PC,!IO) :-
    Base=sh(C),
    rd(Base+4,R4,!IO), rd(Base+5,R5,!IO), rd(Base+6,R6,!IO),
    rd(Base+19,VBR,!IO),
    ( if PC=0x08f0 then wr(Base+16,0x000008f0,!IO), wr(Base+23,1,!IO)    % the slave's routine returned: park again
      else if PC=0x0810 then
        (if R4>=0x40,R4<0x60 then
            sat_wram_h_w32(0x0900+(R4-0x40)*4,R5,!IO),
            H=(if R5=0 then 0x00000800 else 0x00001000+(R4-0x40)*0x40),
            sat_wram_h_w32(R4*4,H,!IO)
         else sat_sh2_write(C,(VBR+((R4 /\ 0xff)*4)) /\ 0x07ffffff,4,R5,!IO))
      else if PC=0x0814 then
        (if R4>=0x40,R4<0x60 then
            sat_sh2_read(C,0x06000900+(R4-0x40)*4,4,Val,!IO), wr(Base+0,Val,!IO)
         else sat_sh2_read(C,(VBR+((R4 /\ 0xff)*4)) /\ 0x07ffffff,4,Val,!IO), wr(Base+0,Val,!IO))
      else if PC=0x0818 then
        VNum=R4 /\ 0xff,
        HVal=(if R5 \= 0 then R5
              else if VNum>=0x40,VNum<0x60 then 0x00001000+(VNum-0x40)*0x40
              else 0x00000800),
        sat_sh2_write(C,(VBR+VNum*4) /\ 0x07ffffff,4,HVal,!IO)
      else if PC=0x081c then
        sat_sh2_read(C,(VBR+((R4 /\ 0xff)*4)) /\ 0x07ffffff,4,Val,!IO), wr(Base+0,Val,!IO)
      else if PC=0x0820 then
        Clk=R4 /\ 1, wr(sat_ext+600,Clk,!IO), sat_wram_h_w32(0x0324,Clk,!IO)
      else if PC=0x0828 then
        wr(sat+30,R4 /\ 0xffffffff,!IO), sat_wram_h_w32(0x0348,R4 /\ 0xffffffff,!IO),
        sat_scu_check_pending(!IO)
      else if PC=0x082c then
        rd(sat+30,OldM,!IO), NewM=(OldM /\ R4) \/ R5,
        wr(sat+30,NewM /\ 0xffffffff,!IO), sat_wram_h_w32(0x0348,NewM /\ 0xffffffff,!IO),
        sat_scu_check_pending(!IO)
      else if PC=0x0838 then wr(Base+0,0,!IO)
      else if PC=0x083c then sat_cdb_reset(!IO), wr(Base+0,0,!IO)
      else if PC=0x0840 then
        sat_sh2_write(C,R6 /\ 0x07ffffff,4,0x00010001,!IO),
        sat_sh2_write(C,(R6+4) /\ 0x07ffffff,4,0,!IO),
        sat_sh2_write(C,(R6+8) /\ 0x07ffffff,4,0,!IO),
        sat_wram_h_w32(0x0354,0x00000900,!IO),
        wr(Base+0,0,!IO)
      else if PC=0x0858 then
        sat_sh2_write(C,R6 /\ 0x07ffffff,4,32768,!IO),
        sat_sh2_write(C,(R6+4) /\ 0x07ffffff,4,512,!IO),
        sat_sh2_write(C,(R6+8) /\ 0x07ffffff,4,64,!IO),
        sat_sh2_write(C,(R6+12) /\ 0x07ffffff,4,32000,!IO),
        sat_sh2_write(C,(R6+16) /\ 0x07ffffff,4,500,!IO),
        sat_sh2_write(C,(R6+20) /\ 0x07ffffff,4,0,!IO),
        wr(Base+0,0,!IO)
      else if PC=0x0860 then
        wr(Base+0,0xffffffff,!IO)
      else wr(Base+0,0,!IO) ).

:- pred sat_init_trampolines_at(int::in,int::in,io::di,io::uo) is det.
sat_init_trampolines_at(I,Base,!IO) :-
    (if I<32 then
        A=Base+I*0x40,
        sat_bios_w16(A+0,0x2f06,!IO),  sat_bios_w16(A+2,0x2f16,!IO),
        sat_bios_w16(A+4,0x2f26,!IO),  sat_bios_w16(A+6,0x2f36,!IO),
        sat_bios_w16(A+8,0x2f46,!IO),  sat_bios_w16(A+10,0x2f56,!IO),
        sat_bios_w16(A+12,0x2f66,!IO), sat_bios_w16(A+14,0x2f76,!IO),
        sat_bios_w16(A+16,0x4f02,!IO), sat_bios_w16(A+18,0x4f12,!IO),
        sat_bios_w16(A+20,0x4f22,!IO),
        sat_bios_w16(A+22,0xd009,!IO),
        sat_bios_w16(A+24,0x6002,!IO),
        sat_bios_w16(A+26,0x2008,!IO),
        sat_bios_w16(A+28,0x8901,!IO),
        sat_bios_w16(A+30,0x400b,!IO),
        sat_bios_w16(A+32,0x0009,!IO),
        sat_bios_w16(A+34,0x4f26,!IO),
        sat_bios_w16(A+36,0x4f16,!IO),
        sat_bios_w16(A+38,0x4f06,!IO),
        sat_bios_w16(A+40,0x67f6,!IO), sat_bios_w16(A+42,0x66f6,!IO),
        sat_bios_w16(A+44,0x65f6,!IO), sat_bios_w16(A+46,0x64f6,!IO),
        sat_bios_w16(A+48,0x63f6,!IO), sat_bios_w16(A+50,0x62f6,!IO),
        sat_bios_w16(A+52,0x61f6,!IO), sat_bios_w16(A+54,0x60f6,!IO),
        sat_bios_w16(A+56,0x002b,!IO),
        sat_bios_w16(A+58,0x0009,!IO),
        sat_bios_w32(A+60,0x06000900+I*4,!IO),
        sat_init_trampolines_at(I+1,Base,!IO)
     else true).

:- pred sat_init_vec_table(int::in,io::di,io::uo) is det.
sat_init_vec_table(V,!IO) :-
    (if V<128 then
        H=(if V>=0x40,V<0x60 then 0x00001000+(V-0x40)*0x40 else 0x00000800),
        sat_wram_h_w32(V*4,H,!IO),
        sat_wram_h_w32(0x400+V*4,0x00000800,!IO),
        sat_init_vec_table(V+1,!IO)
     else true).

:- pred sat_init_bup_table(int::in,io::di,io::uo) is det.
sat_init_bup_table(I,!IO) :-
    (if I<12 then
        sat_bios_w32(0x0900+I*4,0x00000850+I*4,!IO),
        sat_init_bup_table(I+1,!IO)
     else true).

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

:- pred sat_cache_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_cache_read(C,Off,S,V,!IO) :-
    ( if S=4 then sat_cache_read(C,Off,2,H,!IO), sat_cache_read(C,(Off+2)/\0xfff,2,L,!IO), V=(H<<16)\/L
      else rd(sat_cache_ram(C)+((Off /\ 0xfff)>>1),W,!IO),
           V=(if S=1 then (if (Off/\1)=0 then W>>8 else W/\255) else W) ).

:- pred sat_cache_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_cache_write(C,Off,S,V,!IO) :-
    ( if S=4 then sat_cache_write(C,Off,2,(V>>16)/\65535,!IO), sat_cache_write(C,(Off+2)/\0xfff,2,V/\65535,!IO)
      else sat_wordram_w8(sat_cache_ram(C),Off /\ 0xfff,S,V,!IO) ).

:- pred sat_sh2_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_sh2_read(C,P,S,V,!IO) :-
    (if P<0x06000000,(P<0x00200000 ; P>=0x00300000) then dbg_w(8+C,P,S,0,!IO) else true),
    ( if S=4 then
        ( if P>=0x05800000,P<0x05900000, ( P<0x05890000 ; (P /\ 0x8000) \= 0 ) then
            sat_cdblock_fifo_r16(H,!IO), sat_cdblock_fifo_r16(L,!IO), V=(H<<16) \/ L
          else sat_sh2_read(C,P,2,H,!IO), sat_sh2_read(C,(P+2) /\ 0x07ffffff,2,L,!IO), V=(H<<16) \/ L )
      else if P<0x00100000 then
        rd(sat_bios_rom+((P /\ 0xffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x06000000 then
        Off=P /\ 0xfffff,
        (if S=1 then sat_wram_h_rb(Off,V,!IO)
         else sat_wram_h_rb(Off,B0,!IO), sat_wram_h_rb((Off+1) /\ 0xfffff,B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x00200000,P<0x00300000 then
        Off=P /\ 0xfffff,
        (if S=1 then sat_wram_l_rb(Off,V,!IO)
         else sat_wram_l_rb(Off,B0,!IO), sat_wram_l_rb((Off+1) /\ 0xfffff,B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x02400000,P<0x02800000 then
        rd(sat_cart_ram+((P /\ 0x3fffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x02000000,P<0x05000000 then
        ( if P>=0x04fffffe then rd(sat_ext+601,ID,!IO), V=(if S=1 then (if (P/\1)=1 then ID else 0xff) else 0xff00 \/ ID)
          else V=0 )
      else if P>=0x00180000,P<0x00190000 then
        Off=P /\ 0xffff,
        (if S=1 then rd(ram+Off,V,!IO)
         else rd(ram+Off,B0,!IO), rd(ram+((Off+1) /\ 0xffff),B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x00100000,P<0x00100080 then sat_smpc_read(P /\ 0x7f,S,V,!IO)
      else if P>=0x05800000,P<0x05900000 then
        ( if P>=0x05890000,P<0x05890040 then sat_cdblock_read(P /\ 0x3f,S,V,!IO)
          else if ( P<0x05890000 ; (P /\ 0x8000) \= 0 ) then sat_cdblock_fifo_r16(W,!IO),
               V=(if S=1 then (if (P/\1)=0 then W>>8 else W/\255) else W)
          else V=0 )
      else if P>=0x05a00000,P<0x05b00000 then
        Off=P /\ 0x7ffff,
        (if S=1 then rd(sat_snd_ram+Off,V,!IO)
         else rd(sat_snd_ram+Off,B0,!IO), rd(sat_snd_ram+((Off+1) /\ 0x7ffff),B1,!IO), V=(B0<<8) \/ B1)
      else if P>=0x05b00000,P<0x05b10000 then sat_scsp_read(P /\ 0xfff,S,V,!IO)
      else if P>=0x05c00000,P<0x05c80000 then
        rd(sat_vdp1_vram+((P /\ 0x7ffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05c80000,P<0x05d00000 then
        rd(vdp1_reg+16,DFB,!IO),
        rd(sat_vdp1_fb(1-DFB)+((P /\ 0x3ffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05d00000,P<0x05d80000 then sat_vdp1_reg_read(P /\ 0x1e,V,!IO)
      else if P>=0x05e00000,P<0x05e80000 then
        rd(sat_vdp2_vram+((P /\ 0x7ffff)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05f00000,P<0x05f80000 then
        rd(sat_cram+((P /\ 0xffe)>>1),W,!IO),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05f80000,P<0x05fe0000 then
        ROff=P /\ 0x1fe,
        ( if ROff=4 ; ROff=8 ; ROff=10 then
            rd(sat+56,Std,!IO),
            ( if Std=1 then rd(33,CurY,!IO),
                ( if ROff=4 then rd(sat_ext+602,Odd,!IO),
                    VBlk=(if CurY>=224 then 8 else 0), W=VBlk \/ (Odd<<1)
                  else if ROff=8 then rd(sat+27,FRC,!IO), W=(FRC*17) /\ 0x1fe
                  else W=CurY /\ 0x3ff )
              else rd(vdp2_reg+(ROff>>1),W,!IO) )
          else rd(vdp2_reg+(ROff>>1),W,!IO) ),
        V=(if S=1 then (if (P /\ 1)=0 then W>>8 else W /\ 255) else W)
      else if P>=0x05fe0000,P<0x05ff0000 then sat_scu_read(P /\ 0xff,S,V,!IO)
      else V=0 ).

:- pred sat_sh2_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_sh2_write(C,P,S,V,!IO) :-
    dbg_w(3+C,P,S,V,!IO),
    ( if S=4 then
        ( if P>=0x05fe0000,P<0x05ff0000 then sat_scu_write32(P /\ 0xfc,V,!IO)
          else if P>=0x05890000,P<0x05890040 then sat_cdblock_write32(P /\ 0x3c,V,!IO)
          else sat_sh2_write(C,P,2,(V>>16) /\ 65535,!IO),
               sat_sh2_write(C,(P+2) /\ 0x07ffffff,2,V /\ 65535,!IO) )
      else if P>=0x06000000 then
        Off=P /\ 0xfffff,
        (if S=1 then sat_wram_h_wb(Off,V,!IO)
         else sat_wram_h_wb(Off,V>>8,!IO), sat_wram_h_wb((Off+1) /\ 0xfffff,V,!IO))
      else if P>=0x00200000,P<0x00300000 then
        Off=P /\ 0xfffff,
        (if S=1 then sat_wram_l_wb(Off,V,!IO)
         else sat_wram_l_wb(Off,V>>8,!IO), sat_wram_l_wb((Off+1) /\ 0xfffff,V,!IO))
      else if P>=0x02400000,P<0x02800000 then sat_wordram_w8(sat_cart_ram,P /\ 0x3fffff,S,V,!IO)
      else if P>=0x00180000,P<0x00190000 then
        Off=P /\ 0xffff,
        (if S=1 then wr(ram+Off,V /\ 255,!IO)
         else wr(ram+Off,(V>>8) /\ 255,!IO), wr(ram+((Off+1) /\ 0xffff),V /\ 255,!IO))
      else if P>=0x00100000,P<0x00100080 then sat_smpc_write(P /\ 0x7f,V,!IO)
      else if P>=0x01000000,P<0x01800000 then sat_cpu_wake(1,!IO)
      else if P>=0x01800000,P<0x02000000 then sat_cpu_wake(0,!IO)
      else if P>=0x05800000,P<0x05900000 then
        (if P>=0x05890000,P<0x05890040 then sat_cdblock_write32(P /\ 0x3c,V,!IO) else true)
      else if P>=0x05a00000,P<0x05b00000 then
        Off=P /\ 0x7ffff,
        (if S=1 then wr(sat_snd_ram+Off,V /\ 255,!IO)
         else wr(sat_snd_ram+Off,(V>>8) /\ 255,!IO), wr(sat_snd_ram+((Off+1) /\ 0x7ffff),V /\ 255,!IO))
      else if P>=0x05b00000,P<0x05b10000 then sat_scsp_write(P /\ 0xfff,S,V,!IO)
      else if P>=0x05c00000,P<0x05c80000 then sat_wordram_w8(sat_vdp1_vram,P /\ 0x7ffff,S,V,!IO)
      else if P>=0x05c80000,P<0x05d00000 then
        rd(vdp1_reg+16,DFB,!IO), sat_wordram_w8(sat_vdp1_fb(1-DFB),P /\ 0x3ffff,S,V,!IO)
      else if P>=0x05d00000,P<0x05d80000 then sat_vdp1_reg_write(P /\ 0x1e,V,!IO)
      else if P>=0x05e00000,P<0x05e80000 then
        par_join(0,!IO), sat_wordram_w8(sat_vdp2_vram,P /\ 0x7ffff,S,V,!IO)
      else if P>=0x05f00000,P<0x05f80000 then
        par_join(0,!IO),
        Idx=(P /\ 0xffe)>>1, W=V /\ 0xffff,
        (if S=2 then
            wr(sat_cram+Idx,W,!IO),
            rd(vdp2_reg+7,RAMCTL,!IO), CRMD=(RAMCTL>>12) /\ 3,
            ( if CRMD=2 then
                CIdx=Idx>>1, rd(sat_cram+(CIdx<<1),CW0,!IO), rd(sat_cram+(CIdx<<1)+1,CW1,!IO),
                wr(sat_pal+CIdx,0xff000000 \/ ((CW0 /\ 255)<<16) \/ (CW1 /\ 0xffff),!IO)
              else wr(sat_pal+Idx,bgr555_rgba(W) \/ 0xff000000,!IO) )
         else true)
      else if P>=0x05f80000,P<0x05fe0000 then
        par_join(0,!IO),
        Idx=(P /\ 0x1fe)>>1,
        (if S=2 then wr(vdp2_reg+Idx,V /\ 0xffff,!IO)
         else rd(vdp2_reg+Idx,Old,!IO),
              W=(if (P /\ 1)=0 then (Old /\ 255) \/ ((V /\ 255)<<8) else (Old /\ 0xff00) \/ (V /\ 255)),
              wr(vdp2_reg+Idx,W,!IO))
      else if P>=0x05fe0000,P<0x05ff0000 then sat_scu_write32(P /\ 0xfc,V,!IO)
      else true ).

:- pred sat_cpu_wake(int::in,io::di,io::uo) is det.
sat_cpu_wake(Target,!IO) :-
    rd(sat+56,Std,!IO),
    ( if Std=1 then
        oc_b(Target,0x11,St,!IO),oc_wb(Target,0x11,St \/ 0x80,!IO),
        rd(sh(Target)+48,F,!IO),wr(sh(Target)+52,F,!IO),
        % A parked slave answers the signal by calling the routine the master left at 0x06000250.
        rd(sh(1)+16,SPC,!IO), rd(sh(1)+23,Slp,!IO), rd(sat+25,On,!IO),
        (if Target=1, On=1, Slp=1, SPC=0x000008f0 then
            sat_sh2_read(0,0x06000250,4,E,!IO), rd(sh(1)+19,VBR,!IO), sat_sh2_read(0,(VBR+0x190) /\ 0xffffffff,4,H,!IO),
            (if ((E>=0x06000000,E<0x06100000) ; (E>=0x00200000,E<0x00300000)) then
                wr(sh(1)+16,E,!IO), wr(sh(1)+17,0x000008f0,!IO), wr(sh(1)+23,0,!IO)
             else if ((H>=0x06000000,H<0x06100000) ; (H>=0x00200000,H<0x00300000)) then
                % No routine was left there, but the game has put its own handler in the slave's
                % vector table for the input-capture interrupt (vector 0x64): the waiting slave, which
                % has interrupts open, takes that interrupt.
                rd(sh(1)+22,SR,!IO), wr(sh(1)+22,SR /\ 0xffffff0f,!IO), sat_fire_sh2_vec(1,0x64,15,!IO)
             else true)
         else true)
      else wr(sh(Target)+23,0,!IO) ).

:- pred sat_fire_sh2_vec(int::in,int::in,int::in,io::di,io::uo) is det.
sat_fire_sh2_vec(C,Vec,IRL,!IO) :-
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
     else true).

% SH-2 on-chip register bytes are kept four to a cell, big-endian, at sat_ext+C*128+(R>>2).
:- pred oc_b(int::in,int::in,int::out,io::di,io::uo) is det.
oc_b(C,R,V,!IO) :- rd(sat_ext+C*128+(R>>2),W,!IO),V=(W>>((3-(R /\ 3))*8)) /\ 255.
:- pred oc_wb(int::in,int::in,int::in,io::di,io::uo) is det.
oc_wb(C,R,V,!IO) :- I=sat_ext+C*128+(R>>2),rd(I,W,!IO),Sh=(3-(R /\ 3))*8,
    wr(I,(W /\ (\ (255<<Sh))) \/ ((V /\ 255)<<Sh),!IO).

% Free-running timer: FRC in sh(C)+48 (fraction +49), OCRA +50, OCRB +51, ICR +52.
% Compare matches and overflow latch into FTCSR; a match on A clears the counter when CCLRA is set.
:- pred sat_frt_step(int::in,int::in,io::di,io::uo) is det.
sat_frt_step(C,Cycles,!IO) :- B=sh(C),
    oc_b(C,0x16,TCR,!IO),CKS=TCR /\ 3,
    (if CKS=3 then true else
        Div=(if CKS=0 then 8 else if CKS=1 then 32 else 128),
        rd(B+49,Fr,!IO),T=Fr+Cycles,Ticks=T//Div,wr(B+49,T rem Div,!IO),
        rd(B+48,F0,!IO),F1=F0+Ticks,
        rd(B+50,OA,!IO),rd(B+51,OB,!IO),oc_b(C,0x11,St,!IO),
        HA=(if (OA>F0,OA=<F1 ; OA+0x10000>F0,OA+0x10000=<F1) then 8 else 0),
        HB=(if (OB>F0,OB=<F1 ; OB+0x10000>F0,OB+0x10000=<F1) then 4 else 0),
        (if HA=8,St /\ 1=1 then NF=(if F1>OA then (F1-OA-1) rem (OA+1) else F1),OV=0
         else NF=F1 /\ 0xffff,OV=(if F1>0xffff then 2 else 0)),
        wr(B+48,NF,!IO),
        (if (HA \/ HB \/ OV) \= 0 then oc_wb(C,0x11,St \/ HA \/ HB \/ OV,!IO) else true)).
% Watchdog timer in interval mode: WTCSR in sh(C)+53, WTCNT +54, fraction +55.
:- pred sat_wdt_step(int::in,int::in,io::di,io::uo) is det.
sat_wdt_step(C,Cycles,!IO) :- B=sh(C),rd(B+53,CSR,!IO),
    (if CSR /\ 0x20=0 then true else
        K=CSR /\ 7,
        Div=(if K=0 then 2 else if K=1 then 64 else if K=2 then 128 else if K=3 then 256
             else if K=4 then 512 else if K=5 then 1024 else if K=6 then 4096 else 8192),
        rd(B+55,Fr,!IO),T=Fr+Cycles,Ticks=T//Div,wr(B+55,T rem Div,!IO),
        rd(B+54,Cnt,!IO),N=Cnt+Ticks,wr(B+54,N /\ 255,!IO),
        (if N>255 then wr(B+53,CSR \/ 0x80,!IO) else true)).
% Deliver the highest-priority pending on-chip interrupt (FRT, WDT) or, for the slave CPU,
% its blanking interrupt lines (vertical: level 6, vector 0x43; horizontal: level 2, vector 0x41).
:- pred sat_onchip_irq(int::in,io::di,io::uo) is det.
sat_onchip_irq(C,!IO) :- B=sh(C),
    oc_b(C,0x10,TIER,!IO),oc_b(C,0x11,FTCSR,!IO),FP=TIER /\ FTCSR /\ 0x8e,
    (if FP \= 0 then oc_b(C,0x60,PB,!IO),FL=PB /\ 15,
        (if FP /\ 0x80 \= 0 then oc_b(C,0x66,FV0,!IO)
         else if FP /\ 0x0c \= 0 then oc_b(C,0x67,FV0,!IO) else oc_b(C,0x68,FV0,!IO)),FV=FV0 /\ 127
     else FL=0,FV=0),
    rd(B+53,WCSR,!IO),
    (if WCSR /\ 0xc0=0x80 then oc_b(C,0xe3,PA,!IO),WL=(PA>>4) /\ 15,oc_b(C,0xe4,WV0,!IO),WV=WV0 /\ 127
     else WL=0,WV=0),
    (if C=1 then rd(sat_ext+612,VBP,!IO),rd(sat_ext+613,HBP,!IO) else VBP=0,HBP=0),
    rd(B+22,SR,!IO),Mask=(SR>>4) /\ 15,
    % DMA controller: a channel whose transfer has ended (TE) with its interrupt enabled (IE) asks at
    % the DMAC priority in IPRA, with the vector number in its VCRDMA register.
    rd(B+32+3,D0,!IO),rd(B+32+7,D1,!IO),oc_b(C,0xe2,PD,!IO),DL=PD /\ 15,
    (if (D0 /\ 6)=6 then rd(B+32+8,DV0,!IO),DV=DV0 /\ 127 else if (D1 /\ 6)=6 then rd(B+32+10,DV1,!IO),DV=DV1 /\ 127 else DV=0),
    (if DV\=0,DL>Mask,DL>=FL,DL>=WL,(DL>=6 ; VBP=0) then sat_fire_sh2_vec(C,DV,DL,!IO)
     else if FL>=WL,FL>Mask,(FL>=6 ; VBP=0) then sat_fire_sh2_vec(C,FV,FL,!IO)
     else if WL>Mask,(WL>=6 ; VBP=0) then sat_fire_sh2_vec(C,WV,WL,!IO)
     else if VBP=1,Mask<6 then wr(sat_ext+612,0,!IO),sat_fire_sh2_vec(C,0x43,6,!IO)
     else if HBP=1,Mask<2 then wr(sat_ext+613,0,!IO),sat_fire_sh2_vec(C,0x41,2,!IO)
     else true).
% On-chip register state the BIOS leaves behind on each SH-2: FRT at priority 15 and the
% standard vector numbers for the FRT (0x64..0x66), WDT (0x68), DMAC (0x6c, 0x6d) and divider (0x6e).
:- pred sat_onchip_init(int::in,io::di,io::uo) is det.
sat_onchip_init(C,!IO) :- B=sh(C),
    oc_wb(C,0x60,0x0f,!IO),oc_wb(C,0x61,0x00,!IO),oc_wb(C,0x62,0x60,!IO),oc_wb(C,0x63,0x61,!IO),
    oc_wb(C,0x64,0x62,!IO),oc_wb(C,0x65,0x63,!IO),oc_wb(C,0x66,0x64,!IO),oc_wb(C,0x67,0x65,!IO),
    oc_wb(C,0x68,0x66,!IO),oc_wb(C,0x69,0x00,!IO),oc_wb(C,0xe2,0x00,!IO),oc_wb(C,0xe3,0x00,!IO),
    oc_wb(C,0xe4,0x68,!IO),oc_wb(C,0xe5,0x69,!IO),
    oc_wb(C,0x10,0x01,!IO),oc_wb(C,0x11,0x00,!IO),oc_wb(C,0x16,0x00,!IO),oc_wb(C,0x17,0xe0,!IO),
    wr(B+48,0,!IO),wr(B+49,0,!IO),wr(B+50,0xffff,!IO),wr(B+51,0xffff,!IO),wr(B+52,0,!IO),
    wr(B+53,0,!IO),wr(B+54,0,!IO),wr(B+55,0,!IO).
% One scan line of retail-mode CPU time: both SH-2s in six interleaved slices of 150 instructions,
% with their timers advanced by the matching share of the 1820 clock cycles in a line.
:- pred sat_run_slices(int::in,io::di,io::uo) is det.
sat_run_slices(I,!IO) :- (if I<6 then
    sat_frt_step(0,303,!IO),sat_wdt_step(0,303,!IO),sat_onchip_irq(0,!IO),sh2_run(0,150,!IO),
    rd(sat+25,SSH,!IO),
    (if SSH=1 then sat_frt_step(1,303,!IO),sat_wdt_step(1,303,!IO),sat_onchip_irq(1,!IO),sh2_run(1,150,!IO)
     else true),
    sat_run_slices(I+1,!IO) else true).

:- pred sat_sh_onchip_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_sh_onchip_read(C,A,S,V,!IO) :-
    R=A /\ 0x1ff, OC=sat_ext+C*128, rd(sat+56,Std,!IO),
    ( if Std=1,R>=0x10,R<0x1a,S>1 then
        sat_sh_onchip_read(C,R,1,H,!IO),sat_sh_onchip_read(C,R+1,1,L,!IO),
        (if S=2 then V=(H<<8) \/ L
         else sat_sh_onchip_read(C,R+2,1,H2,!IO),sat_sh_onchip_read(C,R+3,1,L2,!IO),
            V=(H<<24) \/ (L<<16) \/ (H2<<8) \/ L2)
      else if Std=1,(R=0x12 ; R=0x13) then rd(sh(C)+48,F,!IO),V=(if R=0x12 then (F>>8) /\ 255 else F /\ 255)
      else if Std=1,(R=0x14 ; R=0x15) then oc_b(C,0x17,TOCR,!IO),
        rd(sh(C)+(if TOCR /\ 16=0 then 50 else 51),OC1,!IO),V=(if R=0x14 then (OC1>>8) /\ 255 else OC1 /\ 255)
      else if Std=1,(R=0x18 ; R=0x19) then rd(sh(C)+52,IC,!IO),V=(if R=0x18 then (IC>>8) /\ 255 else IC /\ 255)
      else if Std=1,R=0x80 then rd(sh(C)+53,WC,!IO),rd(sh(C)+54,WN,!IO),
        V=(if S=1 then WC \/ 0x18 else ((WC \/ 0x18)<<8) \/ WN)
      else if Std=1,R=0x81 then rd(sh(C)+54,V,!IO)
      else if R=0x12 ; R=0x13 then rd(sat+27,FRC,!IO),
        (if S=2 then V=FRC /\ 0xffff else V=(if R=0x12 then (FRC>>8)/\255 else FRC/\255))
      else if R>=0x180,R<0x1b4 then rd(sh(C)+32+((R-0x180)>>2),W,!IO),
        V=(if S=4 then W else if S=2 then (if (R/\2)=0 then (W>>16)/\65535 else W/\65535) else (W>>((3-(R/\3))*8))/\255)
      else rd(OC+(R>>2),W,!IO),
        V=(if S=4 then W else if S=2 then (if (R/\2)=0 then (W>>16)/\65535 else W/\65535) else (W>>((3-(R/\3))*8))/\255) ).

:- pred sat_sh_onchip_write(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_sh_onchip_write(C,A,S,V,!IO) :-
    R=A /\ 0x1ff, OC=sat_ext+C*128, rd(sat+56,Std,!IO),
    ( if Std=1,R>=0x10,R<0x1a,S>1 then
        (if S=2 then sat_sh_onchip_write(C,R,1,(V>>8) /\ 255,!IO),sat_sh_onchip_write(C,R+1,1,V /\ 255,!IO)
         else sat_sh_onchip_write(C,R,2,(V>>16) /\ 65535,!IO),sat_sh_onchip_write(C,R+2,2,V /\ 65535,!IO))
      else if Std=1,R=0x11 then oc_b(C,0x11,Old,!IO),oc_wb(C,0x11,(Old /\ V /\ 0x8e) \/ (V /\ 1),!IO)
      else if Std=1,(R=0x12 ; R=0x13) then rd(sh(C)+48,F,!IO),
        wr(sh(C)+48,(if R=0x12 then (F /\ 255) \/ ((V /\ 255)<<8) else (F /\ 0xff00) \/ (V /\ 255)),!IO)
      else if Std=1,(R=0x14 ; R=0x15) then oc_b(C,0x17,TOCR,!IO),
        I=sh(C)+(if TOCR /\ 16=0 then 50 else 51),rd(I,F,!IO),
        wr(I,(if R=0x14 then (F /\ 255) \/ ((V /\ 255)<<8) else (F /\ 0xff00) \/ (V /\ 255)),!IO)
      else if Std=1,R=0x80,S=2 then
        (if (V>>8) /\ 255=0xa5 then rd(sh(C)+53,WC,!IO),wr(sh(C)+53,(V /\ 0x7f) \/ (WC /\ V /\ 0x80),!IO)
         else if (V>>8) /\ 255=0x5a then wr(sh(C)+54,V /\ 255,!IO) else true)
      else if R=0x12 then wr(sat+27,(V /\ 255)<<8,!IO)
      else if R=0x13 then rd(sat+27,F,!IO), wr(sat+27,(F /\ 0xff00) \/ (V /\ 255),!IO)
      else if R>=0x180,R<0x1c0 then
        Idx=(R-0x180)>>2, wr(sh(C)+32+Idx,V,!IO),
        ( if Std=1 then
            % Retail discs: a channel runs once its own enable bit and the controller's master enable
            % (DMAOR bit 0) are both set, whichever is written last.
            ( if (Idx=3 ; Idx=7 ; Idx=12) then
                rd(sh(C)+32+12,Or,!IO), rd(sh(C)+32+3,C0,!IO), rd(sh(C)+32+7,C1,!IO),
                (if (Or /\ 1)\=0,(C0 /\ 3)=1 then sat_sh_dma(C,0,!IO) else true),
                (if (Or /\ 1)\=0,(C1 /\ 3)=1 then sat_sh_dma(C,1,!IO) else true)
              else true )
          else if Idx=3, (V /\ 1) \= 0 then sat_sh_dma(C,0,!IO)
          else if Idx=7, (V /\ 1) \= 0 then sat_sh_dma(C,1,!IO)
          else true )
      else
        Idx=R>>2, rd(OC+Idx,Old,!IO),
        ( if S=4 then New=V /\ 0xffffffff
          else if S=2 then (if (R/\2)=0 then New=(Old /\ 0xffff) \/ ((V/\0xffff)<<16) else New=(Old /\ 0xffff0000) \/ (V/\0xffff))
          else Sh=(3-(R/\3))*8, Msk = \ (255<<Sh), New=(Old /\ Msk) \/ ((V /\ 255)<<Sh) ),
        wr(OC+Idx,New,!IO) ).

:- pred sat_sh_dma(int::in,int::in,io::di,io::uo) is det.
sat_sh_dma(C,Ch,!IO) :-
    Base=sh(C)+32+Ch*4,
    rd(Base+0,Src,!IO), rd(Base+1,Dst,!IO), rd(Base+2,Cnt,!IO), rd(Base+3,Ctl,!IO),
    TS=(Ctl>>10) /\ 3, SM=(Ctl>>12) /\ 3, DM=(Ctl>>14) /\ 3,
    Unit=(if TS=0 then 1 else if TS=1 then 2 else if TS=2 then 4 else 16),
    DS=(if DM=1 then (if TS=3 then 4 else Unit) else if DM=2 then -(if TS=3 then 4 else Unit) else 0),
    SS=(if SM=1 then (if TS=3 then 4 else Unit) else if SM=2 then -(if TS=3 then 4 else Unit) else 0),
    Count=(if Cnt=0 then 0 else if TS=3 then Cnt*4 else Cnt),
    US=(if TS=3 then 4 else Unit),
    sat_dma_copy_step(C,Src,Dst,Count,US,SS,DS,!IO),
    wr(Base+3,Ctl \/ 2,!IO).

:- pred sat_dma_copy_step(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_copy_step(C,Src0,Dst0,Cnt,US,SS,DS,!IO) :-
    (if Cnt>0 then
        SrcU=(Src0>>29) /\ 7, DstU=(Dst0>>29) /\ 7,
        (if SrcU=6 then sat_cache_read(C,Src0,US,V,!IO) else sat_sh2_read(C,Src0 /\ 0x07ffffff,US,V,!IO)),
        (if DstU=6 then sat_cache_write(C,Dst0,US,V,!IO) else sat_sh2_write(C,Dst0 /\ 0x07ffffff,US,V,!IO)),
        sat_dma_copy_step(C,(Src0+SS) /\ 0xffffffff,(Dst0+DS) /\ 0xffffffff,Cnt-1,US,SS,DS,!IO)
     else true).

% SMPC: Dual SH-2 / Sound 68EC000 Reset & Standard Digital Controller INTBACK.
:- func sat_smpc_area(int) = int.
sat_smpc_area(C) = (if C=0x4a then 1 else if C=0x54 then 2 else if C=0x55 then 4
    else if C=0x42 then 5 else if C=0x4b then 6 else if C=0x41 then 10
    else if C=0x45 then 12 else if C=0x4c then 13 else 4).

:- pred sat_smpc_fill_status(io::di,io::uo) is det.
sat_smpc_fill_status(!IO) :-
    Area=sat_smpc_area(cart(0x40)),
    rd(sat_ext+603,Resd,!IO),
    wr(sat_ext+256+0,0x80 \/ (Resd<<6),!IO), wr(sat_ext+256+1,0x19,!IO),
    wr(sat_ext+256+2,0x96,!IO), wr(sat_ext+256+3,0x15,!IO),
    wr(sat_ext+256+4,0x11,!IO), wr(sat_ext+256+5,0x12,!IO),
    wr(sat_ext+256+6,0x00,!IO), wr(sat_ext+256+7,0x00,!IO),
    wr(sat_ext+256+8,0x00,!IO), wr(sat_ext+256+9,Area,!IO),
    wr(sat_ext+256+10,0x34,!IO), wr(sat_ext+256+11,0x00,!IO),
    wr(sat_ext+256+12,0x00,!IO), wr(sat_ext+256+13,0x00,!IO),
    wr(sat_ext+256+14,0x00,!IO), wr(sat_ext+256+15,0x00,!IO).

:- pred sat_smpc_pad_bytes(int::out,int::out,io::di,io::uo) is det.
sat_smpc_pad_bytes(B2,B3,!IO) :-
    rd(30,Pad,!IO),
    P7=(if Pad /\ 8 \= 0 then 128 else 0),   P6=(if Pad /\ 4 \= 0 then 64 else 0),
    P5=(if Pad /\ 2 \= 0 then 32 else 0),    P4=(if Pad /\ 1 \= 0 then 16 else 0),
    P3=(if Pad /\ 128 \= 0 then 8 else 0),   P2=(if Pad /\ 64 \= 0 then 4 else 0),
    P1=(if Pad /\ 32 \= 0 then 2 else 0),    P0=(if Pad /\ 16 \= 0 then 1 else 0),
    B2 = 255 `xor` (P7 \/ P6 \/ P5 \/ P4 \/ P3 \/ P2 \/ P1 \/ P0),
    X=(if Pad /\ 256 \= 0 then 64 else 0),   Y=(if Pad /\ 512 \= 0 then 32 else 0),
    Z=(if Pad /\ 1024 \= 0 then 16 else 0),  L=(if Pad /\ 2048 \= 0 then 8 else 0),
    R=(if Pad /\ 4096 \= 0 then 128 else 0),
    B3 = 255 `xor` (R \/ X \/ Y \/ Z \/ L).

:- pred sat_smpc_fill_periph(int::in,io::di,io::uo) is det.
sat_smpc_fill_periph(Std,!IO) :-
    sat_smpc_pad_bytes(B2,B3,!IO),
    ( if Std=1 then
        wr(sat_ext+256+0,0xf1,!IO), wr(sat_ext+256+1,0x02,!IO),
        wr(sat_ext+256+2,B2,!IO),   wr(sat_ext+256+3,B3,!IO),
        wr(sat_ext+256+4,0xf0,!IO)
      else
        wr(sat+8,0xf1,!IO), wr(sat+9,0x02,!IO), wr(sat+10,B2,!IO), wr(sat+11,0xff,!IO) ).

% Peripheral port in SH-2 direct mode (PDR/DDR at sat_ext+604.., one cell per port). The lines a game
% drives come back as written; the rest are pulled high. A control pad answers on the low four lines
% with the group chosen by TH (bit 6) and TR (bit 5), active low; port 2 has nothing connected.
:- pred sat_smpc_port(int::in,int::out,io::di,io::uo) is det.
sat_smpc_port(N,V,!IO) :-
    rd(sat_ext+604+N,Out,!IO), rd(sat_ext+606+N,Ddr,!IO),
    Lines=(Out /\ Ddr) \/ (0x7f /\ (\ Ddr)),
    ( if N=0 then
        sat_smpc_pad_bytes(B2,B3,!IO),
        TH=(Lines>>6) /\ 1, TR=(Lines>>5) /\ 1,
        % the four data lines, most significant first
        Nib=( if TH=0,TR=0 then (B3>>4) /\ 15             % R X Y Z
              else if TH=1,TR=0 then B2 /\ 15             % Start A C B
              else if TH=0,TR=1 then (B2>>4) /\ 15        % Right Left Down Up
              else (((B3>>3) /\ 1)<<3) \/ 4 ),           % L 1 0 0
        V=0x80 \/ (Lines /\ 0x60) \/ 0x10 \/ ((Lines /\ Ddr /\ 15) \/ (Nib /\ (\ Ddr) /\ 15))
      else V=0x80 \/ Lines ).

:- pred sat_smpc_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_smpc_read(Off,S,V,!IO) :-
    rd(sat+56,Std,!IO),
    ( if Std=1 then
        ( if Off>=0x20,Off<0x60 then rd(sat_ext+256+((Off-0x20)>>1),B,!IO)
          else if Off>=0x00,Off<0x0e then rd(sat_ext+292+(Off>>1),B,!IO)
          else if Off=0x61 then rd(sat_ext+289,B,!IO)
          else if Off=0x63 then rd(sat_ext+291,Wait,!IO), B=(if Wait>0 then 1 else 0)
          else if Off=0x75 then sat_smpc_port(0,B,!IO)
          else if Off=0x77 then sat_smpc_port(1,B,!IO)
          else if Off=0x79 then rd(sat_ext+606,B,!IO)
          else if Off=0x7b then rd(sat_ext+607,B,!IO)
          else if Off=0x7d then rd(sat_ext+608,B,!IO)
          else B=0 )
      else
        ( if Off>=0x20,Off<0x40 then rd(sat+8+((Off-0x20)>>1),B,!IO)
          else if Off>=0x00,Off<0x0e then rd(sat+(Off>>1),B,!IO)
          else B=0 ) ),
    V=(if S=2 then (if (Off /\ 1)=0 then (B /\ 255)<<8 else B /\ 255) else B /\ 255).

:- pred sat_smpc_write(int::in,int::in,io::di,io::uo) is det.
sat_smpc_write(Off,V,!IO) :-
    B=V /\ 255,
    rd(sat+56,Std,!IO),
    ( if Std=1 then
        ( if Off=0x01;Off=0x03;Off=0x05;Off=0x07;Off=0x09;Off=0x0b;Off=0x0d then
            wr(sat_ext+292+(Off>>1),B,!IO),
            (if Off=0x01 then
                rd(sat_ext+290,Act,!IO),
                rd(sat_ext+291,Wait,!IO),
                (if Wait>0, (B /\ 0x40) \= 0 then
                    wr(sat_ext+291,0,!IO), wr(sat_ext+290,0,!IO), wr(sat_ext+289,0x00,!IO)
                 else if Act=1, (B /\ 0x40) \= 0 then
                    wr(sat_ext+290,0,!IO), wr(sat_ext+289,0x00,!IO)
                 else if Act=1, (B /\ 0x80) \= 0 then
                    wr(sat_ext+290,0,!IO),
                    sat_smpc_fill_periph(1,!IO),
                    wr(sat_ext+289,0xc0,!IO),
                    sat_scu_raise(7,0x47,8,!IO)
                 else true)
             else true)
          else if Off=0x1f then sat_smpc_cmd(B,!IO)
          else if Off=0x63 then wr(sat_ext+288,B /\ 1,!IO)
          else if Off=0x75 then wr(sat_ext+604,B /\ 0x7f,!IO)
          else if Off=0x77 then wr(sat_ext+605,B /\ 0x7f,!IO)
          else if Off=0x79 then wr(sat_ext+606,B /\ 0x7f,!IO)
          else if Off=0x7b then wr(sat_ext+607,B /\ 0x7f,!IO)
          else if Off=0x7d then wr(sat_ext+608,B /\ 3,!IO)
          else true )
      else
        ( if Off=0x01;Off=0x03;Off=0x05;Off=0x07;Off=0x09;Off=0x0b;Off=0x0d then wr(sat+(Off>>1),B,!IO)
          else if Off=0x1f then sat_smpc_cmd(B,!IO)
          else true ) ).

:- pred sat_smpc_cmd(int::in,io::di,io::uo) is det.
sat_smpc_cmd(Cmd,!IO) :-
    rd(sat+56,Std,!IO),
    ( if Cmd=0x00 then wr(sh(0)+23,0,!IO)
      else if Cmd=0x02 then
        % A retail disc may switch the slave on before giving it an entry point; the BIOS then parks it
        % until the master signals it (see sat_cpu_wake). 0x08f0 is the parked address.
        (if Std=1 then sat_sh2_read(0,0x06000250,4,PC0,!IO),
            PC=(if (PC0>=0x06000000,PC0<0x06100000) ; (PC0>=0x00200000,PC0<0x00300000) then PC0 else 0x000008f0)
         else sat_wr_long_be(sat_wram_h,0x0250,PC0,!IO),
            PC=(if PC0>=0x06000000,PC0<0x06080000 then PC0 else 0x06004040)),
        (if Std=1 then sat_onchip_init(1,!IO), sat_sh2_read(0,0x060002ac,4,SP0,!IO),
            SSP=(if SP0>=0x06000000,SP0<0x06100000 then SP0 else 0x06001000)
         else SSP=0x0607df00),
        wr(sh(1)+15,SSP,!IO), wr(sh(1)+16,PC,!IO),
        wr(sh(1)+19,(if Std=1 then 0x06000400 else 0x06000000),!IO),
        wr(sh(1)+22,0xf0,!IO), wr(sh(1)+23,(if PC=0x000008f0 then 1 else 0),!IO), wr(sat+25,1,!IO)
      else if Cmd=0x03 then wr(sh(1)+23,1,!IO), wr(sat+25,0,!IO)
      else if Cmd=0x06 then
        clear(cd,cd+21,!IO),
        sat_wr_long_be(sat_snd_ram,0,SSP,!IO),
        sat_wr_long_be(sat_snd_ram,4,PC68,!IO),
        wr(cd+15,SSP,!IO), wr(cd+16,PC68,!IO), wr(cd+17,0x2700,!IO), wr(cd+18,0,!IO),
        wr(sat+26,1,!IO)
      else if Cmd=0x07 then wr(cd+18,1,!IO), wr(sat+26,0,!IO)
      else if Cmd=0x10 then
        (if Std=1 then
            rd(sat_ext+292,IR0,!IO), rd(sat_ext+293,IR1,!IO),
            WantSt=(IR0 /\ 1), WantPer=(if (IR1 /\ 8) \= 0 then 1 else 0),
            wr(sat_ext+299,WantSt+WantPer*2,!IO), wr(sat_ext+290,0,!IO), wr(sat_ext+291,3,!IO)
         else sat_smpc_fill_periph(0,!IO))
      else if Cmd=0x0e ; Cmd=0x0f then
        (if Std=1 then sat_scu_raise(7,0x47,8,!IO) else true)
      else if Cmd=0x19 then wr(sat_ext+603,0,!IO)
      else if Cmd=0x1a then wr(sat_ext+603,1,!IO)
      else true ),
    (if Std=1 then wr(sat_ext+287,Cmd /\ 255,!IO), wr(sat_ext+288,0,!IO) else true).

% The SMPC is a separate microcontroller: an INTBACK reply (results, status register and
% interrupt) arrives a few scanlines after the command. sat_ext+291 counts the lines left,
% sat_ext+299 holds what was asked for (bit 0 status, bit 1 peripheral data).
:- pred sat_smpc_tick(io::di,io::uo) is det.
sat_smpc_tick(!IO) :-
    rd(sat_ext+291,Wait,!IO),
    ( if Wait>1 then wr(sat_ext+291,Wait-1,!IO)
      else if Wait=1 then
        wr(sat_ext+291,0,!IO),
        rd(sat_ext+299,Want,!IO),
        ( if Want=3 then
            sat_smpc_fill_status(!IO),
            wr(sat_ext+290,1,!IO), wr(sat_ext+289,0x6f,!IO)
          else if Want=1 then
            sat_smpc_fill_status(!IO),
            wr(sat_ext+290,0,!IO), wr(sat_ext+289,0x4f,!IO)
          else if Want=2 then
            sat_smpc_fill_periph(1,!IO),
            wr(sat_ext+290,0,!IO), wr(sat_ext+289,0xc0,!IO)
          else wr(sat_ext+289,0x00,!IO) ),
        wr(sat_ext+287,0x10,!IO),
        sat_scu_raise(7,0x47,8,!IO)
      else true ).

% CD-Block Hardware ($05890000 / $05818000) & Homebrew ISO Fast-DMA.
:- pred sat_cdb_dir_count(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_cdb_dir_count(BaseLBA,Pos,DirLen,Acc,Count,!IO) :-
    (if Pos>=DirLen then Count=Acc else
        Sec=BaseLBA+(Pos>>11), InSec=Pos /\ 2047,
        RLen=cart_sec_byte(Sec,InSec),
        (if RLen=0 then
            sat_cdb_dir_count(BaseLBA,((Pos>>11)+1)<<11,DirLen,Acc,Count,!IO)
         else sat_cdb_dir_count(BaseLBA,Pos+RLen,DirLen,Acc+1,Count,!IO))).

:- pred sat_cdb_dir_entry(int::in,int::in,int::in,int::in,int::in,int::out,int::out,int::out,int::out,io::di,io::uo) is det.
sat_cdb_dir_entry(BaseLBA,Pos,DirLen,Want,Cur,Found,LBA,Size,Flags,!IO) :-
    (if Pos>=DirLen then Found=0, LBA=0, Size=0, Flags=0 else
        Sec=BaseLBA+(Pos>>11), InSec=Pos /\ 2047,
        RLen=cart_sec_byte(Sec,InSec),
        (if RLen=0 then
            sat_cdb_dir_entry(BaseLBA,((Pos>>11)+1)<<11,DirLen,Want,Cur,Found,LBA,Size,Flags,!IO)
         else if Cur=Want then
            Found=1,
            L0=cart_sec_byte(Sec,InSec+6),  L1=cart_sec_byte(Sec,InSec+7),
            L2=cart_sec_byte(Sec,InSec+8),  L3=cart_sec_byte(Sec,InSec+9),
            S0=cart_sec_byte(Sec,InSec+14), S1=cart_sec_byte(Sec,InSec+15),
            S2=cart_sec_byte(Sec,InSec+16), S3=cart_sec_byte(Sec,InSec+17),
            LBA=(L0<<24) \/ (L1<<16) \/ (L2<<8) \/ L3,
            Size=(S0<<24) \/ (S1<<16) \/ (S2<<8) \/ S3,
            Flags=cart_sec_byte(Sec,InSec+25)
         else sat_cdb_dir_entry(BaseLBA,Pos+RLen,DirLen,Want,Cur+1,Found,LBA,Size,Flags,!IO))).

% CD block, retail mode. State in sat_ext:
%   300 HIRQ, 301 HIRQ mask, 302..305 command CR1..CR4, 306..309 response CR1..CR4,
%   310 status, 311 FAD, 312 play start, 313 play end, 315/316 directory LBA/length, 318 directory entries,
%   319 transfer type (0 none, 1 staged words, 2 sector data), 320 partition, 321 first sector,
%   322 sector count, 323 word position, 324 word length, 325 delete after transfer,
%   326 repeat count, 327 file playback, 328 maximum repeat, 329 response unread,
%   331 period accumulator, 332 paused on a full buffer, 333 last partition, 335 calculated size,
%   337 free blocks, 474 CD device connection, 475 staged length.
% Filters 0..23: 390+N true output, 420+N false output, 450+N mode, 1200+N FAD, 1224+N range.
% Partitions 0..23: 1248+N block count, block lists and the 200-sector pool in sat_cd_buf.
:- func cdb_pool = int.
cdb_pool = sat_cd_buf.
:- func cdb_bfad = int.
cdb_bfad = sat_cd_buf+0x32000.
:- func cdb_used = int.
cdb_used = sat_cd_buf+0x32100.
:- func cdb_list(int) = int.
cdb_list(P) = sat_cd_buf+0x32200+P*200.
:- func cdb_stage = int.
cdb_stage = sat_cd_buf+0x60000.

:- pred sat_cdb_init_filt(int::in,io::di,io::uo) is det.
sat_cdb_init_filt(P,!IO) :-
    (if P<24 then
        wr(sat_ext+390+P,P,!IO), wr(sat_ext+420+P,0xff,!IO), wr(sat_ext+450+P,0,!IO),
        wr(sat_ext+1200+P,0,!IO), wr(sat_ext+1224+P,0,!IO),
        sat_cdb_init_filt(P+1,!IO)
     else true).
:- pred sat_cdb_clear_bufs(int::in,io::di,io::uo) is det.
sat_cdb_clear_bufs(P,!IO) :-
    (if P<24 then wr(sat_ext+1248+P,0,!IO), sat_cdb_clear_bufs(P+1,!IO)
     else clear(cdb_used,cdb_used+200,!IO), wr(sat_ext+337,200,!IO), wr(sat_ext+332,0,!IO)).

:- pred sat_cdb_reset(io::di,io::uo) is det.
sat_cdb_reset(!IO) :-
    clear(sat_ext+300,sat_ext+499,!IO),
    clear(sat_ext+1200,sat_ext+1280,!IO),
    sat_cdb_init_filt(0,!IO), sat_cdb_clear_bufs(0,!IO),
    wr(sat_ext+300,0x0bc1,!IO),
    wr(sat_ext+301,0xffff,!IO),
    wr(sat_ext+310,1,!IO),
    wr(sat_ext+311,150,!IO),
    wr(sat_ext+474,0xff,!IO),
    wr(sat+50,0,!IO),
    (if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30,cart(0x8004)=0x30,cart(0x8005)=0x31 then
        RL0=cart32(0x8000+156+6), RLN0=cart32(0x8000+156+14),
        RootLBA=(if RL0=0 then 18 else RL0),
        RootLen=(if RLN0=0 then 2048 else RLN0)
     else RootLBA=18, RootLen=2048),
    wr(sat_ext+315,RootLBA,!IO), wr(sat_ext+316,RootLen,!IO),
    sat_cdb_dir_count(RootLBA,0,RootLen,0,DCnt,!IO),
    wr(sat_ext+318,DCnt,!IO),
    cdb_report(1,!IO).

:- pred sat_cdb_find_track(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
sat_cdb_find_track(FAD,I,CurT,CurC,OutT,OutC,!IO) :-
    (if I<99 then
        W=toc_word(I) /\ 0xffffffff,
        (if W=0xffffffff then OutT=CurT, OutC=CurC
         else Start=W /\ 0xffffff, Ctrl=(W>>24) /\ 0xff,
            (if Start=<FAD then sat_cdb_find_track(FAD,I+1,I+1,Ctrl,OutT,OutC,!IO)
             else OutT=CurT, OutC=CurC))
     else OutT=CurT, OutC=CurC).
% First FAD of track T (1..99), or the lead-out when the track does not exist.
:- func cdb_track_fad(int) = int.
cdb_track_fad(T) = F :-
    W=(if T>=1,T=<99 then toc_word(T-1) /\ 0xffffffff else 0xffffffff),
    F=(if W=0xffffffff then toc_word(101) /\ 0xffffff else W /\ 0xffffff).

% Standard report: status and repeat, control/track, index and FAD.
:- pred cdb_report(int::in,io::di,io::uo) is det.
cdb_report(Stat,!IO) :-
    rd(sat_ext+311,FAD,!IO), rd(sat_ext+326,Rep,!IO),
    sat_cdb_find_track(FAD,0,1,0x41,Trk,Ctrl,!IO),
    wr(sat_ext+306,((Stat /\ 0xff)<<8) \/ (Rep /\ 0x0f),!IO),
    wr(sat_ext+307,((Ctrl /\ 0xff)<<8) \/ (Trk /\ 0xff),!IO),
    wr(sat_ext+308,0x0100 \/ ((FAD>>16) /\ 0xff),!IO),
    wr(sat_ext+309,FAD /\ 0xffff,!IO).
:- pred cdb_hirq(int::in,io::di,io::uo) is det.
cdb_hirq(Bits,!IO) :- rd(sat_ext+300,H,!IO), wr(sat_ext+300,H \/ Bits,!IO).
:- pred cdb_resp(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cdb_resp(R1,R2,R3,R4,!IO) :-
    wr(sat_ext+306,R1 /\ 0xffff,!IO), wr(sat_ext+307,R2 /\ 0xffff,!IO),
    wr(sat_ext+308,R3 /\ 0xffff,!IO), wr(sat_ext+309,R4 /\ 0xffff,!IO).

:- pred sat_cdb_stage_toc(int::in,io::di,io::uo) is det.
sat_cdb_stage_toc(I,!IO) :-
    (if I<102 then
        W=toc_word(I),
        wr(cdb_stage+I*2,(W>>16) /\ 0xffff,!IO),
        wr(cdb_stage+I*2+1,W /\ 0xffff,!IO),
        sat_cdb_stage_toc(I+1,!IO)
     else true).

:- pred sat_cdb_stage_fileinfo(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_cdb_stage_fileinfo(DirLBA,DirLen,StartFid,I,N,OutPos,!IO) :-
    (if I<N then
        Fid=StartFid+I,
        sat_cdb_dir_entry(DirLBA,0,DirLen,Fid,0,Found,LBA,Size,Flags,!IO),
        FAD=(if Found=1 then LBA+150 else 0),
        SZ=(if Found=1 then Size else 0),
        Atr=(if (Flags /\ 2) \= 0 then 2 else 0),
        wr(cdb_stage+OutPos+0,(FAD>>16) /\ 0xffff,!IO),
        wr(cdb_stage+OutPos+1,FAD /\ 0xffff,!IO),
        wr(cdb_stage+OutPos+2,(SZ>>16) /\ 0xffff,!IO),
        wr(cdb_stage+OutPos+3,SZ /\ 0xffff,!IO),
        wr(cdb_stage+OutPos+4,0,!IO),
        wr(cdb_stage+OutPos+5,((Fid /\ 0xff)<<8) \/ Atr,!IO),
        sat_cdb_stage_fileinfo(DirLBA,DirLen,StartFid,I+1,N,OutPos+6,!IO)
     else true).

:- pred sat_cdb_copy_sec(int::in,int::in,int::in,io::di,io::uo) is det.
sat_cdb_copy_sec(LBA,BufPtr,K,!IO) :-
    (if K<1024 then
        B0=cart_sec_byte(LBA,K*2), B1=cart_sec_byte(LBA,K*2+1),
        wr(BufPtr+K,(B0<<8) \/ B1,!IO),
        sat_cdb_copy_sec(LBA,BufPtr,K+1,!IO)
     else true).

% Block pool and partitions.
:- pred cdb_alloc(int::in,int::out,io::di,io::uo) is det.
cdb_alloc(I,B,!IO) :-
    (if I>=200 then B= -1
     else rd(cdb_used+I,U,!IO),(if U=0 then wr(cdb_used+I,1,!IO),B=I else cdb_alloc(I+1,B,!IO))).
:- pred cdb_store(int::in,int::in,int::out,io::di,io::uo) is det.
cdb_store(P,FAD,Ok,!IO) :- cdb_alloc(0,B,!IO),
    (if B<0 then Ok=0 else
        sat_cdb_copy_sec(FAD-150,cdb_pool+B*1024,0,!IO), wr(cdb_bfad+B,FAD,!IO),
        rd(sat_ext+1248+P,N,!IO), wr(cdb_list(P)+N,B,!IO), wr(sat_ext+1248+P,N+1,!IO),
        rd(sat_ext+337,Fr,!IO), wr(sat_ext+337,Fr-1,!IO), wr(sat_ext+333,P,!IO), Ok=1).
:- pred cdb_free_range(int::in,int::in,int::in,io::di,io::uo) is det.
cdb_free_range(P,I,D,!IO) :-
    (if D>0 then rd(cdb_list(P)+I,B,!IO), wr(cdb_used+B,0,!IO), cdb_free_range(P,I+1,D-1,!IO) else true).
:- pred cdb_shift(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cdb_shift(P,Dst,Src,N,!IO) :-
    (if Src<N then rd(cdb_list(P)+Src,B,!IO), wr(cdb_list(P)+Dst,B,!IO), cdb_shift(P,Dst+1,Src+1,N,!IO) else true).
:- pred cdb_delete(int::in,int::in,int::in,io::di,io::uo) is det.
cdb_delete(P,Off,K,!IO) :-
    (if P>=0,P<24 then
        rd(sat_ext+1248+P,N,!IO), D=int.max(0,int.min(K,N-Off)),
        (if D>0 then
            cdb_free_range(P,Off,D,!IO), cdb_shift(P,Off,Off+D,N,!IO), wr(sat_ext+1248+P,N-D,!IO),
            rd(sat_ext+337,Fr,!IO), wr(sat_ext+337,Fr+D,!IO)
         else true)
     else true).
% Follow the filter chain for a sector: the partition it lands in, or -1 when it is discarded.
:- pred cdb_route(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
cdb_route(Flt,FAD,Depth,Part,!IO) :-
    (if (Flt<0 ; Flt>=24 ; Depth>24) then Part= -1 else
        rd(sat_ext+450+Flt,Mode,!IO), rd(sat_ext+1200+Flt,F0,!IO), rd(sat_ext+1224+Flt,Rg,!IO),
        (if Mode /\ 0x40 \= 0,(FAD<F0 ; FAD>=F0+Rg) then
            rd(sat_ext+420+Flt,Fl,!IO), cdb_route(Fl,FAD,Depth+1,Part,!IO)
         else rd(sat_ext+390+Flt,T,!IO), Part=(if T<24 then T else -1))).

% The drive delivers 150 sectors a second while playing and reports its status 75 times a second.
:- pred sat_cdb_tick(io::di,io::uo) is det.
sat_cdb_tick(!IO) :-
    rd(sat_ext+310,St,!IO), rd(sat_ext+331,A0,!IO),
    A=A0+(if St=3 then 150 else 75),
    (if A>=15720 then wr(sat_ext+331,A-15720,!IO), sat_cdb_period(!IO) else wr(sat_ext+331,A,!IO)).
:- pred sat_cdb_period(io::di,io::uo) is det.
sat_cdb_period(!IO) :-
    rd(sat_ext+310,St,!IO),
    (if St=3 then cdb_play_step(!IO)
     else if St=1 then rd(sat_ext+332,Full,!IO), rd(sat_ext+337,Fr,!IO),
        (if Full=1,Fr>0 then wr(sat_ext+332,0,!IO), wr(sat_ext+310,3,!IO) else true)
     else true),
    rd(sat_ext+329,Unread,!IO),
    (if Unread=0 then rd(sat_ext+310,St1,!IO), cdb_report(St1 \/ 0x20,!IO), cdb_hirq(0x0400,!IO) else true).
:- pred cdb_play_end(io::di,io::uo) is det.
cdb_play_end(!IO) :-
    rd(sat_ext+326,Rep,!IO), rd(sat_ext+328,Max,!IO),
    (if (Max=15 ; Rep<Max) then
        rd(sat_ext+312,SF,!IO), wr(sat_ext+311,SF,!IO),
        (if Max=15 then true else wr(sat_ext+326,Rep+1,!IO))
     else wr(sat_ext+310,1,!IO), wr(sat+50,0,!IO),
        rd(sat_ext+327,IsFile,!IO), wr(sat_ext+327,0,!IO),
        cdb_hirq(0x0010 \/ (if IsFile=1 then 0x0200 else 0),!IO)).
:- pred cdb_play_step(io::di,io::uo) is det.
cdb_play_step(!IO) :-
    rd(sat_ext+311,FAD,!IO), rd(sat_ext+313,End,!IO),
    sat_cdb_find_track(FAD,0,1,0x41,_,Ctrl,!IO),
    (if Ctrl /\ 0x40=0 then
        % Audio: the host mixes the track and reports the position it has reached.
        rd(sat+50,On,!IO), rd(sat+54,Cur,!IO),
        (if On=0 then cdb_play_end(!IO)
         else wr(sat_ext+311,int.max(FAD,int.min(Cur,End)),!IO))
     else if FAD>=End then cdb_play_end(!IO)
     else rd(sat_ext+474,Conn,!IO), cdb_route(Conn,FAD,0,Part,!IO),
        (if Part<0 then wr(sat_ext+311,FAD+1,!IO), (if FAD+1>=End then cdb_play_end(!IO) else true)
         else cdb_store(Part,FAD,Ok,!IO),
            (if Ok=1 then wr(sat_ext+311,FAD+1,!IO), cdb_hirq(0x0004,!IO),
                (if FAD+1>=End then cdb_play_end(!IO) else true),
                rd(sat_ext+337,Fr,!IO), rd(sat_ext+310,St,!IO),
                (if Fr=0 then cdb_hirq(0x0008,!IO),
                    (if St=3 then wr(sat_ext+310,1,!IO), wr(sat_ext+332,1,!IO) else true)
                 else true)
             else cdb_hirq(0x0008,!IO), wr(sat_ext+310,1,!IO), wr(sat_ext+332,1,!IO)))).

:- pred sat_cdblock_fifo_r16(int::out,io::di,io::uo) is det.
sat_cdblock_fifo_r16(W,!IO) :-
    rd(sat_ext+319,Mode,!IO),
    (if Mode=0 then W=0 else
        rd(sat_ext+323,Pos,!IO), rd(sat_ext+324,Len,!IO),
        (if Pos<Len then
            (if Mode=2 then
                rd(sat_ext+320,P,!IO), rd(sat_ext+321,First,!IO),
                rd(cdb_list(P)+First+(Pos>>10),B,!IO),
                rd(cdb_pool+B*1024+(Pos /\ 1023),W,!IO)
             else rd(cdb_stage+Pos,W,!IO)),
            wr(sat_ext+323,Pos+1,!IO)
         else W=0)).

% Start playback of [SF,EF) through the connected filter; audio tracks go to the host mixer.
:- pred cdb_start_play(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
cdb_start_play(SF,EF,MaxRep,IsFile,!IO) :-
    wr(sat_ext+310,3,!IO), wr(sat_ext+311,SF,!IO), wr(sat_ext+312,SF,!IO), wr(sat_ext+313,EF,!IO),
    wr(sat_ext+326,0,!IO), wr(sat_ext+328,MaxRep,!IO), wr(sat_ext+327,IsFile,!IO), wr(sat_ext+332,0,!IO),
    sat_cdb_find_track(SF,0,1,0x41,_,Ctrl,!IO),
    (if Ctrl /\ 0x40=0 then
        wr(sat+51,SF,!IO), wr(sat+52,EF,!IO), wr(sat+53,(if MaxRep=15 then 1 else 0),!IO),
        wr(sat+54,SF,!IO), wr(sat+50,1,!IO)
     else wr(sat+50,0,!IO)).

:- pred sat_cdblock_exec_cmd(io::di,io::uo) is det.
sat_cdblock_exec_cmd(!IO) :-
    rd(sat_ext+302,CR1,!IO), rd(sat_ext+303,CR2,!IO),
    rd(sat_ext+304,CR3,!IO), rd(sat_ext+305,CR4,!IO),
    Cmd=(CR1>>8) /\ 0xff, Arg=CR1 /\ 0xff, N3=(CR3>>8) /\ 0xff,
    P24=((CR1 /\ 0xff)<<16) \/ CR2, Q24=((CR3 /\ 0xff)<<16) \/ CR4,
    wr(sat_ext+329,1,!IO),
    rd(sat_ext+310,Stat,!IO), S8=(Stat /\ 0xff)<<8,
    ( if Cmd=0x00 then cdb_report(Stat,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x01 then cdb_resp(S8,0x0201,0x0000,0x0400,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x02 then
        sat_cdb_stage_toc(0,!IO),
        wr(sat_ext+319,1,!IO), wr(sat_ext+323,0,!IO), wr(sat_ext+324,204,!IO), wr(sat_ext+325,0,!IO),
        cdb_resp(S8,204,0,0,!IO), cdb_hirq(0x0003,!IO)
      else if Cmd=0x03 then
        LO=toc_word(101) /\ 0xffffff,
        (if Arg=0 then cdb_resp(S8,0,0x0100 \/ ((LO>>16) /\ 0xff),LO,!IO)
         else if Arg=1 then cdb_resp(S8,0,0x0100,0,!IO)
         else cdb_resp(S8,0,0xffff,0xffff,!IO)),
        cdb_hirq(0x0001,!IO)
      else if Cmd=0x04 then
        (if Arg /\ 1 \= 0 then
            wr(sat_ext+310,1,!IO), wr(sat_ext+311,150,!IO), wr(sat+50,0,!IO),
            wr(sat_ext+327,0,!IO), wr(sat_ext+319,0,!IO), wr(sat_ext+326,0,!IO)
         else true),
        rd(sat_ext+310,St2,!IO), cdb_report(St2,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x06 then
        rd(sat_ext+319,TMode,!IO), rd(sat_ext+323,TPos,!IO), rd(sat_ext+325,Del,!IO),
        (if TMode=0 then cdb_resp(S8 \/ 0xff,0xffff,0,0,!IO)
         else cdb_resp(S8 \/ ((TPos>>16) /\ 0xff),TPos,0,0,!IO)),
        (if TMode=2,Del=1 then rd(sat_ext+320,DP,!IO), rd(sat_ext+321,DOff,!IO), rd(sat_ext+322,DCnt,!IO),
            cdb_delete(DP,DOff,DCnt,!IO) else true),
        wr(sat_ext+319,0,!IO), wr(sat_ext+325,0,!IO),
        rd(sat_ext+300,H1,!IO), wr(sat_ext+300,(H1 /\ (\ 0x0002)) \/ 0x0081,!IO)
      else if Cmd=0x10 then
        PMode=N3,
        rd(sat_ext+311,CurF,!IO), rd(sat_ext+312,OldS,!IO), rd(sat_ext+313,OldE,!IO), rd(sat_ext+328,OldMax,!IO),
        ( if (P24=0xffffff ; PMode=0xff) then SF=OldS, NewF=CurF
          else if P24 /\ 0x800000 \= 0 then SF=P24 /\ 0xfffff, NewF=(if PMode /\ 0x80=0 then SF else CurF)
          else T0=(if P24=0 then 1 else (P24>>8) /\ 0xff), SF=cdb_track_fad(T0),
               NewF=(if PMode /\ 0x80=0 then SF else CurF) ),
        Max=(if PMode /\ 0x7f=0x7f then OldMax else PMode /\ 0x0f),
        ( if Q24=0xffffff then EF=OldE
          else if Q24 /\ 0x800000 \= 0 then EF=SF+(Q24 /\ 0xfffff)
          else if Q24 \= 0 then EF=cdb_track_fad(((Q24>>8) /\ 0xff)+1)
          else EF=toc_word(101) /\ 0xffffff ),
        cdb_start_play(SF,EF,Max,0,!IO), wr(sat_ext+311,NewF,!IO),
        cdb_report(3,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x11 then
        ( if P24=0xffffff then wr(sat_ext+310,1,!IO)
          else if P24 /\ 0x800000 \= 0 then wr(sat_ext+310,1,!IO), wr(sat_ext+311,P24 /\ 0xfffff,!IO)
          else if (P24>>8) /\ 0xff \= 0 then wr(sat_ext+310,1,!IO), wr(sat_ext+311,cdb_track_fad((P24>>8) /\ 0xff),!IO)
          else wr(sat_ext+310,2,!IO) ),
        wr(sat+50,0,!IO), wr(sat_ext+332,0,!IO),
        rd(sat_ext+310,St2,!IO), cdb_report(St2,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x20 then
        clear(cdb_stage,cdb_stage+16,!IO),
        rd(sat_ext+311,QF,!IO), sat_cdb_find_track(QF,0,1,0x41,QT,QC,!IO),
        wr(cdb_stage+0,((QC /\ 0xff)<<8) \/ (QT /\ 0xff),!IO), wr(cdb_stage+1,0x0100,!IO),
        wr(cdb_stage+4,(QF>>16) /\ 0xff,!IO), wr(cdb_stage+5,QF /\ 0xffff,!IO),
        Wds=(if Arg=0 then 5 else 12),
        wr(sat_ext+319,1,!IO), wr(sat_ext+323,0,!IO), wr(sat_ext+324,Wds,!IO), wr(sat_ext+325,0,!IO),
        cdb_resp(S8,Wds,0,0,!IO), cdb_hirq(0x0003,!IO)
      else if Cmd=0x30 then wr(sat_ext+474,N3,!IO), cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x31 then rd(sat_ext+474,Conn,!IO), cdb_resp(S8,0,Conn<<8,0,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x32 then rd(sat_ext+333,LastP,!IO), cdb_resp(S8,0,LastP<<8,0,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x40 then
        (if N3<24 then wr(sat_ext+1200+N3,P24,!IO), wr(sat_ext+1224+N3,Q24,!IO) else true),
        cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x41 then
        (if N3<24 then rd(sat_ext+1200+N3,FF,!IO), rd(sat_ext+1224+N3,FR,!IO) else FF=0, FR=0),
        cdb_resp(S8 \/ ((FF>>16) /\ 0xff),FF,(N3<<8) \/ ((FR>>16) /\ 0xff),FR,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x42 then cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x43 then cdb_resp(S8,0,0,0,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x44 then
        (if N3<24 then
            (if Arg /\ 0x80 \= 0 then wr(sat_ext+450+N3,0,!IO), wr(sat_ext+1200+N3,0,!IO), wr(sat_ext+1224+N3,0,!IO)
             else wr(sat_ext+450+N3,Arg,!IO))
         else true),
        cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x45 then
        (if N3<24 then rd(sat_ext+450+N3,FM,!IO) else FM=0),
        cdb_resp(S8 \/ FM,0,0,0,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x46 then
        (if N3<24 then
            (if Arg /\ 1 \= 0 then wr(sat_ext+390+N3,(CR2>>8) /\ 0xff,!IO) else true),
            (if Arg /\ 2 \= 0 then wr(sat_ext+420+N3,CR2 /\ 0xff,!IO) else true)
         else true),
        cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x47 then
        (if N3<24 then rd(sat_ext+390+N3,TC,!IO), rd(sat_ext+420+N3,FC,!IO) else TC=0xff, FC=0xff),
        cdb_resp(S8,(TC<<8) \/ FC,0,0,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x48 then
        (if Arg /\ 0xfc=0 then
            (if N3<24 then rd(sat_ext+1248+N3,PN,!IO), cdb_delete(N3,0,PN,!IO) else true)
         else
            (if Arg /\ 0x04 \= 0 then sat_cdb_clear_bufs(0,!IO) else true),
            (if Arg /\ 0xf0 \= 0 then sat_cdb_init_filt(0,!IO) else true)),
        cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x50 then rd(sat_ext+337,Fr,!IO), cdb_resp(S8,Fr,0x1800,200,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x51 then
        (if N3<24 then rd(sat_ext+1248+N3,SN,!IO) else SN=0),
        cdb_resp(S8,0,0,SN,!IO), cdb_hirq(0x0003,!IO)
      else if Cmd=0x52 then
        (if N3<24 then rd(sat_ext+1248+N3,Avail,!IO) else Avail=0),
        SC=(if CR4=0xffff then int.max(0,Avail-CR2) else int.min(CR4,int.max(0,Avail-CR2))),
        wr(sat_ext+335,SC*1024,!IO), cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x53 then
        rd(sat_ext+335,Wds,!IO), cdb_resp(S8 \/ ((Wds>>16) /\ 0xff),Wds,0,0,!IO), cdb_hirq(0x0041,!IO)
      else if Cmd=0x54 then
        (if N3<24 then rd(sat_ext+1248+N3,Avail,!IO) else Avail=0),
        (if CR2<Avail then rd(cdb_list(N3)+CR2,IB,!IO), rd(cdb_bfad+IB,IF,!IO),
            cdb_resp(S8 \/ ((IF>>16) /\ 0xff),IF,0,0,!IO)
         else cdb_resp(0xff00,0,0,0,!IO)),
        cdb_hirq(0x0041,!IO)
      else if Cmd=0x60 then cdb_report(Stat,!IO), cdb_hirq(0x0041,!IO)
      else if (Cmd=0x61 ; Cmd=0x63) then
        (if N3<24 then rd(sat_ext+1248+N3,Avail,!IO) else Avail=0),
        SC=(if CR4=0xffff then int.max(0,Avail-CR2) else int.min(CR4,int.max(0,Avail-CR2))),
        (if SC=0 then cdb_resp(0xff00,0,0,0,!IO), cdb_hirq(0x0081,!IO)
         else
            wr(sat_ext+319,2,!IO), wr(sat_ext+320,N3,!IO), wr(sat_ext+321,CR2,!IO), wr(sat_ext+322,SC,!IO),
            wr(sat_ext+323,0,!IO), wr(sat_ext+324,SC*1024,!IO), wr(sat_ext+325,(if Cmd=0x63 then 1 else 0),!IO),
            cdb_report(Stat,!IO), cdb_hirq(0x0083,!IO))
      else if Cmd=0x62 then
        (if N3<24 then rd(sat_ext+1248+N3,Avail,!IO) else Avail=0),
        (if CR2=0xffff then DOff=int.max(0,Avail-CR4), DCnt=CR4
         else if CR4=0xffff then DOff=CR2, DCnt=Avail
         else DOff=CR2, DCnt=CR4),
        cdb_delete(N3,DOff,DCnt,!IO),
        cdb_report(Stat,!IO), cdb_hirq(0x0081,!IO)
      else if Cmd=0x64 then cdb_report(Stat,!IO), cdb_hirq(0x0081,!IO)
      else if (Cmd=0x65 ; Cmd=0x66) then cdb_report(Stat,!IO), cdb_hirq(0x0101,!IO)
      else if Cmd=0x67 then cdb_resp(S8,0,0,0,!IO), cdb_hirq(0x0001,!IO)
      else if (Cmd=0x70 ; Cmd=0x71) then
        (if Q24=0xffffff then
            RL0=cart32(0x8000+156+6), RLN0=cart32(0x8000+156+14),
            NewLBA=(if RL0=0 then 18 else RL0), NewLen=(if RLN0=0 then 2048 else RLN0)
         else rd(sat_ext+315,DL,!IO), rd(sat_ext+316,DLn,!IO),
            sat_cdb_dir_entry(DL,0,DLn,Q24,0,Found,FL,FS,DFl,!IO),
            (if Found=1,DFl /\ 2 \= 0 then NewLBA=FL, NewLen=(if FS=0 then 2048 else FS)
             else NewLBA=DL, NewLen=DLn)),
        wr(sat_ext+315,NewLBA,!IO), wr(sat_ext+316,NewLen,!IO),
        sat_cdb_dir_count(NewLBA,0,NewLen,0,DCnt,!IO), wr(sat_ext+318,DCnt,!IO),
        cdb_report(Stat,!IO), cdb_hirq(0x0201,!IO)
      else if Cmd=0x72 then
        rd(sat_ext+318,DCnt,!IO),
        cdb_resp(S8,int.max(0,DCnt-2),0x0100,0x0002,!IO), cdb_hirq(0x0201,!IO)
      else if Cmd=0x73 then
        rd(sat_ext+315,DL,!IO), rd(sat_ext+316,DLn,!IO), rd(sat_ext+318,DCnt,!IO),
        (if Q24=0xffffff then SFid=2, FNum=int.min(254,int.max(0,DCnt-2)) else SFid=Q24, FNum=1),
        sat_cdb_stage_fileinfo(DL,DLn,SFid,0,FNum,0,!IO),
        Wds=FNum*6,
        wr(sat_ext+319,1,!IO), wr(sat_ext+323,0,!IO), wr(sat_ext+324,Wds,!IO), wr(sat_ext+325,0,!IO),
        cdb_resp(S8,Wds,0,0,!IO), cdb_hirq(0x0003,!IO)
      else if Cmd=0x74 then
        rd(sat_ext+315,DL,!IO), rd(sat_ext+316,DLn,!IO),
        sat_cdb_dir_entry(DL,0,DLn,Q24,0,Found,FL,FS,_,!IO),
        (if Found=1 then
            TotSec=(FS+2047)>>11,
            (if N3<24 then wr(sat_ext+474,N3,!IO) else true),
            cdb_start_play(FL+150+P24,FL+150+TotSec,0,1,!IO)
         else true),
        rd(sat_ext+310,St2,!IO), cdb_report(St2,!IO), cdb_hirq(0x0001,!IO)
      else if Cmd=0x75 then
        wr(sat_ext+310,1,!IO), wr(sat_ext+327,0,!IO), wr(sat_ext+319,0,!IO), wr(sat_ext+332,0,!IO),
        cdb_report(1,!IO), cdb_hirq(0x0201,!IO)
      else if Cmd=0xe0 then cdb_report(Stat,!IO), cdb_hirq(0x0201,!IO)
      else if Cmd=0xe1 then cdb_resp(S8,(if CR2=0 then 4 else 0),0,0,!IO), cdb_hirq(0x0001,!IO)
      else cdb_report(Stat,!IO), cdb_hirq(0x0001,!IO) ).

:- pred sat_cdblock_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_cdblock_read(Off,_,V,!IO) :-
    rd(sat+56,Std,!IO),
    R=(Off /\ 0x3c)>>2,
    ( if Std=1 then
        ( if R=0 then sat_cdblock_fifo_r16(V,!IO)
          else if R=2 then rd(sat_ext+300,V0,!IO), V=V0 /\ 0xffff
          else if R=3 then rd(sat_ext+301,V0,!IO), V=V0 /\ 0xffff
          else if R=6 then rd(sat_ext+306,V,!IO)
          else if R=7 then rd(sat_ext+307,V,!IO)
          else if R=8 then rd(sat_ext+308,V,!IO)
          else if R=9 then rd(sat_ext+309,V,!IO), wr(sat_ext+329,0,!IO)
          else V=0 )
      else
        ( if R=0 then V=1
          else if R>=1,R=<4 then rd(sat_ext+613+R,V,!IO)
          else V=0 ) ).

% With the simple start-up (no boot code on the disc) the block is four registers, kept at sat_ext+614..617: the sector of the
% file last looked up, its length, a spare one and where to load it. (They must not share cells with the SCU's DMA channels at
% sat+32..43: verify_expansions.py interleaves the two.)
:- pred sat_cdblock_write32(int::in,int::in,io::di,io::uo) is det.
sat_cdblock_write32(Off,V,!IO) :-
    rd(sat+56,Std,!IO),
    R=(Off /\ 0x3c)>>2,
    ( if Std=1 then
        ( if R=2 then rd(sat_ext+300,H,!IO), wr(sat_ext+300,H /\ (V /\ 0xffff),!IO)
          else if R=3 then wr(sat_ext+301,V /\ 0xffff,!IO)
          else if R=6 then wr(sat_ext+302,V /\ 0xffff,!IO)
          else if R=7 then wr(sat_ext+303,V /\ 0xffff,!IO)
          else if R=8 then wr(sat_ext+304,V /\ 0xffff,!IO)
          else if R=9 then wr(sat_ext+305,V /\ 0xffff,!IO),
            rd(sat_ext+302,D1,!IO),rd(sat_ext+303,D2,!IO),rd(sat_ext+304,D3,!IO),
            dbg_w(6,(D1<<16) \/ D2,4,(D3<<16) \/ (V /\ 0xffff),!IO),
            sat_cdblock_exec_cmd(!IO),
            rd(sat_ext+306,E1,!IO),rd(sat_ext+307,E2,!IO),rd(sat_ext+308,E3,!IO),rd(sat_ext+309,E4,!IO),
            dbg_w(7,(E1<<16) \/ E2,4,(E3<<16) \/ E4,!IO)
          else true )
      else
        ( if R=1 then
            (if cart(0x8001)=0x43,cart(0x8002)=0x44,cart(0x8003)=0x30 then
                RL0=cart32(0x8000+156+6), RLN0=cart32(0x8000+156+14),
                RootLBA=(if RL0=0 then 18 else RL0), RootLen=(if RLN0=0 then 2048 else RLN0)
             else RootLBA=18, RootLen=2048),
            sat_iso_file_n(RootLBA,0,RootLen,V,LBA,Size,!IO),
            wr(sat_ext+614,LBA,!IO), wr(sat_ext+615,Size,!IO)
          else if R=2 ; R=3 ; R=4 then wr(sat_ext+613+R,V,!IO)
          else if R=5 then
            rd(sat_ext+614,LBA,!IO), rd(sat_ext+615,Len,!IO), rd(sat_ext+617,Dst,!IO),
            sat_dma_disc(LBA,Dst,Len,!IO)
          else true ) ).

:- pred sat_dma_disc(int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_disc(BaseLBA,Dst,N,!IO) :-
    sat_dma_disc_loop(0,N,BaseLBA,Dst,!IO).

:- pred sat_dma_disc_loop(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_disc_loop(I,N,BaseLBA,Dst,!IO) :-
    (if I<N then
        B=cart_sec_byte(BaseLBA+(I>>11),I /\ 2047),
        sat_sh2_write(0,(Dst+I) /\ 0x07ffffff,1,B,!IO),
        sat_dma_disc_loop(I+1,N,BaseLBA,Dst,!IO)
     else true).

% SCU DMA (Channels 0..2, Direct & Indirect) & Interrupt Controller ($05FE0000).
:- pred sat_scu_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_scu_read(Off,S,V,!IO) :-
    ( if Off>=0xa0,Off<0xa4 then rd(sat+30,V,!IO)
      else if Off>=0xa4,Off<0xa8 then rd(sat+31,V,!IO)
      else if Off=0xc8 then V=4
      else V=0 ),
    _ = S.

:- func sat_scu_wadd(int) = int.
sat_scu_wadd(K) = (if K=0 then 0 else if K=1 then 2 else if K=2 then 4
    else if K=3 then 8 else if K=4 then 16 else if K=5 then 32 else if K=6 then 64 else 128).

:- pred sat_scu_run_indirect(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_scu_run_indirect(Ptr,SS,DS,Rem,!IO) :-
    (if Rem>0 then
        sat_sh2_read(0,Ptr /\ 0x07ffffff,4,Cnt0,!IO),
        sat_sh2_read(0,(Ptr+4) /\ 0x07ffffff,4,Dst,!IO),
        sat_sh2_read(0,(Ptr+8) /\ 0x07ffffff,4,Src0,!IO),
        Cnt=Cnt0 /\ 0xfffff,
        Src=Src0 /\ 0x07ffffff,
        sat_dma_copy(Src,Dst /\ 0x07ffffff,Cnt,SS,DS,!IO),
        (if (Src0 /\ 0x80000000)=0 then sat_scu_run_indirect(Ptr+12,SS,DS,Rem-1,!IO) else true)
     else true).

:- pred sat_scu_write32(int::in,int::in,io::di,io::uo) is det.
sat_scu_write32(Off,V,!IO) :-
    rd(sat+56,Std,!IO),
    ( if Off<0x60 then
        Ch=Off>>5, Reg=(Off /\ 0x1c)>>2, Base=sat+32+Ch*4, EBase=sat_ext+500+Ch*4,
        ( if Reg=0 then wr(Base+0,V,!IO)
          else if Reg=1 then wr(Base+1,V,!IO)
          else if Reg=2 then wr(Base+2,V /\ 0xfffff,!IO)
          else if Reg=3 then wr(EBase+1,V,!IO)
          else if Reg=5 then wr(EBase+0,V,!IO)
          else if Reg=4, (V /\ 1) \= 0 then
            rd(Base+0,Src,!IO), rd(Base+1,Dst,!IO), rd(Base+2,Cnt,!IO),
            ( if Std=1 then
                rd(EBase+0,MD,!IO), rd(EBase+1,AD,!IO),
                SS=(if (AD /\ 0x100) \= 0 then 4 else 0),
                DS=sat_scu_wadd(AD /\ 7),
                (if (MD /\ 0x01000000) \= 0 then
                    sat_scu_run_indirect(Dst /\ 0x07ffffff,SS,DS,128,!IO)
                 else sat_dma_copy(Src,Dst,Cnt,SS,DS,!IO)),
                (if Ch=0 then sat_scu_raise(11,0x4b,5,!IO)
                 else if Ch=1 then sat_scu_raise(10,0x4a,6,!IO)
                 else sat_scu_raise(9,0x49,6,!IO))
              else sat_dma_copy(Src,Dst,Cnt,4,2,!IO) )
          else true )
      else if Off=0x90 then wr(sat_ext+512,V /\ 0x3ff,!IO)
      else if Off=0x94 then wr(sat_ext+513,V /\ 0x1ff,!IO)
      else if Off=0x98 then wr(sat_ext+514,V /\ 1,!IO)
      else if Off=0xa0 then wr(sat+30,V,!IO),
        (if Std=1 then sat_scu_check_pending(!IO) else true)
      else if Off=0xa4 then rd(sat+31,IST,!IO), wr(sat+31,IST /\ V,!IO)
      else true ).

:- pred sat_dma_copy(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_dma_copy(Src,Dst,Cnt,SS,DS,!IO) :-
    (if Cnt>0 then
        DstP=Dst /\ 0x07ffffff,
        IsBBus=(if DstP>=0x05a00000,DstP<0x05fe0000 then 1 else 0),
        ( if IsBBus=0, Cnt>=4, (Src /\ 3)=0, (Dst /\ 3)=0, (DS=0 ; DS>=4) then
            sat_sh2_read(0,Src /\ 0x07ffffff,4,W,!IO),
            sat_sh2_write(0,DstP,4,W,!IO),
            sat_dma_copy((Src+SS) /\ 0x07ffffff,(Dst+DS) /\ 0x07ffffff,Cnt-4,SS,DS,!IO)
          else if Cnt>=2, (Src /\ 1)=0, (Dst /\ 1)=0 then
            sat_sh2_read(0,Src /\ 0x07ffffff,2,W,!IO),
            sat_sh2_write(0,DstP,2,W,!IO),
            NextSrc=(Src+(if SS=0 then 0 else 2)) /\ 0x07ffffff,
            NextDst=(Dst+(if IsBBus=1 then DS else if DS=0 then 0 else 2)) /\ 0x07ffffff,
            sat_dma_copy(NextSrc,NextDst,Cnt-2,SS,DS,!IO)
          else
            sat_sh2_read(0,Src /\ 0x07ffffff,1,B,!IO),
            sat_sh2_write(0,DstP,1,B,!IO),
            sat_dma_copy((Src+(if SS=0 then 0 else 1)) /\ 0x07ffffff,(Dst+(if DS=0 then 0 else 1)) /\ 0x07ffffff,Cnt-1,SS,DS,!IO) )
     else true).

% Retail discs, automatic drawing: the frame buffers change and the new command list is drawn when
% vertical blanking ends, so everything the game uploaded during the blank is in place. In one-cycle
% mode (FCM clear) that happens every frame; in manual mode only after the game has written the
% change trigger (FCM and FCT set), which vdp1_reg+12 remembers until the change is made.
:- pred sat_vdp1_auto_change(io::di,io::uo) is det.
sat_vdp1_auto_change(!IO) :-
    rd(vdp1_reg+2,PTMR,!IO), rd(vdp1_reg+1,FBCR,!IO), rd(vdp1_reg+12,Pend,!IO),
    % The frame buffers change at the start of a frame: in one-cycle mode (FBCR bit 1 clear) every
    % frame, in manual mode once when the game has asked for a change. Otherwise the picture and the
    % draw-end flag stay as they are. Drawing then starts by itself only in automatic plot mode.
    % One allowance: a one-cycle game that starts each drawing itself (PTMR=1) is not changed until it
    % has drawn. On the console such a game always draws in time; this core's SH-2 timing is only
    % approximate, and a draw started a few lines late would otherwise show an empty sprite frame.
    rd(vdp1_reg+9,Drawn,!IO),
    ( if ( (FBCR /\ 2)=0,(PTMR=2 ; Drawn=1) ; Pend=1 ) then
        wr(vdp1_reg+12,0,!IO),
        rd(vdp1_reg+16,DFB,!IO), rd(vdp1_reg+8,EDSR0,!IO),
        NewDFB=1-DFB, wr(vdp1_reg+16,NewDFB,!IO), wr(vdp1_reg+9,0,!IO),
        wr(vdp1_reg+8,(EDSR0>>1) /\ 1,!IO),
        rd(vdp1_reg+3,EWDR,!IO), sat_vdp1_erase(1-NewDFB,EWDR,!IO),
        ( if PTMR=2 then sat_vdp1_render(1-NewDFB,!IO), sat_scu_raise(13,0x4d,2,!IO) else true )
      else true ).

% Sega Saturn Scanline Execution, SCU Interrupts & VDP1/VDP2 Coordination.
:- pred sat_scanline(int::in,int::in,io::di,io::uo) is det.
sat_scanline(_,Y,!IO) :-
    rd(sat+56,Std,!IO),
    par_join(0,!IO),
    ( if Y=0, Std=1 then sat_vdp1_auto_change(!IO) else true ),
    ( if Y<224 then par_begin(0,Y,!IO) else true ),
    ( if Y=224 then
        rd(vdp1_reg+2,PTMR,!IO), rd(vdp1_reg+9,Drawn,!IO), rd(vdp1_reg+16,DFB,!IO),
        rd(vdp1_reg+1,FBCR,!IO), rd(vdp1_reg+8,EDSR0,!IO),
        ( if Std=1 then true      % retail discs: see sat_vdp1_auto_change
          else if PTMR=2 then
            NewDFB=1-DFB, wr(vdp1_reg+16,NewDFB,!IO),
            wr(vdp1_reg+8,(EDSR0>>1) /\ 1,!IO),
            rd(vdp1_reg+3,EWDR,!IO), sat_vdp1_erase(1-NewDFB,EWDR,!IO),
            sat_vdp1_render(1-NewDFB,!IO)
          else if (Drawn=1 ; (FBCR /\ 2) \= 0) then
            NewDFB=1-DFB, wr(vdp1_reg+16,NewDFB,!IO), wr(vdp1_reg+9,0,!IO),
            wr(vdp1_reg+1,FBCR /\ (\ 2),!IO),
            wr(vdp1_reg+8,(EDSR0>>1) /\ 1,!IO),
            rd(vdp1_reg+3,EWDR,!IO), sat_vdp1_erase(1-NewDFB,EWDR,!IO)
          else true ),
        (if Std=1 then
            rd(sat_ext+602,Odd,!IO), wr(sat_ext+602,1-Odd,!IO),
            (if PTMR=2 then true else sat_scu_raise(13,0x4d,2,!IO))
         else true),
        sat_scu_raise(0,0x40,15,!IO)
      else if Y=0 then
        sat_scu_raise(1,0x41,14,!IO)
      else true ),
    (if Std=1 then
        rd(sat+30,IMS0,!IO),
        (if Y<224, (IMS0 /\ 4)=0 then sat_scu_raise(2,0x42,13,!IO) else true),
        rd(sat_ext+512,T0C,!IO),
        (if Y=T0C then sat_scu_raise(3,0x43,12,!IO) else true),
        rd(sat_ext+514,T1MD,!IO),
        (if (T1MD /\ 1) \= 0 then sat_scu_raise(4,0x44,11,!IO) else true),
        sat_scsp_tick(!IO)
     else true),
    (if Std=1 then
        (if Y=224 then wr(sat_ext+612,1,!IO) else if Y=0 then wr(sat_ext+612,0,!IO) else true),
        wr(sat_ext+613,1,!IO),
        sat_cdb_tick(!IO),
        sat_smpc_tick(!IO),
        sat_run_slices(0,!IO),
        rd(sat+26,SND,!IO), (if SND=1 then cpu_run(1,718,!IO) else true),
        sat_scu_check_pending(!IO)
     else rd(sat+27,FRC,!IO), wr(sat+27,(FRC+32) /\ 0xffff,!IO),
        sh2_budget(0,180,!IO),
        rd(sat+25,SSH,!IO), (if SSH=1 then sh2_budget(1,180,!IO) else true),
        rd(sat+26,SND,!IO), (if SND=1 then cpu_budget(1,45,!IO) else true)).

:- pred sat_scu_raise(int::in,int::in,int::in,io::di,io::uo) is det.
sat_scu_raise(Bit,Vec,IRL,!IO) :-
    rd(sat+31,IST0,!IO), wr(sat+31,IST0 \/ (1<<Bit),!IO),
    rd(sat+56,Std,!IO),
    (if Std=0 then sat_fire_scu_irq(Bit,Vec,IRL,!IO) else true).

:- pred sat_scu_check_pending(io::di,io::uo) is det.
sat_scu_check_pending(!IO) :-
    rd(sat+31,IST,!IO), rd(sat+30,IMS,!IO),
    Pending = IST /\ (\ IMS),
    (if Pending \= 0 then
        ( if (Pending /\ 1) \= 0 then sat_fire_scu_irq(0,0x40,15,!IO)
          else if (Pending /\ 2) \= 0 then sat_fire_scu_irq(1,0x41,14,!IO)
          else if (Pending /\ 4) \= 0 then sat_fire_scu_irq(2,0x42,13,!IO)
          else if (Pending /\ 8) \= 0 then sat_fire_scu_irq(3,0x43,12,!IO)
          else if (Pending /\ 16) \= 0 then sat_fire_scu_irq(4,0x44,11,!IO)
          else if (Pending /\ 64) \= 0 then sat_fire_scu_irq(6,0x46,9,!IO)
          else if (Pending /\ 128) \= 0 then sat_fire_scu_irq(7,0x47,8,!IO)
          else if (Pending /\ 512) \= 0 then sat_fire_scu_irq(9,0x49,6,!IO)
          else if (Pending /\ 1024) \= 0 then sat_fire_scu_irq(10,0x4a,6,!IO)
          else if (Pending /\ 2048) \= 0 then sat_fire_scu_irq(11,0x4b,5,!IO)
          else if (Pending /\ 8192) \= 0 then sat_fire_scu_irq(13,0x4d,2,!IO)
          else true )
     else true).

:- pred sat_fire_scu_irq(int::in,int::in,int::in,io::di,io::uo) is det.
sat_fire_scu_irq(Bit,Vec,IRL,!IO) :-
    rd(sat+30,IMS,!IO),
    (if (IMS /\ (1<<Bit))=0 then
        Base=sh(0), rd(Base+22,SR,!IO),
        (if ((SR>>4) /\ 15)<IRL then
            rd(Base+19,VBR,!IO),
            sh2_read(0,(VBR+Vec*4) /\ 0xffffffff,4,Handler,!IO),
            rd(sat+56,Std,!IO),
            (if Std=1 then rd(sat+31,IST1,!IO), wr(sat+31,IST1 /\ (\ (1<<Bit)),!IO) else true),
            (if Handler \= 0 then
                wr(Base+23,0,!IO),
                rd(Base+15,SP0,!IO), rd(Base+16,PC,!IO),
                SP1=(SP0-4) /\ 0xffffffff, sh2_write(0,SP1,4,SR,!IO),
                SP2=(SP1-4) /\ 0xffffffff, sh2_write(0,SP2,4,PC,!IO),
                wr(Base+15,SP2,!IO),
                wr(Base+22,(SR /\ 0xffffff0f) \/ (IRL<<4),!IO),
                wr(Base+16,Handler,!IO)
             else true)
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
    rd(sat+56,Std,!IO),
    (if Off=0x02,(V /\ 3)=3 then wr(vdp1_reg+12,1,!IO) else true),
    (if Off=0x04,(V /\ 3)=1 then
        rd(vdp1_reg+16,DFB,!IO),
        sat_vdp1_render(1-DFB,!IO),
        wr(vdp1_reg+9,1,!IO),
        (if Std=1 then sat_scu_raise(13,0x4d,2,!IO) else true)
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
    (if X<352 then wr(Row+X,Color,!IO), sat_vdp1_erase_col(X+1,Row,Color,!IO) else true).

:- pred sat_vdp1_render(int::in,io::di,io::uo) is det.
sat_vdp1_render(FB,!IO) :-
    wr(vdp1_reg+17,0,!IO), wr(vdp1_reg+18,0,!IO),
    sat_vdp1_walk(0,0,4096,-1,FB,!IO),
    rd(vdp1_reg+8,E0,!IO), wr(vdp1_reg+8,E0 \/ 2,!IO).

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
    rd(sat+56,Std,!IO),
    MaxX=(if Std=1 then 351 else 319),
    rd(B+2,PMod,!IO), rd(B+3,Colr,!IO), rd(B+4,Srca,!IO), rd(B+5,Size,!IO),
    rd(B+6,XA0,!IO), rd(B+7,YA0,!IO), rd(B+8,XB0,!IO), rd(B+9,YB0,!IO),
    rd(B+10,XC0,!IO), rd(B+11,YC0,!IO), rd(B+12,XD0,!IO), rd(B+13,YD0,!IO),
    rd(B+14,Grda,!IO),
    rd(vdp1_reg+17,LX0,!IO), rd(vdp1_reg+18,LY0,!IO), LX=signed(LX0,4), LY=signed(LY0,4),
    XA=signed(XA0,2), YA=signed(YA0,2), XB=signed(XB0,2), YB=signed(YB0,2),
    XC=signed(XC0,2), YC=signed(YC0,2), XD=signed(XD0,2), YD=signed(YD0,2),
    W=((Size>>8) /\ 0x3f)*8, H=Size /\ 0xff,
    ( if Comm=8 then
        wr(vdp1_reg+21,int.max(0,XA),!IO), wr(vdp1_reg+22,int.max(0,YA),!IO),
        wr(vdp1_reg+23,int.min(MaxX,XC),!IO), wr(vdp1_reg+24,int.min(223,YC),!IO)
      else if Comm=9 then
        wr(vdp1_reg+19,int.min(MaxX,XC),!IO), wr(vdp1_reg+20,int.min(223,YC),!IO)
      else if Comm=10 then
        wr(vdp1_reg+17,XA,!IO), wr(vdp1_reg+18,YA,!IO)
      else if Comm=0 ; Comm=1 then
        W1=(if W=0 then 8 else W), H1=(if H=0 then 8 else H),
        (if Comm=0 then X0=XA+LX,Y0=YA+LY,X1=X0+W1-1,Y1=Y0+H1-1
         else ZP=(Ctrl>>8) /\ 15,
            (if ZP=0 then X0=XA+LX,Y0=YA+LY,X1=XC+LX,Y1=YC+LY
             else if Std=1 then
                ZX=(ZP>>2) /\ 3, ZY=ZP /\ 3,
                X0=(if ZX=2 then XA+LX-(XB>>1) else if ZX=3 then XA+LX-XB else XA+LX),
                Y0=(if ZY=2 then YA+LY-(YB>>1) else if ZY=3 then YA+LY-YB else YA+LY),
                X1=X0+XB-1, Y1=Y0+YB-1
             else X0=XA+LX,Y0=YA+LY,X1=X0+XB-1,Y1=Y0+YB-1)),
        sat_vdp1_quad(FB,1,Ctrl,PMod,Colr,Srca,W1,H1,Grda,X0,Y0,X1,Y0,X1,Y1,X0,Y1,!IO)
      else if Comm=2 ; Comm=3 ; Comm=4 then
        W1=(if W=0 then 8 else W), H1=(if H=0 then 8 else H),
        IsTex=(if Comm=2 then 1 else 0),
        sat_vdp1_quad(FB,IsTex,Ctrl,PMod,Colr,Srca,W1,H1,Grda,XA+LX,YA+LY,XB+LX,YB+LY,XC+LX,YC+LY,XD+LX,YD+LY,!IO)
      else if Comm=5 ; Comm=7 then
        sat_vdp1_line(FB,XA+LX,YA+LY,XB+LX,YB+LY,Colr,PMod,!IO),
        sat_vdp1_line(FB,XB+LX,YB+LY,XC+LX,YC+LY,Colr,PMod,!IO),
        sat_vdp1_line(FB,XC+LX,YC+LY,XD+LX,YD+LY,Colr,PMod,!IO),
        sat_vdp1_line(FB,XD+LX,YD+LY,XA+LX,YA+LY,Colr,PMod,!IO)
      else if Comm=6 then
        sat_vdp1_line(FB,XA+LX,YA+LY,XB+LX,YB+LY,Colr,PMod,!IO)
      else true ).

:- pred sat_vdp1_clip_bounds(int::in,int::out,int::out,int::out,int::out,io::di,io::uo) is det.
sat_vdp1_clip_bounds(PMod,X0,Y0,X1,Y1,!IO) :-
    rd(sat+56,Std,!IO),
    MaxX=(if Std=1 then 351 else 319),
    rd(vdp1_reg+19,SX1,!IO), rd(vdp1_reg+20,SY1,!IO),
    CMod=(PMod>>9) /\ 3,
    (if (CMod /\ 2) \= 0 then
        rd(vdp1_reg+21,UX0,!IO), rd(vdp1_reg+22,UY0,!IO),
        rd(vdp1_reg+23,UX1,!IO), rd(vdp1_reg+24,UY1,!IO),
        X0=int.max(0,UX0), Y0=int.max(0,UY0),
        X1=int.min(MaxX,int.min(SX1,UX1)), Y1=int.min(223,int.min(SY1,UY1))
     else X0=0, Y0=0, X1=int.min(MaxX,SX1), Y1=int.min(223,SY1)).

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
          else if CC=2, (Col /\ 0x8000) \= 0 then
            % Half-luminance: the drawn RGB colour at half brightness.
            Fin=0x8000 \/ ((Col /\ 0x7bde)>>1)
          else Fin=Col ),
        wr(PAddr,Fin,!IO) ).

:- pred sat_vdp1_sample_tex(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sat_vdp1_sample_tex(Srca,Colr,PMod,W,H,UU,VV,U,V,Pix,!IO) :-
    Base=Srca<<2, CM=(PMod>>3) /\ 7,
    UX=int.max(0,int.min(W-1,U)), VX=int.max(0,int.min(H-1,V)),
    _ = UU, _ = VV,
    rd(sat+56,Std,!IO),
    ( if Std=1 then
        SPD=(PMod>>6) /\ 1, ECD=(PMod>>7) /\ 1,
        ( if CM=5 then
            rd(sat_vdp1_vram+((Base+VX*W+UX) /\ 0x3ffff),Raw,!IO),
            ( if ECD=0, Raw=0x7fff then Pix=0
              else if (Raw /\ 0x8000)=0 then Pix=(if SPD=1 then Raw \/ 0x8000 else 0)
              else Pix=Raw )
          else if CM>=2,CM=<4 then
            Off=Base+((VX*W+UX)>>1), rd(sat_vdp1_vram+(Off /\ 0x3ffff),Word,!IO),
            Idx=(if ((VX*W+UX) /\ 1)=0 then (Word>>8) /\ 255 else Word /\ 255),
            Mask=(if CM=2 then 63 else if CM=3 then 127 else 255),
            ( if Idx=0, SPD=0 then Pix=0
              else if ECD=0, Idx=255 then Pix=0
              else Pix=(Colr+(Idx /\ Mask)) /\ 0x7ff )
          else if CM=1 then
            Off=Base+((VX*W+UX)>>2), rd(sat_vdp1_vram+(Off /\ 0x3ffff),Word,!IO),
            Sh=(3-((VX*W+UX) /\ 3))*4, Idx=(Word>>Sh) /\ 15,
            ( if Idx=0, SPD=0 then Pix=0
              else if ECD=0, Idx=15 then Pix=0
              else rd(sat_vdp1_vram+(((Colr<<2)+Idx) /\ 0x3ffff),Pix,!IO) )
          else
            Off=Base+((VX*W+UX)>>2), rd(sat_vdp1_vram+(Off /\ 0x3ffff),Word,!IO),
            Sh=(3-((VX*W+UX) /\ 3))*4, Idx=(Word>>Sh) /\ 15,
            ( if Idx=0, SPD=0 then Pix=0
              else if ECD=0, Idx=15 then Pix=0
              else Pix=(Colr+Idx) /\ 0x7ff ) )
      else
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
            Pix=(if Idx=0 then 0 else (Colr+Idx) /\ 0x7ff) ) ).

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

% VDP2 Multi-Plane Compositor (Homebrew Fast Path + Full Retail Multi-Layer Std=1 Path).
:- pred sat_vdp2_r32(int::in,int::out,io::di,io::uo) is det.
sat_vdp2_r32(WOff,V,!IO) :-
    rd(sat_vdp2_vram+(WOff /\ 0x3ffff),H,!IO),
    rd(sat_vdp2_vram+((WOff+1) /\ 0x3ffff),L,!IO),
    V=signed((H<<16) \/ L,4).

:- pred sat_vdp2_line(int::in,io::di,io::uo) is det.
sat_vdp2_line(Y,!IO) :-
    rd(sat+56,Std,!IO),
    (if Std=1 then sat_vdp2_line_std(Y,!IO) else sat_vdp2_line_hb(Y,!IO)).

:- pred sat_vdp2_line_hb(int::in,io::di,io::uo) is det.
sat_vdp2_line_hb(Y,!IO) :-
    rd(vdp2_reg+0,TVMD,!IO), W=(if (TVMD /\ 1)=0 then 320 else 256),
    rd(vdp2_reg+0x10,BGON,!IO),
    rd(vdp2_reg+0x14,CHCTLA,!IO),
    rd(vdp2_reg+0x56,BKTAU,!IO), rd(vdp2_reg+0x57,BKTAL,!IO),
    BKWordOff=((BKTAU /\ 7)<<15) \/ ((BKTAL /\ 0xffff)>>1),
    BKAt=(if (BKTAU /\ 0x8000) \= 0 then BKWordOff+Y else BKWordOff),
    rd(sat_vdp2_vram+(BKAt /\ 0x3ffff),BKCol,!IO),
    BKRGBA=bgr555_rgba(BKCol),
    (if (BGON /\ 2) \= 0 then
        rd(vdp2_reg+0x19,PNCN1,!IO), N1Char=((PNCN1 /\ 255)<<9),
        rd(vdp2_reg+0x22,MPABN1,!IO), N1Map=((MPABN1 /\ 0x3f)<<10),
        N1Bpp8=(if (CHCTLA /\ 0x1000) \= 0 then 1 else 0),
        rd(vdp2_reg+0x40,N1SX,!IO), rd(vdp2_reg+0x42,N1SY,!IO), N1On=1
     else N1Char=0,N1Map=0,N1Bpp8=0,N1SX=0,N1SY=0,N1On=0),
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

:- pred sat_vdp2_fill_row(int::in,int::in,int::in,io::di,io::uo) is det.
sat_vdp2_fill_row(X,FBPtr,Col,!IO) :-
    (if X<320 then wr(fb+FBPtr+X,Col,!IO), sat_vdp2_fill_row(X+1,FBPtr,Col,!IO) else true).

% ---- Retail VDP2 compositor ----
% Each enabled screen is drawn for one display line into its own line buffer (0 = transparent,
% otherwise 0xff000000 + colour); the buffers are then painted in priority order over the back screen,
% with the VDP1 sprite layer inserted at each pixel's own priority.
% Per-screen state in sat_ext: 620+L priority (0 = off), 626+L colour-calculation weight
% (0 = none, 1..255 = weight of this screen, 256 = additive), 632+L colour offset enable,
% 640..644 paint order, 645 screens to paint, 646..651 offset A/B per channel,
% 660+L*8: PNC, PLSZ, map offset, MPAB, MPCD, bitmap palette.
:- func vline(int) = int.
vline(L) = 0x5f0000+L*1024.
:- pred v2r(int::in,int::out,io::di,io::uo) is det.
v2r(I,V,!IO) :- rd(vdp2_reg+I,V,!IO).
:- pred v2w(int::in,int::out,io::di,io::uo) is det.
v2w(A,V,!IO) :- rd(sat_vdp2_vram+(A /\ 0x3ffff),V,!IO).

:- pred sat_vdp2_line_std(int::in,io::di,io::uo) is det.
sat_vdp2_line_std(Row,!IO) :-
    v2r(0,TVMD,!IO),
    (if (TVMD /\ 0x8000)=0 then sat_vdp2_fill_row(0,Row*320,0xff000000,!IO)
     else
        HR=TVMD /\ 3, W=(if HR=0 then 320 else if HR=1 then 352 else if HR=2 then 640 else 704),
        Y=Row+(if (TVMD>>4) /\ 3=0 then 0 else 8),
        v2r(0x56,BKU,!IO), v2r(0x57,BKL,!IO),
        BKW=((BKU /\ 7)<<16) \/ (BKL /\ 0xffff),
        v2w((if (BKU /\ 0x8000) \= 0 then BKW+Y else BKW),BKCol,!IO),
        v2r(0x10,BGON0,!IO), v2r(0x14,CHA0,!IO),
        C0=(CHA0>>4) /\ 7, C1=(CHA0>>12) /\ 3,
        Drop=(if BGON0 /\ 1 \= 0,C0>=4 then 14 else 0)
            \/ (if BGON0 /\ 1 \= 0,(C0=2 ; C0=3) then 4 else 0)
            \/ (if BGON0 /\ 2 \= 0,C1>=2 then 8 else 0),
        BGON=BGON0 /\ (\ Drop),
        v2r(0x76,CCCTL,!IO), v2r(0x88,CLOFEN,!IO), v2r(0x89,CLOFSL,!IO),
        v2_offsets(!IO),
        v2_screen(0,Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO),
        v2_screen(1,Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO),
        v2_screen(2,Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO),
        v2_screen(3,Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO),
        v2_rbg0(Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO),
        wr(sat_ext+645,0,!IO), v2_order(1,!IO),
        v2_sprite_line(Y,W,CCCTL,!IO),
        wr(sat_ext+637,(if CLOFEN /\ 0x40 \= 0 then 1+((CLOFSL>>6) /\ 1) else 0),!IO),
        Back0=bgr555_rgba(BKCol),
        (if CLOFEN /\ 0x20 \= 0 then v2_offset_px((CLOFSL>>5) /\ 1,Back0,Back,!IO) else Back=Back0),
        v2_compose(0,Row*320,Back,!IO) ).

% Colour offsets A and B as signed nine-bit values per channel.
:- pred v2_offsets(io::di,io::uo) is det.
v2_offsets(!IO) :-
    v2r(0x8a,AR,!IO),v2r(0x8b,AG,!IO),v2r(0x8c,AB,!IO),v2r(0x8d,BR,!IO),v2r(0x8e,BG,!IO),v2r(0x8f,BB,!IO),
    wr(sat_ext+646,s9(AR),!IO),wr(sat_ext+647,s9(AG),!IO),wr(sat_ext+648,s9(AB),!IO),
    wr(sat_ext+649,s9(BR),!IO),wr(sat_ext+650,s9(BG),!IO),wr(sat_ext+651,s9(BB),!IO).
:- func s9(int) = int.
s9(V) = ((V /\ 0x1ff) `xor` 0x100) - 0x100.
:- func clamp8(int) = int.
clamp8(V) = (if V<0 then 0 else if V>255 then 255 else V).
:- pred v2_offset_px(int::in,int::in,int::out,io::di,io::uo) is det.
v2_offset_px(Sel,C,O,!IO) :-
    rd(sat_ext+646+Sel*3,R0,!IO),rd(sat_ext+647+Sel*3,G0,!IO),rd(sat_ext+648+Sel*3,B0,!IO),
    R=clamp8((C /\ 255)+signed(R0,4)),G=clamp8(((C>>8) /\ 255)+signed(G0,4)),B=clamp8(((C>>16) /\ 255)+signed(B0,4)),
    O=0xff000000 \/ (B<<16) \/ (G<<8) \/ R.

% Paint order: ascending priority; within one priority NBG3, NBG2, NBG1, NBG0, RBG0.
:- pred v2_order(int::in,io::di,io::uo) is det.
v2_order(P,!IO) :- (if P<8 then
    v2_order_add(3,P,!IO),v2_order_add(2,P,!IO),v2_order_add(1,P,!IO),v2_order_add(0,P,!IO),v2_order_add(4,P,!IO),
    v2_order(P+1,!IO) else true).
:- pred v2_order_add(int::in,int::in,io::di,io::uo) is det.
v2_order_add(L,P,!IO) :- rd(sat_ext+620+L,LP,!IO),
    (if LP=P then rd(sat_ext+645,N,!IO),wr(sat_ext+640+N,L,!IO),wr(sat_ext+645,N+1,!IO) else true).

% Colour-calculation weight for a screen from its enable bit and five-bit ratio.
:- func v2_ccw(int,int,int) = int.
v2_ccw(CCCTL,Bit,Ratio) = (if CCCTL /\ (1<<Bit)=0 then 0 else if CCCTL /\ 0x100 \= 0 then 256
    else (((Ratio /\ 31) `xor` 31)<<3)+7).

:- pred v2_screen(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
v2_screen(L,Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO) :-
    (if (BGON /\ (1<<L))=0 then wr(sat_ext+620+L,0,!IO)
     else
        (if L<2 then v2r(0x7c,PR,!IO) else v2r(0x7d,PR,!IO)),
        Prio=(if (L=0 ; L=2) then PR /\ 7 else (PR>>8) /\ 7),
        (if Prio=0 then wr(sat_ext+620+L,0,!IO)
         else
            v2r(0x14,CHA,!IO), v2r(0x15,CHB,!IO),
            ( if L=0 then CHSZ=CHA /\ 1, BMEN=(CHA>>1) /\ 1, BMSZ=(CHA>>2) /\ 3, Bpp=(CHA>>4) /\ 7
              else if L=1 then CHSZ=(CHA>>8) /\ 1, BMEN=(CHA>>9) /\ 1, BMSZ=(CHA>>10) /\ 3, Bpp=(CHA>>12) /\ 3
              else if L=2 then CHSZ=CHB /\ 1, BMEN=0, BMSZ=0, Bpp=(CHB>>1) /\ 1
              else CHSZ=(CHB>>4) /\ 1, BMEN=0, BMSZ=0, Bpp=(CHB>>5) /\ 1 ),
            v2r(0x18+L,PNC,!IO),
            v2r(0x1d,PLSZR,!IO), v2r(0x1e,MPOFR,!IO),
            v2r(0x20+L*2,MAB,!IO), v2r(0x21+L*2,MCD,!IO),
            v2r(0x72,CRAOFA,!IO), CAOS=((CRAOFA>>(L*4)) /\ 7)<<8,
            v2r(0x16,BMPNA,!IO),
            C=sat_ext+660+L*8,
            wr(C,PNC,!IO), wr(C+1,(PLSZR>>(L*2)) /\ 3,!IO), wr(C+2,(MPOFR>>(L*4)) /\ 7,!IO),
            wr(C+3,MAB,!IO), wr(C+4,MCD,!IO), wr(C+5,((BMPNA>>(L*8)) /\ 7)<<8,!IO),
            TPON=(BGON>>(8+L)) /\ 1,
            Step=(W<<16)//320,
            ( if L<2 then
                SR=(if L=0 then 0x38 else 0x40),
                v2r(SR,SXI,!IO), v2r(SR+1,SXD,!IO), v2r(SR+2,SYI,!IO), v2r(SR+3,SYD,!IO),
                v2r(SR+4,ZXI,!IO), v2r(SR+5,ZXD,!IO), v2r(SR+6,ZYI,!IO), v2r(SR+7,ZYD,!IO),
                SX=((SXI /\ 0x7ff)<<16) \/ (SXD /\ 0xff00), SY=((SYI /\ 0x7ff)<<16) \/ (SYD /\ 0xff00),
                ZX0=((ZXI /\ 7)<<16) \/ (ZXD /\ 0xff00), ZX=(if ZX0=0 then 0x10000 else ZX0),
                ZY0=((ZYI /\ 7)<<16) \/ (ZYD /\ 0xff00), ZY=(if ZY0=0 then 0x10000 else ZY0),
                v2r(0x4d,SCRCTL,!IO), LF=(SCRCTL>>(L*8)) /\ 0x3f,
                (if (LF /\ 14) \= 0 then
                    v2r(0x50+L*2,LU,!IO), v2r(0x51+L*2,LL,!IO),
                    LB=((LU /\ 7)<<16) \/ (LL /\ 0xfffe),
                    Per=((if LF /\ 2 \= 0 then 2 else 0)+(if LF /\ 4 \= 0 then 2 else 0)+(if LF /\ 8 \= 0 then 2 else 0)),
                    LI=LB+(Y>>((LF>>4) /\ 3))*Per,
                    (if LF /\ 2 \= 0 then v2w(LI,XH,!IO), v2w(LI+1,XL,!IO), LX=((XH /\ 0x7ff)<<16) \/ (XL /\ 0xff00), O1=2
                     else LX=0, O1=0),
                    (if LF /\ 4 \= 0 then v2w(LI+O1,YH,!IO), v2w(LI+O1+1,YL,!IO),
                        V16=SY+(((YH /\ 0x7ff)<<16) \/ (YL /\ 0xff00)), O2=O1+2
                     else V16=SY+Y*ZY, O2=O1),
                    (if LF /\ 8 \= 0 then v2w(LI+O2,ZH,!IO), v2w(LI+O2+1,ZL,!IO),
                        ZL0=((ZH /\ 7)<<16) \/ (ZL /\ 0xff00), ZXL=(if ZL0=0 then 0x10000 else ZL0)
                     else ZXL=ZX),
                    U0=SX+LX, DU=(ZXL*(Step>>8))>>8
                 else U0=SX, V16=SY+Y*ZY, DU=(ZX*(Step>>8))>>8)
              else
                v2r(0x48+(L-2)*2,SXI,!IO), v2r(0x49+(L-2)*2,SYI,!IO),
                U0=(SXI /\ 0x7ff)<<16, V16=((SYI /\ 0x7ff)+Y)<<16, DU=Step ),
            VY=(V16>>16) /\ 0x7ff,
            Fmt=Bpp \/ (CHSZ<<4) \/ (TPON<<5),
            (if BMEN=1 then v2_bmp_loop(0,U0,DU,VY,L,Fmt,BMSZ,CAOS,vline(L),!IO)
             else v2_cell_loop(0,U0,DU,VY,L,Fmt,CAOS,vline(L),-1,0,0,0,!IO)),
            (if L<2 then v2r(0x84,RT,!IO) else v2r(0x85,RT,!IO)),
            wr(sat_ext+626+L,v2_ccw(CCCTL,L,(if (L=0 ; L=2) then RT else RT>>8)),!IO),
            wr(sat_ext+632+L,(if CLOFEN /\ (1<<L) \= 0 then 1+((CLOFSL>>L) /\ 1) else 0),!IO),
            wr(sat_ext+620+L,Prio,!IO) )).

% Cell-format screen: the pattern name is decoded once per cell and reused while X stays in it.
:- pred v2_cell_loop(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,io::di,io::uo) is det.
v2_cell_loop(X,U,DU,VY,L,Fmt,CAOS,Buf,Key,CB0,Pal0,Flip0,!IO) :-
    (if X<320 then
        PX=(U>>16) /\ 0x7ff, Sh=(if Fmt /\ 16 \= 0 then 4 else 3), K=PX>>Sh,
        (if K=Key then CB=CB0, Pal=Pal0, Flip=Flip0 else v2_pn(L,PX,VY,Fmt,CB,Pal,Flip,!IO)),
        Mask=(1<<Sh)-1, CX0=PX /\ Mask, CY0=VY /\ Mask,
        CX=(if Flip /\ 1 \= 0 then Mask-CX0 else CX0), CY=(if Flip /\ 2 \= 0 then Mask-CY0 else CY0),
        v2_dot(CB,Fmt,CX,CY,Pal,CAOS,Pix,!IO),
        wr(Buf+X,Pix,!IO),
        v2_cell_loop(X+1,U+DU,DU,VY,L,Fmt,CAOS,Buf,K,CB,Pal,Flip,!IO)
     else true).

% Pattern name lookup: plane and page from the map registers, then the one- or two-word entry.
:- pred v2_pn(int::in,int::in,int::in,int::in,int::out,int::out,int::out,io::di,io::uo) is det.
v2_pn(L,PX,VY,Fmt,CB,Pal,Flip,!IO) :-
    C=sat_ext+660+L*8,
    rd(C,PNC,!IO), rd(C+1,PLSZ,!IO), rd(C+2,MOF,!IO), rd(C+3,MAB,!IO), rd(C+4,MCD,!IO),
    Bpp=Fmt /\ 7, CHSZ=(Fmt>>4) /\ 1,
    WX=(if PLSZ /\ 1 \= 0 then 10 else 9), WY=(if PLSZ /\ 2 \= 0 then 10 else 9),
    PlX=(PX>>WX) /\ 1, PlY=(VY>>WY) /\ 1,
    MP=(if PlY=0 then (if PlX=0 then MAB /\ 0x3f else (MAB>>8) /\ 0x3f)
        else (if PlX=0 then MCD /\ 0x3f else (MCD>>8) /\ 0x3f)),
    MapNo=(MOF<<6) \/ MP,
    PgX=(if PLSZ /\ 1 \= 0 then (PX>>9) /\ 1 else 0), PgY=(if PLSZ /\ 2 \= 0 then (VY>>9) /\ 1 else 0),
    PNB=(PNC>>15) /\ 1,
    PageWords=(if CHSZ=1 then 1024 else 4096)*(if PNB=0 then 2 else 1),
    PMask=(if PLSZ=0 then 0 else if PLSZ=3 then 3 else 1),
    Base=((MapNo /\ (\ PMask))+PgY*2+PgX)*PageWords,
    Sh=(if CHSZ=1 then 4 else 3), Cols=(if CHSZ=1 then 32 else 64),
    Entry=(((VY /\ 511)>>Sh)*Cols)+((PX /\ 511)>>Sh),
    (if PNB=0 then
        v2w(Base+Entry*2,W0,!IO), v2w(Base+Entry*2+1,W1,!IO),
        Flip=(W0>>14) /\ 3, Pal=W0 /\ 0x7f, CharNo=W1 /\ 0x7fff
     else
        v2w(Base+Entry,W0,!IO),
        SCN=PNC /\ 0x1f, SPN=(PNC>>5) /\ 7,
        Pal=(if Bpp=0 then (SPN<<4) \/ ((W0>>12) /\ 15) else ((W0>>12) /\ 7)<<4),
        (if (PNC /\ 0x4000)=0 then
            Flip=(W0>>10) /\ 3,
            CharNo=(if CHSZ=0 then (SCN<<10) \/ (W0 /\ 0x3ff)
                    else ((SCN /\ 0x1c)<<10) \/ ((W0 /\ 0x3ff)<<2) \/ (SCN /\ 3))
         else Flip=0,
            CharNo=(if CHSZ=0 then ((SCN /\ 0x1c)<<10) \/ (W0 /\ 0xfff)
                    else ((SCN /\ 0x10)<<10) \/ ((W0 /\ 0xfff)<<2) \/ (SCN /\ 3)))),
    CB=CharNo*16.

% One dot of a character: 16, 256 or 2048 palette colours, or 15/24-bit direct colour.
:- pred v2_dot(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
v2_dot(CB,Fmt,CX,CY,Pal,CAOS,Pix,!IO) :-
    Bpp=Fmt /\ 7, TPON=(Fmt>>5) /\ 1, X7=CX /\ 7, Y7=CY /\ 7,
    CellWords=(if Bpp=0 then 16 else if Bpp=1 then 32 else if Bpp=4 then 128 else 64),
    WB=CB+(if Fmt /\ 16 \= 0 then (((CY>>3)*2)+(CX>>3))*CellWords else 0),
    ( if Bpp=0 then v2w(WB+Y7*2+(X7>>2),W,!IO), D=(W>>((3-(X7 /\ 3))*4)) /\ 15,
        (if D=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+((Pal /\ 0x7f)<<4)+D) /\ 0x7ff),Pix,!IO))
      else if Bpp=1 then v2w(WB+Y7*4+(X7>>1),W,!IO), D=(if X7 /\ 1=0 then (W>>8) /\ 255 else W /\ 255),
        (if D=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+((Pal /\ 0x70)<<4)+D) /\ 0x7ff),Pix,!IO))
      else if Bpp=2 then v2w(WB+Y7*8+X7,W,!IO), D=W /\ 0x7ff,
        (if D=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+D) /\ 0x7ff),Pix,!IO))
      else if Bpp=3 then v2w(WB+Y7*8+X7,W,!IO),
        (if (W /\ 0x8000)=0,TPON=0 then Pix=0 else Pix=bgr555_rgba(W))
      else v2w(WB+Y7*16+X7*2,Hi,!IO), v2w(WB+Y7*16+X7*2+1,Lo,!IO),
        (if (Hi /\ 0x8000)=0,TPON=0 then Pix=0 else Pix=0xff000000 \/ ((Hi /\ 255)<<16) \/ Lo) ).

:- pred v2_bmp_loop(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
v2_bmp_loop(X,U,DU,VY,L,Fmt,BMSZ,CAOS,Buf,!IO) :-
    (if X<320 then
        rd(sat_ext+660+L*8+2,MOF,!IO), rd(sat_ext+660+L*8+5,BPal,!IO),
        Bpp=Fmt /\ 7, TPON=(Fmt>>5) /\ 1,
        BW=(if BMSZ /\ 2 \= 0 then 1024 else 512), BH=(if BMSZ /\ 1 \= 0 then 512 else 256),
        % Bitmap memory is addressed linearly: an X coordinate past the right edge runs on into the
        % next row (movie players pack 320-pixel rows end to end and place them with line scroll).
        P=((VY /\ (BH-1))*BW+((U>>16) /\ 0x7ff)) /\ (BW*BH-1), B=MOF<<16,
        ( if Bpp=0 then v2w(B+(P>>2),W,!IO), D=(W>>((3-(P /\ 3))*4)) /\ 15,
            (if D=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+BPal+D) /\ 0x7ff),Pix,!IO))
          else if Bpp=1 then v2w(B+(P>>1),W,!IO), D=(if P /\ 1=0 then (W>>8) /\ 255 else W /\ 255),
            (if D=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+BPal+D) /\ 0x7ff),Pix,!IO))
          else if Bpp=2 then v2w(B+P,W,!IO), D=W /\ 0x7ff,
            (if D=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+D) /\ 0x7ff),Pix,!IO))
          else if Bpp=3 then v2w(B+P,W,!IO),
            (if (W /\ 0x8000)=0,TPON=0 then Pix=0 else Pix=bgr555_rgba(W))
          else v2w(B+P*2,Hi,!IO), v2w(B+P*2+1,Lo,!IO),
            (if (Hi /\ 0x8000)=0,TPON=0 then Pix=0 else Pix=0xff000000 \/ ((Hi /\ 255)<<16) \/ Lo) ),
        wr(Buf+X,Pix,!IO),
        v2_bmp_loop(X+1,U+DU,DU,VY,L,Fmt,BMSZ,CAOS,Buf,!IO)
     else true).

% Rotation screen (parameter A, no coefficient table): screen coordinates through the 2x3 matrix.
:- pred v2_rbg0(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
v2_rbg0(Y,W,BGON,CCCTL,CLOFEN,CLOFSL,!IO) :-
    (if (BGON /\ 16)=0 then wr(sat_ext+624,0,!IO)
     else v2r(0x7e,PRIR,!IO), Prio=PRIR /\ 7,
        (if Prio=0 then wr(sat_ext+624,0,!IO)
         else
            v2r(0x15,CHB,!IO),
            CHSZ=(CHB>>8) /\ 1, BMEN=(CHB>>9) /\ 1, BMSZ=(CHB>>10) /\ 1, Bpp=(CHB>>12) /\ 7,
            v2r(0x1c,PNC,!IO), v2r(0x1d,PLSZR,!IO), v2r(0x1f,MPOFR,!IO),
            v2r(0x28,MAB,!IO), v2r(0x29,MCD,!IO),
            v2r(0x73,CRAOFB,!IO), CAOS=(CRAOFB /\ 7)<<8, v2r(0x17,BMPNB,!IO),
            C=sat_ext+660+4*8,
            wr(C,PNC,!IO), wr(C+1,(PLSZR>>8) /\ 3,!IO), wr(C+2,MPOFR /\ 7,!IO),
            wr(C+3,MAB,!IO), wr(C+4,MCD,!IO), wr(C+5,(BMPNB /\ 7)<<8,!IO),
            TPON=(BGON>>12) /\ 1,
            v2r(0x5e,RU,!IO), v2r(0x5f,RL,!IO), RP=((RU /\ 7)<<16) \/ (RL /\ 0xfffe),
            sat_vdp2_r32(RP+0,Xst,!IO), sat_vdp2_r32(RP+2,Yst,!IO), sat_vdp2_r32(RP+4,Zst,!IO),
            sat_vdp2_r32(RP+6,DXst,!IO), sat_vdp2_r32(RP+8,DYst,!IO),
            sat_vdp2_r32(RP+10,DX,!IO), sat_vdp2_r32(RP+12,DY,!IO),
            sat_vdp2_r32(RP+14,MA,!IO), sat_vdp2_r32(RP+16,MB,!IO), sat_vdp2_r32(RP+18,MC,!IO),
            sat_vdp2_r32(RP+20,MD,!IO), sat_vdp2_r32(RP+22,ME,!IO), sat_vdp2_r32(RP+24,MF,!IO),
            v2w(RP+26,Px0,!IO), v2w(RP+27,Py0,!IO), v2w(RP+28,Pz0,!IO),
            v2w(RP+30,Cx0,!IO), v2w(RP+31,Cy0,!IO), v2w(RP+32,Cz0,!IO),
            sat_vdp2_r32(RP+34,Mx,!IO), sat_vdp2_r32(RP+36,My,!IO),
            Px=signed(Px0,2), Py=signed(Py0,2), Pz=signed(Pz0,2),
            Cx=signed(Cx0,2), Cy=signed(Cy0,2), Cz=signed(Cz0,2),
            % 16.16 arithmetic; matrix entries are 4.10 fixed in bits 19..6 of each long.
            A=sx10(MA), B=sx10(MB), Cc=sx10(MC), D=sx10(MD), E=sx10(ME), F=sx10(MF),
            XsL=(Xst>>6)+Y*(DXst>>6)-(Px<<10), YsL=(Yst>>6)+Y*(DYst>>6)-(Py<<10), ZsL=(Zst>>6)-(Pz<<10),
            Xsp=(A*XsL+B*YsL+Cc*ZsL)>>4, Ysp=(D*XsL+E*YsL+F*ZsL)>>4,
            DXp=(A*(DX>>6)+B*(DY>>6))>>4, DYp=(D*(DX>>6)+E*(DY>>6))>>4,
            Xp=((A*(Px-Cx)+B*(Py-Cy)+Cc*(Pz-Cz))<<6)+(Cx<<16)+Mx,
            Yp=((D*(Px-Cx)+E*(Py-Cy)+F*(Pz-Cz))<<6)+(Cy<<16)+My,
            Step=(W<<8)//320,
            Fmt=Bpp \/ (CHSZ<<4) \/ (TPON<<5),
            v2_rot_loop(0,Xsp+Xp,Ysp+Yp,(DXp*Step)>>8,(DYp*Step)>>8,Fmt,BMEN,BMSZ,CAOS,!IO),
            v2r(0x86,RT,!IO),
            wr(sat_ext+630,v2_ccw(CCCTL,4,RT),!IO),
            wr(sat_ext+636,(if CLOFEN /\ 16 \= 0 then 1+((CLOFSL>>4) /\ 1) else 0),!IO),
            wr(sat_ext+624,Prio,!IO) )).
:- func sx10(int) = int.
sx10(V) = signed(V,4)>>6.
:- pred v2_rot_loop(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
v2_rot_loop(X,U,V,DU,DV,Fmt,BMEN,BMSZ,CAOS,!IO) :-
    (if X<320 then
        PX=(U>>16) /\ 0xfff, PY=(V>>16) /\ 0xfff,
        (if BMEN=1 then
            rd(sat_ext+660+4*8+2,MOF,!IO), rd(sat_ext+660+4*8+5,BPal,!IO),
            Bpp=Fmt /\ 7, TPON=(Fmt>>5) /\ 1, BH=(if BMSZ=1 then 512 else 256),
            P=(PY /\ (BH-1))*512+(PX /\ 511), Bs=MOF<<16,
            ( if Bpp=0 then v2w(Bs+(P>>2),Wd,!IO), Dt=(Wd>>((3-(P /\ 3))*4)) /\ 15,
                (if Dt=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+BPal+Dt) /\ 0x7ff),Pix,!IO))
              else if Bpp=1 then v2w(Bs+(P>>1),Wd,!IO), Dt=(if P /\ 1=0 then (Wd>>8) /\ 255 else Wd /\ 255),
                (if Dt=0,TPON=0 then Pix=0 else rd(sat_pal+((CAOS+BPal+Dt) /\ 0x7ff),Pix,!IO))
              else v2w(Bs+P,Wd,!IO), (if (Wd /\ 0x8000)=0,TPON=0 then Pix=0 else Pix=bgr555_rgba(Wd)) )
         else
            v2_pn(4,PX /\ 0x7ff,PY /\ 0x7ff,Fmt,CB,Pal,Flip,!IO),
            Mask=(if Fmt /\ 16 \= 0 then 15 else 7), CX0=PX /\ Mask, CY0=PY /\ Mask,
            CX=(if Flip /\ 1 \= 0 then Mask-CX0 else CX0), CY=(if Flip /\ 2 \= 0 then Mask-CY0 else CY0),
            v2_dot(CB,Fmt,CX,CY,Pal,CAOS,Pix,!IO)),
        wr(vline(4)+X,Pix,!IO),
        v2_rot_loop(X+1,U+DU,V+DV,DU,DV,Fmt,BMEN,BMSZ,CAOS,!IO)
     else true).

% Sprite layer: VDP1 frame-buffer words decoded by sprite type into colour, priority and ratio.
% Buffer cells: bits 0..23 colour, 24..26 priority (0 = transparent), 27..31 colour-calculation weight / 8.
:- pred v2_sprite_line(int::in,int::in,int::in,io::di,io::uo) is det.
v2_sprite_line(Y,W,CCCTL,!IO) :-
    v2r(0x70,SPCTL,!IO), v2r(0x73,CRAOFB,!IO),
    rd(vdp1_reg+16,DFB,!IO),
    VW=(if W>=640 then W>>1 else W),
    v2_sprite_px(0,sat_vdp1_fb(DFB)+((Y /\ 255)<<9),(VW<<16)//320,SPCTL,((CRAOFB>>4) /\ 7)<<8,CCCTL,!IO).
:- pred v2_sprite_px(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
v2_sprite_px(X,Line,Step,SPCTL,CAOS,CCCTL,!IO) :-
    (if X<320 then
        rd(Line+(((X*Step)>>16) /\ 511),P,!IO),
        (if P=0 then wr(vline(5)+X,0,!IO)
         else
            Ty=SPCTL /\ 15,
            (if (SPCTL /\ 0x20) \= 0,(P /\ 0x8000) \= 0 then
                v2_sp_reg(0,0,Prio,Wt,CCCTL,0,!IO), Col=bgr555_rgba(P)
             else
                ( if Ty=0 then PN=(P>>14) /\ 3, CN=(P>>11) /\ 7, DC=P /\ 0x7ff
                  else if Ty=1 then PN=(P>>13) /\ 7, CN=(P>>11) /\ 3, DC=P /\ 0x7ff
                  else if Ty=2 then PN=(P>>14) /\ 1, CN=(P>>11) /\ 7, DC=P /\ 0x7ff
                  else if Ty=3 then PN=(P>>13) /\ 3, CN=(P>>11) /\ 3, DC=P /\ 0x7ff
                  else if Ty=4 then PN=(P>>13) /\ 3, CN=(P>>10) /\ 7, DC=P /\ 0x3ff
                  else if Ty=5 then PN=(P>>12) /\ 7, CN=(P>>11) /\ 1, DC=P /\ 0x7ff
                  else if Ty=6 then PN=(P>>12) /\ 7, CN=(P>>10) /\ 3, DC=P /\ 0x3ff
                  else if Ty=7 then PN=(P>>12) /\ 7, CN=(P>>9) /\ 7, DC=P /\ 0x1ff
                  else if Ty=8 then PN=(P>>7) /\ 1, CN=0, DC=P /\ 0x7f
                  else if Ty=9 then PN=(P>>7) /\ 1, CN=(P>>6) /\ 1, DC=P /\ 0x3f
                  else if Ty=10 then PN=(P>>6) /\ 3, CN=0, DC=P /\ 0x3f
                  else if Ty=11 then PN=0, CN=(P>>6) /\ 3, DC=P /\ 0x3f
                  else if Ty=12 then PN=(P>>7) /\ 1, CN=0, DC=P /\ 0xff
                  else if Ty=13 then PN=(P>>7) /\ 1, CN=(P>>6) /\ 1, DC=P /\ 0xff
                  else if Ty=14 then PN=(P>>6) /\ 3, CN=0, DC=P /\ 0xff
                  else PN=0, CN=(P>>6) /\ 3, DC=P /\ 0xff ),
                v2_sp_reg(PN,CN,Prio0,Wt,CCCTL,(P>>15) /\ 1,!IO),
                % An all-ones colour code is the normal-shadow marker, which draws nothing itself.
                Prio=(if DC=0 then 0 else if (DC \/ 1)=(if Ty<8 then (if (Ty=4 ; Ty=6) then 0x3ff else if Ty=7 then 0x1ff else 0x7ff) else 0x7fffff) then 0 else Prio0),
                rd(sat_pal+((CAOS+DC) /\ 0x7ff),Col,!IO)),
            wr(vline(5)+X,(Col /\ 0xffffff) \/ (Prio<<24) \/ ((Wt>>3)<<27),!IO)),
        v2_sprite_px(X+1,Line,Step,SPCTL,CAOS,CCCTL,!IO)
     else true).
% Priority and colour-calculation weight for a sprite pixel from its priority and ratio numbers.
:- pred v2_sp_reg(int::in,int::in,int::out,int::out,int::in,int::in,io::di,io::uo) is det.
v2_sp_reg(PN,CN,Prio,Wt,CCCTL,Msb,!IO) :-
    v2r(0x78+(PN>>1),PR,!IO), Prio=(if PN /\ 1=0 then PR /\ 7 else (PR>>8) /\ 7),
    (if (CCCTL /\ 0x40)=0 then Wt=0
     else v2r(0x70,SPCTL,!IO), Cond=(SPCTL>>12) /\ 3, Num=(SPCTL>>8) /\ 7,
        (if (Cond=0,Prio=<Num ; Cond=1,Prio=Num ; Cond=2,Prio>=Num ; Cond=3,Msb=1) then
            v2r(0x80+(CN>>1),CR,!IO), Rt=(if CN /\ 1=0 then CR /\ 31 else (CR>>8) /\ 31),
            Wt=(if CCCTL /\ 0x100 \= 0 then 248 else ((Rt `xor` 31)<<3)+7)
         else Wt=0)).

% Paint one pixel over what is already there, with ratio or additive colour calculation.
:- func v2_mix(int,int,int) = int.
v2_mix(Top,Under,Wt) = O :-
    (if Wt=0 then O=Top
     else if Wt>=256 then
        R=int.min(255,(Top /\ 255)+(Under /\ 255)), G=int.min(255,((Top>>8) /\ 255)+((Under>>8) /\ 255)),
        B=int.min(255,((Top>>16) /\ 255)+((Under>>16) /\ 255)), O=(B<<16) \/ (G<<8) \/ R
     else U=256-Wt,
        R=((Top /\ 255)*Wt+(Under /\ 255)*U)>>8, G=(((Top>>8) /\ 255)*Wt+((Under>>8) /\ 255)*U)>>8,
        B=(((Top>>16) /\ 255)*Wt+((Under>>16) /\ 255)*U)>>8, O=(B<<16) \/ (G<<8) \/ R).
:- pred v2_compose(int::in,int::in,int::in,io::di,io::uo) is det.
v2_compose(X,FB,Back,!IO) :-
    (if X<320 then
        rd(vline(5)+X,SP,!IO), SPr=(SP>>24) /\ 7,
        rd(sat_ext+645,N,!IO),
        v2_paint(0,N,X,SP,SPr,Back,Out,!IO),
        wr(fb+FB+X,Out \/ 0xff000000,!IO),
        v2_compose(X+1,FB,Back,!IO)
     else true).
:- pred v2_paint(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
v2_paint(I,N,X,SP,SPr,Cur,Out,!IO) :-
    (if I<N then
        rd(sat_ext+640+I,L,!IO), rd(sat_ext+620+L,LP,!IO),
        % The sprite pixel goes in ahead of the first screen of higher priority.
        (if SPr>0,SPr<LP then v2_sprite_over(SP,Cur,Cur1,!IO), SPr1=0 else Cur1=Cur, SPr1=SPr),
        rd(vline(L)+X,Pix,!IO),
        (if Pix=0 then Cur2=Cur1
         else rd(sat_ext+626+L,Wt,!IO), rd(sat_ext+632+L,Of,!IO),
            M=v2_mix(Pix,Cur1,Wt),
            (if Of=0 then Cur2=M else v2_offset_px(Of-1,M,Cur2,!IO))),
        v2_paint(I+1,N,X,SP,SPr1,Cur2,Out,!IO)
     else (if SPr>0 then v2_sprite_over(SP,Cur,Out,!IO) else Out=Cur)).
:- pred v2_sprite_over(int::in,int::in,int::out,io::di,io::uo) is det.
v2_sprite_over(SP,Cur,Out,!IO) :-
    M=v2_mix(SP /\ 0xffffff,Cur,((SP>>27) /\ 31)<<3),
    rd(sat_ext+637,Of,!IO),
    (if Of=0 then Out=M else v2_offset_px(Of-1,M,Out,!IO)).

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
    ( if S=4 then
        sat_snd_read(A,2,H,!IO), sat_snd_read((A+2) /\ 0xffffff,2,L,!IO), V=((H /\ 0xffff)<<16) \/ (L /\ 0xffff)
      else if A<0x080000 then
        rd(sat_snd_ram+A,B,!IO),
        (if S=1 then V=B else rd(sat_snd_ram+((A+1) /\ 0x7ffff),C,!IO), V=(B<<8) \/ C)
      else if A>=0x100000,A<0x101000 then sat_scsp_read(A /\ 0xfff,S,V,!IO)
      else V=0 ).

:- pred sat_snd_write(int::in,int::in,int::in,io::di,io::uo) is det.
sat_snd_write(A,S,V,!IO) :-
    ( if S=4 then
        sat_snd_write(A,2,(V>>16) /\ 0xffff,!IO), sat_snd_write((A+2) /\ 0xffffff,2,V /\ 0xffff,!IO)
      else if A<0x080000 then
        (if S=1 then wr(sat_snd_ram+A,V /\ 255,!IO)
         else wr(sat_snd_ram+A,(V>>8) /\ 255,!IO), wr(sat_snd_ram+((A+1) /\ 0x7ffff),V /\ 255,!IO))
      else if A>=0x100000,A<0x101000 then sat_scsp_write(A /\ 0xfff,S,V,!IO)
      else true ).

:- pred sat_scsp_read(int::in,int::in,int::out,io::di,io::uo) is det.
sat_scsp_read(Off,S,V,!IO) :-
    ( if S=4 then
        sat_scsp_read(Off,2,H,!IO), sat_scsp_read((Off+2) /\ 0xfff,2,L,!IO), V=((H /\ 0xffff)<<16) \/ (L /\ 0xffff)
      else
        ( if Off<0x400 then rd(scsp_reg+(Off>>1),W,!IO)
          else if Off<0x480 then
            Idx=(Off-0x400)>>1, rd(sat+56,Std,!IO),
            (if Idx=4,Std=1 then
                % Slot monitor: play position (in 4096-sample units) and envelope of slot MSLC.
                rd(scsp_common+4,Mon,!IO), MS=(Mon>>11) /\ 31,
                rd(sl(MS)+1,MPos,!IO), rd(sl(MS)+3,MLv,!IO), rd(sl(MS),MSt,!IO),
                W=(Mon /\ 0xf800) \/ (((MPos>>12) /\ 15)<<7) \/ ((if MSt=0 then 3 else MSt-1)<<5) \/ ((MLv>>21) /\ 31)
             else if Idx=4 then
                rd(sat_ext+540,CA,!IO),
                W=(CA /\ 15)<<7
             else rd(scsp_common+Idx,W,!IO))
          else W=0 ),
        V=(if S=1 then (if (Off /\ 1)=0 then (W>>8) /\ 255 else W /\ 255) else W /\ 0xffff) ).

:- pred sat_scsp_write(int::in,int::in,int::in,io::di,io::uo) is det.
sat_scsp_write(Off,S,V,!IO) :-
    ( if S=4 then
        sat_scsp_write(Off,2,(V>>16) /\ 0xffff,!IO), sat_scsp_write((Off+2) /\ 0xfff,2,V /\ 0xffff,!IO)
      else if Off<0x400 then
        Idx=Off>>1,
        (if S=2 then W=V /\ 0xffff
         else rd(scsp_reg+Idx,Old,!IO),
              W=(if (Off /\ 1)=0 then (Old /\ 255) \/ ((V /\ 255)<<8) else (Old /\ 0xff00) \/ (V /\ 255))),
        wr(scsp_reg+Idx,W,!IO),
        (if (Idx /\ 15)=0, (W /\ 0x1000) \= 0 then rd(sat+56,Std,!IO),
            (if Std=1 then wr(scsp_reg+Idx,W /\ 0xefff,!IO), scsp_keys(0,!IO) else sat_scsp_kyonex(0,!IO))
         else true)
      else if Off<0x480 then
        Idx=(Off-0x400)>>1,
        (if S=2 then W=V /\ 0xffff
         else rd(scsp_common+Idx,Old,!IO),
              W=(if (Off /\ 1)=0 then (Old /\ 255) \/ ((V /\ 255)<<8) else (Old /\ 0xff00) \/ (V /\ 255))),
        ( if Idx=0x10 ; Idx=0x16 then
            (if (W /\ 0x20) \= 0 then
                rd(scsp_common+Idx,Cur,!IO), wr(scsp_common+Idx,Cur \/ 0x20,!IO),
                sat_scsp_check_irq(!IO)
             else true)
          else if Idx=0x11 then
            rd(scsp_common+0x10,SC,!IO), wr(scsp_common+0x10,SC /\ (\ W),!IO)
          else if Idx=0x17 then
            rd(scsp_common+0x16,MC,!IO), wr(scsp_common+0x16,MC /\ (\ W),!IO)
          else
            wr(scsp_common+Idx,W,!IO),
            (if Idx=0x0b, (W /\ 0x1000) \= 0 then sat_scsp_dma(W,!IO) else true) )
      else true ).

:- pred sat_scsp_dma(int::in,io::di,io::uo) is det.
sat_scsp_dma(Dctl,!IO) :-
    rd(scsp_common+0x09,DmeaLo,!IO), rd(scsp_common+0x0a,HiDrg,!IO),
    MemA=(((HiDrg>>12) /\ 15)<<16) \/ (DmeaLo /\ 0xfffe),
    RegA=(HiDrg /\ 0x0ffe),
    Words=(Dctl /\ 0x07fe)>>1,
    Dir=(Dctl>>13) /\ 1,
    sat_scsp_dma_loop(0,Words,MemA,RegA,Dir,!IO),
    wr(scsp_common+0x0b,Dctl /\ (\ 0x1000),!IO),
    rd(scsp_common+0x10,SC,!IO), wr(scsp_common+0x10,SC \/ 0x10,!IO),
    rd(scsp_common+0x16,MC,!IO), wr(scsp_common+0x16,MC \/ 0x10,!IO),
    sat_scsp_check_irq(!IO).

:- pred sat_scsp_dma_loop(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_scsp_dma_loop(I,N,MemA,RegA,Dir,!IO) :-
    (if I<N then
        MA=(MemA+I*2) /\ 0x7ffff, RA=(RegA+I*2) /\ 0xfff,
        (if Dir=0 then
            rd(sat_snd_ram+MA,B0,!IO), rd(sat_snd_ram+((MA+1) /\ 0x7ffff),B1,!IO),
            sat_scsp_write(RA,2,(B0<<8) \/ B1,!IO)
         else
            sat_scsp_read(RA,2,W,!IO),
            wr(sat_snd_ram+MA,(W>>8) /\ 255,!IO), wr(sat_snd_ram+((MA+1) /\ 0x7ffff),W /\ 255,!IO)),
        sat_scsp_dma_loop(I+1,N,MemA,RegA,Dir,!IO)
     else true).

:- pred sat_scsp_tick_timer(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sat_scsp_tick_timer(CIdx,AccIdx,IrqMask,N,!IO) :-
    rd(scsp_common+CIdx,Reg,!IO),
    Ctl=(Reg>>8) /\ 7, Pre=(1<<Ctl),
    rd(sat_ext+AccIdx,Acc0,!IO),
    Acc=Acc0+N,
    (if Acc>=Pre then
        Inc=Acc//Pre, Rem=Acc rem Pre, wr(sat_ext+AccIdx,Rem,!IO),
        Cnt=(Reg /\ 255)+Inc,
        (if Cnt>=256 then
            wr(scsp_common+CIdx,(Reg /\ 0xff00) \/ (Cnt /\ 255),!IO),
            rd(scsp_common+0x10,SC,!IO), wr(scsp_common+0x10,SC \/ IrqMask,!IO),
            rd(scsp_common+0x16,MC,!IO), wr(scsp_common+0x16,MC \/ IrqMask,!IO)
         else wr(scsp_common+CIdx,(Reg /\ 0xff00) \/ Cnt,!IO))
     else wr(sat_ext+AccIdx,Acc,!IO)).

:- pred sat_scsp_tick(io::di,io::uo) is det.
sat_scsp_tick(!IO) :-
    rd(sat_ext+540,CA,!IO), wr(sat_ext+540,(CA+1) /\ 15,!IO),
    % The timers count 44.1 kHz samples: 44100/15720 per scan line.
    rd(sat_ext+544,A0,!IO), A=A0+44100, N=A//15720, wr(sat_ext+544,A rem 15720,!IO),
    sat_scsp_tick_timer(0x0c,541,0x40,N,!IO),
    sat_scsp_tick_timer(0x0d,542,0x80,N,!IO),
    sat_scsp_tick_timer(0x0e,543,0x100,N,!IO),
    rd(scsp_common+0x10,SC,!IO), wr(scsp_common+0x10,SC \/ 0x400,!IO),
    sat_scsp_check_irq(!IO).

:- pred sat_scsp_check_irq(io::di,io::uo) is det.
sat_scsp_check_irq(!IO) :-
    rd(scsp_common+0x0f,SCIEB,!IO), rd(scsp_common+0x10,SCIPD,!IO),
    SAct = SCIPD /\ SCIEB,
    (if SAct \= 0 then
        rd(sat+26,SND,!IO),
        (if SND=1 then
            sat_scsp_irq_bit(SAct,0,Bit,!IO),
            BitPos=int.min(7,Bit),
            rd(scsp_common+0x12,L0,!IO), rd(scsp_common+0x13,L1,!IO), rd(scsp_common+0x14,L2,!IO),
            Lvl=((L0>>BitPos)/\1) \/ (((L1>>BitPos)/\1)<<1) \/ (((L2>>BitPos)/\1)<<2),
            (if Lvl>0 then interrupt(1,Lvl,!IO) else true)
         else true)
     else true),
    rd(scsp_common+0x15,MCIEB,!IO), rd(scsp_common+0x16,MCIPD,!IO),
    (if (MCIPD /\ MCIEB) \= 0 then sat_scu_raise(6,0x46,9,!IO) else true).

:- pred sat_scsp_irq_bit(int::in,int::in,int::out,io::di,io::uo) is det.
sat_scsp_irq_bit(Msk,I,Bit,!IO) :-
    (if I<11 then
        (if (Msk /\ (1<<I)) \= 0 then Bit=I else sat_scsp_irq_bit(Msk,I+1,Bit,!IO))
     else Bit=0).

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
    rd(sat+56,Std,!IO),
    (if Std=1 then scsp_mix(0,0,0,L0,R0,!IO) else sat_scsp_mix(0,0,0,L0,R0,!IO)),
    rd(scsp_common+0,C0,!IO), MVol=(C0 /\ 15)+1,
    L=(L0*MVol)>>5, R=(R0*MVol)>>5.

% Retail slot state at sl(N): +0 envelope phase (0 off, 1 attack, 2 decay 1, 3 decay 2, 4 release),
% +1 sample position, +2 position fraction (16 bits), +3 envelope attenuation (10.16 fixed).
:- func sl(int) = int.
sl(N) = sat_ext+1300+N*8.
% KYONEX: every slot takes up its KYONB bit, starting or releasing its note. A note starts only
% on a slot that has been keyed off since its last start (sl(N)+4 holds the key state), so a
% one-shot sample that has run out is not replayed by a later KYONEX meant for another slot.
:- pred scsp_keys(int::in,io::di,io::uo) is det.
scsp_keys(N,!IO) :-
    (if N<32 then
        rd(scsp_reg+N*16,W0,!IO), rd(sl(N),St,!IO), rd(sl(N)+4,Held,!IO),
        (if (W0 /\ 0x0800) \= 0 then
            (if Held=0 then wr(sl(N)+4,1,!IO),
                wr(sl(N),1,!IO), wr(sl(N)+1,0,!IO), wr(sl(N)+2,0,!IO), wr(sl(N)+3,0x3ff<<16,!IO)
             else true)
         else wr(sl(N)+4,0,!IO), (if St \= 0 then wr(sl(N),4,!IO) else true)),
        scsp_keys(N+1,!IO)
     else true).
% Envelope step per output sample for a five-bit rate (0 holds), in 10.16 attenuation units.
:- func scsp_rate(int) = int.
scsp_rate(R) = (if R=0 then 0 else (4+((R*2) /\ 3))<<(((R*2)>>2)+1)).
% Linear gain (4096 = unity) for an attenuation in 3/32 dB steps.
:- func scsp_gain(int) = int.
scsp_gain(Att) = (if Att>=768 then 0 else (4096-((Att /\ 63)*32))>>(Att>>6)).
:- pred scsp_mix(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
scsp_mix(N,LA,RA,L,R,!IO) :-
    (if N=32 then L=LA, R=RA else
        S=sl(N), rd(S,St,!IO),
        (if St=0 then scsp_mix(N+1,LA,RA,L,R,!IO)
         else
            RB=scsp_reg+N*16,
            rd(RB,W0,!IO), rd(RB+1,SAL,!IO), rd(RB+2,LSA,!IO), rd(RB+3,LEA,!IO),
            rd(RB+4,W8,!IO), rd(RB+5,WA,!IO), rd(RB+6,WC,!IO), rd(RB+8,WF,!IO), rd(RB+11,WP,!IO),
            SA=((W0 /\ 15)<<16) \/ SAL,
            rd(S+1,Pos,!IO), rd(S+2,Fr,!IO), rd(S+3,Lv,!IO),
            % sample at the current position
            (if (W0 /\ 0x180) \= 0 then Raw=0
             else if (W0 /\ 0x10) \= 0 then rd(sat_snd_ram+((SA+Pos) /\ 0x7ffff),B,!IO), Raw=signed(B,1)<<8
             else A=(SA+Pos*2) /\ 0x7fffe, rd(sat_snd_ram+A,B0,!IO), rd(sat_snd_ram+A+1,B1,!IO),
                Raw=signed((B0<<8) \/ B1,2)),
            SB=(W0>>9) /\ 3,
            Smp=signed((Raw /\ 0xffff) `xor` ((if SB /\ 1 \= 0 then 0x7fff else 0) \/ (if SB /\ 2 \= 0 then 0x8000 else 0)),2),
            % advance by OCT/FNS, rescaled from the chip's 44.1 kHz to the 48 kHz output
            Oct=signed12(((WF>>11) /\ 15)<<8)>>8,
            Base=(1024+(WF /\ 1023))<<6,
            Step=((if Oct>=0 then Base<<Oct else Base>>(0-Oct))*147)//160,
            F1=Fr+Step, P1=Pos+(F1>>16),
            LP=(W0>>5) /\ 3,
            (if P1>=LEA then
                (if LP=0 then P2=LEA, St1=0 else Span=int.max(1,LEA-LSA), P2=LSA+((P1-LEA) rem Span), St1=St)
             else P2=P1, St1=St),
            wr(S+1,P2,!IO), wr(S+2,F1 /\ 0xffff,!IO),
            % envelope
            ( if St1=1 then AR=W8 /\ 31,
                (if (AR>=31 ; (W8 /\ 0x20) \= 0) then Lv1=0 else Lv1=int.max(0,Lv-scsp_rate(AR)*16)),
                St2=(if Lv1=0 then 2 else 1)
              else if St1=2 then Lv1=Lv+scsp_rate((W8>>6) /\ 31),
                St2=(if (Lv1>>21)>=((WA>>5) /\ 31) then 3 else 2)
              else if St1=3 then Lv1=Lv+scsp_rate((W8>>11) /\ 31), St2=3
              else if St1=4 then Lv1=Lv+scsp_rate(WA /\ 31), St2=4
              else Lv1=Lv, St2=0 ),
            St3=(if Lv1>=(0x3ff<<16) then 0 else St2),
            wr(S+3,int.min(Lv1,0x3ff<<16),!IO), wr(S,St3,!IO),
            % level, direct send and pan
            Att=(if (WC /\ 0x100) \= 0 then 0 else ((WC /\ 255)<<2)+(Lv>>16)),
            V=(Smp*scsp_gain(Att))>>12,
            SDL=(WP>>13) /\ 7, Pan=(WP>>8) /\ 31, PA=Pan /\ 15,
            (if SDL=0 then scsp_mix(N+1,LA,RA,L,R,!IO)
             else Out=V>>(7-SDL),
                Side=(if PA=15 then 0 else ((if PA /\ 1=0 then Out else (Out*181)>>8))>>(PA>>1)),
                (if Pan /\ 16 \= 0 then scsp_mix(N+1,LA+Side,RA+Out,L,R,!IO)
                 else scsp_mix(N+1,LA+Out,RA+Side,L,R,!IO))))).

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

% ============================================================================
% SEGA GAME GEAR (hardware mode 5): the Z80 as main processor, the Master System
% video chip seen through a 160x144 window, a paged cartridge, and the tone
% generator with a stereo switch per channel.
% ============================================================================
% The Genesis cells are free in this mode and are reused: work RAM (8 KB) sits in the Z80 RAM
% cells, video RAM (16 KB) in the Genesis video RAM cells, cartridge RAM in the 68000 RAM cells.
% Cells at gg: +0..10 video registers, +16 second control byte expected, +17 first control byte,
% +18 address, +19 access code, +20 read buffer, +21 status flags, +22 line counter, +23 line
% interrupt pending, +24 first byte of a colour, +25 vertical scroll for this frame, +26 mapper
% control, +27..29 ROM page in each 16 KB slot, +30 stereo switches, +31 ROM pages, +33 line counter
% as read by the game, +34 interrupt line, +40..45 the link-port registers, +64..95 colours as
% written (12 bits), +96..127 the same for the host, +128..383 one picture line (colour index,
% 0x40 when the background goes in front of sprites), +384..639 where sprites are on that line.
:- func gg = int.
gg = 0x23000.
:- pred gg_reset(io::di,io::uo) is det.
gg_reset(!IO) :-
    Pages=int.max(1,rom_size//16384),
    wr(gg+31,Pages,!IO), wr(gg+27,0,!IO), wr(gg+28,1 rem Pages,!IO), wr(gg+29,2 rem Pages,!IO),
    wr(gg,0x36,!IO), wr(gg+1,0x80,!IO), wr(gg+2,0xff,!IO), wr(gg+3,0xff,!IO), wr(gg+4,0xff,!IO),
    wr(gg+5,0xff,!IO), wr(gg+6,0xff,!IO), wr(gg+10,0xff,!IO),
    wr(gg+30,0xff,!IO), wr(gg+42,0xff,!IO), wr(gg+44,0xff,!IO),
    wr(z+10,0xdff0,!IO), wr(z+8,0x40,!IO),
    wr(psg+1,15,!IO), wr(psg+3,15,!IO), wr(psg+5,15,!IO), wr(psg+7,15,!IO), wr(psg+14,0x8000,!IO),
    gg_palette(0,!IO), wr(23,160,!IO), wr(63,144,!IO),
    % Power-on finds the machine on line 159 with a frame interrupt waiting and the line-interrupt
    % counter full; frames then run from the end of one picture (line 192) to the end of the next.
    wr(58,159,!IO), wr(gg+21,0x80,!IO), wr(gg+22,0xff,!IO), wr(gg+33,0x9f,!IO),
    wr(z+24,70,!IO).    % about 70 clocks of that line have already passed
:- pred gg_palette(int::in,io::di,io::uo) is det.
gg_palette(I,!IO) :- (if I<32 then wr(gg+96+I,0xff000000,!IO), gg_palette(I+1,!IO) else true).
% Memory: three 16 KB slots of ROM chosen by the mapper registers at 0xFFFC-0xFFFF (the first 1 KB
% always shows the start of the ROM; slot 2 can show cartridge RAM), then 8 KB of RAM, mirrored.
:- pred gg_read(int::in,int::out,io::di,io::uo) is det.
gg_read(A,V,!IO) :-
    ( if A<0x400 then V=cart(A)
      else if A<0x4000 then rd(gg+27,P,!IO), V=cart(P*0x4000+A)
      else if A<0x8000 then rd(gg+28,P,!IO), V=cart(P*0x4000+A-0x4000)
      else if A<0xc000 then
        rd(gg+26,Ctl,!IO),
        ( if (Ctl /\ 8)\=0 then rd(ram+((Ctl>>2) /\ 1)*0x4000+A-0x8000,V,!IO)
          else rd(gg+29,P,!IO), V=cart(P*0x4000+A-0x8000) )
      else rd(zram+(A /\ 8191),V,!IO) ).
:- pred gg_write(int::in,int::in,io::di,io::uo) is det.
gg_write(A,V,!IO) :-
    ( if A>=0xc000 then
        wr(zram+(A /\ 8191),V,!IO),
        ( if A>=0xfffc then
            rd(gg+31,Pages,!IO),
            (if A=0xfffc then wr(gg+26,V,!IO) else wr(gg+27+A-0xfffd,V rem Pages,!IO))
          else true )
      else if A>=0x8000 then
        rd(gg+26,Ctl,!IO), (if (Ctl /\ 8)\=0 then wr(ram+((Ctl>>2) /\ 1)*0x4000+A-0x8000,V,!IO) else true)
      else true ).
% Ports. 0x00-0x06: Start button and region, link port, stereo switches. 0x40-0x7F: line and
% column counters to read, tone generator to write. 0x80-0xBF: video data (even) and control or
% status (odd). 0xC0 and 0xDC: the pad, low when pressed.
:- pred gg_in(int::in,int::out,io::di,io::uo) is det.
gg_in(P,V,!IO) :-
    ( if P<0x40 then
        ( if P=0 then rd(30,Pad,!IO), V=(if (Pad /\ 0x80)\=0 then 0x40 else 0xc0)
          else if P=1 then rd(gg+41,D,!IO), rd(gg+42,Dir,!IO), V=((D /\ (0xff `xor` (Dir /\ 0x7f))) \/ (Dir /\ 0x7f)) /\ 255
          else if P<6 then rd(gg+40+P,V,!IO)
          else V=0xff )
      else if P<0x80 then
        ( if (P /\ 1)=0 then rd(gg+33,V,!IO)
          else rd(z+24,Bal,!IO), C=int.max(0,int.min(227,228+signed(Bal,4))), H=(C*3)//4, V=(if H>0x93 then H+0x55 else H) /\ 255 )
      else if P<0xc0 then
        ( if (P /\ 1)=0 then
            wr(gg+16,0,!IO), rd(gg+20,V,!IO), rd(gg+18,A,!IO), rd(vram+A,N,!IO), wr(gg+20,N,!IO), wr(gg+18,(A+1) /\ 0x3fff,!IO)
          else
            % reading the status clears the flags and both interrupt requests
            rd(gg+21,St,!IO), V=St \/ 0x1f, wr(gg+21,0,!IO), wr(gg+23,0,!IO), wr(gg+16,0,!IO), wr(gg+34,0,!IO) )
      else if (P=0xc0 ; P=0xdc) then rd(30,Pad,!IO), V=0xff `xor` ((Pad /\ 0x3f) \/ ((Pad>>2) /\ 0x10))
      else V=0xff ).
:- pred gg_out(int::in,int::in,io::di,io::uo) is det.
gg_out(P,V,!IO) :-
    ( if P<0x40 then
        ( if P=6 then wr(gg+30,V,!IO)
          else if P=5 then wr(gg+45,V /\ 0xf8,!IO)
          else if P>=1,P<5 then wr(gg+40+P,V,!IO)
          else true )
      else if P<0x80 then psg_write(V,!IO)
      else if P<0xc0 then (if (P /\ 1)=0 then gg_vdp_data(V,!IO) else gg_vdp_ctl(V,!IO))
      else true ).
% Video control port: two bytes give a 14-bit address and what to do with it (0 read video RAM,
% 1 write it, 2 write a register, 3 write colours).
:- pred gg_vdp_ctl(int::in,io::di,io::uo) is det.
gg_vdp_ctl(B,!IO) :-
    rd(gg+16,Second,!IO),
    ( if Second=0 then rd(gg+18,A,!IO), wr(gg+17,B,!IO), wr(gg+16,1,!IO), wr(gg+18,(A /\ 0x3f00) \/ B,!IO)
      else
        rd(gg+17,First,!IO), wr(gg+16,0,!IO), Code=B>>6, Addr=((B /\ 0x3f)<<8) \/ First, wr(gg+19,Code,!IO),
        ( if Code=0 then rd(vram+Addr,V,!IO), wr(gg+20,V,!IO), wr(gg+18,(Addr+1) /\ 0x3fff,!IO)
          else if Code=2 then wr(gg+18,Addr,!IO), R=B /\ 15, (if R=<10 then wr(gg+R,First,!IO), gg_irq(!IO) else true)
          else wr(gg+18,Addr,!IO) ) ).
:- pred gg_vdp_data(int::in,io::di,io::uo) is det.
gg_vdp_data(B,!IO) :-
    wr(gg+16,0,!IO), rd(gg+19,Code,!IO), rd(gg+18,A,!IO),
    ( if Code=3 then
        % a colour is twelve bits: the even byte is held until the odd byte arrives
        ( if (A /\ 1)=0 then wr(gg+24,B,!IO)
          else
            rd(gg+24,Lo,!IO), I=(A>>1) /\ 31, W=(Lo \/ (B<<8)) /\ 0xfff, wr(gg+64+I,W,!IO),
            wr(gg+96+I,0xff000000 \/ ((((W>>8) /\ 15)*17)<<16) \/ ((((W>>4) /\ 15)*17)<<8) \/ ((W /\ 15)*17),!IO) )
      else wr(vram+(A /\ 0x3fff),B,!IO) ),
    wr(gg+20,B,!IO), wr(gg+18,(A+1) /\ 0x3fff,!IO).
% The interrupt line: frame interrupt (status bit 7) or line interrupt, each if enabled.
:- pred gg_irq(io::di,io::uo) is det.
gg_irq(!IO) :-
    rd(gg+21,St,!IO), rd(gg+23,LP,!IO), rd(gg,R0,!IO), rd(gg+1,R1,!IO),
    wr(gg+34,(if ((St /\ 0x80)\=0,(R1 /\ 0x20)\=0 ; LP=1,(R0 /\ 0x10)\=0) then 1 else 0),!IO).
% One display line. At its start the line counter the game reads takes the line's number (it runs
% 0x00-0xDA, then 0xD5-0xFF), the line-interrupt counter steps (on lines 0-192; it reloads on the
% others) and, on line 193, the frame interrupt is raised. The line is drawn with the registers as
% they are then, and the processor runs for the line's 228 clocks.
:- pred gg_scanline(int::in,io::di,io::uo) is det.
gg_scanline(Y,!IO) :-
    wr(gg+33,(if Y>0xda then Y-6 else Y),!IO),
    (if Y=0 then rd(gg+9,VS,!IO), wr(gg+25,VS,!IO) else true),
    rd(gg+22,Cnt,!IO), rd(gg+10,R10,!IO),
    ( if Y=<192 then (if Cnt=0 then wr(gg+22,R10,!IO), wr(gg+23,1,!IO) else wr(gg+22,Cnt-1,!IO))
      else wr(gg+22,R10,!IO) ),
    (if Y=193 then rd(gg+21,St,!IO), wr(gg+21,St \/ 0x80,!IO) else true),
    gg_irq(!IO),
    (if Y<192 then gg_line(Y,!IO) else true),
    rd(z+24,C,!IO), wr(z+24,(signed(C,4)-228) /\ 0xffffffff,!IO), gg_loop(0,!IO).
% The processor. An interrupt is taken between instructions while the line is held, except right
% after EI; HALT idles in four-clock steps. Each instruction is charged its exact time: three
% clocks per bus access (counted in zread/zwrite) plus the extra below.
:- pred gg_loop(int::in,io::di,io::uo) is det.
gg_loop(Skip,!IO) :-
    rd(z+24,Bal0,!IO), Bal=signed(Bal0,4),
    ( if Bal<0 then
        rd(gg+34,Irq,!IO), rd(z+12,IFF,!IO), rd(z+11,Halt,!IO), rd(19,Bad,!IO), rd(z+17,R,!IO),
        ( if Bad\=0 then wr(z+24,0,!IO)
          else if Irq=1,IFF=1,Skip=0 then
            rd(z+9,PC,!IO), zpush(PC,!IO), wr(z+9,0x38,!IO), wr(z+12,0,!IO), wr(z+11,0,!IO),
            rd(z+24,B1,!IO), wr(z+24,(signed(B1,4)+7) /\ 0xffffffff,!IO), wr(z+17,(R /\ 128) \/ ((R+1) /\ 127),!IO),
            gg_loop(0,!IO)
          else if Halt=1 then
            N=(3-Bal)//4, wr(z+24,(Bal+4*N) /\ 0xffffffff,!IO), wr(z+17,(R /\ 128) \/ ((R+N) /\ 127),!IO)
          else
            rd(z+9,PC,!IO), dbg_pc(1,PC,!IO), gg_read((PC+1) /\ 65535,O2,!IO),
            zfetch(O,!IO),
            wr(z+17,(R /\ 128) \/ ((R+(if (O=0xcb ; O=0xed ; O=0xdd ; O=0xfd) then 2 else 1)) /\ 127),!IO),
            zstep(O,!IO),
            rd(z+9,PC1,!IO), rd(z+24,B2,!IO), wr(z+24,(signed(B2,4)+gg_extra(O,O2,PC,PC1)) /\ 0xffffffff,!IO),
            gg_loop((if O=0xfb then 1 else 0),!IO) )
      else true ).
:- func gg_extra(int,int,int,int) = int.
gg_extra(O,O2,PC0,PC1) =
    ( if O=0xcb then (if (O2 /\ 7)=6 then 3 else 2)
      else if O=0xed then
        ( if (O2 /\ 0xc6)=0x40 then 6
          else if (O2 /\ 0xc7)=0x42 then 9
          else if (O2=0x47 ; O2=0x4f ; O2=0x57 ; O2=0x5f) then 3
          else if (O2=0x67 ; O2=0x6f) then 6
          else if (O2 /\ 0xe7)=0xa0 then (if PC1=PC0 then 9 else 4)
          else if (O2 /\ 0xe4)=0xa0 then (if PC1=PC0 then 12 else 7)
          else 2 )
      else if (O=0xdd ; O=0xfd) then
        ( if O2=0xcb then 5
          else if (O2=0x23 ; O2=0x2b) then 4
          else if (O2 /\ 0xcf)=0x09 then 9
          else if (O2=0x34 ; O2=0x35) then 8
          else if O2=0x36 then 4
          else if O2\=0x76,((O2 /\ 0xc7)=0x46 ; (O2 /\ 0xf8)=0x70 ; (O2 /\ 0xc7)=0x86) then 7
          else if O2=0xe5 then 3
          else if O2=0xf9 then 4
          else if O2=0xe3 then 5
          else if (O2=0x21 ; O2=0x22 ; O2=0x2a ; O2=0xe1 ; O2=0xe9 ; O2=0x24 ; O2=0x25 ; O2=0x2c ; O2=0x2d ; O2=0x26 ; O2=0x2e) then 2
          else 1+gg_extra1(O2,(PC0+1) /\ 65535,PC1) )
      else gg_extra1(O,PC0,PC1) ).
:- func gg_extra1(int,int,int) = int.
gg_extra1(O,PC0,PC1) =
    ( if (O /\ 0xcf)=0x09 then 8
      else if (O /\ 0xc7)=0x03 then 3
      else if (O=0x34 ; O=0x35) then 2
      else if O=0x18 then 6
      else if (O /\ 0xe7)=0x20 then (if PC1=((PC0+2) /\ 65535) then 1 else 6)
      else if O=0x10 then (if PC1=((PC0+2) /\ 65535) then 2 else 7)
      else if (O=0xcd ; (O /\ 0xc7)=0xc0 ; (O /\ 0xcf)=0xc5 ; (O /\ 0xc7)=0xc7) then 2
      else if (O /\ 0xc7)=0xc4 then (if PC1=((PC0+3) /\ 65535) then 1 else 2)
      else if O=0xe3 then 4
      else if O=0xf9 then 3
      else if (O=0xd3 ; O=0xdb) then 5
      else 1 ).
% One picture line. The background is a 32x28 map of 8x8 tiles (two bytes each: tile number,
% flips, palette, in-front bit) scrolled as a whole; up to eight sprites a line go on top unless the
% background tile is in front. Only columns 48-207 of lines 24-167 reach the Game Gear's screen.
:- pred gg_line(int::in,io::di,io::uo) is det.
gg_line(Y,!IO) :-
    rd(gg,R0,!IO), rd(gg+1,R1,!IO), rd(gg+2,R2,!IO), rd(gg+7,R7,!IO), rd(gg+8,R8,!IO), rd(gg+25,VS,!IO),
    Show=(if Y>=24,Y<168 then 1 else 0),
    ( if (R1 /\ 0x40)=0 then (if Show=1 then gg_fill(48,16+(R7 /\ 15),!IO) else true)
      else
        (if Show=1 then gg_bg(48,Y,R0,(if (R0 /\ 0x40)\=0,Y<16 then 0 else R8),VS,(R2 /\ 14)<<10,!IO) else true),
        clear(gg+384,gg+640,!IO), rd(gg+5,R5,!IO), rd(gg+6,R6,!IO),
        gg_sprites(0,0,Y,(R5 /\ 0x7e)<<7,R0,R1,R6,!IO) ),
    (if Show=1 then gg_out_row(48,(Y-24)*320-48,!IO) else true).
:- pred gg_fill(int::in,int::in,io::di,io::uo) is det.
gg_fill(X,C,!IO) :- (if X<208 then wr(gg+128+X,C,!IO), gg_fill(X+1,C,!IO) else true).
:- pred gg_bg(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gg_bg(X,Y,R0,HS,VS,NT,!IO) :-
    ( if X<208 then
        BX=(X-HS) /\ 255, Row=(if (R0 /\ 0x80)\=0,X>=192 then Y else (Y+VS) rem 224),
        E=vram+((NT+((Row>>3)*32+(BX>>3))*2) /\ 0x3fff), rd(E,Lo,!IO), rd(E+1,Hi,!IO),
        PY=(if (Hi /\ 4)\=0 then 7-(Row /\ 7) else Row /\ 7), Bit=(if (Hi /\ 2)\=0 then BX /\ 7 else 7-(BX /\ 7)),
        PA=vram+(Lo \/ ((Hi /\ 1)<<8))*32+PY*4, rd(PA,B0,!IO), rd(PA+1,B1,!IO), rd(PA+2,B2,!IO), rd(PA+3,B3,!IO),
        C=((B0>>Bit) /\ 1) \/ (((B1>>Bit) /\ 1)<<1) \/ (((B2>>Bit) /\ 1)<<2) \/ (((B3>>Bit) /\ 1)<<3),
        wr(gg+128+X,C \/ ((Hi /\ 8)<<1) \/ (if C\=0,(Hi /\ 0x10)\=0 then 0x40 else 0),!IO),
        gg_bg(X+1,Y,R0,HS,VS,NT,!IO)
      else true ).
:- pred gg_sprites(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gg_sprites(I,N,Y,SAT,R0,R1,R6,!IO) :-
    ( if I<64 then
        rd(vram+SAT+I,YB,!IO), Tall=(R1>>1) /\ 1, Zoom=R1 /\ 1, H=(8<<Tall)<<Zoom,
        SY=(if YB+1>240 then YB-255 else YB+1),
        ( if YB=0xd0 then true
          else if Y>=SY,Y<SY+H then
            ( if N>=8 then rd(gg+21,St,!IO), wr(gg+21,St \/ 0x40,!IO)
              else
                rd(vram+SAT+0x80+I*2,X0,!IO), rd(vram+SAT+0x81+I*2,P0,!IO),
                Pat=(P0 \/ (if (R6 /\ 4)\=0 then 0x100 else 0)) /\ (if Tall=1 then 0x1fe else 0x1ff),
                PA=vram+((Pat*32+((Y-SY)>>Zoom)*4) /\ 0x3fff),
                rd(PA,B0,!IO), rd(PA+1,B1,!IO), rd(PA+2,B2,!IO), rd(PA+3,B3,!IO),
                gg_sprite_px(0,8<<Zoom,X0-(if (R0 /\ 8)\=0 then 8 else 0),Zoom,B0,B1,B2,B3,!IO),
                gg_sprites(I+1,N+1,Y,SAT,R0,R1,R6,!IO) )
          else gg_sprites(I+1,N,Y,SAT,R0,R1,R6,!IO) )
      else true ).
:- pred gg_sprite_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gg_sprite_px(K,W,X,Zoom,B0,B1,B2,B3,!IO) :-
    ( if K<W then
        Bit=7-(K>>Zoom), PX=X+K,
        C=((B0>>Bit) /\ 1) \/ (((B1>>Bit) /\ 1)<<1) \/ (((B2>>Bit) /\ 1)<<2) \/ (((B3>>Bit) /\ 1)<<3),
        ( if C\=0,PX>=0,PX<256 then
            rd(gg+384+PX,Cov,!IO),
            ( if Cov=1 then rd(gg+21,St,!IO), wr(gg+21,St \/ 0x20,!IO)       % two sprites meet
              else wr(gg+384+PX,1,!IO), rd(gg+128+PX,Bg,!IO), (if (Bg /\ 0x40)=0 then wr(gg+128+PX,16+C,!IO) else true) )
          else true ),
        gg_sprite_px(K+1,W,X,Zoom,B0,B1,B2,B3,!IO)
      else true ).
:- pred gg_out_row(int::in,int::in,io::di,io::uo) is det.
gg_out_row(X,Dst,!IO) :-
    (if X<208 then rd(gg+128+X,V,!IO), rd(gg+96+(V /\ 31),RGB,!IO), wr(fb+Dst+X,RGB,!IO), gg_out_row(X+1,Dst,!IO) else true).
% The tone generator, each channel switched to the left and right outputs by the stereo register.
:- pred gg_psg_sample(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
gg_psg_sample(C,AL,AR,L,R,!IO) :-
    ( if C=4 then L=AL, R=AR
      else
        rd(psg+2*C,N,!IO), rd(psg+2*C+1,Att,!IO),
        ( if C<3 then Period=(if N=0 then 1 else N)
          else (if N /\ 3=3 then rd(psg+4,P,!IO), Period=int.max(1,P) else Period=16<<(N /\ 3)) ),
        rd(psg+9+C,Old,!IO), Phase=Old+(39098177//Period), wr(psg+9+C,Phase /\ 0xffffff,!IO),
        ( if C=3 then
            rd(psg+14,Seed,!IO),
            ( if Phase>=0x1000000 then
                Bit=(if N /\ 4=0 then Seed /\ 1 else (Seed `xor` (Seed>>3)) /\ 1), Sh=(Seed>>1) \/ (Bit<<15), wr(psg+14,Sh,!IO)
              else Sh=Seed ),
            Hi=Sh /\ 1
          else Hi=(Phase>>23) /\ 1 ),
        S=(if Hi=1 then volume(Att) else -volume(Att)), rd(gg+30,St,!IO),
        gg_psg_sample(C+1,AL+(if ((St>>(4+C)) /\ 1)=1 then S else 0),AR+(if ((St>>C) /\ 1)=1 then S else 0),L,R,!IO) ).

% ============================================================================
% SONY PLAYSTATION (hardware mode 4): R3000A CPU, memory map, executable
% loader and a built-in replacement for the BIOS calls games make.
% ============================================================================
% The cells sit in the Saturn cartridge-RAM range, which no other mode touches
% while a PlayStation disc is loaded. Main RAM, the scratchpad and the raw I/O
% register file hold one little-endian 32-bit word per cell.
:- func ps_ram = int.   ps_ram = 0x390000.
:- func ps_vram = int.  ps_vram = 0x410000.
:- func ps_spu = int.   ps_spu = 0x490000.
:- func ps = int.       ps = 0x4d0000.
:- func ps_io = int.    ps_io = 0x4d1000.
:- func ps_calls = int. ps_calls = 0x4d3000.
:- func ps_pad = int.   ps_pad = 0x4d4000.
% CPU state at ps: +0..31 registers, +32 HI, +33 LO, +34 PC, +35 the address after it (a taken branch
% changes this one, which is what gives the delay slot), +36/+37 register and value of a load that
% lands after the next instruction, +38 address of the instruction being executed, +39 set by a branch
% for the instruction in its delay slot, +41 halted on a fault, +42 the current instruction is in a
% delay slot, +60 last BIOS call (table<<8 | number), +61 BIOS calls not yet implemented, +62/+63 last
% unhandled I/O read and write address, +64..95 coprocessor 0 (12 status, 13 cause, 14 EPC),
% +128 interrupt status, +129 interrupt mask, +130 address of the game's exception hook buffer,
% +131 controller handler's acknowledge switch, +132 the same for timers 0-2 and vertical blank (bits
% 0-3), +133/+134 heap start and size, +137 an unmasked interrupt is waiting, +138 characters printed,
% +139 the BIOS call in progress has set the program counter itself, +140.. three timers of eight
% cells (count, mode, target, clock remainder, one-shot spent, waiting for blanking),
% +512..547 registers, HI, LO, return address and status saved by the BIOS on an interrupt.
% ps_io+0x800 and ps_io+0x1000 count reads and writes of each I/O word; ps_calls+1024 holds the last
% 2048 characters the game printed. The CD drive controller's cells start at ps+600 (see ps_cd).
% +320 depth of BIOS routines waiting for a game callback to return, +328.. eight cells each (kind,
% next event, class, spec, return address, further state); +400 random-number seed; +401 geometry
% commands run;
% ps+1024.. 32 events of eight cells (class, status, spec, mode, callback); +410..413 controller
% buffers and lengths, +414 controller service running. The GPU's cells start at ps+1300 (see ps_gpu).

:- func cartle32(int) = int.
cartle32(A) = cart(A) \/ (cart(A+1)<<8) \/ (cart(A+2)<<16) \/ (cart(A+3)<<24).

:- pred ps_wr(int::in,int::in,io::di,io::uo) is det.
ps_wr(R,V,!IO) :- (if R=0 then true else wr(ps+R,V /\ 0xffffffff,!IO)).
:- pred ps_load(int::in,int::in,io::di,io::uo) is det.
ps_load(R,V,!IO) :- (if R=0 then true else wr(ps+36,R,!IO), wr(ps+37,V /\ 0xffffffff,!IO)).

% ---- memory -----------------------------------------------------------------
:- pred ps_r32(int::in,int::out,io::di,io::uo) is det.
ps_r32(A,V,!IO) :-
    P=A /\ 0x1fffffff,
    ( if P<0x00800000 then rd(ps_ram+((P /\ 0x1ffffc)>>2),V,!IO)
      else if P>=0x1f800000,P<0x1f800400 then rd(ps_pad+((P /\ 0x3fc)>>2),V,!IO)
      else if P>=0x1f801000,P<0x1f803000 then ps_io_r(P /\ 0x1ffffffc,V,!IO)
      else V=0 ).
:- pred ps_r(int::in,int::in,int::out,io::di,io::uo) is det.
ps_r(A,S,V,!IO) :-
    ( if (A /\ 0x1ffffffc)=0x1f801800 then      % the CD controller's byte registers: reading one has effects
        rd(ps_io+0xa00,Seen,!IO), wr(ps_io+0xa00,Seen+1,!IO), ps_dirty(!IO), ps_cd_r(A /\ 3,V,!IO)
      else ps_r32(A,W,!IO), (if S=4 then V=W else V=(W>>((A /\ 3)*8)) /\ mask(S)) ).
:- pred ps_merge(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_merge(I,A,S,V,!IO) :-
    rd(I,W,!IO),
    ( if S=4 then New=V /\ 0xffffffff
      else Sh=(A /\ 3)*8, M=mask(S)<<Sh, New=(W /\ (0xffffffff `xor` M)) \/ ((V /\ mask(S))<<Sh) ),
    ( if New=W then true
      else wr(I,New,!IO), rd(ps_idle+3,St,!IO), (if St<2 then wr(ps_idle+3,2,!IO) else true), wr(ps_idle+9,I,!IO) ).
:- pred ps_w(int::in,int::in,int::in,io::di,io::uo) is det.
ps_w(A,S,V,!IO) :-
    P=A /\ 0x1fffffff, rd(ps+76,SR,!IO),
    ( if (SR /\ 0x10000) \= 0 then true                 % cache isolated: the write never reaches memory
      else if P<0x00800000 then ps_merge(ps_ram+((P /\ 0x1ffffc)>>2),A,S,V,!IO)
      else if P>=0x1f800000,P<0x1f800400 then ps_merge(ps_pad+((P /\ 0x3fc)>>2),A,S,V,!IO)
      else if P>=0x1f801000,P<0x1f803000 then ps_io_w(P,S,V,!IO)
      else true ).
% Hardware registers. Interrupt status and mask are live; the rest are kept as written for now.
:- pred ps_io_r(int::in,int::out,io::di,io::uo) is det.
ps_io_r(P,V,!IO) :-
    I=(P-0x1f801000)>>2, rd(ps_io+0x800+I,Seen,!IO), wr(ps_io+0x800+I,Seen+1,!IO),
    ( if P=0x1f801070 then rd(ps+128,V,!IO)
      else if P=0x1f801074 then rd(ps+129,V,!IO)
      else if P>=0x1f801100,P<0x1f801130 then
        (if ((P>>2) /\ 3)=1 then ps_dirty(!IO) else true), ps_timer_r((P>>4) /\ 3,(P>>2) /\ 3,V,!IO)
      else if P>=0x1f801c00,P<0x1f801e00 then
        ps_dirty(!IO), ps_spu_r16((P-0x1f801c00)>>1,Lo,!IO), ps_spu_r16(((P-0x1f801c00)>>1)+1,Hi,!IO), V=Lo \/ (Hi<<16)
      else if P=0x1f801820 then ps_dirty(!IO), ps_mdec_r(V,!IO)
      else if P=0x1f801824 then ps_dirty(!IO), ps_mdec_stat(V,!IO)
      else if P=0x1f801810 then ps_dirty(!IO), ps_gpuread(V,!IO)
      else if P=0x1f801814 then ps_gpustat(V,!IO)
      else if P>=0x1f801040,P<0x1f801050 then ps_sio_r(P,V,!IO)
      else rd(ps_io+I,V,!IO), wr(ps+62,P,!IO) ).
:- pred ps_io_w(int::in,int::in,int::in,io::di,io::uo) is det.
ps_io_w(P,S,V,!IO) :-
    ps_dirty(!IO),
    A=P /\ 0x1ffffffc, Sh=(P /\ 3)*8, I=(A-0x1f801000)>>2,
    rd(ps_io+0x1000+I,Seen,!IO), wr(ps_io+0x1000+I,Seen+1,!IO),
    ( if A=0x1f801070 then      % writing 0 to a bit acknowledges that interrupt
        rd(ps+128,St,!IO), Keep=((V /\ mask(S))<<Sh) \/ (0xffffffff `xor` (mask(S)<<Sh)), wr(ps+128,St /\ Keep,!IO),
        ps_irq_update(!IO)
      else if A=0x1f801074 then ps_merge(ps+129,P,S,V,!IO), ps_irq_update(!IO)
      else if A>=0x1f801040,A<0x1f801050 then ps_sio_w(P,S,V,!IO)
      else if A>=0x1f801100,A<0x1f801130 then ps_timer_w((A>>4) /\ 3,(A>>2) /\ 3,V /\ 0xffff,!IO)
      else if A=0x1f801800 then ps_cd_w(P /\ 3,V /\ 0xff,!IO)
      else if A>=0x1f801c00,A<0x1f801e00 then ps_spu_w(P,S,V,!IO)
      else if A=0x1f801820 then ps_mdec_w(V /\ 0xffffffff,!IO)
      else if A=0x1f801824 then ps_mdec_ctl(V /\ 0xffffffff,!IO)
      else if A=0x1f801810 then ps_gp0(V /\ 0xffffffff,!IO)
      else if A=0x1f801814 then ps_gp1(V /\ 0xffffffff,!IO)
      else if A>=0x1f801080,A<0x1f8010f0 then
        ps_merge(ps_io+I,P,S,V,!IO), (if (A /\ 0xc)=8 then ps_dma((A-0x1f801080)>>4,!IO) else true)
      else if A=0x1f8010f4 then
        % DMA interrupt control: enables are stored, a flag is cleared by writing 1 to it
        M=mask(S)<<Sh, W=(V /\ mask(S))<<Sh, rd(ps_io+I,Old,!IO),
        ps_dicr(Old,(Old /\ 0x00ff803f /\ (0xffffffff `xor` M)) \/ (W /\ 0x00ff803f)
                    \/ (Old /\ 0x7f000000 /\ (0xffffffff `xor` W)),!IO)
      else ps_merge(ps_io+I,P,S,V,!IO), wr(ps+63,P,!IO) ).
% The controller port, for games that talk to the pad themselves instead of asking the BIOS. Registers:
% data at $1F801040 (a byte written goes to the device, the byte it answered is read back), status at
% $1F801044 (bit 1 a byte is waiting, bit 7 the device's acknowledge line is low, bit 9 interrupt
% request), mode at $1F801048, control at $1F80104A (bit 1 selects the device, bit 4 clears the
% interrupt request, bit 6 resets, bit 12 lets an acknowledge raise interrupt 7, bit 13 chooses the
% second slot), baud rate at $1F80104E. A digital pad is in the first slot: asked $01, $42, then three
% more bytes, it answers nothing, $41, $5A and its sixteen buttons (low when pressed), acknowledging
% every byte but the last. Nothing else answers: no memory card, nothing in the second slot.
% Cells: ps+430 control, +431 mode, +432 baud rate, +433 the byte answered, +434 it is waiting to be
% read, +435 parts of a line until the acknowledge, +436 interrupt request, +437 place in the
% exchange, +438 unused (the acknowledge line's level, always high), +439 bytes sent so far and
% +448..511 the last 64 of them for the tests.
:- pred ps_sio_r(int::in,int::out,io::di,io::uo) is det.
ps_sio_r(A,V,!IO) :-
    ( if A=0x1f801040 then ps_dirty(!IO), rd(ps+433,V,!IO), wr(ps+434,0,!IO)
      else if A=0x1f801044 then rd(ps+434,Rdy,!IO), rd(ps+436,Irq,!IO), rd(ps+438,Low,!IO), V=5 \/ (Rdy<<1) \/ ((if Low>0 then 1 else 0)<<7) \/ (Irq<<9)
      else if A=0x1f801048 then rd(ps+431,M,!IO), rd(ps+430,C,!IO), V=M \/ (C<<16)
      else rd(ps+432,B,!IO), V=B<<16 ).
:- pred ps_sio_w(int::in,int::in,int::in,io::di,io::uo) is det.
ps_sio_w(P,S,V,!IO) :-
    A=P /\ 0x1ffffffc, O=P /\ 3,
    ( if A=0x1f801040 then (if O=0 then ps_sio_tx(V /\ 255,!IO) else true)
      else if A=0x1f801048 then
        (if O=0 then wr(ps+431,V /\ 0xffff,!IO) else true),
        (if O=2 then ps_sio_ctrl(V /\ 0xffff,!IO) else if O=0,S=4 then ps_sio_ctrl((V>>16) /\ 0xffff,!IO) else true)
      else if A=0x1f80104c then (if O=2 then wr(ps+432,V /\ 0xffff,!IO) else if O=0,S=4 then wr(ps+432,(V>>16) /\ 0xffff,!IO) else true)
      else true ).
:- pred ps_sio_ctrl(int::in,io::di,io::uo) is det.
ps_sio_ctrl(V,!IO) :-
    ( if (V /\ 0x40)\=0 then wr(ps+430,0,!IO), wr(ps+431,0,!IO), wr(ps+434,0,!IO), wr(ps+435,0,!IO), wr(ps+436,0,!IO), wr(ps+437,0,!IO)
      else
        wr(ps+430,V /\ 0x3f2f,!IO),
        (if (V /\ 0x10)\=0 then wr(ps+436,0,!IO) else true),
        (if (V /\ 2)=0 then wr(ps+437,0,!IO) else true) ).
:- pred ps_sio_tx(int::in,io::di,io::uo) is det.
ps_sio_tx(V,!IO) :-
    rd(ps+430,C,!IO), rd(ps+437,Pos,!IO), rd(30,Pad,!IO), Btn=ps_pad_bits(Pad),
    ( if (C /\ 2)\=0,(C /\ 0x2000)=0 then
        ( if Pos=0 then R=0xff, (if V=1 then Pos1=1, Ack=1 else Pos1=0, Ack=0)
          else if Pos=1 then (if V=0x42 then R=0x41, Pos1=2, Ack=1 else R=0xff, Pos1=0, Ack=0)
          else if Pos=2 then R=0x5a, Pos1=3, Ack=1
          else if Pos=3 then R=Btn /\ 255, Pos1=4, Ack=1
          else R=Btn>>8, Pos1=0, Ack=0 )
      else R=0xff, Pos1=0, Ack=0 ),
    wr(ps+433,R,!IO), wr(ps+434,1,!IO), wr(ps+437,Pos1,!IO), (if Ack=1 then wr(ps+435,2,!IO) else true),
    % for the tests: the last 64 bytes sent, each with the answer, the place in the exchange and the control register
    rd(ps+439,Lg,!IO), wr(ps+448+(Lg /\ 63),V \/ (R<<8) \/ (Pos<<16) \/ (C<<20),!IO), wr(ps+439,Lg+1,!IO).
% Four times a line: the pad's acknowledge arrives two of these after its byte and raises the interrupt
% request if the control register asks for that. A pad holds its acknowledge line low for only a few
% microseconds, far less than one of these parts of a line, and a game's own routine may allow just
% 14 microseconds for the line to be high again before its next byte (one retail disc does); so the
% line is never shown low, only its effect.
:- pred ps_sio_tick(io::di,io::uo) is det.
ps_sio_tick(!IO) :-
    rd(ps+435,N,!IO),
    ( if N>1 then wr(ps+435,N-1,!IO)
      else if N=1 then
        wr(ps+435,0,!IO), rd(ps+430,C,!IO),
        (if (C /\ 0x1000)\=0 then wr(ps+436,1,!IO), ps_irq(7,!IO) else true)
      else true ).
% Interrupt requests: bit 0 vertical blank, 2 CD, 3 DMA, 4-6 timers, 7 controller, 9 sound.
:- pred ps_irq(int::in,io::di,io::uo) is det.
ps_irq(Bit,!IO) :- rd(ps+128,St,!IO), wr(ps+128,St \/ (1<<Bit),!IO), ps_irq_update(!IO).
:- pred ps_irq_update(io::di,io::uo) is det.
ps_irq_update(!IO) :-
    rd(ps+128,St,!IO), rd(ps+129,Mk,!IO), wr(ps+137,(if (St /\ Mk /\ 0x7ff)\=0 then 1 else 0),!IO).

% ---- DMA ----------------------------------------------------------------------
% Seven channels (0/1 movie decoder, 2 GPU, 3 CD, 4 sound, 5 expansion, 6 ordering-table clear), each
% with an address, a block count and a control word. The data moves when the transfer is started; the
% channel stays busy, and its interrupt is held back, for about the time the hardware would take
% (ps+190.. holds the clocks left per channel). Games clear their completion flags after starting a
% transfer, so the interrupt must not arrive at once.
:- pred ps_dicr(int::in,int::in,io::di,io::uo) is det.
ps_dicr(Old,New,!IO) :-
    Master=(if ((New /\ 0x8000)\=0 ; (New /\ 0x800000)\=0,((New>>16) /\ (New>>24) /\ 0x7f)\=0) then 0x80000000 else 0),
    wr(ps_io+0x3d,(New /\ 0x7fffffff) \/ Master,!IO),
    (if Master\=0,(Old /\ 0x80000000)=0 then ps_irq(3,!IO) else true).
:- pred ps_dma(int::in,io::di,io::uo) is det.
ps_dma(N,!IO) :-
    B=ps_io+0x20+N*4, rd(B,MADR,!IO), rd(B+1,BCR,!IO), rd(B+2,CHCR,!IO), rd(ps_io+0x3c,DPCR,!IO),
    Sync=(CHCR>>9) /\ 3,
    ( if (CHCR /\ 0x01000000)\=0,(DPCR /\ (8<<(N*4)))\=0,(Sync\=0 ; (CHCR /\ 0x10000000)\=0) then
        Step=(if (CHCR /\ 2)\=0 then -4 else 4),
        BS=(if (BCR /\ 0xffff)=0 then 0x10000 else BCR /\ 0xffff),
        Words=(if Sync=1 then BS*(if (BCR>>16)=0 then 0x10000 else BCR>>16) else BS),
        rd(ps+180+N,Runs,!IO), wr(ps+180+N,Runs+1,!IO),
        rd(ps+190+N,Busy,!IO), (if Busy\=0 then ps_dma_end(N,!IO) else true),
        (if N=2 then wr(ps_gpu+56,0,!IO) else true),
        ( if N=6 then ps_dma_otc(MADR /\ 0xfffffc,BS,!IO), Moved=Words
          else if N=4 then ps_dma_spu(MADR /\ 0xfffffc,Words,Step,CHCR /\ 1,!IO), Moved=Words
          else if N=0 then ps_dma_mdec_in(MADR /\ 0xfffffc,Words,Step,!IO), Moved=Words
          else if N=1 then ps_dma_mdec_out(MADR /\ 0xfffffc,Words,Step,!IO), Moved=Words
          else if N=3 then ps_dma_cd(MADR /\ 0xfffffc,Words,Step,!IO), Moved=Words
          else if N=2 then
            % a linked list runs until its end marker: the block count plays no part, so it takes the
            % time of the words it actually moved
            ( if Sync=2 then ps_gpu_list(MADR /\ 0xfffffc,0,0,Moved,!IO), wr(B,0xffffff,!IO)
              else if (CHCR /\ 1)\=0 then ps_dma_gpu_out(MADR /\ 0xfffffc,Words,Step,!IO), Moved=Words
              else ps_dma_gpu_in(MADR /\ 0xfffffc,Words,Step,!IO), Moved=Words )
          else Moved=Words ),
        (if N=2 then rd(ps_gpu+56,Draw,!IO) else Draw=0),
        wr(ps+190+N,1100+Moved*(if N=4 then 16 else 2)+Draw,!IO)
      else true ).
:- pred ps_dma_end(int::in,io::di,io::uo) is det.
ps_dma_end(N,!IO) :-
    B=ps_io+0x20+N*4, rd(B+2,CHCR,!IO), wr(B+2,CHCR /\ 0xeeffffff,!IO), wr(ps+190+N,0,!IO),
    rd(ps_io+0x3d,D,!IO), ps_dicr(D,(if (D /\ (0x10000<<N))\=0 then D \/ (0x1000000<<N) else D),!IO).
:- pred ps_dma_tick(int::in,int::in,io::di,io::uo) is det.
ps_dma_tick(N,Clk,!IO) :-
    ( if N<7 then
        rd(ps+190+N,Left,!IO),
        (if Left=0 then true else if Left>Clk then wr(ps+190+N,Left-Clk,!IO) else ps_dma_end(N,!IO)),
        ps_dma_tick(N+1,Clk,!IO)
      else true ).
% Ordering-table clear: each entry points at the one below it, the last one ends the list.
:- pred ps_dma_otc(int::in,int::in,io::di,io::uo) is det.
ps_dma_otc(A,N,!IO) :-
    ( if N=<1 then wr(ps_ram+((A /\ 0x1ffffc)>>2),0x00ffffff,!IO)
      else wr(ps_ram+((A /\ 0x1ffffc)>>2),(A-4) /\ 0xffffff,!IO), ps_dma_otc((A-4) /\ 0xfffffc,N-1,!IO) ).
:- pred ps_dma_cd(int::in,int::in,int::in,io::di,io::uo) is det.
ps_dma_cd(A,N,Step,!IO) :-
    ( if N>0 then
        ps_cd_data(B0,!IO), ps_cd_data(B1,!IO), ps_cd_data(B2,!IO), ps_cd_data(B3,!IO),
        wr(ps_ram+((A /\ 0x1ffffc)>>2),B0 \/ (B1<<8) \/ (B2<<16) \/ (B3<<24),!IO),
        ps_dma_cd((A+Step) /\ 0xfffffc,N-1,Step,!IO)
      else true ).

% ---- CD drive controller ----------------------------------------------------
% Four byte registers; an index written to the first selects what the others mean. A command gets a
% first response a moment later and, for some, a second one when the drive has finished; while reading,
% each sector is announced as it arrives. A response waits until the game has acknowledged the last.
% Cells at ps_cd: +0 index, +1 parameter count, +2..17 parameters, +18 response count, +19 response
% bytes read, +20..35 response, +36 interrupt enable, +37 interrupt flag, +38 command awaiting its
% first response (0x100 + number), +39 lines until then, +40/+41 the same for a second response,
% +42 drive status, +43 mode, +44/+45 filter file and channel, +46 seek target, +47 target not yet
% used, +48 sector under the head, +49 activity (1 reading, 2 playing audio), +50 sector clock,
% +51 sector held in the buffer (+1), +52 bytes read from the data FIFO, +53 sector in the data FIFO
% (+1), +54 last sector read (+1), +55 data FIFO length, +56 lines of seeking left, +57 parameter
% count of the command, +58..73 its parameters, +74 busy, +75 muted, +76 region letter, +77 streamed
% audio sectors taken,
% +100..131 how often each command was sent.
:- func ps_cd = int.
ps_cd = ps+600.
:- func ps_bcd(int) = int.
ps_bcd(N) = (((N//10) /\ 15)<<4) \/ (N rem 10).
:- func ps_unbcd(int) = int.
ps_unbcd(B) = ((B>>4) /\ 15)*10+(B /\ 15).
:- pred ps_cd_r(int::in,int::out,io::di,io::uo) is det.
ps_cd_r(R,V,!IO) :-
    C=ps_cd, rd(C,Ix,!IO),
    ( if R=0 then
        rd(C+1,NP,!IO), rd(C+18,NR,!IO), rd(C+19,RP,!IO), rd(C+53,Fifo,!IO), rd(C+52,DP,!IO), rd(C+55,Size,!IO),
        rd(C+74,Busy,!IO),
        V=Ix \/ (if NP=0 then 8 else 0) \/ (if NP<16 then 16 else 0) \/ (if RP<NR then 32 else 0)
            \/ (if Fifo\=0,DP<Size then 64 else 0) \/ (Busy<<7)
      else if R=1 then rd(C+18,NR,!IO), rd(C+19,RP,!IO), (if RP<NR then rd(C+20+RP,V,!IO), wr(C+19,RP+1,!IO) else V=0)
      else if R=2 then ps_cd_data(V,!IO)
      else if (Ix /\ 1)=0 then rd(C+36,E,!IO), V=E \/ 0xe0
      else rd(C+37,F,!IO), V=F \/ 0xe0 ).
% The next byte of the data FIFO.
:- pred ps_cd_data(int::out,io::di,io::uo) is det.
ps_cd_data(V,!IO) :-
    C=ps_cd, rd(C+53,Fifo,!IO), rd(C+52,DP,!IO), rd(C+55,Size,!IO),
    ( if Fifo\=0,DP<Size then V=ps_cd_byte(Fifo-1,Size,DP), wr(C+52,DP+1,!IO) else V=0 ).
% Byte I of a sector as delivered: the 2048 data bytes alone (they start 24 bytes into the raw
% sector), or everything after the 12-byte sync pattern (2340 bytes).
:- func ps_cd_byte(int,int,int) = int.
ps_cd_byte(LBA,Size,I) = (if Size=2048 then raw_byte(LBA,24+I) else raw_byte(LBA,12+I)).
:- pred ps_cd_w(int::in,int::in,io::di,io::uo) is det.
ps_cd_w(R,V,!IO) :-
    C=ps_cd, rd(C,Ix,!IO),
    ( if R=0 then wr(C,V /\ 3,!IO)
      else if R=1 then
        ( if Ix=0 then
            rd(C+1,NP,!IO), wr(C+57,NP,!IO), ps_cells(C+2,C+58,16,!IO), wr(C+1,0,!IO),
            wr(C+38,0x100 \/ V,!IO), wr(C+39,24,!IO), wr(C+74,1,!IO),
            rd(C+100+(V /\ 31),Seen,!IO), wr(C+100+(V /\ 31),Seen+1,!IO)
          else true )
      else if R=2 then
        ( if Ix=0 then rd(C+1,NP,!IO), (if NP<16 then wr(C+2+NP,V,!IO), wr(C+1,NP+1,!IO) else true)
          else if Ix=1 then wr(C+36,V /\ 0x1f,!IO)
          else true )
      else if Ix=0 then
        % request register: bit 7 moves the buffered sector into the data FIFO, or empties the FIFO
        ( if (V /\ 0x80)\=0 then
            rd(C+53,Fifo,!IO), rd(C+52,DP,!IO), rd(C+55,Size,!IO), rd(C+51,Buf,!IO), rd(C+43,Mode,!IO),
            ( if (Fifo=0 ; DP>=Size) then
                wr(C+53,Buf,!IO), wr(C+52,0,!IO), wr(C+55,(if (Mode /\ 0x20)\=0 then 2340 else 2048),!IO)
              else true )
          else wr(C+53,0,!IO), wr(C+52,0,!IO) )
      else if Ix=1 then
        rd(C+37,F,!IO), wr(C+37,F /\ (0x1f `xor` (V /\ 0x1f)),!IO),
        (if (V /\ 0x40)\=0 then wr(C+1,0,!IO) else true)
      else true ).
:- pred ps_cd_put(int::in,io::di,io::uo) is det.
ps_cd_put(V,!IO) :- rd(ps_cd+18,N,!IO), (if N<16 then wr(ps_cd+20+N,V /\ 0xff,!IO), wr(ps_cd+18,N+1,!IO) else true).
% Present the response: 1 sector ready, 2 finished, 3 acknowledged, 4 end of data, 5 error.
:- pred ps_cd_int(int::in,io::di,io::uo) is det.
ps_cd_int(Type,!IO) :- wr(ps_cd+37,Type,!IO), rd(ps_cd+36,E,!IO), (if (E /\ Type)\=0 then ps_irq(2,!IO) else true).
:- pred ps_cd_err(int::in,int::in,io::di,io::uo) is det.
ps_cd_err(St,Why,!IO) :- ps_cd_put(St \/ 1,!IO), ps_cd_put(Why,!IO), ps_cd_int(5,!IO).
% Track holding sector Pos, searching down from track T; table entries carry the start plus 150.
:- func ps_cd_track(int,int,int) = int.
ps_cd_track(Pos,T,First) = (if (T=<First ; (toc_word(T-1) /\ 0xffffff)-150=<Pos) then T else ps_cd_track(Pos,T-1,First)).
:- func ps_cd_seek(int,int) = int.
ps_cd_seek(From,To) = 40+int.min((if To>From then To-From else From-To)//50,3000).
:- pred ps_cd_put_raw(int::in,int::in,int::in,io::di,io::uo) is det.
ps_cd_put_raw(LBA,Off,N,!IO) :- (if N>0 then ps_cd_put(raw_byte(LBA,Off),!IO), ps_cd_put_raw(LBA,Off+1,N-1,!IO) else true).
:- pred ps_cd_msf(int::in,int::in,io::di,io::uo) is det.
ps_cd_msf(F,Or,!IO) :- ps_cd_put(ps_bcd(F//4500),!IO), ps_cd_put(ps_bcd((F//75) rem 60) \/ Or,!IO), ps_cd_put(ps_bcd(F rem 75),!IO).
% First response to a command.
:- pred ps_cd_exec(int::in,io::di,io::uo) is det.
ps_cd_exec(Cmd,!IO) :-
    C=ps_cd, rd(C+42,St,!IO), rd(C+57,NP,!IO), rd(C+58,P0,!IO), rd(C+59,P1,!IO), rd(C+60,P2,!IO),
    rd(C+47,Pend,!IO), rd(C+46,Target,!IO), rd(C+48,Head,!IO), rd(C+49,Act,!IO),
    First=(toc_word(99)>>16) /\ 0xff, Last=(toc_word(100)>>16) /\ 0xff,
    wr(C+18,0,!IO), wr(C+19,0,!IO),
    ( if Cmd=0x01 then ps_cd_put(St,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x02 then
        wr(C+46,ps_unbcd(P0)*4500+ps_unbcd(P1)*75+ps_unbcd(P2)-150,!IO), wr(C+47,1,!IO),
        ps_cd_put(St,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x03 then
        Trk=ps_unbcd(P0),
        ( if NP>0,Trk>=First,Trk=<Last then wr(C+48,(toc_word(Trk-1) /\ 0xffffff)-150,!IO)
          else if Pend=1 then wr(C+48,Target,!IO), wr(C+47,0,!IO)
          else true ),
        wr(C+42,0x82,!IO), wr(C+49,2,!IO), wr(C+50,0,!IO), wr(C+56,0,!IO),
        ps_cd_put(0x82,!IO), ps_cd_int(3,!IO),
        % The host plays the audio track itself: it is told where to start and where to stop (the end of
        % the track with auto-pause on, otherwise the end of the disc).
        rd(C+48,From,!IO), rd(C+43,PMode,!IO), PT=ps_cd_track(From,Last,First),
        Stop=(if (PMode /\ 2)\=0,PT<Last then toc_word(PT) /\ 0xffffff else toc_word(101) /\ 0xffffff),
        wr(sat+51,From+150,!IO), wr(sat+52,Stop,!IO), wr(sat+53,0,!IO)
      else if (Cmd=0x06 ; Cmd=0x1b) then
        ( if Pend=1 then wr(C+48,Target,!IO), wr(C+47,0,!IO), wr(C+56,ps_cd_seek(Head,Target),!IO) else wr(C+56,0,!IO) ),
        wr(C+42,0x22,!IO), wr(C+49,1,!IO), wr(C+50,0,!IO),
        ps_cd_put(0x22,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x07 then wr(C+42,St \/ 2,!IO), ps_cd_put(St \/ 2,!IO), ps_cd_int(3,!IO), wr(C+40,0x107,!IO), wr(C+41,200,!IO)
      else if Cmd=0x08 then
        wr(C+49,0,!IO), wr(C+42,2,!IO), ps_cd_put(2,!IO), ps_cd_int(3,!IO), wr(C+40,0x108,!IO), wr(C+41,400,!IO)
      else if Cmd=0x09 then
        ps_cd_put(St,!IO), ps_cd_int(3,!IO), wr(C+49,0,!IO), wr(C+42,St /\ 0x1f,!IO),
        wr(C+40,0x109,!IO), wr(C+41,(if Act\=0 then 400 else 4),!IO)
      else if Cmd=0x0a then
        wr(C+43,0x20,!IO), wr(C+42,2,!IO), wr(C+49,0,!IO), wr(C+75,0,!IO),
        ps_cd_put(2,!IO), ps_cd_int(3,!IO), wr(C+40,0x10a,!IO), wr(C+41,600,!IO)
      else if Cmd=0x0b then wr(C+75,1,!IO), ps_cd_put(St,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x0c then wr(C+75,0,!IO), ps_cd_put(St,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x0d then wr(C+44,P0,!IO), wr(C+45,P1,!IO), ps_cd_put(St,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x0e then wr(C+43,P0,!IO), ps_cd_put(St,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x0f then
        rd(C+43,Mode,!IO), rd(C+44,File,!IO), rd(C+45,Chan,!IO),
        ps_cd_put(St,!IO), ps_cd_put(Mode,!IO), ps_cd_put(0,!IO), ps_cd_put(File,!IO), ps_cd_put(Chan,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x10 then
        rd(C+54,Lst,!IO),
        ( if Lst=0 then ps_cd_err(St,0x80,!IO)
          else ps_cd_put_raw(Lst-1,12,8,!IO), ps_cd_int(3,!IO) )
      else if Cmd=0x11 then
        Trk=ps_cd_track(Head,Last,First), Rel=int.max(0,Head-((toc_word(Trk-1) /\ 0xffffff)-150)),
        ps_cd_put(ps_bcd(Trk),!IO), ps_cd_put(1,!IO), ps_cd_msf(Rel,0,!IO), ps_cd_msf(Head+150,0,!IO), ps_cd_int(3,!IO)
      else if Cmd=0x12 then ps_cd_put(St,!IO), ps_cd_int(3,!IO), wr(C+40,0x112,!IO), wr(C+41,400,!IO)
      else if Cmd=0x13 then ps_cd_put(St,!IO), ps_cd_put(ps_bcd(First),!IO), ps_cd_put(ps_bcd(Last),!IO), ps_cd_int(3,!IO)
      else if Cmd=0x14 then
        Trk=ps_unbcd(P0),
        ( if Trk=0 then F=toc_word(101) /\ 0xffffff, ps_cd_put(St,!IO), ps_cd_put(ps_bcd(F//4500),!IO), ps_cd_put(ps_bcd((F//75) rem 60),!IO), ps_cd_int(3,!IO)
          else if Trk>=First,Trk=<Last then
            F=toc_word(Trk-1) /\ 0xffffff, ps_cd_put(St,!IO), ps_cd_put(ps_bcd(F//4500),!IO), ps_cd_put(ps_bcd((F//75) rem 60),!IO), ps_cd_int(3,!IO)
          else ps_cd_err(St,0x10,!IO) )
      else if (Cmd=0x15 ; Cmd=0x16) then
        wr(C+48,Target,!IO), wr(C+47,0,!IO), wr(C+49,0,!IO), wr(C+42,0x42,!IO),
        ps_cd_put(0x42,!IO), ps_cd_int(3,!IO), wr(C+40,0x100 \/ Cmd,!IO), wr(C+41,ps_cd_seek(Head,Target),!IO)
      else if Cmd=0x19 then
        ( if P0=0x20 then ps_cd_put(0x94,!IO), ps_cd_put(0x09,!IO), ps_cd_put(0x19,!IO), ps_cd_put(0xc0,!IO), ps_cd_int(3,!IO)
          else ps_cd_put(St,!IO), ps_cd_int(3,!IO) )
      else if Cmd=0x1a then ps_cd_put(St,!IO), ps_cd_int(3,!IO), wr(C+40,0x11a,!IO), wr(C+41,20,!IO)
      else if Cmd=0x1e then ps_cd_put(St,!IO), ps_cd_int(3,!IO), wr(C+40,0x11e,!IO), wr(C+41,400,!IO)
      else ps_cd_err(St,0x40,!IO) ).
% Second response, when the drive has done what was asked.
:- pred ps_cd_second(int::in,io::di,io::uo) is det.
ps_cd_second(Cmd,!IO) :-
    C=ps_cd, rd(C+42,St,!IO), wr(C+18,0,!IO), wr(C+19,0,!IO),
    ( if Cmd=0x08 then wr(C+42,0,!IO), ps_cd_put(0,!IO), ps_cd_int(2,!IO)
      else if (Cmd=0x15 ; Cmd=0x16) then wr(C+42,St /\ 0xbf,!IO), ps_cd_put(St /\ 0xbf,!IO), ps_cd_int(2,!IO)
      else if Cmd=0x1a then
        rd(C+76,Reg,!IO),
        ps_cd_put(2,!IO), ps_cd_put(0,!IO), ps_cd_put(0x20,!IO), ps_cd_put(0,!IO),
        ps_cd_put(0x53,!IO), ps_cd_put(0x43,!IO), ps_cd_put(0x45,!IO), ps_cd_put(Reg,!IO), ps_cd_int(2,!IO)
      else ps_cd_put(St,!IO), ps_cd_int(2,!IO) ).
% One display line of drive time. 75 sectors pass the head each second at normal speed, 150 at double
% speed; a display line lasts 1/15704 s.
:- pred ps_cd_line(io::di,io::uo) is det.
ps_cd_line(!IO) :-
    C=ps_cd, rd(C+38,Cmd,!IO),
    ( if Cmd\=0 then
        rd(C+39,D,!IO), rd(C+37,Flag,!IO),
        ( if D>1 then wr(C+39,D-1,!IO)
          else if Flag=0 then wr(C+38,0,!IO), wr(C+74,0,!IO), ps_cd_exec(Cmd /\ 0xff,!IO)
          else true )
      else true ),
    rd(C+40,Cmd2,!IO),
    ( if Cmd2\=0 then
        rd(C+41,D2,!IO), rd(C+37,Flag2,!IO), rd(C+38,Still,!IO),
        ( if D2>1 then wr(C+41,D2-1,!IO)
          else if Flag2=0,Still=0 then wr(C+40,0,!IO), ps_cd_second(Cmd2 /\ 0xff,!IO)
          else true )
      else true ),
    rd(C+49,Act,!IO),
    ( if Act\=0 then
        rd(C+56,Seek,!IO),
        ( if Seek>0 then wr(C+56,Seek-1,!IO)
          else
            rd(C+50,Clk,!IO), rd(C+43,Mode,!IO), Clk1=Clk+(if Act=1,(Mode /\ 0x80)\=0 then 150 else 75),
            ( if Clk1<15704 then wr(C+50,Clk1,!IO)
              else if Act=2 then wr(C+50,Clk1-15704,!IO), ps_cd_play_sector(!IO)
              else
                % A sector has arrived. Streamed-audio sectors (mode 2, subheader marked audio and
                % real-time) go to the sound decoder when that is switched on and the file/channel
                % filter lets them through; with the filter on they are never handed to the game.
                % Everything else is announced to the game, once the last response is acknowledged.
                rd(C+37,Flag3,!IO), rd(C+38,Cmd3,!IO), rd(C+48,Head,!IO), rd(C+42,St,!IO),
                rd(C+44,File,!IO), rd(C+45,Chan,!IO),
                Sub=raw_byte(Head,18),
                Audio=(if raw_byte(Head,15)=2,(Sub /\ 0x44)=0x44 then 1 else 0),
                Match=(if ((Mode /\ 8)=0 ; raw_byte(Head,16)=File,raw_byte(Head,17)=Chan) then 1 else 0),
                ( if Audio=1,(Mode /\ 0x40)\=0,Match=1 then
                    wr(C+50,Clk1-15704,!IO), wr(C+48,Head+1,!IO), wr(C+54,Head+1,!IO),
                    rd(C+77,NA,!IO), wr(C+77,NA+1,!IO), ps_xa_sector(Head,!IO)
                  else if Audio=1,(Mode /\ 8)\=0 then wr(C+50,Clk1-15704,!IO), wr(C+48,Head+1,!IO)
                  else if Flag3=0,Cmd3=0 then
                    wr(C+50,Clk1-15704,!IO),
                    wr(C+51,Head+1,!IO), wr(C+54,Head+1,!IO), wr(C+48,Head+1,!IO),
                    wr(C+18,0,!IO), wr(C+19,0,!IO), ps_cd_put(St,!IO), ps_cd_int(1,!IO)
                  else wr(C+50,15704,!IO) ) ) )
      else true ).
% Audio playback moves on one sector. With reports switched on the position is sent every tenth
% sector; with auto-pause on, play stops at the end of the track.
:- pred ps_cd_play_sector(io::di,io::uo) is det.
ps_cd_play_sector(!IO) :-
    C=ps_cd, rd(C+48,Head,!IO), rd(C+43,Mode,!IO), rd(C+42,St,!IO), rd(C+37,Flag,!IO),
    First=(toc_word(99)>>16) /\ 0xff, Last=(toc_word(100)>>16) /\ 0xff,
    Trk=ps_cd_track(Head,Last,First), Out=(toc_word(101) /\ 0xffffff)-150,
    ( if (Head+1>=Out ; (Mode /\ 2)\=0,ps_cd_track(Head+1,Last,First)\=Trk) then
        wr(C+49,0,!IO), wr(C+42,St /\ 0x1f,!IO),
        (if Flag=0 then wr(C+18,0,!IO), wr(C+19,0,!IO), ps_cd_put(St /\ 0x1f,!IO), ps_cd_int(4,!IO) else true)
      else
        wr(C+48,Head+1,!IO), A=Head+150, Fr=A rem 75,
        ( if (Mode /\ 4)\=0,(Fr rem 10)=0,Flag=0 then
            wr(C+18,0,!IO), wr(C+19,0,!IO), ps_cd_put(St,!IO), ps_cd_put(ps_bcd(Trk),!IO), ps_cd_put(1,!IO),
            ( if (Fr rem 20)=10 then ps_cd_msf(int.max(0,Head-((toc_word(Trk-1) /\ 0xffffff)-150)),0x80,!IO)
              else ps_cd_msf(A,0,!IO) ),
            ps_cd_put(0,!IO), ps_cd_put(0,!IO), ps_cd_int(1,!IO)
          else true ) ).

% ---- GPU ------------------------------------------------------------------------
% A 1024x512 frame store of 15-bit pixels (bit 15 is the mask bit) that holds the picture, textures
% and colour tables alike. Drawing commands arrive as words on port 0, display control on port 1.
% Cells at ps_gpu: +0 draw mode (texture page, blend mode, colour depth, dither), +1 texture window,
% +2..5 drawing area, +6/+7 drawing offset, +8 set / +9 test the mask bit, +10 display off, +11 DMA
% direction, +12/+13 display start, +14/+15 horizontal range, +16/+17 vertical range, +18 display
% mode, +19 last value for the read port, +20 words held of the current command, +21 words it needs,
% +22..37 the words, +38 image transfer (1 in, 2 out), +39..44 its rectangle and position, +45 polyline
% in progress (1 flat, 2 awaiting a colour, 3 awaiting a point), +46..48 its last colour and point,
% +49 colour waiting, +50 interrupt requested, +51 field, +52 the host draws (see ps_dl), +53 length of
% its list, +54 list overflowed, +55 read-backs asked for while the host draws, +56 drawing time of the
% transfer in progress, +60..67 commands seen per class,
% +100.. four vertices of eight cells (x, y, red, green, blue, u, v), +140.. triangle set-up.
:- func ps_gpu = int.
ps_gpu = ps+1300.
:- func ps_s11(int) = int.
ps_s11(V) = ((V /\ 0x7ff) `xor` 0x400)-0x400.
:- func ps_c15(int) = int.
ps_c15(W) = ((W>>3) /\ 31) \/ (((W>>11) /\ 31)<<5) \/ (((W>>19) /\ 31)<<10).
% Floor division by a positive number.
:- func ps_fdiv(int,int) = int.
ps_fdiv(N,D) = (if N>=0 then N//D else -((D-1-N)//D)).
:- func ps_gp0_len(int) = int.
ps_gp0_len(Cmd) =
    ( if Cmd=0x02 then 3
      else if Cmd<0x20 then 1
      else if Cmd<0x40 then
        1+(if (Cmd /\ 8)\=0 then 4 else 3)*(1+((Cmd>>2) /\ 1))+(if (Cmd /\ 0x10)\=0 then (if (Cmd /\ 8)\=0 then 3 else 2) else 0)
      else if Cmd<0x60 then (if (Cmd /\ 8)\=0 then 2 else if (Cmd /\ 0x10)\=0 then 4 else 3)
      else if Cmd<0x80 then 2+((Cmd>>2) /\ 1)+(if (Cmd /\ 0x18)=0 then 1 else 0)
      else if Cmd<0xa0 then 4
      else if Cmd<0xe0 then 3
      else 1 ).
:- pred ps_gp0(int::in,io::di,io::uo) is det.
ps_gp0(W,!IO) :-
    G=ps_gpu, rd(G+38,Xfer,!IO),
    ( if Xfer=1 then ps_gpu_put(W /\ 0xffff,!IO), rd(G+38,Still,!IO), (if Still=1 then ps_gpu_put(W>>16,!IO) else true)
      else
        rd(G+20,N,!IO), rd(G+45,Poly,!IO),
        ( if N=0,Poly\=0 then ps_gpu_polyline(W,!IO)
          else if N=0 then
            Cmd=W>>24, Len=ps_gp0_len(Cmd), wr(G+22,W,!IO),
            rd(G+60+(Cmd>>5),Seen,!IO), wr(G+60+(Cmd>>5),Seen+1,!IO),
            (if Len=<1 then ps_gp0_exec(Cmd,!IO) else wr(G+20,1,!IO), wr(G+21,Len,!IO))
          else
            wr(G+22+(N /\ 15),W,!IO), rd(G+21,Len,!IO),
            ( if N+1>=Len then wr(G+20,0,!IO), rd(G+22,W0,!IO), ps_gp0_exec(W0>>24,!IO) else wr(G+20,N+1,!IO) ) ) ).
:- pred ps_gp0_exec(int::in,io::di,io::uo) is det.
ps_gp0_exec(Cmd,!IO) :-
    G=ps_gpu, rd(G+22,W0,!IO), rd(G+23,W1,!IO), rd(G+24,W2,!IO), rd(G+25,W3,!IO),
    rd(G+52,Host,!IO),
    ( if Cmd=0x02 then
        rd(G+56,FT,!IO), wr(G+56,FT+46+(((((W2 /\ 0x3ff)+15) /\ 0x7f0)//8)+9)*((W2>>16) /\ 0x1ff),!IO),
        ( if Host=1 then ps_dl_put(4,!IO), ps_dl_put(W1 /\ 0x3f0,!IO), ps_dl_put((W1>>16) /\ 0x1ff,!IO),
            ps_dl_put(((W2 /\ 0x3ff)+15) /\ 0x7f0,!IO), ps_dl_put((W2>>16) /\ 0x1ff,!IO), ps_dl_put(ps_c15(W0),!IO)
          else true ),
        ps_gpu_fill_rows(0,(W2>>16) /\ 0x1ff,W1 /\ 0x3f0,(W1>>16) /\ 0x1ff,((W2 /\ 0x3ff)+15) /\ 0x7f0,ps_c15(W0),!IO)
      else if Cmd=0x1f then wr(G+50,1,!IO), ps_irq(1,!IO)
      else if Cmd<0x20 then true
      else if Cmd<0x40 then ps_gpu_poly(Cmd,!IO)
      else if Cmd<0x60 then ps_gpu_line_cmd(Cmd,!IO)
      else if Cmd<0x80 then ps_gpu_rect(Cmd,!IO)
      else if Cmd<0xa0 then
        rd(G+8,MS,!IO), rd(G+9,MC,!IO),
        rd(G+56,CT,!IO), wr(G+56,CT+2*(((W3-1) /\ 0x3ff)+1)*((((W3>>16)-1) /\ 0x1ff)+1),!IO),
        ( if Host=1 then ps_dl_put(5,!IO), ps_dl_put((W1 /\ 0x3ff) \/ (((W1>>16) /\ 0x1ff)<<16),!IO),
            ps_dl_put((W2 /\ 0x3ff) \/ (((W2>>16) /\ 0x1ff)<<16),!IO),
            ps_dl_put((((W3-1) /\ 0x3ff)+1) \/ (((((W3>>16)-1) /\ 0x1ff)+1)<<16),!IO), ps_dl_put(MS \/ (MC<<1),!IO)
          else true ),
        ps_gpu_copy_rows(0,(((W3>>16)-1) /\ 0x1ff)+1,W1 /\ 0x3ff,(W1>>16) /\ 0x1ff,W2 /\ 0x3ff,(W2>>16) /\ 0x1ff,((W3-1) /\ 0x3ff)+1,MS<<15,MC,!IO)
      else if Cmd<0xe0 then
        wr(G+39,W1 /\ 0x3ff,!IO), wr(G+40,(W1>>16) /\ 0x1ff,!IO), wr(G+41,((W2-1) /\ 0x3ff)+1,!IO),
        wr(G+42,(((W2>>16)-1) /\ 0x1ff)+1,!IO), wr(G+43,0,!IO), wr(G+44,0,!IO), wr(G+38,(if Cmd<0xc0 then 1 else 2),!IO),
        ( if Host=1,Cmd<0xc0 then rd(G+8,MS1,!IO), rd(G+9,MC1,!IO), ps_dl_put(6,!IO),
            ps_dl_put((W1 /\ 0x3ff) \/ (((W1>>16) /\ 0x1ff)<<16),!IO),
            ps_dl_put((((W2-1) /\ 0x3ff)+1) \/ (((((W2>>16)-1) /\ 0x1ff)+1)<<16),!IO), ps_dl_put(MS1 \/ (MC1<<1),!IO)
          else if Host=1 then
            % a read-back: the frame store here holds only what fills, copies and images put there
            rd(G+55,Rb,!IO), wr(G+55,Rb+1,!IO), ps_dl_put(7,!IO), ps_dl_put((W1 /\ 0x3ff) \/ (((W1>>16) /\ 0x1ff)<<16),!IO),
            ps_dl_put((((W2-1) /\ 0x3ff)+1) \/ (((((W2>>16)-1) /\ 0x1ff)+1)<<16),!IO)
          else true )
      else if Cmd=0xe1 then wr(G,W0 /\ 0x3fff,!IO)
      else if Cmd=0xe2 then wr(G+1,W0 /\ 0xfffff,!IO)
      else if Cmd=0xe3 then wr(G+2,W0 /\ 0x3ff,!IO), wr(G+3,(W0>>10) /\ 0x3ff,!IO)
      else if Cmd=0xe4 then wr(G+4,W0 /\ 0x3ff,!IO), wr(G+5,(W0>>10) /\ 0x3ff,!IO)
      else if Cmd=0xe5 then wr(G+6,ps_s11(W0) /\ 0xffffffff,!IO), wr(G+7,ps_s11(W0>>11) /\ 0xffffffff,!IO)
      else if Cmd=0xe6 then wr(G+8,W0 /\ 1,!IO), wr(G+9,(W0>>1) /\ 1,!IO)
      else true ).
:- pred ps_gp1(int::in,io::di,io::uo) is det.
ps_gp1(W,!IO) :-
    G=ps_gpu, Cmd=(W>>24) /\ 0x3f,
    ( if Cmd=0 then
        ps_dl_cut(!IO),
        clear(G,G+20,!IO), wr(G+10,1,!IO), wr(G+14,0x200,!IO), wr(G+15,0xc00,!IO), wr(G+16,0x10,!IO), wr(G+17,0x100,!IO),
        wr(G+20,0,!IO), wr(G+38,0,!IO), wr(G+45,0,!IO), wr(G+50,0,!IO)
      else if Cmd=1 then ps_dl_cut(!IO), wr(G+20,0,!IO), wr(G+38,0,!IO), wr(G+45,0,!IO)
      else if Cmd=2 then wr(G+50,0,!IO)
      else if Cmd=3 then wr(G+10,W /\ 1,!IO)
      else if Cmd=4 then wr(G+11,W /\ 3,!IO)
      else if Cmd=5 then wr(G+12,W /\ 0x3ff,!IO), wr(G+13,(W>>10) /\ 0x1ff,!IO)
      else if Cmd=6 then wr(G+14,W /\ 0xfff,!IO), wr(G+15,(W>>12) /\ 0xfff,!IO)
      else if Cmd=7 then wr(G+16,W /\ 0x3ff,!IO), wr(G+17,(W>>10) /\ 0x3ff,!IO)
      else if Cmd=8 then wr(G+18,W /\ 0xff,!IO)
      else if Cmd>=0x10,Cmd<0x20 then
        I=W /\ 7,
        ( if I=2 then rd(G+1,V,!IO), wr(G+19,V,!IO)
          else if I=3 then rd(G+2,X,!IO), rd(G+3,Y,!IO), wr(G+19,X \/ (Y<<10),!IO)
          else if I=4 then rd(G+4,X,!IO), rd(G+5,Y,!IO), wr(G+19,X \/ (Y<<10),!IO)
          else if I=5 then rd(G+6,X,!IO), rd(G+7,Y,!IO), wr(G+19,(X /\ 0x7ff) \/ ((Y /\ 0x7ff)<<11),!IO)
          else if I=7 then wr(G+19,2,!IO)
          else true )
      else true ).
:- pred ps_gpustat(int::out,io::di,io::uo) is det.
ps_gpustat(V,!IO) :-
    G=ps_gpu, rd(G,Mode,!IO), rd(G+8,MS,!IO), rd(G+9,MC,!IO), rd(G+10,Off,!IO), rd(G+11,Dir,!IO), rd(G+18,DM,!IO),
    rd(G+50,Irq,!IO), rd(G+38,Xfer,!IO), rd(G+51,Field,!IO), rd(33,Y,!IO),
    Lace=(DM>>5) /\ 1, Out=(if Xfer=2 then 1 else 0),
    % bit 31: which lines are being shown; it alternates line by line, or field by field when
    % interlaced, and reads 0 during vertical blanking
    Odd=(if Y>=(if (DM /\ 8)\=0 then 288 else 240) then 0 else if Lace=1,(DM /\ 4)\=0 then Field else Y /\ 1),
    Req=(if Dir=0 then 0 else if Dir=3 then Out else 1),
    V=(Mode /\ 0x7ff) \/ (MS<<11) \/ (MC<<12) \/ ((if Lace=1 then Field else 1)<<13) \/ (((DM>>7) /\ 1)<<14)
      \/ (((Mode>>11) /\ 1)<<15) \/ (((DM>>6) /\ 1)<<16) \/ ((DM /\ 3)<<17) \/ (((DM>>2) /\ 1)<<19)
      \/ (((DM>>3) /\ 1)<<20) \/ (((DM>>4) /\ 1)<<21) \/ (Lace<<22) \/ (Off<<23) \/ (Irq<<24) \/ (Req<<25)
      \/ 0x14000000 \/ (Out<<27) \/ (Dir<<29) \/ (Odd<<31).
% A host that draws the picture itself (the web page, on the computer's graphics processor) sets cell
% ps_gpu+52. Triangles, rectangles and lines are then not drawn here but written out as a list, with
% the fills, copies and image transfers in their order: records at ps_dl, their total length in cell
% ps_gpu+53, which the host sets back to zero when it has taken them (ps_gpu+54 is set if the list
% ever ran out of room). A record starts with its kind and carries the drawing state it needs, so the
% host keeps none of its own:
%   1 triangle   flags, texture page, colour table, texture window, drawing area (two cells), then
%                three vertices of x, y, colour, u and v
%   2 rectangle  flags, page, table, window, area (two cells), x, y, width, height, colour, u and v
%   3 line       flags, area (two cells), x0, y0, colour 0, x1, y1, colour 1
%   4 fill       x, y, width, height, 15-bit colour
%   5 copy       source x and y, destination x and y, width and height, mask bits
%   6 image      x and y, width and height, mask bits, then width*height pixels (they may run on
%                into the next frame's list; 0x80000000 among them means the transfer was cut short)
%   7 read-back  x and y, width and height (the program asked for pixels back; see below)
%   0x80000008 picture   display start x and y, 24-bit colour | display off<<1, picture width and
%                height: the moment the picture is taken from the frame store; what is drawn after
%                it belongs to the next picture. It can fall among an image's pixels (the image is
%                still arriving when the frame ends), hence a kind no pixel can be mistaken for.
% Flags, page, table and window are as ps_gpu_flags and ps_gpu_texel take them; pairs share a cell as
% first | second<<16. Fills, copies and images are still carried out here as well, so the frame store
% in memory stays right for everything but what the primitives draw.
:- func ps_dl = int.      ps_dl = 0x230000.       % Saturn work RAM, unused by this machine
:- func ps_dl_cap = int.  ps_dl_cap = 0x160000.
:- pred ps_dl_put(int::in,io::di,io::uo) is det.
ps_dl_put(V,!IO) :- G=ps_gpu, rd(G+53,N,!IO),
    (if N<ps_dl_cap then wr(ps_dl+N,V /\ 0xffffffff,!IO), wr(G+53,N+1,!IO) else wr(G+54,1,!IO)).
% A reset of the GPU while an image is still arriving ends the transfer; the host is told, with a
% value no pixel can have, so that it does not take the records that follow for the missing pixels.
:- pred ps_dl_cut(io::di,io::uo) is det.
ps_dl_cut(!IO) :- G=ps_gpu, rd(G+52,Host,!IO), rd(G+38,Xfer,!IO), (if Host=1,Xfer=1 then ps_dl_put(0x80000000,!IO) else true).
:- pred ps_dl_state(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_dl_state(Flags,Tp,Cl,Win,!IO) :-
    G=ps_gpu, rd(G+2,AX1,!IO), rd(G+3,AY1,!IO), rd(G+4,AX2,!IO), rd(G+5,AY2,!IO),
    ps_dl_put(Flags,!IO), ps_dl_put(Tp,!IO), ps_dl_put(Cl,!IO), ps_dl_put(Win,!IO),
    ps_dl_put(AX1 \/ (AY1<<16),!IO), ps_dl_put(AX2 \/ (AY2<<16),!IO).
:- pred ps_dl_vert(int::in,io::di,io::uo) is det.
ps_dl_vert(K,!IO) :-
    V=ps_gpu+100+K*8, rd(V,X,!IO), rd(V+1,Y,!IO), rd(V+2,R,!IO), rd(V+3,Gc,!IO), rd(V+4,B,!IO), rd(V+5,U,!IO), rd(V+6,Vv,!IO),
    ps_dl_put(X,!IO), ps_dl_put(Y,!IO), ps_dl_put(R \/ (Gc<<8) \/ (B<<16),!IO), ps_dl_put(U \/ (Vv<<8),!IO).
% Drawing takes the GPU time, during which it accepts no more commands; a program that sends a list
% and waits for it to finish waits that long. The time is estimated per primitive, in processor
% clocks: one per pixel of its area inside the drawing area, as much again when textured, half as
% much again when it blends or tests the mask bit (the rule of thumb other emulators use; the chip's
% own figures are not published). Cell ps_gpu+56 adds it up for the transfer in progress.
:- pred ps_gpu_time(int::in,int::in,io::di,io::uo) is det.
ps_gpu_time(Pixels,Flags,!IO) :-
    T0=(if (Flags /\ 1)\=0 then Pixels*2 else Pixels), T=(if (Flags /\ 0x202)\=0 then T0+(Pixels+1)//2 else T0),
    rd(ps_gpu+56,Sum,!IO), wr(ps_gpu+56,Sum+T,!IO).
:- func ps_clip(int,int,int) = int.
ps_clip(V,Lo,Hi) = (if V<Lo then Lo else if V>Hi then Hi else V).
% Image transfers, one pixel at a time.
:- pred ps_gpu_put(int::in,io::di,io::uo) is det.
ps_gpu_put(Pix,!IO) :-
    G=ps_gpu, rd(G+39,X,!IO), rd(G+40,Y,!IO), rd(G+41,W,!IO), rd(G+42,H,!IO), rd(G+43,CX,!IO), rd(G+44,CY,!IO),
    rd(G+8,MS,!IO), rd(G+9,MC,!IO), rd(G+52,Host,!IO), (if Host=1 then ps_dl_put(Pix,!IO) else true),
    P=ps_vram+((Y+CY) /\ 511)*1024+((X+CX) /\ 1023),
    ( if MC=1 then rd(P,Bg,!IO), (if (Bg /\ 0x8000)\=0 then true else wr(P,Pix \/ (MS<<15),!IO))
      else wr(P,Pix \/ (MS<<15),!IO) ),
    ( if CX+1<W then wr(G+43,CX+1,!IO)
      else wr(G+43,0,!IO), (if CY+1<H then wr(G+44,CY+1,!IO) else wr(G+38,0,!IO)) ).
:- pred ps_gpu_get(int::out,io::di,io::uo) is det.
ps_gpu_get(Pix,!IO) :-
    G=ps_gpu, rd(G+38,Xfer,!IO),
    ( if Xfer=2 then
        rd(G+39,X,!IO), rd(G+40,Y,!IO), rd(G+41,W,!IO), rd(G+42,H,!IO), rd(G+43,CX,!IO), rd(G+44,CY,!IO),
        rd(ps_vram+((Y+CY) /\ 511)*1024+((X+CX) /\ 1023),Pix,!IO),
        ( if CX+1<W then wr(G+43,CX+1,!IO)
          else wr(G+43,0,!IO), (if CY+1<H then wr(G+44,CY+1,!IO) else wr(G+38,0,!IO)) )
      else Pix=0 ).
:- pred ps_gpuread(int::out,io::di,io::uo) is det.
ps_gpuread(V,!IO) :-
    rd(ps_gpu+38,Xfer,!IO),
    ( if Xfer=2 then ps_gpu_get(Lo,!IO), ps_gpu_get(Hi,!IO), V=Lo \/ (Hi<<16) else rd(ps_gpu+19,V,!IO) ).
:- pred ps_gpu_fill_rows(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_fill_rows(J,H,X,Y,W,C,!IO) :-
    (if J<H then ps_gpu_fill_px(0,W,ps_vram+((Y+J) /\ 511)*1024,X,C,!IO), ps_gpu_fill_rows(J+1,H,X,Y,W,C,!IO) else true).
:- pred ps_gpu_fill_px(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_fill_px(I,W,Row,X,C,!IO) :- (if I<W then wr(Row+((X+I) /\ 1023),C,!IO), ps_gpu_fill_px(I+1,W,Row,X,C,!IO) else true).
:- pred ps_gpu_copy_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_copy_rows(J,H,SX,SY,DX,DY,W,Set,Chk,!IO) :-
    ( if J<H then
        ps_gpu_copy_px(0,W,ps_vram+((SY+J) /\ 511)*1024,SX,ps_vram+((DY+J) /\ 511)*1024,DX,Set,Chk,!IO),
        ps_gpu_copy_rows(J+1,H,SX,SY,DX,DY,W,Set,Chk,!IO)
      else true ).
:- pred ps_gpu_copy_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_copy_px(I,W,SRow,SX,DRow,DX,Set,Chk,!IO) :-
    ( if I<W then
        rd(SRow+((SX+I) /\ 1023),Pix,!IO), P=DRow+((DX+I) /\ 1023),
        ( if Chk=1 then rd(P,Bg,!IO), (if (Bg /\ 0x8000)\=0 then true else wr(P,Pix \/ Set,!IO)) else wr(P,Pix \/ Set,!IO) ),
        ps_gpu_copy_px(I+1,W,SRow,SX,DRow,DX,Set,Chk,!IO)
      else true ).
% DMA: a block of words to or from the GPU, or a linked list of command packets (each node: count in
% the top byte, address of the next node below it; the end marker has bit 23 set).
:- pred ps_dma_gpu_out(int::in,int::in,int::in,io::di,io::uo) is det.
ps_dma_gpu_out(A,N,Step,!IO) :-
    (if N>0 then rd(ps_ram+((A /\ 0x1ffffc)>>2),W,!IO), ps_gp0(W,!IO), ps_dma_gpu_out((A+Step) /\ 0xfffffc,N-1,Step,!IO) else true).
:- pred ps_dma_gpu_in(int::in,int::in,int::in,io::di,io::uo) is det.
ps_dma_gpu_in(A,N,Step,!IO) :-
    (if N>0 then ps_gpuread(W,!IO), wr(ps_ram+((A /\ 0x1ffffc)>>2),W,!IO), ps_dma_gpu_in((A+Step) /\ 0xfffffc,N-1,Step,!IO) else true).
% A linked list of command packets; Sent counts the words it moves, headers included.
:- pred ps_gpu_list(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_gpu_list(A,N,Sent0,Sent,!IO) :-
    ( if N<0x40000 then
        rd(ps_ram+((A /\ 0x1ffffc)>>2),H,!IO), ps_dma_gpu_out((A+4) /\ 0xfffffc,H>>24,4,!IO),
        (if (H /\ 0x800000)\=0 then Sent=Sent0+1+(H>>24) else ps_gpu_list(H /\ 0xfffffc,N+1,Sent0+1+(H>>24),Sent,!IO))
      else Sent=Sent0 ).
% What a primitive needs to know about the drawing state, packed into one number: bit 0 textured,
% 1 blend with the background, 2 texture colours used as they are, 3 dither, 4-5 blend mode, 6-7
% texture depth, 8 set the mask bit, 9 leave masked pixels alone.
:- pred ps_gpu_flags(int::in,int::in,int::in,int::in,int::out,int::out,int::out,io::di,io::uo) is det.
ps_gpu_flags(Tex,Semi,Raw,Shade,Flags,Tp,Win,!IO) :-
    G=ps_gpu, rd(G,Mode,!IO), rd(G+1,Win,!IO), rd(G+8,MS,!IO), rd(G+9,MC,!IO),
    Dith=(if (Mode /\ 0x200)\=0,Shade=1 then 1 else 0),
    Flags=Tex \/ (Semi<<1) \/ (Raw<<2) \/ (Dith<<3) \/ (((Mode>>5) /\ 3)<<4) \/ (((Mode>>7) /\ 3)<<6) \/ (MS<<8) \/ (MC<<9),
    Tp=((Mode /\ 15)*64) \/ ((((Mode>>4) /\ 1)*256)<<16).
:- func ps_gpu_dither(int,int) = int.
ps_gpu_dither(X,Y) = ((0x2637405137265140>>((((Y /\ 3)<<2) \/ (X /\ 3))*4)) /\ 15)-4.
:- func ps_clamp8(int) = int.
ps_clamp8(V) = (if V<0 then 0 else if V>255 then 255 else V).
:- func ps_gpu_rgb(int,int,int,int,int,int) = int.
ps_gpu_rgb(R,Gc,B,Flags,X,Y) = C :-
    D=(if (Flags /\ 8)\=0 then ps_gpu_dither(X,Y) else 0),
    C=(ps_clamp8(R+D)>>3) \/ ((ps_clamp8(Gc+D)>>3)<<5) \/ ((ps_clamp8(B+D)>>3)<<10).
% A texture colour scaled by the primitive's colour (0x80 leaves it unchanged).
:- func ps_gpu_mod(int,int,int,int,int,int,int) = int.
ps_gpu_mod(T,R,Gc,B,Flags,X,Y) = C :-
    D=(if (Flags /\ 8)\=0 then ps_gpu_dither(X,Y) else 0),
    C=(ps_clamp8((((T /\ 31)*R)>>4)+D)>>3) \/ ((ps_clamp8(((((T>>5) /\ 31)*Gc)>>4)+D)>>3)<<5)
      \/ ((ps_clamp8(((((T>>10) /\ 31)*B)>>4)+D)>>3)<<10) \/ (T /\ 0x8000).
:- func ps_gpu_blend(int,int,int) = int.
ps_gpu_blend(Bg,F,M) = C :-
    BR=Bg /\ 31, BG=(Bg>>5) /\ 31, BB=(Bg>>10) /\ 31, FR=F /\ 31, FG=(F>>5) /\ 31, FB=(F>>10) /\ 31,
    ( if M=0 then C=((BR+FR)>>1) \/ (((BG+FG)>>1)<<5) \/ (((BB+FB)>>1)<<10)
      else if M=1 then C=int.min(31,BR+FR) \/ (int.min(31,BG+FG)<<5) \/ (int.min(31,BB+FB)<<10)
      else if M=2 then C=int.max(0,BR-FR) \/ (int.max(0,BG-FG)<<5) \/ (int.max(0,BB-FB)<<10)
      else C=int.min(31,BR+(FR>>2)) \/ (int.min(31,BG+(FG>>2))<<5) \/ (int.min(31,BB+(FB>>2))<<10) ).
:- pred ps_gpu_plot(int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_plot(P,C,Flags,!IO) :-
    ( if (Flags /\ 0x202)=0 then wr(P,C \/ ((Flags /\ 0x100)<<7),!IO)
      else
        rd(P,Bg,!IO),
        ( if (Flags /\ 0x200)\=0,(Bg /\ 0x8000)\=0 then true
          else if (Flags /\ 2)\=0 then wr(P,ps_gpu_blend(Bg,C,(Flags>>4) /\ 3) \/ (C /\ 0x8000) \/ ((Flags /\ 0x100)<<7),!IO)
          else wr(P,C \/ ((Flags /\ 0x100)<<7),!IO) ) ).
% One texture colour: through a 16- or 256-entry colour table, or direct. Tp is the page origin
% (x, y<<16), Cl the colour table's place (x, y<<16), Win the texture window (repeats a small area).
:- pred ps_gpu_texel(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_gpu_texel(Tp,Cl,Win,Flags,U0,V0,T,!IO) :-
    ( if Win=0 then U=U0, V=V0
      else
        MX=(Win /\ 31)*8, MY=((Win>>5) /\ 31)*8, OX=((Win>>10) /\ 31)*8, OY=((Win>>15) /\ 31)*8,
        U=(U0 /\ (255 `xor` MX)) \/ (OX /\ MX), V=(V0 /\ (255 `xor` MY)) \/ (OY /\ MY) ),
    Depth=(Flags>>6) /\ 3, Row=ps_vram+(((Tp>>16)+V) /\ 511)*1024, TX=Tp /\ 0xffff,
    ( if Depth=0 then
        rd(Row+((TX+(U>>2)) /\ 1023),W,!IO),
        rd(ps_vram+((Cl>>16) /\ 511)*1024+(((Cl /\ 0xffff)+((W>>((U /\ 3)*4)) /\ 15)) /\ 1023),T,!IO)
      else if Depth=1 then
        rd(Row+((TX+(U>>1)) /\ 1023),W,!IO),
        rd(ps_vram+((Cl>>16) /\ 511)*1024+(((Cl /\ 0xffff)+((W>>((U /\ 1)*8)) /\ 255)) /\ 1023),T,!IO)
      else rd(Row+((TX+U) /\ 1023),T,!IO) ).
% Polygons. The command words are unpacked into the vertex cells, then drawn as one or two triangles.
:- pred ps_gpu_verts(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_verts(K,NV,Tex,Gou,!IO) :-
    ( if K<NV then
        G=ps_gpu, Stride=1+Tex+Gou,
        VI=(if Gou=1 then K*Stride+1 else 1+K*Stride), CI=(if Gou=1 then K*Stride else 0),
        rd(G+22+VI,VW,!IO), rd(G+22+CI,CW,!IO), rd(G+6,OX,!IO), rd(G+7,OY,!IO), V=G+100+K*8,
        wr(V,(ps_s11(VW)+signed(OX,4)) /\ 0xffffffff,!IO), wr(V+1,(ps_s11(VW>>16)+signed(OY,4)) /\ 0xffffffff,!IO),
        wr(V+2,CW /\ 255,!IO), wr(V+3,(CW>>8) /\ 255,!IO), wr(V+4,(CW>>16) /\ 255,!IO),
        ( if Tex=1 then rd(G+22+VI+1,TW,!IO), wr(V+5,TW /\ 255,!IO), wr(V+6,(TW>>8) /\ 255,!IO)
          else wr(V+5,0,!IO), wr(V+6,0,!IO) ),
        ps_gpu_verts(K+1,NV,Tex,Gou,!IO)
      else true ).
:- pred ps_gpu_poly(int::in,io::di,io::uo) is det.
ps_gpu_poly(Cmd,!IO) :-
    G=ps_gpu, NV=(if (Cmd /\ 8)\=0 then 4 else 3), Tex=(Cmd>>2) /\ 1, Gou=(Cmd>>4) /\ 1, Raw=Tex /\ Cmd /\ 1,
    ps_gpu_verts(0,NV,Tex,Gou,!IO),
    ( if Tex=1 then
        % the colour table rides on the first texture word, the texture page on the second
        rd(G+24,T0,!IO), rd(G+22+(if Gou=1 then 5 else 4),T1,!IO), rd(G,Mode,!IO),
        wr(G,(Mode /\ 0x3600) \/ ((T1>>16) /\ 0x9ff),!IO),
        Cl=(((T0>>16) /\ 0x3f)*16) \/ (((T0>>22) /\ 0x1ff)<<16)
      else Cl=0 ),
    ps_gpu_flags(Tex,(Cmd>>1) /\ 1,Raw,(if (Gou=1 ; Tex=1,Raw=0) then 1 else 0),Flags,Tp,Win,!IO),
    ps_gpu_tri(0,1,2,Flags,Tp,Cl,Win,!IO),
    (if NV=4 then ps_gpu_tri(1,2,3,Flags,Tp,Cl,Win,!IO) else true).
% Where the edge from P to Q crosses line Y, as a 16.16 number; a huge value when it does not.
:- func ps_edge_x(int,int,int,int,int) = int.
ps_edge_x(Y,XP,YP,XQ,YQ) =
    ( if YP<YQ then (if Y>=YP,Y<YQ then XP*65536+ps_fdiv((XQ-XP)*65536*(Y-YP),YQ-YP) else 0x4000000000000000)
      else if YQ<YP then (if Y>=YQ,Y<YP then XQ*65536+ps_fdiv((XP-XQ)*65536*(Y-YQ),YP-YQ) else 0x4000000000000000)
      else 0x4000000000000000 ).
:- pred ps_gpu_tri(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_tri(A,B,C,Flags,Tp,Cl,Win,!IO) :-
    G=ps_gpu, VA=G+100+A*8, VB=G+100+B*8, VC=G+100+C*8,
    rd(VA,XA0,!IO), rd(VA+1,YA0,!IO), rd(VB,XB0,!IO), rd(VB+1,YB0,!IO), rd(VC,XC0,!IO), rd(VC+1,YC0,!IO),
    XA=signed(XA0,4), YA=signed(YA0,4), XB=signed(XB0,4), YB=signed(YB0,4), XC=signed(XC0,4), YC=signed(YC0,4),
    MinX=int.min(XA,int.min(XB,XC)), MaxX=int.max(XA,int.max(XB,XC)),
    MinY=int.min(YA,int.min(YB,YC)), MaxY=int.max(YA,int.max(YB,YC)),
    Det=(XB-XA)*(YC-YA)-(XC-XA)*(YB-YA),
    rd(G+52,Host,!IO),
    ( if (Det=0 ; MaxX-MinX>1023 ; MaxY-MinY>511) then true
      else
        rd(G+2,CX1,!IO), rd(G+3,CY1,!IO), rd(G+4,CX2,!IO), rd(G+5,CY2,!IO),
        UA=ps_clip(XA,CX1,CX2+1), VA1=ps_clip(YA,CY1,CY2+1), UB=ps_clip(XB,CX1,CX2+1), VB1=ps_clip(YB,CY1,CY2+1),
        UC=ps_clip(XC,CX1,CX2+1), VC1=ps_clip(YC,CY1,CY2+1),
        Twice=UA*(VB1-VC1)+UB*(VC1-VA1)+UC*(VA1-VB1),
        ps_gpu_time((if Twice<0 then 0-Twice else Twice)//2,Flags,!IO),
      ( if Host=1 then
        ps_dl_put(1,!IO), ps_dl_state(Flags,Tp,Cl,Win,!IO), ps_dl_vert(A,!IO), ps_dl_vert(B,!IO), ps_dl_vert(C,!IO)
      else
        wr(G+140,XA0,!IO), wr(G+141,YA0,!IO), wr(G+142,XB0,!IO), wr(G+143,YB0,!IO), wr(G+144,XC0,!IO), wr(G+145,YC0,!IO),
        ps_gpu_grad(2,VA,VB,VC,XA,YA,XB,YB,XC,YC,Det,!IO),
        rd(G+3,AY1,!IO), rd(G+5,AY2,!IO),
        ps_gpu_tri_rows(int.max(MinY,AY1),int.min(MaxY,AY2+1),Flags,Tp,Cl,Win,!IO) ) ).
% For each of red, green, blue, u and v: the value at vertex A and how it changes per pixel across and
% down, as 20.12 numbers (half a step is added to the start so truncation rounds).
:- pred ps_gpu_grad(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_grad(K,VA,VB,VC,XA,YA,XB,YB,XC,YC,Det,!IO) :-
    ( if K<7 then
        rd(VA+K,A,!IO), rd(VB+K,B,!IO), rd(VC+K,C,!IO), G=ps_gpu,
        wr(G+144+K,A*4096+2048,!IO),
        wr(G+149+K,((((B-A)*(YC-YA)-(C-A)*(YB-YA))*4096)//Det) /\ 0xffffffff,!IO),
        wr(G+154+K,((((C-A)*(XB-XA)-(B-A)*(XC-XA))*4096)//Det) /\ 0xffffffff,!IO),
        ps_gpu_grad(K+1,VA,VB,VC,XA,YA,XB,YB,XC,YC,Det,!IO)
      else true ).
:- pred ps_gpu_tri_rows(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_tri_rows(Y,YE,Flags,Tp,Cl,Win,!IO) :-
    ( if Y<YE then
        G=ps_gpu,
        rd(G+140,XA0,!IO), rd(G+141,YA0,!IO), rd(G+142,XB0,!IO), rd(G+143,YB0,!IO), rd(G+144,XC0,!IO), rd(G+145,YC0,!IO),
        XA=signed(XA0,4), YA=signed(YA0,4), XB=signed(XB0,4), YB=signed(YB0,4), XC=signed(XC0,4), YC=signed(YC0,4),
        E0=ps_edge_x(Y,XA,YA,XB,YB), E1=ps_edge_x(Y,XB,YB,XC,YC), E2=ps_edge_x(Y,XC,YC,XA,YA),
        Big=0x4000000000000000,
        Lo=int.min(E0,int.min(E1,E2)),
        Hi=int.max((if E0=Big then -Big else E0),int.max((if E1=Big then -Big else E1),(if E2=Big then -Big else E2))),
        ( if Lo=Big then true
          else
            rd(G+2,AX1,!IO), rd(G+4,AX2,!IO),
            XS=int.max((Lo+0xffff)>>16,AX1), XE=int.min((Hi+0xffff)>>16,AX2+1),
            ( if XS<XE then
                DX=XS-XA, DY=Y-YA,
                rd(G+146,R0,!IO), rd(G+147,G0,!IO), rd(G+148,B0,!IO), rd(G+149,U0,!IO), rd(G+150,V0,!IO),
                rd(G+151,RX,!IO), rd(G+152,GX,!IO), rd(G+153,BX,!IO), rd(G+154,UX,!IO), rd(G+155,VX,!IO),
                rd(G+156,RY,!IO), rd(G+157,GY,!IO), rd(G+158,BY,!IO), rd(G+159,UY,!IO), rd(G+160,VY,!IO),
                DRX=signed(RX,4), DGX=signed(GX,4), DBX=signed(BX,4), DUX=signed(UX,4), DVX=signed(VX,4),
                ps_gpu_span(XS,XE,(Y /\ 511)*1024,Y,
                    R0+DRX*DX+signed(RY,4)*DY,G0+DGX*DX+signed(GY,4)*DY,B0+DBX*DX+signed(BY,4)*DY,
                    U0+DUX*DX+signed(UY,4)*DY,V0+DVX*DX+signed(VY,4)*DY,
                    DRX,DGX,DBX,DUX,DVX,Flags,Tp,Cl,Win,!IO)
              else true ) ),
        ps_gpu_tri_rows(Y+1,YE,Flags,Tp,Cl,Win,!IO)
      else true ).
:- pred ps_gpu_span(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,
    int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_span(X,XE,Row,Y,R,Gc,B,U,V,DR,DG,DB,DU,DV,Flags,Tp,Cl,Win,!IO) :-
    ( if X<XE then
        ( if (Flags /\ 1)\=0 then
            ps_gpu_texel(Tp,Cl,Win,Flags,(U>>12) /\ 255,(V>>12) /\ 255,T,!IO),
            ( if T=0 then true
              else
                C=(if (Flags /\ 4)\=0 then T else ps_gpu_mod(T,R>>12,Gc>>12,B>>12,Flags,X,Y)),
                ps_gpu_plot(ps_vram+Row+(X /\ 1023),C,(if (T /\ 0x8000)\=0 then Flags else Flags /\ 0xfffd),!IO) )
          else ps_gpu_plot(ps_vram+Row+(X /\ 1023),ps_gpu_rgb(R>>12,Gc>>12,B>>12,Flags,X,Y),Flags,!IO) ),
        ps_gpu_span(X+1,XE,Row,Y,R+DR,Gc+DG,B+DB,U+DU,V+DV,DR,DG,DB,DU,DV,Flags,Tp,Cl,Win,!IO)
      else true ).
% Rectangles: one colour or a texture copied pixel for pixel.
:- pred ps_gpu_rect(int::in,io::di,io::uo) is det.
ps_gpu_rect(Cmd,!IO) :-
    G=ps_gpu, Tex=(Cmd>>2) /\ 1, Sz=(Cmd>>3) /\ 3,
    rd(G+22,W0,!IO), rd(G+23,W1,!IO), rd(G+24,W2,!IO), rd(G+25,W3,!IO), rd(G+6,OX,!IO), rd(G+7,OY,!IO),
    WH=(if Tex=1 then W3 else W2),
    W=(if Sz=0 then WH /\ 0x3ff else if Sz=1 then 1 else if Sz=2 then 8 else 16),
    H=(if Sz=0 then (WH>>16) /\ 0x1ff else if Sz=1 then 1 else if Sz=2 then 8 else 16),
    X=ps_s11(W1)+signed(OX,4), Y=ps_s11(W1>>16)+signed(OY,4),
    Cl=(if Tex=1 then (((W2>>16) /\ 0x3f)*16) \/ (((W2>>22) /\ 0x1ff)<<16) else 0),
    ps_gpu_flags(Tex,(Cmd>>1) /\ 1,Tex /\ Cmd /\ 1,0,Flags,Tp,Win,!IO),
    rd(G+2,AX1,!IO), rd(G+3,AY1,!IO), rd(G+4,AX2,!IO), rd(G+5,AY2,!IO), rd(G+52,Host,!IO),
    XS=int.max(X,AX1), XE=int.min(X+W,AX2+1), YS=int.max(Y,AY1), YE=int.min(Y+H,AY2+1),
    ps_gpu_time(int.max(0,XE-XS)*int.max(0,YE-YS),Flags,!IO),
    ( if Host=1 then
        ps_dl_put(2,!IO), ps_dl_state(Flags,Tp,Cl,Win,!IO), ps_dl_put(X,!IO), ps_dl_put(Y,!IO), ps_dl_put(W,!IO), ps_dl_put(H,!IO),
        ps_dl_put(W0 /\ 0xffffff,!IO), ps_dl_put(W2 /\ 0xffff,!IO)
      else ps_gpu_rect_rows(YS,YE,XS,XE,(W2 /\ 255)+(XS-X),((W2>>8) /\ 255)+(YS-Y),W0 /\ 0xffffff,Flags,Tp,Cl,Win,!IO) ).
:- pred ps_gpu_rect_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_rect_rows(Y,YE,XS,XE,U,V,Col,Flags,Tp,Cl,Win,!IO) :-
    ( if Y<YE then
        ps_gpu_rect_px(XS,XE,ps_vram+(Y /\ 511)*1024,U,V /\ 255,Col,Flags,Tp,Cl,Win,!IO),
        ps_gpu_rect_rows(Y+1,YE,XS,XE,U,V+1,Col,Flags,Tp,Cl,Win,!IO)
      else true ).
:- pred ps_gpu_rect_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_rect_px(X,XE,Row,U,V,Col,Flags,Tp,Cl,Win,!IO) :-
    ( if X<XE then
        ( if (Flags /\ 1)\=0 then
            ps_gpu_texel(Tp,Cl,Win,Flags,U /\ 255,V,T,!IO),
            ( if T=0 then true
              else
                C=(if (Flags /\ 4)\=0 then T else ps_gpu_mod(T,Col /\ 255,(Col>>8) /\ 255,(Col>>16) /\ 255,Flags,0,0)),
                ps_gpu_plot(Row+(X /\ 1023),C,(if (T /\ 0x8000)\=0 then Flags else Flags /\ 0xfffd),!IO) )
          else ps_gpu_plot(Row+(X /\ 1023),ps_c15(Col),Flags,!IO) ),
        ps_gpu_rect_px(X+1,XE,Row,U+1,V,Col,Flags,Tp,Cl,Win,!IO)
      else true ).
% Lines, single or chained; a chain ends with a word whose nibbles 12-15 and 28-31 are both 5.
:- pred ps_gpu_line_cmd(int::in,io::di,io::uo) is det.
ps_gpu_line_cmd(Cmd,!IO) :-
    G=ps_gpu, rd(G+22,W0,!IO), rd(G+23,W1,!IO), rd(G+24,W2,!IO), rd(G+25,W3,!IO),
    ( if (Cmd /\ 8)\=0 then
        wr(G+45,(if (Cmd /\ 0x10)\=0 then 2 else 1),!IO), wr(G+46,W0,!IO), wr(G+47,W1,!IO)
      else if (Cmd /\ 0x10)\=0 then ps_gpu_line(W1,W0,W3,W2,(Cmd>>1) /\ 1,!IO)
      else ps_gpu_line(W1,W0,W2,W0,(Cmd>>1) /\ 1,!IO) ).
:- pred ps_gpu_polyline(int::in,io::di,io::uo) is det.
ps_gpu_polyline(W,!IO) :-
    G=ps_gpu, rd(G+45,St,!IO), rd(G+46,C0,!IO), rd(G+47,P0,!IO),
    ( if St\=3,(W /\ 0xf000f000)=0x50005000 then wr(G+45,0,!IO)
      else if St=1 then ps_gpu_line(P0,C0,W,C0,(C0>>25) /\ 1,!IO), wr(G+47,W,!IO)
      else if St=2 then wr(G+49,W,!IO), wr(G+45,3,!IO)
      else rd(G+49,C1,!IO), ps_gpu_line(P0,C0,W,C1,(C0>>25) /\ 1,!IO), wr(G+46,(C0 /\ 0xff000000) \/ (C1 /\ 0xffffff),!IO), wr(G+47,W,!IO), wr(G+45,2,!IO) ).
:- pred ps_gpu_line(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_line(P0,C0,P1,C1,Semi,!IO) :-
    G=ps_gpu, rd(G+6,OX,!IO), rd(G+7,OY,!IO),
    X0=ps_s11(P0)+signed(OX,4), Y0=ps_s11(P0>>16)+signed(OY,4), X1=ps_s11(P1)+signed(OX,4), Y1=ps_s11(P1>>16)+signed(OY,4),
    AX=(if X1>X0 then X1-X0 else X0-X1), AY=(if Y1>Y0 then Y1-Y0 else Y0-Y1), N=int.max(AX,AY),
    rd(G+52,Host,!IO), ps_gpu_time(N,Semi<<1,!IO),
    ( if (AX>1023 ; AY>511) then true
      else if Host=1 then
        ps_gpu_flags(0,Semi,0,1,Flags,_,_,!IO), rd(G+2,AX1,!IO), rd(G+3,AY1,!IO), rd(G+4,AX2,!IO), rd(G+5,AY2,!IO),
        ps_dl_put(3,!IO), ps_dl_put(Flags,!IO), ps_dl_put(AX1 \/ (AY1<<16),!IO), ps_dl_put(AX2 \/ (AY2<<16),!IO),
        ps_dl_put(X0,!IO), ps_dl_put(Y0,!IO), ps_dl_put(C0 /\ 0xffffff,!IO), ps_dl_put(X1,!IO), ps_dl_put(Y1,!IO), ps_dl_put(C1 /\ 0xffffff,!IO)
      else ps_gpu_flags(0,Semi,0,1,Flags,_,_,!IO), ps_gpu_line_px(0,N,X0,Y0,X1,Y1,C0,C1,Flags,!IO) ).
:- pred ps_gpu_line_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_line_px(K,N,X0,Y0,X1,Y1,C0,C1,Flags,!IO) :-
    ( if K=<N then
        D=int.max(N,1), X=X0+ps_fdiv((X1-X0)*K*2+D,2*D), Y=Y0+ps_fdiv((Y1-Y0)*K*2+D,2*D),
        G=ps_gpu, rd(G+2,AX1,!IO), rd(G+3,AY1,!IO), rd(G+4,AX2,!IO), rd(G+5,AY2,!IO),
        ( if X>=AX1,X=<AX2,Y>=AY1,Y=<AY2 then
            R=(C0 /\ 255)+(((C1 /\ 255)-(C0 /\ 255))*K)//D, Gc=((C0>>8) /\ 255)+((((C1>>8) /\ 255)-((C0>>8) /\ 255))*K)//D,
            B=((C0>>16) /\ 255)+((((C1>>16) /\ 255)-((C0>>16) /\ 255))*K)//D,
            ps_gpu_plot(ps_vram+(Y /\ 511)*1024+(X /\ 1023),ps_gpu_rgb(R,Gc,B,Flags,X,Y),Flags,!IO)
          else true ),
        ps_gpu_line_px(K+1,N,X0,Y0,X1,Y1,C0,C1,Flags,!IO)
      else true ).
% The picture: the display area of the frame store, 15 or 24 bits a pixel. It is put out twice. At
% ps_out it has its own size: as wide as the horizontal display range makes it in this mode's pixels
% (rounded to four, as the chip does), as tall as the vertical range, both fields when interlaced;
% cells 23 and 63 give that size and cell 61 the 640 cells a row is stored in. The older 320x224
% picture stays in the shared frame buffer for hosts that only know that one: wider modes are sampled
% across, 240 lines lose eight top and bottom, taller ones are sampled down, an interlaced picture
% shows every other stored line.
:- func ps_out = int.   ps_out = 0x16b000.      % Saturn video and sound memory, unused by this machine
:- pred ps_gpu_show(io::di,io::uo) is det.
ps_gpu_show(!IO) :-
    G=ps_gpu, rd(G+10,Off,!IO), rd(G+12,SX,!IO), rd(G+13,SY,!IO), rd(G+14,X1,!IO), rd(G+15,X2,!IO),
    rd(G+16,Y1,!IO), rd(G+17,Y2,!IO), rd(G+18,DM,!IO),
    rd(G+51,Field,!IO), wr(G+51,1-Field,!IO),
    W=(if (DM /\ 0x40)\=0 then 368 else if (DM /\ 3)=0 then 256 else if (DM /\ 3)=1 then 320 else if (DM /\ 3)=2 then 512 else 640),
    H0=Y2-Y1, H=(if H0<16 then 240 else if H0>288 then 288 else H0),
    Lace=(if (DM /\ 0x24)=0x24 then 2 else 1), C24=(DM>>4) /\ 1, rd(G+52,Host,!IO),
    (if Host=1 then true else ps_gpu_show_rows(0,W,H,SX,SY,Lace,C24,Off,!IO)),
    Clocks=(if (DM /\ 0x40)\=0 then 7 else if (DM /\ 3)=0 then 10 else if (DM /\ 3)=1 then 8 else if (DM /\ 3)=2 then 5 else 4),
    RW=int.max(4,int.min(640,(if X2>X1 then (((X2-X1)//Clocks)+2) /\ (\ 3) else W))), RH=int.min(576,H*Lace),
    wr(23,RW,!IO), wr(63,RH,!IO), wr(61,640,!IO),
    ( if Host=1 then ps_dl_put(0x80000008,!IO), ps_dl_put(SX \/ (SY<<16),!IO), ps_dl_put(C24 \/ (Off<<1),!IO), ps_dl_put(RW \/ (RH<<16),!IO)
      else ps_gpu_out_rows(0,RW,RH,SX,SY,C24,Off,!IO) ).
:- pred ps_gpu_out_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_out_rows(J,W,H,SX,SY,C24,Off,!IO) :-
    ( if J<H then
        ( if Off=1 then ps_gpu_out_black(0,W,ps_out+J*640,!IO)
          else ps_gpu_out_px(0,W,ps_out+J*640,ps_vram+((SY+J) /\ 511)*1024,SX,C24,!IO) ),
        ps_gpu_out_rows(J+1,W,H,SX,SY,C24,Off,!IO)
      else true ).
:- pred ps_gpu_out_black(int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_out_black(I,W,Dst,!IO) :- (if I<W then wr(Dst+I,0xff000000,!IO), ps_gpu_out_black(I+1,W,Dst,!IO) else true).
:- pred ps_gpu_out_px(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_out_px(I,W,Dst,Row,SX,C24,!IO) :-
    ( if I<W then ps_gpu_pixel(Row,SX,I,C24,RGB,!IO), wr(Dst+I,RGB,!IO), ps_gpu_out_px(I+1,W,Dst,Row,SX,C24,!IO) else true ).
% Pixel X of a display row as the host's colour: a 15-bit pixel, or three bytes of a 24-bit one.
:- pred ps_gpu_pixel(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_gpu_pixel(Row,SX,X,C24,RGB,!IO) :-
    ( if C24=0 then
        rd(Row+((SX+X) /\ 1023),P,!IO), R5=P /\ 31, G5=(P>>5) /\ 31, B5=(P>>10) /\ 31,
        R=(R5<<3) \/ (R5>>2), Gc=(G5<<3) \/ (G5>>2), B=(B5<<3) \/ (B5>>2)
      else
        K=X*3, rd(Row+((SX+(K>>1)) /\ 1023),P0,!IO), rd(Row+((SX+(K>>1)+1) /\ 1023),P1,!IO),
        ( if (K /\ 1)=0 then R=P0 /\ 255, Gc=(P0>>8) /\ 255, B=P1 /\ 255
          else R=(P0>>8) /\ 255, Gc=P1 /\ 255, B=(P1>>8) /\ 255 ) ),
    RGB=0xff000000 \/ (B<<16) \/ (Gc<<8) \/ R.
:- pred ps_gpu_show_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_show_rows(J,W,H,SX,SY,Lace,C24,Off,!IO) :-
    ( if J<224 then
        Src=(if H=<240 then J+(H-224)//2 else (J*H)//224),
        ( if (Off=1 ; Src<0 ; Src>=H) then fill_line(J*320,J*320+320,0xff000000,!IO)
          else ps_gpu_show_px(0,J*320,ps_vram+((SY+Src*Lace) /\ 511)*1024,SX,W,C24,!IO) ),
        ps_gpu_show_rows(J+1,W,H,SX,SY,Lace,C24,Off,!IO)
      else true ).
:- pred ps_gpu_show_px(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gpu_show_px(I,Dst,Row,SX,W,C24,!IO) :-
    ( if I<320 then ps_gpu_pixel(Row,SX,(I*W)//320,C24,RGB,!IO), wr(fb+Dst+I,RGB,!IO), ps_gpu_show_px(I+1,Dst,Row,SX,W,C24,!IO)
      else true ).

% ---- movie decoder (MDEC) ---------------------------------------------------------
% Takes run-length coded 8x8 blocks of DCT coefficients and returns 16x16-pixel macroblocks (two
% colour blocks at half resolution, four brightness blocks). Data goes in and comes out by DMA.
% Cells at ps_mdec: +0 the decode command, +1 parameter words still to come, +2 state (1 data
% arriving, 2 quantiser tables, 3 scale table, 5 decoding), +3 table position, +4 codes held, +5 codes
% used, +6 output words ready, +7 output words taken, +8 DMA enables, +9 commands, +10 macroblocks,
% +100 brightness quantiser, +164 colour quantiser, +228 scale table, +292 zigzag order,
% +400 six blocks (Cr, Cb, Y1-Y4), +800 scratch block, +900 the macroblock as 24-bit pixels.
% The codes of the frame being decoded are held at ps_mdec_in.
:- func ps_mdec = int.
ps_mdec = ps+1500.
:- func ps_mdec_in = int.
ps_mdec_in = 0x4e0000.
:- func ps_s10(int) = int.
ps_s10(V) = ((V /\ 0x3ff) `xor` 0x200)-0x200.
:- pred ps_mdec_ctl(int::in,io::di,io::uo) is det.
ps_mdec_ctl(W,!IO) :-
    M=ps_mdec,
    (if (W /\ 0x80000000)\=0 then clear(M,M+8,!IO) else true),
    wr(M+8,(W>>29) /\ 3,!IO).
:- pred ps_mdec_stat(int::out,io::di,io::uo) is det.
ps_mdec_stat(V,!IO) :-
    M=ps_mdec, rd(M,Cmd,!IO), rd(M+1,Left,!IO), rd(M+2,St,!IO), rd(M+4,WP,!IO), rd(M+5,RP,!IO), rd(M+6,ON,!IO),
    rd(M+7,OR,!IO), rd(M+8,Ctl,!IO),
    Out=(if (OR<ON ; St=5,RP<WP) then 1 else 0),
    Busy=(if (St=1 ; St=2 ; St=3 ; St=5,Out=1) then 1 else 0),
    V=((1-Out)<<31) \/ (Busy<<29) \/ (((Ctl>>1) /\ 1)<<28) \/ ((Ctl /\ Out /\ 1)<<27) \/ ((Cmd>>2) /\ 0x07800000)
      \/ 0x40000 \/ ((Left-1) /\ 0xffff).
:- pred ps_mdec_w(int::in,io::di,io::uo) is det.
ps_mdec_w(W,!IO) :-
    M=ps_mdec, rd(M+2,St,!IO), rd(M+1,Left,!IO),
    ( if (St=0 ; St=5) then
        K=W>>29, rd(M+9,Seen,!IO), wr(M+9,Seen+1,!IO),
        ( if K=1 then
            wr(M,W,!IO), wr(M+1,W /\ 0xffff,!IO), wr(M+2,(if (W /\ 0xffff)=0 then 0 else 1),!IO),
            wr(M+4,0,!IO), wr(M+5,0,!IO), wr(M+6,0,!IO), wr(M+7,0,!IO)
          else if K=2 then wr(M+1,(if (W /\ 1)\=0 then 32 else 16),!IO), wr(M+2,2,!IO), wr(M+3,0,!IO)
          else if K=3 then wr(M+1,32,!IO), wr(M+2,3,!IO), wr(M+3,0,!IO)
          else wr(M,W,!IO), wr(M+2,0,!IO) )
      else if St=1 then
        rd(M+4,WP,!IO),
        (if WP<0x3fffe then wr(ps_mdec_in+WP,W /\ 0xffff,!IO), wr(ps_mdec_in+WP+1,W>>16,!IO), wr(M+4,WP+2,!IO) else true),
        wr(M+1,Left-1,!IO), (if Left=<1 then wr(M+2,5,!IO) else true)
      else if St=2 then
        rd(M+3,I,!IO),
        wr(M+100+I,W /\ 255,!IO), wr(M+101+I,(W>>8) /\ 255,!IO), wr(M+102+I,(W>>16) /\ 255,!IO), wr(M+103+I,(W>>24) /\ 255,!IO),
        wr(M+3,I+4,!IO), wr(M+1,Left-1,!IO), (if Left=<1 then wr(M+2,0,!IO) else true)
      else
        rd(M+3,I,!IO), wr(M+228+I,W /\ 0xffff,!IO), wr(M+229+I,W>>16,!IO),
        wr(M+3,I+2,!IO), wr(M+1,Left-1,!IO), (if Left=<1 then wr(M+2,0,!IO) else true) ).
% The next output word; a macroblock is decoded when the last one has been taken.
:- pred ps_mdec_r(int::out,io::di,io::uo) is det.
ps_mdec_r(V,!IO) :-
    M=ps_mdec, rd(M+6,ON,!IO), rd(M+7,OR,!IO),
    ( if OR<ON then ps_mdec_word(OR,V,!IO), wr(M+7,OR+1,!IO)
      else
        rd(M+2,St,!IO), rd(M+4,WP,!IO), rd(M+5,RP,!IO),
        ( if St=5,RP<WP then
            ps_mdec_macro(!IO), rd(M+6,ON2,!IO),
            (if ON2>0 then ps_mdec_word(0,V,!IO), wr(M+7,1,!IO) else V=0)
          else V=0 ) ).
:- pred ps_mdec_macro(io::di,io::uo) is det.
ps_mdec_macro(!IO) :-
    M=ps_mdec, rd(M,Cmd,!IO), Depth=(Cmd>>27) /\ 3, rd(M+4,WP,!IO),
    ( if Depth>=2 then
        ps_mdec_blk(0,164,Ok0,!IO), ps_mdec_blk(1,164,Ok1,!IO), ps_mdec_blk(2,100,Ok2,!IO),
        ps_mdec_blk(3,100,Ok3,!IO), ps_mdec_blk(4,100,Ok4,!IO), ps_mdec_blk(5,100,Ok5,!IO),
        ( if Ok0+Ok1+Ok2+Ok3+Ok4+Ok5=6 then
            ps_mdec_rgb(0,Cmd,!IO), wr(M+6,(if Depth=2 then 192 else 128),!IO), wr(M+7,0,!IO),
            rd(M+10,Done,!IO), wr(M+10,Done+1,!IO)
          else wr(M+6,0,!IO), wr(M+7,0,!IO), wr(M+5,WP,!IO) )
      else
        ps_mdec_blk(2,100,Ok,!IO),
        ( if Ok=1 then ps_mdec_grey(0,Cmd,!IO), wr(M+6,(if Depth=1 then 16 else 8),!IO), wr(M+7,0,!IO)
          else wr(M+6,0,!IO), wr(M+7,0,!IO), wr(M+5,WP,!IO) ) ),
    ps_mdec_pad(!IO).
% Padding codes after the last block are not a further macroblock.
:- pred ps_mdec_pad(io::di,io::uo) is det.
ps_mdec_pad(!IO) :-
    M=ps_mdec, rd(M+4,WP,!IO), rd(M+5,RP,!IO),
    ( if RP<WP then rd(ps_mdec_in+RP,C,!IO), (if C=0xfe00 then wr(M+5,RP+1,!IO), ps_mdec_pad(!IO) else true) else true ).
:- pred ps_mdec_code(int::in,int::out,int::out,io::di,io::uo) is det.
ps_mdec_code(Skip,C,Got,!IO) :-
    M=ps_mdec, rd(M+4,WP,!IO), rd(M+5,RP,!IO),
    ( if RP>=WP then C=0, Got=0
      else rd(ps_mdec_in+RP,C0,!IO), wr(M+5,RP+1,!IO),
           (if Skip=1,C0=0xfe00 then ps_mdec_code(Skip,C,Got,!IO) else C=C0, Got=1) ).
:- func ps_mdec_clamp(int) = int.
ps_mdec_clamp(V) = (if V< -0x400 then -0x400 else if V>0x3ff then 0x3ff else V).
% One block: the first code carries the quantiser scale and the DC term, each later one a run of
% zeros and a coefficient, in zigzag order; a run past the end closes the block.
:- pred ps_mdec_blk(int::in,int::in,int::out,io::di,io::uo) is det.
ps_mdec_blk(N,QT,Ok,!IO) :-
    M=ps_mdec, B=M+400+N*64, clear(B,B+64,!IO),
    ps_mdec_code(1,C,Got,!IO),
    ( if Got=0 then Ok=0
      else
        QS=(C>>10) /\ 63, rd(M+QT,Q0,!IO),
        wr(B,ps_mdec_clamp((if QS=0 then ps_s10(C)*2 else ps_s10(C)*Q0)) /\ 0xffffffff,!IO),
        ps_mdec_ac(B,QT,QS,0,!IO), ps_mdec_idct(B,!IO), Ok=1 ).
:- pred ps_mdec_ac(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_mdec_ac(B,QT,QS,K,!IO) :-
    ps_mdec_code(0,C,Got,!IO), K1=K+((C>>10) /\ 63)+1,
    ( if Got=1,K1=<63 then
        rd(ps_mdec+QT+K1,Q,!IO), rd(ps_mdec+292+K1,Zag,!IO),
        wr(B+(if QS=0 then K1 else Zag),ps_mdec_clamp((if QS=0 then ps_s10(C)*2 else (ps_s10(C)*Q*QS+4)//8)) /\ 0xffffffff,!IO),
        ps_mdec_ac(B,QT,QS,K1,!IO)
      else true ).
% Inverse DCT in two passes with the scale table the game loaded (entry [u*8+x] is the weight of
% frequency u at position x, 15 fraction bits).
:- pred ps_mdec_idct(int::in,io::di,io::uo) is det.
ps_mdec_idct(B,!IO) :- ps_mdec_pass1(B,0,!IO), ps_mdec_pass2(B,0,!IO).
:- pred ps_mdec_dot(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_mdec_dot(A,SA,S,K,Acc,Sum,!IO) :-
    ( if K<8 then
        rd(A+K*SA,X,!IO),
        ( if X=0 then ps_mdec_dot(A,SA,S,K+1,Acc,Sum,!IO)
          else rd(S+K*8,W,!IO), ps_mdec_dot(A,SA,S,K+1,Acc+signed(X,4)*signed(W,2),Sum,!IO) )
      else Sum=Acc ).
:- pred ps_mdec_pass1(int::in,int::in,io::di,io::uo) is det.
ps_mdec_pass1(B,I,!IO) :-
    ( if I<64 then
        ps_mdec_dot(B+(I /\ 56),1,ps_mdec+228+(I /\ 7),0,0,Sum,!IO), wr(ps_mdec+800+I,Sum /\ 0xffffffff,!IO),
        ps_mdec_pass1(B,I+1,!IO)
      else true ).
:- pred ps_mdec_pass2(int::in,int::in,io::di,io::uo) is det.
ps_mdec_pass2(B,I,!IO) :-
    ( if I<64 then
        ps_mdec_dot(ps_mdec+800+(I /\ 7),8,ps_mdec+228+(I>>3),0,0,Sum,!IO),
        R=(Sum+0x80000000)>>32,
        wr(B+I,(if R< -128 then -128 else if R>127 then 127 else R) /\ 0xffffffff,!IO),
        ps_mdec_pass2(B,I+1,!IO)
      else true ).
:- func ps_mdec_c8(int) = int.
ps_mdec_c8(V) = (if V< -128 then -128 else if V>127 then 127 else V).
:- pred ps_mdec_rgb(int::in,int::in,io::di,io::uo) is det.
ps_mdec_rgb(I,Cmd,!IO) :-
    ( if I<256 then
        M=ps_mdec, PX=I /\ 15, PY=I>>4,
        rd(M+400+(2+(PY>>3)*2+(PX>>3))*64+(PY /\ 7)*8+(PX /\ 7),Y0,!IO),
        rd(M+400+(PY>>1)*8+(PX>>1),Cr0,!IO), rd(M+464+(PY>>1)*8+(PX>>1),Cb0,!IO),
        Y=signed(Y0,4), Cr=signed(Cr0,4), Cb=signed(Cb0,4),
        R=ps_mdec_c8(Y+((359*Cr+128)>>8)), Gc=ps_mdec_c8(Y+((128-88*Cb-183*Cr)>>8)), B=ps_mdec_c8(Y+((454*Cb+128)>>8)),
        X=(if (Cmd /\ 0x04000000)\=0 then 0 else 128),
        wr(M+900+I,((R+X) /\ 255) \/ (((Gc+X) /\ 255)<<8) \/ (((B+X) /\ 255)<<16),!IO),
        ps_mdec_rgb(I+1,Cmd,!IO)
      else true ).
:- pred ps_mdec_grey(int::in,int::in,io::di,io::uo) is det.
ps_mdec_grey(I,Cmd,!IO) :-
    ( if I<64 then
        M=ps_mdec, rd(M+528+I,Y0,!IO),
        wr(M+900+I,(ps_mdec_c8(signed(Y0,4))+(if (Cmd /\ 0x04000000)\=0 then 0 else 128)) /\ 255,!IO),
        ps_mdec_grey(I+1,Cmd,!IO)
      else true ).
:- pred ps_mdec_word(int::in,int::out,io::di,io::uo) is det.
ps_mdec_word(N,V,!IO) :-
    M=ps_mdec, rd(M,Cmd,!IO), Depth=(Cmd>>27) /\ 3, Top=(if (Cmd /\ 0x02000000)\=0 then 0x8000 else 0),
    ( if Depth=2 then
        K=N*4, rd(M+900+K//3,P0,!IO), rd(M+900+(K+1)//3,P1,!IO), rd(M+900+(K+2)//3,P2,!IO), rd(M+900+(K+3)//3,P3,!IO),
        V=((P0>>((K rem 3)*8)) /\ 255) \/ (((P1>>(((K+1) rem 3)*8)) /\ 255)<<8)
          \/ (((P2>>(((K+2) rem 3)*8)) /\ 255)<<16) \/ (((P3>>(((K+3) rem 3)*8)) /\ 255)<<24)
      else if Depth=3 then
        rd(M+900+N*2,P0,!IO), rd(M+901+N*2,P1,!IO), V=(ps_c15(P0) \/ Top) \/ ((ps_c15(P1) \/ Top)<<16)
      else if Depth=1 then
        rd(M+900+N*4,P0,!IO), rd(M+901+N*4,P1,!IO), rd(M+902+N*4,P2,!IO), rd(M+903+N*4,P3,!IO),
        V=P0 \/ (P1<<8) \/ (P2<<16) \/ (P3<<24)
      else ps_mdec_nib(N*8,0,0,V,!IO) ).
:- pred ps_mdec_nib(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_mdec_nib(A,K,Acc,V,!IO) :-
    (if K<8 then rd(ps_mdec+900+A+K,P,!IO), ps_mdec_nib(A,K+1,Acc \/ ((P>>4)<<(K*4)),V,!IO) else V=Acc).
% Zigzag order: where the K-th coefficient of the stream sits in the block.
:- pred ps_mdec_zz(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_mdec_zz(K,R,C,Up,!IO) :-
    ( if K<64 then
        wr(ps_mdec+292+K,R*8+C,!IO),
        ( if Up=1 then (if C=7 then ps_mdec_zz(K+1,R+1,C,0,!IO) else if R=0 then ps_mdec_zz(K+1,R,C+1,0,!IO) else ps_mdec_zz(K+1,R-1,C+1,1,!IO))
          else (if R=7 then ps_mdec_zz(K+1,R,C+1,1,!IO) else if C=0 then ps_mdec_zz(K+1,R+1,C,1,!IO) else ps_mdec_zz(K+1,R+1,C-1,0,!IO)) )
      else true ).
:- pred ps_dma_mdec_in(int::in,int::in,int::in,io::di,io::uo) is det.
ps_dma_mdec_in(A,N,Step,!IO) :-
    (if N>0 then rd(ps_ram+((A /\ 0x1ffffc)>>2),W,!IO), ps_mdec_w(W,!IO), ps_dma_mdec_in((A+Step) /\ 0xfffffc,N-1,Step,!IO) else true).
:- pred ps_dma_mdec_out(int::in,int::in,int::in,io::di,io::uo) is det.
ps_dma_mdec_out(A,N,Step,!IO) :-
    (if N>0 then ps_mdec_r(W,!IO), wr(ps_ram+((A /\ 0x1ffffc)>>2),W,!IO), ps_dma_mdec_out((A+Step) /\ 0xfffffc,N-1,Step,!IO) else true).

% ---- sound processor (SPU) ----------------------------------------------------
% 24 voices play 4-bit ADPCM from 512 KB of sound RAM (one 16-bit word per cell at ps_spu), each
% with its own pitch, envelope and stereo volume, 44100 times a second. Every voice keeps reading its
% data even when silent, and reaching the interrupt address raises interrupt 9. Audio streamed from
% the disc is mixed in. Samples are interpolated over four points with the chip's own weights. Reverb is
% not implemented.
% ps_spr holds the registers as 16-bit values (index = offset from 0x1F801C00 / 2); ps_spv the
% voices, sixteen cells each: +0 address of the block being played, +1 next sample in it, +2 pitch
% counter, +3/+4 the last two decoded samples, +5 envelope phase (1 attack, 2 decay, 3 sustain, 4
% release), +6 envelope level, +7 envelope wait, +8..+11 the four samples being interpolated (newest first), +14 last
% output, +15 header of the block. ps_sps: +0 voices that reached their end, +1 transfer address,
% +2 interrupt raised, +3 resampling phase, +4..7 previous and current output, +8 samples made,
% +9/+10 noise level and timer, +12 streamed-audio read position, +13 its write position, +14 its
% step per sample (16.16), +15 fraction, +16..19 its decoder history. ps_xa holds 16384 stereo samples.
:- func ps_spr = int.
ps_spr = ps+3100.
:- func ps_spv = int.
ps_spv = ps+2700.
:- func ps_sps = int.
ps_sps = ps+3400.
:- func ps_xa = int.
ps_xa = 0x530000.
:- func ps_clamp16(int) = int.
ps_clamp16(V) = (if V< -32768 then -32768 else if V>32767 then 32767 else V).
:- func ps_spu_f0(int) = int.
ps_spu_f0(F) = (if F=1 then 60 else if F=2 then 115 else if F=3 then 98 else if F=4 then 122 else 0).
:- func ps_spu_f1(int) = int.
ps_spu_f1(F) = (if F=2 then -52 else if F=3 then -55 else if F=4 then -60 else 0).
% A volume register: a fixed level is 15 bits, signed, worth twice its value. Sweeps are played at
% full level.
:- func ps_spu_vol(int) = int.
ps_spu_vol(V) = (if (V /\ 0x8000)=0 then (((V /\ 0x7fff) `xor` 0x4000)-0x4000)*2 else 0x7ffe).
:- pred ps_spu_w(int::in,int::in,int::in,io::di,io::uo) is det.
ps_spu_w(P,S,V,!IO) :-
    I=(P-0x1f801c00)>>1,
    ( if S=4 then ps_spu_reg(I,V /\ 0xffff,!IO), ps_spu_reg(I+1,(V>>16) /\ 0xffff,!IO)
      else if S=2 then ps_spu_reg(I,V /\ 0xffff,!IO)
      else rd(ps_spr+I,Old,!IO), Sh=(P /\ 1)*8, ps_spu_reg(I,(Old /\ (0xffff `xor` (255<<Sh))) \/ ((V /\ 255)<<Sh),!IO) ).
:- pred ps_spu_reg(int::in,int::in,io::di,io::uo) is det.
ps_spu_reg(I,V,!IO) :-
    ( if I>=0x100 then true
      else
        wr(ps_spr+I,V,!IO),
        ( if I<0xc0 then (if (I /\ 7)=6 then wr(ps_spv+(I>>3)*16+6,V /\ 0x7fff,!IO) else true)
          else if I=0xc4 then ps_spu_key(0,0,V,1,!IO)
          else if I=0xc5 then ps_spu_key(0,16,V /\ 0xff,1,!IO)
          else if I=0xc6 then ps_spu_key(0,0,V,0,!IO)
          else if I=0xc7 then ps_spu_key(0,16,V /\ 0xff,0,!IO)
          else if I=0xd3 then wr(ps_sps+1,V*8,!IO)
          else if I=0xd4 then rd(ps_sps+1,A,!IO), ps_spu_ram_w(A,V,!IO), wr(ps_sps+1,(A+2) /\ 0x7ffff,!IO)
          else if I=0xd5 then (if (V /\ 0x40)=0 then wr(ps_sps+2,0,!IO) else true)
          else true ) ).
:- pred ps_spu_r16(int::in,int::out,io::di,io::uo) is det.
ps_spu_r16(I,V,!IO) :-
    ( if I>=0x100 then V=0
      else if I<0xc0,(I /\ 7)=6 then rd(ps_spv+(I>>3)*16+6,V,!IO)
      else if I=0xce then rd(ps_sps,E,!IO), V=E /\ 0xffff
      else if I=0xcf then rd(ps_sps,E,!IO), V=(E>>16) /\ 0xff
      else if I=0xd7 then
        rd(ps_spr+0xd5,Cnt,!IO), rd(ps_sps+2,Irq,!IO), rd(ps_sps+8,Ticks,!IO), Mode=(Cnt>>4) /\ 3,
        V=(Cnt /\ 0x3f) \/ (Irq<<6) \/ (((Cnt>>5) /\ 1)<<7) \/ ((if Mode=2 then 1 else 0)<<8)
          \/ ((if Mode=3 then 1 else 0)<<9) \/ (((Ticks>>9) /\ 1)<<11)
      else if I=0xdc then rd(ps_spr+0xc0,V,!IO)
      else if I=0xdd then rd(ps_spr+0xc1,V,!IO)
      else rd(ps_spr+I,V,!IO) ).
% Key on: the voice starts again from its start address with a silent envelope. Key off: release.
:- pred ps_spu_key(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_spu_key(B,N0,Bits,On,!IO) :-
    ( if B<16 then
        ( if ((Bits>>B) /\ 1)=1 then
            N=N0+B, V=ps_spv+N*16,
            ( if N>=24 then true
              else if On=1 then
                rd(ps_spr+N*8+3,Start,!IO), wr(V,(Start*8) /\ 0x7ffff,!IO), clear(V+1,V+12,!IO), wr(V+5,1,!IO),
                wr(ps_spr+N*8+7,Start,!IO), rd(ps_sps,E,!IO), wr(ps_sps,E /\ (0xffffff `xor` (1<<N)),!IO)
              else wr(V+5,4,!IO), wr(V+7,0,!IO) )
          else true ),
        ps_spu_key(B+1,N0,Bits,On,!IO)
      else true ).
:- pred ps_spu_irq_at(int::in,io::di,io::uo) is det.
ps_spu_irq_at(A,!IO) :-
    rd(ps_spr+0xd2,Irq,!IO), rd(ps_spr+0xd5,Cnt,!IO), rd(ps_sps+2,Flag,!IO),
    (if (Cnt /\ 0x40)\=0,(A>>3)=Irq,Flag=0 then wr(ps_sps+2,1,!IO), ps_irq(9,!IO) else true).
:- pred ps_spu_ram_w(int::in,int::in,io::di,io::uo) is det.
ps_spu_ram_w(A,V,!IO) :- wr(ps_spu+((A>>1) /\ 0x3ffff),V /\ 0xffff,!IO), ps_spu_irq_at(A,!IO).
:- pred ps_dma_spu(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_dma_spu(A,N,Step,Out,!IO) :-
    ( if N>0 then
        rd(ps_sps+1,T,!IO), M=ps_ram+((A /\ 0x1ffffc)>>2),
        ( if Out=1 then rd(M,W,!IO), ps_spu_ram_w(T,W /\ 0xffff,!IO), ps_spu_ram_w((T+2) /\ 0x7ffff,W>>16,!IO)
          else rd(ps_spu+((T>>1) /\ 0x3ffff),Lo,!IO), rd(ps_spu+(((T+2)>>1) /\ 0x3ffff),Hi,!IO), wr(M,Lo \/ (Hi<<16),!IO) ),
        wr(ps_sps+1,(T+4) /\ 0x7ffff,!IO),
        ps_dma_spu((A+Step) /\ 0xfffffc,N-1,Step,Out,!IO)
      else true ).
% The next sample of a voice. A block is 16 bytes: shift and filter, flags (1 last block, 2 repeat
% rather than stop, 4 the loop starts here), then 28 four-bit samples.
:- pred ps_spu_next(int::in,io::di,io::uo) is det.
ps_spu_next(N,!IO) :-
    V=ps_spv+N*16, rd(V,Addr,!IO), rd(V+1,Idx,!IO),
    ( if Idx=0 then
        rd(ps_spu+((Addr>>1) /\ 0x3ffff),H,!IO), wr(V+15,H,!IO), ps_spu_irq_at(Addr,!IO),
        (if (H /\ 0x400)\=0 then wr(ps_spr+N*8+7,Addr>>3,!IO) else true)
      else rd(V+15,H,!IO), (if Idx=12 then ps_spu_irq_at(Addr+8,!IO) else true) ),
    rd(V+5,Ph,!IO), rd(V+6,Lv,!IO),
    ( if Ph=4,Lv=0 then true
      else
        rd(ps_spu+(((Addr+2+(Idx>>1))>>1) /\ 0x3ffff),W,!IO),
        Nib=(W>>((((Idx>>1) /\ 1)*8)+((Idx /\ 1)*4))) /\ 15,
        Sh0=H /\ 15, Sh=(if Sh0>12 then 9 else Sh0), F=(H>>4) /\ 7,
        rd(V+3,A1,!IO), rd(V+4,A2,!IO),
        S=ps_clamp16((((Nib `xor` 8)-8)*4096>>Sh)+((signed(A1,4)*ps_spu_f0(F)+signed(A2,4)*ps_spu_f1(F)+32)>>6)),
        wr(V+4,A1,!IO), wr(V+3,S /\ 0xffffffff,!IO),
        rd(V+8,P0,!IO), rd(V+9,P1,!IO), rd(V+10,P2,!IO), wr(V+11,P2,!IO), wr(V+10,P1,!IO), wr(V+9,P0,!IO), wr(V+8,S /\ 0xffffffff,!IO) ),
    ( if Idx<27 then wr(V+1,Idx+1,!IO)
      else
        wr(V+1,0,!IO),
        ( if (H /\ 0x100)\=0 then
            rd(ps_sps,E,!IO), wr(ps_sps,E \/ (1<<N),!IO), rd(ps_spr+N*8+7,Rep,!IO), wr(V,(Rep*8) /\ 0x7ffff,!IO),
            (if (H /\ 0x200)=0 then wr(V+5,4,!IO), wr(V+6,0,!IO) else true)
          else wr(V,(Addr+16) /\ 0x7ffff,!IO) ) ).
:- pred ps_spu_advance(int::in,int::in,io::di,io::uo) is det.
ps_spu_advance(N,K,!IO) :- (if K>0 then ps_spu_next(N,!IO), ps_spu_advance(N,K-1,!IO) else true).
% Envelope: each phase has a shift and a step; the level moves by step<<(11-shift) every
% 1<<(shift-11) samples. Exponential rises slow down above 0x6000, exponential falls scale with level.
:- pred ps_spu_env(int::in,int::out,io::di,io::uo) is det.
ps_spu_env(N,Lv,!IO) :-
    V=ps_spv+N*16, R=ps_spr+N*8, rd(V+5,Ph,!IO), rd(V+6,Lv0,!IO), rd(V+7,W,!IO), rd(R+4,Lo,!IO), rd(R+5,Hi,!IO),
    ( if Ph=1 then Exp=(Lo>>15) /\ 1, Dec=0, Sh=(Lo>>10) /\ 31, St=7-((Lo>>8) /\ 3)
      else if Ph=2 then Exp=1, Dec=1, Sh=(Lo>>4) /\ 15, St= -8
      else if Ph=3 then
        Exp=(Hi>>15) /\ 1, Dec=(Hi>>14) /\ 1, Sh=(Hi>>8) /\ 31,
        St=(if Dec=0 then 7-((Hi>>6) /\ 3) else ((Hi>>6) /\ 3)-8)
      else Exp=(Hi>>5) /\ 1, Dec=1, Sh=Hi /\ 31, St= -8 ),
    Cyc0=(if Sh>11 then 1<<(Sh-11) else 1), StV0=(if Sh<11 then St*(1<<(11-Sh)) else St),
    Cyc=(if Exp=1,Dec=0,Lv0>0x6000 then Cyc0*4 else Cyc0),
    StV=(if Exp=1,Dec=1 then (StV0*Lv0)>>15 else StV0),
    ( if W+1>=Cyc then
        Lv=int.max(0,int.min(0x7fff,Lv0+StV)), wr(V+7,0,!IO), wr(V+6,Lv,!IO),
        ( if Ph=1,Lv>=0x7fff then wr(V+5,2,!IO)
          else if Ph=2,Lv=<((Lo /\ 15)+1)*0x800 then wr(V+5,3,!IO)
          else true )
      else wr(V+7,W+1,!IO), Lv=Lv0 ).
:- func ps_gauss(int) = int.
:- pragma foreign_proc("C", ps_gauss(I::in) = (V::out),
    [will_not_call_mercury,promise_pure,thread_safe], "V = md_gauss[I & 511];").
:- pred ps_spu_voice(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_spu_voice(N,Pm,No,Prev,Out,!IO) :-
    V=ps_spv+N*16, rd(ps_spr+N*8+2,Pitch,!IO), rd(V+2,Cnt0,!IO),
    Step0=(if N>0,((Pm>>N) /\ 1)=1 then ((Pitch*(Prev+0x8000))>>15) /\ 0xffff else Pitch),
    Cnt=Cnt0+int.min(Step0,0x3fff),
    ps_spu_advance(N,Cnt>>12,!IO), wr(V+2,Cnt /\ 0xfff,!IO),
    ps_spu_env(N,Lv,!IO),
    ( if Lv=0 then Out=0
      else if ((No>>N) /\ 1)=1 then rd(ps_sps+9,NL,!IO), Out=(signed(NL,2)*Lv)>>15
      else
        % four-point interpolation over the last four decoded samples, weighted from the chip's table
        rd(V+8,P0,!IO), rd(V+9,P1,!IO), rd(V+10,P2,!IO), rd(V+11,P3,!IO), I=(Cnt>>4) /\ 255,
        Mid=((ps_gauss(255-I)*signed(P3,4))>>15)+((ps_gauss(511-I)*signed(P2,4))>>15)
            +((ps_gauss(256+I)*signed(P1,4))>>15)+((ps_gauss(I)*signed(P0,4))>>15),
        Out=(Mid*Lv)>>15 ),
    wr(V+14,Out /\ 0xffffffff,!IO).
:- pred ps_spu_voices(int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ps_spu_voices(N,Pm,No,Prev,AL,AR,L,R,!IO) :-
    ( if N<24 then
        ps_spu_voice(N,Pm,No,Prev,Out,!IO),
        ( if Out=0 then ps_spu_voices(N+1,Pm,No,0,AL,AR,L,R,!IO)
          else rd(ps_spr+N*8,VL,!IO), rd(ps_spr+N*8+1,VR,!IO),
               ps_spu_voices(N+1,Pm,No,Out,AL+((Out*ps_spu_vol(VL))>>15),AR+((Out*ps_spu_vol(VR))>>15),L,R,!IO) )
      else L=AL, R=AR ).
% One sample at 44.1 kHz: noise source, the voices, streamed disc audio, master volume.
:- pred ps_spu_tick(io::di,io::uo) is det.
ps_spu_tick(!IO) :-
    S=ps_sps, rd(ps_spr+0xd5,Cnt,!IO), rd(S+8,Ticks,!IO), wr(S+8,Ticks+1,!IO),
    rd(S+9,NL,!IO), rd(S+10,NT0,!IO),
    NT1=signed(NT0,4)-(4+((Cnt>>8) /\ 3)), NAdd=0x20000>>((Cnt>>10) /\ 15),
    ( if NT1<0 then
        Par=((NL>>15) `xor` (NL>>12) `xor` (NL>>11) `xor` (NL>>10) `xor` 1) /\ 1, wr(S+9,((NL<<1) \/ Par) /\ 0xffff,!IO),
        NT2=NT1+NAdd, wr(S+10,(if NT2<0 then NT2+NAdd else NT2) /\ 0xffffffff,!IO)
      else wr(S+10,NT1 /\ 0xffffffff,!IO) ),
    rd(ps_spr+0xc8,PmL,!IO), rd(ps_spr+0xc9,PmH,!IO), rd(ps_spr+0xca,NoL,!IO), rd(ps_spr+0xcb,NoH,!IO),
    ps_spu_voices(0,PmL \/ (PmH<<16),NoL \/ (NoH<<16),0,0,0,VL,VR,!IO),
    ps_xa_sample(XL,XR,!IO),
    % the disc audio is also recorded at the bottom of sound RAM, which games watch through the interrupt address
    Pos=(Ticks /\ 0x1ff)*2, wr(ps_spu+(Pos>>1),XL /\ 0xffff,!IO), wr(ps_spu+0x200+(Pos>>1),XR /\ 0xffff,!IO),
    ( if (Pos /\ 7)=0 then ps_spu_irq_at(Pos,!IO), ps_spu_irq_at(0x400+Pos,!IO), ps_spu_irq_at(0x800+Pos,!IO), ps_spu_irq_at(0xc00+Pos,!IO) else true ),
    rd(ps_spr+0xc0,ML,!IO), rd(ps_spr+0xc1,MR,!IO), rd(ps_spr+0xd8,CL,!IO), rd(ps_spr+0xd9,CR,!IO),
    On=(if (Cnt /\ 0xc000)=0xc000 then 1 else 0), Cd=Cnt /\ 1,
    L=ps_clamp16(VL*On+Cd*((XL*signed(CL,2))>>15)), R=ps_clamp16(VR*On+Cd*((XR*signed(CR,2))>>15)),
    rd(S+6,OL,!IO), rd(S+7,OR,!IO), wr(S+4,OL,!IO), wr(S+5,OR,!IO),
    wr(S+6,((L*ps_spu_vol(ML))>>15) /\ 0xffffffff,!IO), wr(S+7,((R*ps_spu_vol(MR))>>15) /\ 0xffffffff,!IO).
% One host sample (48 kHz): the chip makes 44100 samples for every 48000 the host takes.
:- pred ps_spu_out(int::out,int::out,io::di,io::uo) is det.
ps_spu_out(L,R,!IO) :-
    S=ps_sps, rd(S+3,Ph0,!IO),
    (if Ph0+44100>=48000 then ps_spu_tick(!IO), Ph=Ph0+44100-48000 else Ph=Ph0+44100),
    wr(S+3,Ph,!IO),
    rd(S+4,PL,!IO), rd(S+5,PR,!IO), rd(S+6,CL,!IO), rd(S+7,CR,!IO),
    L=signed(PL,4)+((signed(CL,4)-signed(PL,4))*Ph)//48000, R=signed(PR,4)+((signed(CR,4)-signed(PR,4))*Ph)//48000.
% Streamed audio (CD-XA): a sector holds 18 groups of eight 28-sample units, left and right units
% alternating when stereo, at 37800 or 18900 samples a second.
:- pred ps_xa_sector(int::in,io::di,io::uo) is det.
ps_xa_sector(LBA,!IO) :-
    S=ps_sps, Coding=raw_byte(LBA,19), rd(S+13,WP,!IO), rd(S+12,RP,!IO),
    ( if (Coding /\ 0x10)\=0 then true
      else
        wr(S+14,(if (Coding /\ 4)\=0 then 0x6db6 else 0xdb6d),!IO),
        (if WP-RP>12000 then wr(S+12,WP-4096,!IO) else true),
        ps_xa_groups(LBA,0,Coding /\ 1,WP,!IO),
        wr(S+13,WP+(if (Coding /\ 1)=1 then 2016 else 4032),!IO) ).
:- pred ps_xa_groups(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_xa_groups(LBA,Gi,Stereo,WP,!IO) :-
    ( if Gi<18 then
        Base=24+Gi*128,
        ( if Stereo=1 then
            ps_xa_unit(LBA,Base,0,0,WP,0,!IO), ps_xa_unit(LBA,Base,1,1,WP,0,!IO),
            ps_xa_unit(LBA,Base,2,0,WP+28,0,!IO), ps_xa_unit(LBA,Base,3,1,WP+28,0,!IO),
            ps_xa_unit(LBA,Base,4,0,WP+56,0,!IO), ps_xa_unit(LBA,Base,5,1,WP+56,0,!IO),
            ps_xa_unit(LBA,Base,6,0,WP+84,0,!IO), ps_xa_unit(LBA,Base,7,1,WP+84,0,!IO),
            ps_xa_groups(LBA,Gi+1,Stereo,WP+112,!IO)
          else
            ps_xa_mono(LBA,Base,0,WP,!IO), ps_xa_groups(LBA,Gi+1,Stereo,WP+224,!IO) )
      else true ).
:- pred ps_xa_mono(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_xa_mono(LBA,Base,U,WP,!IO) :- (if U<8 then ps_xa_unit(LBA,Base,U,2,WP+U*28,0,!IO), ps_xa_mono(LBA,Base,U+1,WP,!IO) else true).
:- pred ps_xa_unit(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_xa_unit(LBA,Base,U,Ch,WP,K,!IO) :-
    ( if K<28 then
        H=raw_byte(LBA,Base+4+U), Sh0=H /\ 15, Sh=(if Sh0>12 then 9 else Sh0), F=(H>>4) /\ 3,
        Nib=(raw_byte(LBA,Base+16+K*4+(U>>1))>>((U /\ 1)*4)) /\ 15,
        HC=ps_sps+16+(if Ch=1 then 2 else 0), rd(HC,A1,!IO), rd(HC+1,A2,!IO),
        Smp=ps_clamp16((((Nib `xor` 8)-8)*4096>>Sh)+((signed(A1,4)*ps_spu_f0(F)+signed(A2,4)*ps_spu_f1(F)+32)>>6)),
        wr(HC+1,A1,!IO), wr(HC,Smp /\ 0xffffffff,!IO),
        P=ps_xa+((WP+K) /\ 16383)*2,
        ( if Ch=0 then wr(P,Smp /\ 0xffffffff,!IO)
          else if Ch=1 then wr(P+1,Smp /\ 0xffffffff,!IO)
          else wr(P,Smp /\ 0xffffffff,!IO), wr(P+1,Smp /\ 0xffffffff,!IO) ),
        ps_xa_unit(LBA,Base,U,Ch,WP,K+1,!IO)
      else true ).
:- pred ps_xa_sample(int::out,int::out,io::di,io::uo) is det.
ps_xa_sample(L,R,!IO) :-
    S=ps_sps, rd(S+12,RP,!IO), rd(S+13,WP,!IO), rd(S+14,Step,!IO), rd(S+15,Fr,!IO), rd(ps_cd+75,Mute,!IO),
    ( if RP+1<WP then
        P=ps_xa+(RP /\ 16383)*2, P2=ps_xa+((RP+1) /\ 16383)*2,
        rd(P,L0,!IO), rd(P+1,R0,!IO), rd(P2,L1,!IO), rd(P2+1,R1,!IO),
        L=(1-Mute)*(signed(L0,4)+(((signed(L1,4)-signed(L0,4))*Fr)>>16)),
        R=(1-Mute)*(signed(R0,4)+(((signed(R1,4)-signed(R0,4))*Fr)>>16)),
        wr(S+15,(Fr+Step) /\ 0xffff,!IO), wr(S+12,RP+((Fr+Step)>>16),!IO)
      else L=0, R=0 ).

% ---- timers -----------------------------------------------------------------
% Three 16-bit counters. Mode bits: 0 synchronise with blanking (bits 1-2 say how), 3 wrap at the
% target instead of 0xFFFF, 4/5 interrupt at the target / at 0xFFFF, 6 repeat, 7 toggle the request
% line instead of pulsing it, 8-9 clock source, 10 request line (low when asking), 11/12 reached the
% target / 0xFFFF since the mode was last read.
:- func ps_tm(int) = int.
ps_tm(N) = ps+140+N*8.
:- pred ps_timer_r(int::in,int::in,int::out,io::di,io::uo) is det.
ps_timer_r(N,R,V,!IO) :-
    T=ps_tm(N),
    ( if N>2 then V=0
      else if R=0 then rd(T,V,!IO)
      else if R=1 then rd(T+1,V,!IO), wr(T+1,V /\ 0xe7ff,!IO)
      else if R=2 then rd(T+2,V,!IO)
      else V=0 ).
:- pred ps_timer_w(int::in,int::in,int::in,io::di,io::uo) is det.
ps_timer_w(N,R,V,!IO) :-
    T=ps_tm(N),
    ( if N>2 then true
      else if R=0 then wr(T,V,!IO)
      else if R=1 then
        wr(T+1,(V /\ 0x3ff) \/ 0x400,!IO), wr(T,0,!IO), wr(T+3,0,!IO), wr(T+4,0,!IO),
        wr(T+5,(if (V /\ 7)=7 then 1 else 0),!IO)
      else if R=2 then wr(T+2,V,!IO)
      else true ).
% Count Add ticks on timer N, noting the target and 0xFFFF as they are passed.
:- pred ps_timer_add(int::in,int::in,io::di,io::uo) is det.
ps_timer_add(N,Add,!IO) :-
    ( if Add>0 then
        T=ps_tm(N), rd(T,V0,!IO), rd(T+1,M,!IO), rd(T+2,Tg,!IO),
        Lap=(if (M /\ 8)\=0,V0=<Tg then Tg+1 else 0x10000), New=V0+Add,
        ( if New<Lap then
            V=New, HitT=(if V0<Tg,Tg=<New then 1 else 0), HitF=(if V0<0xffff,New>=0xffff then 1 else 0)
          else
            Per=(if (M /\ 8)\=0 then Tg+1 else 0x10000), Rest=New-Lap, V=Rest rem Per,
            HitT=(if (V0<Tg ; Rest>=Tg) then 1 else 0),
            HitF=(if (V0<0xffff,Lap=0x10000 ; V0<0xffff,Tg=0xffff ; Per=0x10000,Rest>=0xffff) then 1 else 0) ),
        wr(T,V,!IO),
        M1=M \/ (HitT<<11) \/ (HitF<<12),
        ( if (HitT=1,(M /\ 0x10)\=0 ; HitF=1,(M /\ 0x20)\=0) then
            rd(T+4,Spent,!IO),
            ( if (M /\ 0x40)=0,Spent=1 then wr(T+1,M1,!IO)
              else if (M /\ 0x80)=0 then wr(T+4,1,!IO), wr(T+1,M1,!IO), ps_irq(4+N,!IO)
              else M2=M1 `xor` 0x400, wr(T+4,1,!IO), wr(T+1,M2,!IO),
                   (if (M2 /\ 0x400)=0 then ps_irq(4+N,!IO) else true) )
          else wr(T+1,M1,!IO) )
      else true ).
% Clk system clocks have passed on display line Y. Timer 0 counts the system or the dot clock, timer 1
% the system clock or display lines, timer 2 the system clock or an eighth of it.
:- pred ps_timers(int::in,int::in,io::di,io::uo) is det.
ps_timers(Clk,Y,!IO) :-
    ps_dma_tick(0,Clk,!IO),
    T0=ps_tm(0), T1=ps_tm(1), T2=ps_tm(2),
    rd(T0+1,M0,!IO), rd(T1+1,M1,!IO), rd(T2+1,M2,!IO),
    Sy0=(if (M0 /\ 1)=0 then -1 else (M0>>1) /\ 3), rd(T0+5,W0,!IO),
    ( if (Sy0=2 ; Sy0=3,W0=1) then true
      else if (M0 /\ 0x100)\=0 then
        % dot clock: eleven sevenths of the system clock, divided by the display mode's dot divider
        Div=7*ps_dot_div, rd(T0+3,Rem,!IO), Acc=Rem+Clk*11, wr(T0+3,Acc rem Div,!IO), ps_timer_add(0,Acc//Div,!IO)
      else ps_timer_add(0,Clk,!IO) ),
    Sy1=(if (M1 /\ 1)=0 then -1 else (M1>>1) /\ 3), rd(T1+5,W1,!IO),
    ( if (Sy1=0,Y>=240 ; Sy1=2,Y<240 ; Sy1=3,W1=1 ; (M1 /\ 0x100)\=0) then true
      else ps_timer_add(1,Clk,!IO) ),
    ( if (M2 /\ 1)\=0,(((M2>>1) /\ 3)=0 ; ((M2>>1) /\ 3)=3) then true
      else if (M2 /\ 0x200)\=0 then rd(T2+3,Rem2,!IO), Acc2=Rem2+Clk, wr(T2+3,Acc2 /\ 7,!IO), ps_timer_add(2,Acc2>>3,!IO)
      else ps_timer_add(2,Clk,!IO) ).
:- func ps_dot_div = int.
ps_dot_div = 8.
% End of display line Y: horizontal blanking, and vertical blanking after the last picture line.
:- pred ps_hblank(int::in,io::di,io::uo) is det.
ps_hblank(Y,!IO) :-
    T0=ps_tm(0), T1=ps_tm(1), rd(T0+1,M0,!IO), rd(T1+1,M1,!IO),
    Sy0=(if (M0 /\ 1)=0 then -1 else (M0>>1) /\ 3),
    (if (Sy0=1 ; Sy0=2) then wr(T0,0,!IO) else if Sy0=3 then wr(T0+5,0,!IO) else true),
    Sy1=(if (M1 /\ 1)=0 then -1 else (M1>>1) /\ 3), rd(T1+5,W1,!IO),
    ( if (M1 /\ 0x100)\=0, not (Sy1=0,Y>=240 ; Sy1=2,Y<240 ; Sy1=3,W1=1) then ps_timer_add(1,1,!IO) else true ),
    rd(ps_gpu+18,DM,!IO),
    % audio-track playback is audible while the drive plays, is not muted and the sound chip lets it in
    rd(ps_cd+49,CdAct,!IO), rd(ps_cd+75,CdMute,!IO), rd(ps_spr+0xd5,SpuCnt,!IO),
    wr(sat+50,(if CdAct=2,CdMute=0,(SpuCnt /\ 1)\=0 then 1 else 0),!IO),
    ( if Y=(if (DM /\ 8)\=0 then 287 else 239) then
        (if (Sy1=1 ; Sy1=2) then wr(T1,0,!IO) else if Sy1=3 then wr(T1+5,0,!IO) else true),
        ps_gpu_show(!IO), ps_irq(0,!IO)
      else true ).

% ---- CPU --------------------------------------------------------------------
:- pred ps_run(int::in,io::di,io::uo) is det.
ps_run(N,!IO) :-
    % the instruction clock at the end of this slice; a slice boundary lets the timers and other hardware move
    rd(ps_idle+5,End,!IO), wr(ps_idle+5,End+N,!IO), rd(ps_idle+3,St,!IO), (if St=0 then wr(ps_idle+3,1,!IO) else true),
    ps_slice(N,!IO).
:- pred ps_slice(int::in,io::di,io::uo) is det.
ps_slice(N,!IO) :-
    ( if N>0 then rd(ps+41,Halt,!IO), (if Halt=0 then ps_step(N,N1,!IO), ps_slice(N1,!IO) else true)
      else true ).
% Waiting loops. A program with nothing to do until the next interrupt goes round a loop that changes
% nothing. When a backward branch is taken twice with every register the same, and between the two
% nothing was written that changed memory, no hardware register was written or read with an effect
% and no exception, interrupt, BIOS call or coprocessor instruction came by, every further pass in
% this slice would do the same again: whole passes are then left out, as many as fit in what is left
% of the slice, and the rest runs as usual. What the machine holds afterwards is exactly what running
% them would have left (only the diagnostic counters of register reads differ).
% Cells at ps_idle: +0 passes of backward branches still to ignore before the next look, +1 the switch
% (the host sets it), +2 the branch's address, +3 state since the registers were kept (0 nothing
% changed, 1 a slice boundary passed, 2 a store changed memory, 3 something else happened), +4 the instruction clock when they were
% kept, +5 the clock at the end of the current slice, +6 looks in a row that found a change, +7 set
% by a backward branch that was taken, +8 instructions left out so far, +9 the word a store last
% changed, +10.. the registers kept.
:- func ps_idle = int.
ps_idle = ps+3590.
:- pred ps_idle_keep(int::in,io::di,io::uo) is det.
ps_idle_keep(K,!IO) :- (if K<38 then rd(ps+K,V,!IO), wr(ps_idle+10+K,V,!IO), ps_idle_keep(K+1,!IO) else true).
:- pred ps_idle_same(int::in,int::out,io::di,io::uo) is det.
ps_idle_same(K,Same,!IO) :-
    ( if K<38 then rd(ps+K,V,!IO), rd(ps_idle+10+K,W,!IO), (if V=W then ps_idle_same(K+1,Same,!IO) else Same=0)
      else Same=1 ).
% At a backward branch that was taken, with R instructions of the slice left after it.
:- pred ps_idle_look(int::in,int::in,int::out,io::di,io::uo) is det.
ps_idle_look(PC,R,R1,!IO) :-
    I=ps_idle, rd(I,Wait,!IO),
    ( if Wait>0 then wr(I,Wait-1,!IO), R1=R
      else
        rd(I+2,Head,!IO), rd(I+3,St,!IO), rd(I+5,End,!IO), Now=End-R,
        ( if Head=PC,St<3 then ps_idle_same(0,Same,!IO) else Same=0 ),
        ( if Same=1,St=2 then ps_count_loop(PC,R,Skip2,!IO) else Skip2=0 ),
        ( if Skip2>0 then R1=R-Skip2, wr(I+6,0,!IO), rd(I+8,Left2,!IO), wr(I+8,Left2+Skip2,!IO)
          else if Same=1,St=0 then
            rd(I+4,Then,!IO), L=Now-Then,
            ( if L>0 then Skip=(R//L)*L, R1=R-Skip, wr(I+4,Now+Skip,!IO), wr(I+6,0,!IO), rd(I+8,Left,!IO), wr(I+8,Left+Skip,!IO)
              else R1=R )
          else if Same=1,St=1 then
            % the same loop, the same registers, across a slice boundary: start counting passes from here
            wr(I+3,0,!IO), wr(I+4,Now,!IO), R1=R
          else
            % not a waiting loop so far: keep the registers and look again later, less often each time
            rd(I+6,Fails,!IO), F1=(if Head=PC then int.min(Fails+1,8) else 0), wr(I+6,F1,!IO),
            wr(I,(1<<F1)-1,!IO), wr(I+2,PC,!IO), wr(I+3,0,!IO), wr(I+4,Now,!IO), ps_idle_keep(0,!IO), R1=R ) ).
% Counting loops. A wait that also counts its passes in one word of memory (a timeout) is not a loop
% that changes nothing, but what it does can still be worked out. One pass is followed through here
% without being run: every value is carried as a number plus so many times the counting word, from the
% branch's delay slot round to the branch again. The pass qualifies if it ends at the same branch with
% every register back at its value and free of the word, the word itself moved by a fixed step, nothing
% else in memory changed, and nothing met that this cannot follow (calls, hardware registers,
% multiplies, byte stores, comparisons other than equality on a value that depends on the word).
% Passes then repeat until an equality test on the counting value comes true or stops being true, and
% how many passes away that is follows from the step. That many, or as many as fit in the slice, are
% left out and the word is moved on accordingly.
% Cells at ps_sim: +R value and +32+R weight of register R, +64.. up to eight words stored (cell,
% value, weight), +88 how many, +89..91 a load on its way (register, value, weight), +92.. up to four
% equality tests on counting values (difference, weight), +100 how many.
:- func ps_sim = int.
ps_sim = ps_idle+50.
:- pred ps_sim_init(int::in,io::di,io::uo) is det.
ps_sim_init(K,!IO) :- (if K<32 then rd(ps+K,V,!IO), wr(ps_sim+K,V,!IO), wr(ps_sim+32+K,0,!IO), ps_sim_init(K+1,!IO) else true).
:- pred ps_sim_set(int::in,int::in,int::in,io::di,io::uo) is det.
ps_sim_set(R,C,A,!IO) :- (if R=0 then true else wr(ps_sim+R,C /\ 0xffffffff,!IO), wr(ps_sim+32+R,A /\ 0xffffffff,!IO)).
% The memory cell an address stands for, or -1 when it is not plain memory.
:- func ps_sim_cell(int) = int.
ps_sim_cell(Ad) = (if (Ad /\ 3)\=0 then -1 else if P<0x00800000 then ps_ram+((P /\ 0x1ffffc)>>2)
    else if P>=0x1f800000,P<0x1f800400 then ps_pad+((P /\ 0x3fc)>>2) else -1) :- P=Ad /\ 0x1fffffff.
:- pred ps_sim_mem(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ps_sim_mem(K,Cell,Word,C,A,!IO) :-
    ( if K<0 then rd(Cell,C,!IO), A=(if Cell=Word then 1 else 0)
      else rd(ps_sim+64+3*K,Cl,!IO),
        ( if Cl=Cell then rd(ps_sim+65+3*K,C,!IO), rd(ps_sim+66+3*K,A0,!IO), A=signed(A0,4) else ps_sim_mem(K-1,Cell,Word,C,A,!IO) ) ).
% One instruction of the pass. Ok comes back 0 when it cannot be followed.
:- pred ps_sim_step(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_sim_step(PC,NPC,Branch,Word,N,Left,Len,!IO) :-
    Cell=ps_sim_cell(PC),
    ( if (Left=<0 ; Cell<0) then Len=0
      else
        rd(Cell,O,!IO), Op=O>>26, RS=(O>>21) /\ 31, RT=(O>>16) /\ 31, RD=(O>>11) /\ 31, Imm=O /\ 0xffff, SImm=signed(Imm,2),
        rd(ps_sim+RS,CA,!IO), rd(ps_sim+32+RS,AA0,!IO), AA=signed(AA0,4), rd(ps_sim+RT,CB,!IO), rd(ps_sim+32+RT,AB0,!IO), AB=signed(AB0,4),
        % a load on its way lands now, unless this is a load into the same register
        rd(ps_sim+89,LR,!IO),
        ( if LR=0 then true
          else wr(ps_sim+89,0,!IO),
            ( if Op>=32,Op=<38,RT=LR then true else rd(ps_sim+90,LC,!IO), rd(ps_sim+91,LA,!IO), ps_sim_set(LR,LC,signed(LA,4),!IO) ) ),
        Ad=(CA+SImm) /\ 0xffffffff, Next=(NPC+4) /\ 0xffffffff, Target=(PC+4+SImm*4) /\ 0xffffffff,
        ( if Op=0 then
            F=O /\ 63, SA=(O>>6) /\ 31, Plain=(if AA=0,AB=0 then 1 else 0),
            ( if (F=33 ; F=32) then ps_sim_set(RD,CA+CB,AA+AB,!IO), Ok=1, N1=Next
              else if (F=35 ; F=34) then ps_sim_set(RD,CA-CB,AA-AB,!IO), Ok=1, N1=Next
              else if F=37,RT=0 then ps_sim_set(RD,CA,AA,!IO), Ok=1, N1=Next
              else if F=37,RS=0 then ps_sim_set(RD,CB,AB,!IO), Ok=1, N1=Next
              else if Plain=0 then Ok=0, N1=Next
              else if F=0 then ps_sim_set(RD,CB<<SA,0,!IO), Ok=1, N1=Next
              else if F=2 then ps_sim_set(RD,CB>>SA,0,!IO), Ok=1, N1=Next
              else if F=3 then ps_sim_set(RD,signed(CB,4)>>SA,0,!IO), Ok=1, N1=Next
              else if F=36 then ps_sim_set(RD,CA /\ CB,0,!IO), Ok=1, N1=Next
              else if F=37 then ps_sim_set(RD,CA \/ CB,0,!IO), Ok=1, N1=Next
              else if F=38 then ps_sim_set(RD,CA `xor` CB,0,!IO), Ok=1, N1=Next
              else if F=39 then ps_sim_set(RD,(CA \/ CB) `xor` 0xffffffff,0,!IO), Ok=1, N1=Next
              else if F=42 then ps_sim_set(RD,(if signed(CA,4)<signed(CB,4) then 1 else 0),0,!IO), Ok=1, N1=Next
              else if F=43 then ps_sim_set(RD,(if CA<CB then 1 else 0),0,!IO), Ok=1, N1=Next
              else Ok=0, N1=Next )
          else if Op=2 then Ok=1, N1=((PC+4) /\ 0xf0000000) \/ ((O /\ 0x3ffffff)<<2)
          else if (Op=4 ; Op=5) then
            Eq=(if CA=CB then 1 else 0), Taken=(if Op=4 then Eq else 1-Eq), N1=(if Taken=1 then Target else Next),
            ( if AA=AB then Ok=1
              else rd(ps_sim+100,NT,!IO),
                ( if NT<4 then wr(ps_sim+92+2*NT,(CA-CB) /\ 0xffffffff,!IO), wr(ps_sim+93+2*NT,(AA-AB) /\ 0xffffffff,!IO), wr(ps_sim+100,NT+1,!IO), Ok=1
                  else Ok=0 ) )
          else if (Op=6 ; Op=7) then
            Ok=(if AA=0 then 1 else 0), Pos=(if signed(CA,4)>0 then 1 else 0), N1=(if (if Op=7 then Pos else 1-Pos)=1 then Target else Next)
          else if Op=1,(RT /\ 0x1e)=0 then
            Ok=(if AA=0 then 1 else 0), Neg=(if signed(CA,4)<0 then 1 else 0), N1=(if (if (RT /\ 1)=0 then Neg else 1-Neg)=1 then Target else Next)
          else if (Op=8 ; Op=9) then ps_sim_set(RT,CA+SImm,AA,!IO), Ok=1, N1=Next
          else if Op=15 then ps_sim_set(RT,Imm<<16,0,!IO), Ok=1, N1=Next
          else if Op>=10,Op=<14 then
            ( if AA\=0 then Ok=0
              else Ok=1, ps_sim_set(RT,(if Op=10 then (if signed(CA,4)<SImm then 1 else 0)
                  else if Op=11 then (if CA<(SImm /\ 0xffffffff) then 1 else 0)
                  else if Op=12 then CA /\ Imm else if Op=13 then CA \/ Imm else CA `xor` Imm),0,!IO) ),
            N1=Next
          else if Op=35 then
            MC=ps_sim_cell(Ad),
            ( if (AA\=0 ; MC<0 ; RT=0) then Ok=0
              else rd(ps_sim+88,NS,!IO), ps_sim_mem(NS-1,MC,Word,LC2,LA2,!IO),
                wr(ps_sim+89,RT,!IO), wr(ps_sim+90,LC2,!IO), wr(ps_sim+91,LA2 /\ 0xffffffff,!IO), Ok=1 ),
            N1=Next
          else if Op=43 then
            MC=ps_sim_cell(Ad), rd(ps_sim+88,NS,!IO),
            ( if (AA\=0 ; MC<0 ; NS>=8) then Ok=0
              else wr(ps_sim+64+3*NS,MC,!IO), wr(ps_sim+65+3*NS,CB,!IO), wr(ps_sim+66+3*NS,AB /\ 0xffffffff,!IO), wr(ps_sim+88,NS+1,!IO), Ok=1 ),
            N1=Next
          else Ok=0, N1=Next ),
        ( if Ok=0 then Len=0
          else if PC=Branch then
            % back at the branch that closes the loop: it has to be taken again
            (if N1\=Next then Len=N+1 else Len=0)
          else ps_sim_step(NPC,N1,Branch,Word,N+1,Left-1,Len,!IO) ) ).
% Every register back at its value and free of the counting word.
:- pred ps_sim_back(int::in,int::out,io::di,io::uo) is det.
ps_sim_back(K,Ok,!IO) :-
    ( if K<32 then rd(ps+K,V,!IO), rd(ps_sim+K,C,!IO), rd(ps_sim+32+K,A,!IO), (if V=C,A=0 then ps_sim_back(K+1,Ok,!IO) else Ok=0)
      else Ok=1 ).
% The words stored: the counting word moved by a fixed step (the last store to it tells), nothing else changed.
:- pred ps_sim_stores(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ps_sim_stores(K,Word,Step0,Step,Ok,!IO) :-
    ( if K<0 then Step=Step0, Ok=1
      else rd(ps_sim+64+3*K,Cl,!IO), rd(ps_sim+65+3*K,C,!IO), rd(ps_sim+66+3*K,A0,!IO), A=signed(A0,4), rd(Cl,Now,!IO),
        ( if Cl=Word then
            ( if Step0\=0 then ps_sim_stores(K-1,Word,Step0,Step,Ok,!IO)          % an earlier store to it, overwritten since
              else if A=1,C\=Now then ps_sim_stores(K-1,Word,(C-Now) /\ 0xffffffff,Step,Ok,!IO)
              else Step=0, Ok=0 )
          else if A=0,C=Now then ps_sim_stores(K-1,Word,Step0,Step,Ok,!IO)
          else Step=0, Ok=0 ) ).
% How many passes until an equality test on a counting value changes its answer.
:- pred ps_sim_bound(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_sim_bound(K,Step,B0,B,!IO) :-
    ( if K<0 then B=B0
      else rd(ps_sim+92+2*K,D,!IO), rd(ps_sim+93+2*K,W0,!IO), Move=(signed(W0,4)*signed(Step,4)) /\ 0xffffffff,
        ( if D=0 then ps_sim_bound(K-1,Step,int.min(B0,1),B,!IO)
          else if Move=1 then ps_sim_bound(K-1,Step,int.min(B0,0x100000000-D),B,!IO)
          else if Move=0xffffffff then ps_sim_bound(K-1,Step,int.min(B0,D),B,!IO)
          else B=0 ) ).
:- pred ps_count_loop(int::in,int::in,int::out,io::di,io::uo) is det.
ps_count_loop(PC,R,Skip,!IO) :-
    rd(ps_idle+9,Word,!IO), rd(ps+35,Target,!IO), rd(ps+36,Pending,!IO),
    ( if Pending\=0 then Skip=0
      else
        ps_sim_init(0,!IO), wr(ps_sim+88,0,!IO), wr(ps_sim+89,0,!IO), wr(ps_sim+100,0,!IO),
        ps_sim_step((PC+4) /\ 0xffffffff,Target,PC,Word,0,64,Len,!IO),
        ( if Len=0 then Skip=0
          else
            rd(ps_sim+89,LR,!IO), ps_sim_back(1,Back,!IO), rd(ps_sim+88,NS,!IO), ps_sim_stores(NS-1,Word,0,Step,Stores,!IO),
            ( if LR=0,Back=1,Stores=1,Step\=0 then
                rd(ps_sim+100,NT,!IO), ps_sim_bound(NT-1,Step,0x100000000,Bound,!IO),
                Passes=int.min(Bound,R//Len),
                ( if Passes>0 then rd(Word,M,!IO), wr(Word,(M+Passes*signed(Step,4)) /\ 0xffffffff,!IO), Skip=Passes*Len else Skip=0 )
              else Skip=0 ) ) ).
:- pred ps_dirty(io::di,io::uo) is det.
ps_dirty(!IO) :- wr(ps_idle+3,3,!IO).
:- pred ps_fault(int::in,io::di,io::uo) is det.
ps_fault(O,!IO) :- rd(ps+38,P,!IO), wr(19,(5<<16)+(O /\ 0xffff)+1,!IO), wr(20,P,!IO), wr(ps+41,1,!IO).
:- pred ps_step(int::in,int::out,io::di,io::uo) is det.
ps_step(N,N1,!IO) :-
    rd(ps+137,Wait,!IO),
    ( if Wait\=0 then rd(ps+76,SR0,!IO), Take=(if (SR0 /\ 0x401)=0x401 then 1 else 0) else Take=0 ),
    rd(ps+34,PC,!IO), P=PC /\ 0x1fffffff,
    ( if Take=1 then
        % An interrupt is taken between instructions. A load still in flight completes first, and an
        % instruction in a branch's delay slot is resumed from the branch.
        rd(ps+36,LR0,!IO), (if LR0\=0 then rd(ps+37,LV0,!IO), wr(ps+LR0,LV0,!IO), wr(ps+36,0,!IO) else true),
        rd(ps+39,Slot0,!IO), wr(ps+39,0,!IO),
        ps_enter(0,(if Slot0=1 then PC-4 else PC),Slot0,!IO), N1=N-1
      else if P<0x1000,(P=0xa0 ; P=0xb0 ; P=0xc0) then rd(ps+9,Fn,!IO), ps_dirty(!IO), ps_bios(P,Fn /\ 0xff,!IO), N1=N-1
      else if P=0xc80 then ps_dirty(!IO), ps_bios_exception(!IO), N1=N-1
      else if P=0xc90 then ps_dirty(!IO), ps_ev_run(!IO), wr(ps+139,0,!IO), N1=N-1
      else if P=0xca0 then ps_dirty(!IO), ps_exec_return(!IO), N1=N-1
      else
        rd(ps+35,NPC,!IO), ps_r32(PC,O,!IO), dbg_pc(4,PC,!IO),
        wr(ps+38,PC,!IO), wr(ps+34,NPC,!IO), wr(ps+35,(NPC+4) /\ 0xffffffff,!IO),
        rd(ps+39,Slot,!IO), wr(ps+39,0,!IO), wr(ps+42,Slot,!IO),
        Op=O>>26, RS=(O>>21) /\ 31, RT=(O>>16) /\ 31,
        rd(ps+RS,A,!IO), rd(ps+RT,B,!IO),
        % A pending load lands now, after this instruction has read its operands. Another load to
        % the same register replaces it instead (LWL and LWR then build on the pending value).
        rd(ps+36,LR,!IO), rd(ps+37,LV,!IO), wr(ps+36,0,!IO),
        ( if LR=0 then MB=B
          else if Op>=32,Op=<38,RT=LR then MB=LV
          else MB=B, wr(ps+LR,LV,!IO) ),
        ps_exec(O,Op,RT,A,B,MB,PC,!IO),
        % only branches can close a loop; a taken backward one leaves a mark
        ( if Op>0,Op<8 then rd(ps_idle+7,Mark,!IO),
            ( if Mark=1 then wr(ps_idle+7,0,!IO), ps_idle_look(PC,N-1,N1,!IO) else N1=N-1 )
          else N1=N-1 ) ).
:- pred ps_branch(int::in,int::in,int::in,io::di,io::uo) is det.
ps_branch(Cond,PC,SImm,!IO) :-
    wr(ps+39,1,!IO),
    ( if Cond=1 then wr(ps+35,(PC+4+SImm*4) /\ 0xffffffff,!IO), (if SImm<0 then rd(ps_idle+1,On,!IO), wr(ps_idle+7,On,!IO) else true)
      else true ).
:- pred ps_exec(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_exec(O,Op,RT,A,B,MB,PC,!IO) :-
    RD=(O>>11) /\ 31, Imm=O /\ 0xffff, SImm=signed(Imm,2), Ad=(A+SImm) /\ 0xffffffff, Al=Ad /\ 3,
    ( if Op=0 then ps_special(O /\ 63,O,RD,A,B,PC,!IO)
      else if Op=1 then
        SA=signed(A,4), Cond=(if (RT /\ 1)=0 then (if SA<0 then 1 else 0) else (if SA>=0 then 1 else 0)),
        (if (RT /\ 0x1e)=0x10 then ps_wr(31,PC+8,!IO) else true),
        ps_branch(Cond,PC,SImm,!IO)
      else if Op=2 then
        Dest=((PC+4) /\ 0xf0000000) \/ ((O /\ 0x3ffffff)<<2), wr(ps+35,Dest,!IO), wr(ps+39,1,!IO),
        (if Dest=<PC then rd(ps_idle+1,On,!IO), wr(ps_idle+7,On,!IO) else true)
      else if Op=3 then ps_wr(31,PC+8,!IO), wr(ps+35,((PC+4) /\ 0xf0000000) \/ ((O /\ 0x3ffffff)<<2),!IO), wr(ps+39,1,!IO)
      else if Op=4 then ps_branch((if A=B then 1 else 0),PC,SImm,!IO)
      else if Op=5 then ps_branch((if A=B then 0 else 1),PC,SImm,!IO)
      else if Op=6 then ps_branch((if signed(A,4)=<0 then 1 else 0),PC,SImm,!IO)
      else if Op=7 then ps_branch((if signed(A,4)>0 then 1 else 0),PC,SImm,!IO)
      else if Op=8 then
        R=signed(A,4)+SImm,
        (if (R>0x7fffffff ; R< -0x80000000) then ps_exception(12,!IO) else ps_wr(RT,R,!IO))
      else if Op=9 then ps_wr(RT,A+SImm,!IO)
      else if Op=10 then ps_wr(RT,(if signed(A,4)<SImm then 1 else 0),!IO)
      else if Op=11 then ps_wr(RT,(if A<(SImm /\ 0xffffffff) then 1 else 0),!IO)
      else if Op=12 then ps_wr(RT,A /\ Imm,!IO)
      else if Op=13 then ps_wr(RT,A \/ Imm,!IO)
      else if Op=14 then ps_wr(RT,A `xor` Imm,!IO)
      else if Op=15 then ps_wr(RT,Imm<<16,!IO)
      else if Op=16 then ps_cop0(O,RT,RD,B,!IO)
      else if Op=18 then ps_cop2(O,RT,RD,B,!IO)
      else if Op=32 then ps_r(Ad,1,V,!IO), ps_load(RT,signed(V,1),!IO)
      else if Op=33 then ps_r(Ad,2,V,!IO), ps_load(RT,signed(V,2),!IO)
      else if Op=34 then
        ps_r32(Ad /\ 0xfffffffc,W,!IO),
        V=(if Al=0 then (MB /\ 0x00ffffff) \/ (W<<24) else if Al=1 then (MB /\ 0xffff) \/ (W<<16)
           else if Al=2 then (MB /\ 0xff) \/ (W<<8) else W),
        ps_load(RT,V,!IO)
      else if Op=35 then ps_r32(Ad,V,!IO), ps_load(RT,V,!IO)
      else if Op=36 then ps_r(Ad,1,V,!IO), ps_load(RT,V,!IO)
      else if Op=37 then ps_r(Ad,2,V,!IO), ps_load(RT,V,!IO)
      else if Op=38 then
        ps_r32(Ad /\ 0xfffffffc,W,!IO),
        V=(if Al=0 then W else if Al=1 then (MB /\ 0xff000000) \/ (W>>8)
           else if Al=2 then (MB /\ 0xffff0000) \/ (W>>16) else (MB /\ 0xffffff00) \/ (W>>24)),
        ps_load(RT,V,!IO)
      else if Op=40 then ps_w(Ad,1,B,!IO)
      else if Op=41 then ps_w(Ad,2,B,!IO)
      else if Op=42 then
        ps_r32(Ad /\ 0xfffffffc,W,!IO),
        V=(if Al=0 then (W /\ 0xffffff00) \/ (B>>24) else if Al=1 then (W /\ 0xffff0000) \/ (B>>16)
           else if Al=2 then (W /\ 0xff000000) \/ (B>>8) else B),
        ps_w(Ad /\ 0xfffffffc,4,V,!IO)
      else if Op=43 then ps_w(Ad,4,B,!IO)
      else if Op=46 then
        ps_r32(Ad /\ 0xfffffffc,W,!IO),
        V=(if Al=0 then B else if Al=1 then (W /\ 0xff) \/ (B<<8)
           else if Al=2 then (W /\ 0xffff) \/ (B<<16) else (W /\ 0xffffff) \/ (B<<24)),
        ps_w(Ad /\ 0xfffffffc,4,V,!IO)
      else if Op=50 then ps_dirty(!IO), ps_r32(Ad,V,!IO), ps_gte_w(RT,V,!IO)
      else if Op=58 then ps_dirty(!IO), ps_gte_r(RT,V,!IO), ps_w(Ad,4,V,!IO)
      else ps_fault(O,!IO) ).
:- pred ps_special(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_special(F,O,RD,A,B,PC,!IO) :-
    SA=(O>>6) /\ 31, SV=A /\ 31,
    ( if F=0 then ps_wr(RD,B<<SA,!IO)
      else if F=2 then ps_wr(RD,B>>SA,!IO)
      else if F=3 then ps_wr(RD,signed(B,4)>>SA,!IO)
      else if F=4 then ps_wr(RD,B<<SV,!IO)
      else if F=6 then ps_wr(RD,B>>SV,!IO)
      else if F=7 then ps_wr(RD,signed(B,4)>>SV,!IO)
      else if F=8 then wr(ps+35,A,!IO), wr(ps+39,1,!IO)
      else if F=9 then ps_wr(RD,PC+8,!IO), wr(ps+35,A,!IO), wr(ps+39,1,!IO)
      else if F=12 then ps_syscall(!IO)
      else if F=13 then ps_exception(9,!IO)
      else if F=16 then rd(ps+32,V,!IO), ps_wr(RD,V,!IO)
      else if F=17 then wr(ps+32,A,!IO)
      else if F=18 then rd(ps+33,V,!IO), ps_wr(RD,V,!IO)
      else if F=19 then wr(ps+33,A,!IO)
      else if F=24 then Pr=signed(A,4)*signed(B,4), wr(ps+32,(Pr>>32) /\ 0xffffffff,!IO), wr(ps+33,Pr /\ 0xffffffff,!IO)
      else if F=25 then
        PL=A*(B /\ 0xffff), PH=A*(B>>16), T=(PL /\ 0xffffffff)+((PH /\ 0xffff)<<16),
        wr(ps+33,T /\ 0xffffffff,!IO), wr(ps+32,((PL>>32)+(PH>>16)+(T>>32)) /\ 0xffffffff,!IO)
      else if F=26 then
        N=signed(A,4), D=signed(B,4),
        ( if D=0 then wr(ps+33,(if N>=0 then 0xffffffff else 1),!IO), wr(ps+32,A,!IO)
          else if N= -0x80000000, D= -1 then wr(ps+33,0x80000000,!IO), wr(ps+32,0,!IO)
          else Q=N//D, wr(ps+33,Q /\ 0xffffffff,!IO), wr(ps+32,(N-Q*D) /\ 0xffffffff,!IO) )
      else if F=27 then
        ( if B=0 then wr(ps+33,0xffffffff,!IO), wr(ps+32,A,!IO)
          else wr(ps+33,A//B,!IO), wr(ps+32,A rem B,!IO) )
      else if F=32 then
        R=signed(A,4)+signed(B,4),
        (if (R>0x7fffffff ; R< -0x80000000) then ps_exception(12,!IO) else ps_wr(RD,R,!IO))
      else if F=33 then ps_wr(RD,A+B,!IO)
      else if F=34 then
        R=signed(A,4)-signed(B,4),
        (if (R>0x7fffffff ; R< -0x80000000) then ps_exception(12,!IO) else ps_wr(RD,R,!IO))
      else if F=35 then ps_wr(RD,A-B,!IO)
      else if F=36 then ps_wr(RD,A /\ B,!IO)
      else if F=37 then ps_wr(RD,A \/ B,!IO)
      else if F=38 then ps_wr(RD,A `xor` B,!IO)
      else if F=39 then ps_wr(RD,(A \/ B) `xor` 0xffffffff,!IO)
      else if F=42 then ps_wr(RD,(if signed(A,4)<signed(B,4) then 1 else 0),!IO)
      else if F=43 then ps_wr(RD,(if A<B then 1 else 0),!IO)
      else ps_fault(O,!IO) ).
% Coprocessor 0: status, cause and exception return.
:- pred ps_cop0(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_cop0(O,RT,RD,B,!IO) :-
    ps_dirty(!IO), RS=(O>>21) /\ 31,
    ( if RS=0 then
        rd(ps+64+RD,V0,!IO),
        (if RD=13 then rd(ps+137,Wait,!IO), V=(V0 /\ 0xfffffbff) \/ (Wait<<10) else V=V0),
        ps_load(RT,V,!IO)
      else if RS=4 then
        ( if RD=13 then rd(ps+77,C,!IO), wr(ps+77,(C /\ 0xfffffcff) \/ (B /\ 0x300),!IO)
          else wr(ps+64+RD,B /\ 0xffffffff,!IO) )
      else if RS=16,(O /\ 63)=16 then rd(ps+76,SR,!IO), wr(ps+76,(SR /\ 0xfffffff0) \/ ((SR>>2) /\ 15),!IO)
      else ps_fault(O,!IO) ).
% Coprocessor 2, the geometry engine: fixed-point vector and matrix arithmetic for 3D. Registers
% 0-31 hold data (three vertices, colour, screen-coordinate and depth queues, the accumulators MAC0-3
% and IR0-3), 32-63 control (rotation, light and colour matrices, translation, background and far
% colours, screen offset, projection distance, depth-cue and averaging factors, flags).
:- pred ps_gte_r(int::in,int::out,io::di,io::uo) is det.
ps_gte_r(R0,V,!IO) :-
    R=R0 /\ 63,
    ( if R=15 then rd(ps+256+14,V,!IO)
      else if (R=28 ; R=29) then
        ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO),
        V=int.max(0,int.min(31,I1>>7)) \/ (int.max(0,int.min(31,I2>>7))<<5) \/ (int.max(0,int.min(31,I3>>7))<<10)
      else rd(ps+256+R,V,!IO) ).
:- pred ps_gte_w(int::in,int::in,io::di,io::uo) is det.
ps_gte_w(R0,V0,!IO) :-
    R=R0 /\ 63, V=V0 /\ 0xffffffff, S16=signed(V,2) /\ 0xffffffff,
    ( if (R=1 ; R=3 ; R=5 ; R=8 ; R=9 ; R=10 ; R=11) then wr(ps+256+R,S16,!IO)
      else if (R=7 ; R=16 ; R=17 ; R=18 ; R=19) then wr(ps+256+R,V /\ 0xffff,!IO)
      else if R=15 then
        rd(ps+256+13,A,!IO), rd(ps+256+14,B,!IO), wr(ps+256+12,A,!IO), wr(ps+256+13,B,!IO), wr(ps+256+14,V,!IO)
      else if R=28 then
        wr(ps+256+28,V /\ 0x7fff,!IO), wr(ps+256+9,(V /\ 31)<<7,!IO), wr(ps+256+10,((V>>5) /\ 31)<<7,!IO), wr(ps+256+11,((V>>10) /\ 31)<<7,!IO)
      else if R=30 then wr(ps+256+30,V,!IO), wr(ps+256+31,ps_lead((if (V /\ 0x80000000)\=0 then V `xor` 0xffffffff else V),31,0),!IO)
      else if (R=29 ; R=31) then true
      else if (R=36 ; R=44 ; R=52 ; R=58 ; R=59 ; R=61 ; R=62) then wr(ps+256+R,S16,!IO)
      else if R=63 then F=V /\ 0x7ffff000, wr(ps+256+63,F \/ (if (F /\ 0x7f87e000)\=0 then 0x80000000 else 0),!IO)
      else wr(ps+256+R,V,!IO) ).
:- func ps_lead(int,int,int) = int.
ps_lead(V,Bit,N) = (if Bit<0 then N else if ((V>>Bit) /\ 1)=1 then N else ps_lead(V,Bit-1,N+1)).
:- pred ps_g(int::in,int::out,io::di,io::uo) is det.
ps_g(R,V,!IO) :- rd(ps+256+R,U,!IO), V=signed(U,4).
:- pred ps_gs(int::in,int::in,io::di,io::uo) is det.
ps_gs(R,V,!IO) :- wr(ps+256+R,V /\ 0xffffffff,!IO).
:- pred ps_gflag(int::in,io::di,io::uo) is det.
ps_gflag(B,!IO) :- rd(ps+319,F,!IO), wr(ps+319,F \/ (1<<B),!IO).
% Element (I,J) of matrix M (0 rotation, 1 light, 2 colour): five registers of 16-bit halves.
:- pred ps_gm(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_gm(M,I,J,V,!IO) :- K=I*3+J, rd(ps+288+M*8+(K>>1),W,!IO), V=signed((W>>((K /\ 1)*16)) /\ 0xffff,2).
% Vector N (0-2 the vertices, 3 the IR registers).
:- pred ps_gv(int::in,int::out,int::out,int::out,io::di,io::uo) is det.
ps_gv(N,X,Y,Z,!IO) :-
    ( if N=3 then ps_g(9,X,!IO), ps_g(10,Y,!IO), ps_g(11,Z,!IO)
      else rd(ps+256+N*2,XY,!IO), X=signed(XY /\ 0xffff,2), Y=signed(XY>>16,2), ps_g(N*2+1,Z,!IO) ).
% Accumulator N takes a value: overflow past 44 bits is flagged, the fraction shift applied.
:- pred ps_gmac(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_gmac(N,Val,Sf,Out,!IO) :-
    (if Val>0x7ffffffffff then ps_gflag(31-N,!IO) else if Val< -0x80000000000 then ps_gflag(28-N,!IO) else true),
    Out=Val>>(Sf*12), ps_gs(24+N,Out,!IO).
% IR N takes a value, limited to 16 bits signed (or to zero and up when Lm is set).
:- pred ps_gir(int::in,int::in,int::in,io::di,io::uo) is det.
ps_gir(N,Val,Lm,!IO) :-
    Lo=(if Lm=1 then 0 else -0x8000),
    ( if Val<Lo then ps_gs(8+N,Lo,!IO), ps_gflag(25-N,!IO)
      else if Val>0x7fff then ps_gs(8+N,0x7fff,!IO), ps_gflag(25-N,!IO)
      else ps_gs(8+N,Val,!IO) ).
% Translation T plus matrix M times a vector, into MAC1-3 and IR1-3.
:- pred ps_gmv(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gmv(M,X,Y,Z,TX,TY,TZ,Sf,Lm,!IO) :-
    ps_gm(M,0,0,A1,!IO), ps_gm(M,0,1,A2,!IO), ps_gm(M,0,2,A3,!IO), ps_gmac(1,TX*4096+A1*X+A2*Y+A3*Z,Sf,M1,!IO),
    ps_gm(M,1,0,B1,!IO), ps_gm(M,1,1,B2,!IO), ps_gm(M,1,2,B3,!IO), ps_gmac(2,TY*4096+B1*X+B2*Y+B3*Z,Sf,M2,!IO),
    ps_gm(M,2,0,C1,!IO), ps_gm(M,2,1,C2,!IO), ps_gm(M,2,2,C3,!IO), ps_gmac(3,TZ*4096+C1*X+C2*Y+C3*Z,Sf,M3,!IO),
    ps_gir(1,M1,Lm,!IO), ps_gir(2,M2,Lm,!IO), ps_gir(3,M3,Lm,!IO).
% A colour enters the colour queue: MAC1-3 over 16, limited to a byte, with the code byte of RGBC.
:- pred ps_gcol(io::di,io::uo) is det.
ps_gcol(!IO) :-
    ps_g(25,M1,!IO), ps_g(26,M2,!IO), ps_g(27,M3,!IO), rd(ps+256+6,RGBC,!IO),
    R=M1>>4, Gc=M2>>4, B=M3>>4,
    (if (R<0 ; R>255) then ps_gflag(21,!IO) else true), (if (Gc<0 ; Gc>255) then ps_gflag(20,!IO) else true),
    (if (B<0 ; B>255) then ps_gflag(19,!IO) else true),
    rd(ps+256+21,C1,!IO), rd(ps+256+22,C2,!IO), wr(ps+256+20,C1,!IO), wr(ps+256+21,C2,!IO),
    wr(ps+256+22,ps_clamp8(R) \/ (ps_clamp8(Gc)<<8) \/ (ps_clamp8(B)<<16) \/ (RGBC /\ 0xff000000),!IO).
% Blend the values P1-P3 towards the far colour by IR0, shift, and queue the colour.
:- pred ps_gfar(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_gfar(P1,P2,P3,Sf,Lm,!IO) :-
    ps_g(53,RFC,!IO), ps_g(54,GFC,!IO), ps_g(55,BFC,!IO), ps_g(8,IR0,!IO),
    ps_gmac(1,RFC*4096-P1,Sf,D1,!IO), ps_gmac(2,GFC*4096-P2,Sf,D2,!IO), ps_gmac(3,BFC*4096-P3,Sf,D3,!IO),
    ps_gir(1,D1,0,!IO), ps_gir(2,D2,0,!IO), ps_gir(3,D3,0,!IO),
    ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO),
    ps_gmac(1,I1*IR0+P1,Sf,M1,!IO), ps_gmac(2,I2*IR0+P2,Sf,M2,!IO), ps_gmac(3,I3*IR0+P3,Sf,M3,!IO),
    ps_gir(1,M1,Lm,!IO), ps_gir(2,M2,Lm,!IO), ps_gir(3,M3,Lm,!IO), ps_gcol(!IO).
% Lighting from the second step on: background colour plus colour matrix times IR, then (Kind 0) the
% result as it is, (1) multiplied by the primitive's colour, (2) that blended towards the far colour.
:- pred ps_gshade(int::in,int::in,int::in,io::di,io::uo) is det.
ps_gshade(Kind,Sf,Lm,!IO) :-
    ps_g(9,X,!IO), ps_g(10,Y,!IO), ps_g(11,Z,!IO), ps_g(45,RBK,!IO), ps_g(46,GBK,!IO), ps_g(47,BBK,!IO),
    ps_gmv(2,X,Y,Z,RBK,GBK,BBK,Sf,Lm,!IO),
    ( if Kind=0 then ps_gcol(!IO)
      else
        rd(ps+256+6,RGBC,!IO), ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO),
        P1=((RGBC /\ 255)*I1)*16, P2=(((RGBC>>8) /\ 255)*I2)*16, P3=(((RGBC>>16) /\ 255)*I3)*16,
        ( if Kind=1 then
            ps_gmac(1,P1,Sf,M1,!IO), ps_gmac(2,P2,Sf,M2,!IO), ps_gmac(3,P3,Sf,M3,!IO),
            ps_gir(1,M1,Lm,!IO), ps_gir(2,M2,Lm,!IO), ps_gir(3,M3,Lm,!IO), ps_gcol(!IO)
          else ps_gfar(P1,P2,P3,Sf,Lm,!IO) ) ).
:- pred ps_glight(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_glight(N,Kind,Sf,Lm,!IO) :- ps_gv(N,X,Y,Z,!IO), ps_gmv(1,X,Y,Z,0,0,0,Sf,Lm,!IO), ps_gshade(Kind,Sf,Lm,!IO).
% Perspective transformation of vertex N: rotate and translate, queue the depth, divide the
% projection distance by it and queue the screen position; the last vertex also sets the depth-cue
% factor. (The divider is computed exactly, not with the hardware's reciprocal table.)
:- pred ps_grtp(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_grtp(N,Sf,Lm,Last,!IO) :-
    ps_gv(N,X,Y,Z,!IO), ps_g(37,TX,!IO), ps_g(38,TY,!IO), ps_g(39,TZ,!IO),
    ps_gmv(0,X,Y,Z,TX,TY,TZ,Sf,Lm,!IO),
    ps_g(27,M3,!IO), SZ0=(if Sf=1 then M3 else M3>>12),
    (if (SZ0<0 ; SZ0>0xffff) then ps_gflag(18,!IO) else true), SZ=int.max(0,int.min(0xffff,SZ0)),
    rd(ps+256+17,S1,!IO), rd(ps+256+18,S2,!IO), rd(ps+256+19,S3,!IO),
    wr(ps+256+16,S1,!IO), wr(ps+256+17,S2,!IO), wr(ps+256+18,S3,!IO), wr(ps+256+19,SZ,!IO),
    rd(ps+256+58,H0,!IO), H=H0 /\ 0xffff,
    ( if H<SZ*2 then Q=int.min(0x1ffff,((H*0x20000)//SZ+1)//2) else Q=0x1ffff, ps_gflag(17,!IO) ),
    ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(56,OFX,!IO), ps_g(57,OFY,!IO),
    SX0=(Q*I1+OFX)>>16, SY0=(Q*I2+OFY)>>16,
    (if (SX0< -0x400 ; SX0>0x3ff) then ps_gflag(14,!IO) else true), (if (SY0< -0x400 ; SY0>0x3ff) then ps_gflag(13,!IO) else true),
    SX=int.max(-0x400,int.min(0x3ff,SX0)), SY=int.max(-0x400,int.min(0x3ff,SY0)),
    rd(ps+256+13,A,!IO), rd(ps+256+14,B,!IO), wr(ps+256+12,A,!IO), wr(ps+256+13,B,!IO),
    wr(ps+256+14,(SX /\ 0xffff) \/ ((SY /\ 0xffff)<<16),!IO),
    ( if Last=1 then
        ps_g(59,DQA,!IO), ps_g(60,DQB,!IO), D=Q*DQA+DQB,
        (if D>0x7fffffff then ps_gflag(16,!IO) else if D< -0x80000000 then ps_gflag(15,!IO) else true),
        ps_gs(24,D,!IO), D12=D>>12,
        (if (D12<0 ; D12>0x1000) then ps_gflag(12,!IO) else true), ps_gs(8,int.max(0,int.min(0x1000,D12)),!IO)
      else ps_gs(24,Q*I2+OFY,!IO) ).
:- pred ps_gte_cmd(int::in,io::di,io::uo) is det.
ps_gte_cmd(O,!IO) :-
    Fn=O /\ 63, Sf=(O>>19) /\ 1, Lm=(O>>10) /\ 1,
    wr(ps+319,0,!IO), rd(ps+401,U,!IO), wr(ps+401,U+1,!IO),
    ( if Fn=0x01 then ps_grtp(0,Sf,Lm,1,!IO)
      else if Fn=0x30 then ps_grtp(0,Sf,Lm,0,!IO), ps_grtp(1,Sf,Lm,0,!IO), ps_grtp(2,Sf,Lm,1,!IO)
      else if Fn=0x06 then
        rd(ps+256+12,P0,!IO), rd(ps+256+13,P1,!IO), rd(ps+256+14,P2,!IO),
        X0=signed(P0 /\ 0xffff,2), Y0=signed(P0>>16,2), X1=signed(P1 /\ 0xffff,2), Y1=signed(P1>>16,2),
        X2=signed(P2 /\ 0xffff,2), Y2=signed(P2>>16,2),
        ps_gs(24,X0*Y1+X1*Y2+X2*Y0-X0*Y2-X1*Y0-X2*Y1,!IO)
      else if Fn=0x0c then
        ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO), ps_gm(0,0,0,D1,!IO), ps_gm(0,1,1,D2,!IO), ps_gm(0,2,2,D3,!IO),
        ps_gmac(1,I3*D2-I2*D3,Sf,M1,!IO), ps_gmac(2,I1*D3-I3*D1,Sf,M2,!IO), ps_gmac(3,I2*D1-I1*D2,Sf,M3,!IO),
        ps_gir(1,M1,Lm,!IO), ps_gir(2,M2,Lm,!IO), ps_gir(3,M3,Lm,!IO)
      else if Fn=0x10 then rd(ps+256+6,C,!IO), ps_gfar((C /\ 255)*65536,((C>>8) /\ 255)*65536,((C>>16) /\ 255)*65536,Sf,Lm,!IO)
      else if Fn=0x11 then ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO), ps_gfar(I1*4096,I2*4096,I3*4096,Sf,Lm,!IO)
      else if Fn=0x12 then
        ps_gv((O>>15) /\ 3,X,Y,Z,!IO), Cv=(O>>13) /\ 3,
        ( if Cv=3 then TX=0, TY=0, TZ=0 else ps_g(37+Cv*8,TX,!IO), ps_g(38+Cv*8,TY,!IO), ps_g(39+Cv*8,TZ,!IO) ),
        ps_gmv(int.min((O>>17) /\ 3,2),X,Y,Z,TX,TY,TZ,Sf,Lm,!IO)
      else if Fn=0x13 then ps_glight(0,2,Sf,Lm,!IO)
      else if Fn=0x14 then ps_gshade(2,Sf,Lm,!IO)
      else if Fn=0x16 then ps_glight(0,2,Sf,Lm,!IO), ps_glight(1,2,Sf,Lm,!IO), ps_glight(2,2,Sf,Lm,!IO)
      else if Fn=0x1b then ps_glight(0,1,Sf,Lm,!IO)
      else if Fn=0x1c then ps_gshade(1,Sf,Lm,!IO)
      else if Fn=0x1e then ps_glight(0,0,Sf,Lm,!IO)
      else if Fn=0x20 then ps_glight(0,0,Sf,Lm,!IO), ps_glight(1,0,Sf,Lm,!IO), ps_glight(2,0,Sf,Lm,!IO)
      else if Fn=0x28 then
        ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO),
        ps_gmac(1,I1*I1,Sf,M1,!IO), ps_gmac(2,I2*I2,Sf,M2,!IO), ps_gmac(3,I3*I3,Sf,M3,!IO),
        ps_gir(1,M1,Lm,!IO), ps_gir(2,M2,Lm,!IO), ps_gir(3,M3,Lm,!IO)
      else if Fn=0x29 then
        rd(ps+256+6,C,!IO), ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO),
        ps_gfar((C /\ 255)*I1*16,((C>>8) /\ 255)*I2*16,((C>>16) /\ 255)*I3*16,Sf,Lm,!IO)
      else if Fn=0x2a then ps_gdpct(Sf,Lm,!IO), ps_gdpct(Sf,Lm,!IO), ps_gdpct(Sf,Lm,!IO)
      else if (Fn=0x2d ; Fn=0x2e) then
        rd(ps+256+16,Z0,!IO), rd(ps+256+17,Z1,!IO), rd(ps+256+18,Z2,!IO), rd(ps+256+19,Z3,!IO),
        ( if Fn=0x2d then ps_g(61,F,!IO), A=F*(Z1+Z2+Z3) else ps_g(62,F,!IO), A=F*(Z0+Z1+Z2+Z3) ),
        (if A>0x7fffffff then ps_gflag(16,!IO) else if A< -0x80000000 then ps_gflag(15,!IO) else true),
        ps_gs(24,A,!IO), OT=A>>12, (if (OT<0 ; OT>0xffff) then ps_gflag(18,!IO) else true),
        wr(ps+256+7,int.max(0,int.min(0xffff,OT)),!IO)
      else if (Fn=0x3d ; Fn=0x3e) then
        ps_g(8,I0,!IO), ps_g(9,I1,!IO), ps_g(10,I2,!IO), ps_g(11,I3,!IO),
        ( if Fn=0x3e then ps_g(25,B1,!IO), ps_g(26,B2,!IO), ps_g(27,B3,!IO), Sh=(if Sf=1 then 4096 else 1), A1=B1*Sh, A2=B2*Sh, A3=B3*Sh
          else A1=0, A2=0, A3=0 ),
        ps_gmac(1,I1*I0+A1,Sf,M1,!IO), ps_gmac(2,I2*I0+A2,Sf,M2,!IO), ps_gmac(3,I3*I0+A3,Sf,M3,!IO),
        ps_gir(1,M1,Lm,!IO), ps_gir(2,M2,Lm,!IO), ps_gir(3,M3,Lm,!IO), ps_gcol(!IO)
      else if Fn=0x3f then ps_glight(0,1,Sf,Lm,!IO), ps_glight(1,1,Sf,Lm,!IO), ps_glight(2,1,Sf,Lm,!IO)
      else rd(ps+61,Bad,!IO), wr(ps+61,Bad+1,!IO), wr(ps+60,0x200+Fn,!IO) ),
    rd(ps+319,F0,!IO), wr(ps+319,F0 \/ (if (F0 /\ 0x7f87e000)\=0 then 0x80000000 else 0),!IO).
% Depth-cue the colour at the front of the colour queue.
:- pred ps_gdpct(int::in,int::in,io::di,io::uo) is det.
ps_gdpct(Sf,Lm,!IO) :-
    rd(ps+256+20,C,!IO), ps_gfar((C /\ 255)*65536,((C>>8) /\ 255)*65536,((C>>16) /\ 255)*65536,Sf,Lm,!IO).
:- pred ps_cop2(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_cop2(O,RT,RD,B,!IO) :-
    ps_dirty(!IO), RS=(O>>21) /\ 31,
    ( if RS=0 then ps_gte_r(RD,V,!IO), ps_load(RT,V,!IO)
      else if RS=2 then ps_gte_r(32+RD,V,!IO), ps_load(RT,V,!IO)
      else if RS=4 then ps_gte_w(RD,B,!IO)
      else if RS=6 then ps_gte_w(32+RD,B,!IO)
      else if RS>=16 then ps_gte_cmd(O,!IO)
      else ps_fault(O,!IO) ).
% Exception entry: record the cause and where to resume, push the interrupt-enable bits and continue
% at the vector in RAM. The BIOS replacement keeps a jump there to its handler (ps_bios_exception); a
% game may put its own code in front of it, as on the console.
:- pred ps_enter(int::in,int::in,int::in,io::di,io::uo) is det.
ps_enter(Code,EPC,Slot,!IO) :-
    ps_dirty(!IO), rd(ps+76,SR,!IO), rd(ps+77,C,!IO),
    wr(ps+77,(C /\ 0x300) \/ (Code<<2) \/ (Slot<<31),!IO),
    wr(ps+78,EPC /\ 0xffffffff,!IO),
    wr(ps+76,(SR /\ 0xffffffc0) \/ ((SR<<2) /\ 0x3f),!IO),
    wr(ps+34,0x80000080,!IO), wr(ps+35,0x80000084,!IO).
:- pred ps_exception(int::in,io::di,io::uo) is det.
ps_exception(Code,!IO) :-
    rd(ps+38,PC,!IO), rd(ps+42,Slot,!IO), wr(ps+39,0,!IO),
    ps_enter(Code,(if Slot=1 then PC-4 else PC),Slot,!IO).
:- pred ps_syscall(io::di,io::uo) is det.
ps_syscall(!IO) :- ps_dirty(!IO), ps_exception(8,!IO).

% ---- BIOS replacement ---------------------------------------------------------
% Games reach the BIOS by jumping to 0xA0, 0xB0 or 0xC0 with the function number in t1.
% Exec(header, argument, argument): run a program already in memory, described by the header its
% executable file starts with (entry, global pointer, the area to clear, the stack). As the kernel does,
% the caller's stack, frame and global pointers, return address and s0 are kept in the header's spare
% words and s0 holds the header while the program runs; if the program returns (to the kernel address
% $CA0 here) they are put back and the caller gets 1.
:- pred ps_exec(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_exec(H,P1,P2,RA,!IO) :-
    rd(ps+29,SP,!IO), rd(ps+30,FP,!IO), rd(ps+28,GP,!IO), rd(ps+16,S0,!IO),
    ps_w((H+0x28) /\ 0xffffffff,4,SP,!IO), ps_w((H+0x2c) /\ 0xffffffff,4,FP,!IO), ps_w((H+0x30) /\ 0xffffffff,4,GP,!IO),
    ps_w((H+0x34) /\ 0xffffffff,4,RA,!IO), ps_w((H+0x38) /\ 0xffffffff,4,S0,!IO),
    ps_r32(H,PC0,!IO), ps_r32((H+4) /\ 0xffffffff,GP0,!IO), ps_r32((H+0x18) /\ 0xffffffff,BA,!IO), ps_r32((H+0x1c) /\ 0xffffffff,BS,!IO),
    ps_r32((H+0x20) /\ 0xffffffff,SA,!IO), ps_r32((H+0x24) /\ 0xffffffff,SS,!IO),
    (if BS>0,BS<0x200000 then ps_fill(BA,0,BS,!IO) else true),
    (if SA\=0 then NS=(SA+SS) /\ 0xffffffff, ps_wr(29,NS,!IO), ps_wr(30,NS,!IO) else true),
    ps_wr(28,GP0,!IO), ps_wr(16,H,!IO), ps_wr(4,P1,!IO), ps_wr(5,P2,!IO), ps_wr(31,0xca0,!IO),
    wr(ps+34,PC0,!IO), wr(ps+35,(PC0+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO).
% LoadExec(name, stack, offset): put another program of the disc's in place of the running one. The name
% is a path like cdrom:\MAIN.EXE;1 in memory; as in the drive's own directories, upper case and the version
% do not matter. If there is no such program on the disc the call just returns.
:- pred ps_load_exec(int::in,int::in,int::in,io::di,io::uo) is det.
ps_load_exec(Name,Stack,Off,!IO) :-
    ps_after_colon(Name,0,P,!IO), Root=cartle32(0x8000+158), RootLen=cartle32(0x8000+166),
    ps_ram_walk(Root,RootLen,P,0,Exe,!IO),
    ( if Exe\=0, cart(Exe*2048)=0x50, cart(Exe*2048+1)=0x53, cart(Exe*2048+2)=0x2d, cart(Exe*2048+3)=0x58 then
        H=Exe*2048, Entry=cartle32(H+0x10), BA=cartle32(H+0x28), BS=cartle32(H+0x2c),
        ps_load_words(H+0x800,cartle32(H+0x18),int.min(cartle32(H+0x1c),0x1f0000),!IO), ps_dirty(!IO),
        (if BS>0,BS<0x200000 then ps_fill(BA,0,BS,!IO) else true),
        SP=(Stack+Off) /\ 0xffffffff, ps_wr(28,cartle32(H+0x14),!IO), ps_wr(29,SP,!IO), ps_wr(30,SP,!IO), ps_wr(4,1,!IO), ps_wr(5,0,!IO),
        wr(ps+34,Entry,!IO), wr(ps+35,(Entry+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO)
      else ps_wr(2,0,!IO) ).
% Past the device's name and the backslashes after it.
:- pred ps_after_colon(int::in,int::in,int::out,io::di,io::uo) is det.
ps_after_colon(A,N,P,!IO) :-
    ps_r((A+N) /\ 0xffffffff,1,Ch,!IO),
    ( if Ch=0x3a then ps_past_slash(A+N+1,P,!IO) else if (Ch=0 ; N>16) then ps_past_slash(A,P,!IO) else ps_after_colon(A,N+1,P,!IO) ).
:- pred ps_past_slash(int::in,int::out,io::di,io::uo) is det.
ps_past_slash(A,P,!IO) :- ps_r(A /\ 0xffffffff,1,Ch,!IO), (if (Ch=0x5c ; Ch=0x2f) then ps_past_slash(A+1,P,!IO) else P=A).
:- pred ps_ram_walk(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_ram_walk(Dir,DirLen,P,Depth,LBA,!IO) :-
    ps_ram_token(P,0,L,!IO), ps_ram_find(Dir*2048,Dir*2048+DirLen,P,L,L0,S0,!IO), ps_r((P+L) /\ 0xffffffff,1,Ch,!IO),
    ( if L0\=0,(Ch=0x5c ; Ch=0x2f),Depth<8 then ps_ram_walk(L0,S0,P+L+1,Depth+1,LBA,!IO) else LBA=L0 ).
:- pred ps_ram_token(int::in,int::in,int::out,io::di,io::uo) is det.
ps_ram_token(P,N,L,!IO) :-
    ps_r((P+N) /\ 0xffffffff,1,Ch,!IO), (if (N>=64 ; Ch=<0x20 ; Ch=0x5c ; Ch=0x2f ; Ch=0x3b) then L=N else ps_ram_token(P,N+1,L,!IO)).
:- pred ps_ram_find(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ps_ram_find(Pos,End,Src,L,LBA,Size,!IO) :-
    ( if Pos>=End then LBA=0, Size=0
      else RL=cart(Pos),
        ( if RL=0 then ps_ram_find(((Pos>>11)+1)<<11,End,Src,L,LBA,Size,!IO)
          else
            ps_ram_eq(Pos+33,cart(Pos+32),Src,L,0,Same,!IO),
            ( if Same=1 then LBA=cartle32(Pos+2), Size=cartle32(Pos+10) else ps_ram_find(Pos+RL,End,Src,L,LBA,Size,!IO) ) ) ).
:- pred ps_ram_eq(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_ram_eq(D,NL,Src,L,I,Same,!IO) :-
    ( if I>=L then Same=(if (I>=NL ; cart(D+I)=0x3b) then 1 else 0)
      else if I>=NL then Same=0
      else ps_r((Src+I) /\ 0xffffffff,1,Ch,!IO), (if ps_upper(cart(D+I))=ps_upper(Ch) then ps_ram_eq(D,NL,Src,L,I+1,Same,!IO) else Same=0) ).
:- pred ps_exec_return(io::di,io::uo) is det.
ps_exec_return(!IO) :-
    rd(ps+16,H,!IO),
    ps_r32((H+0x28) /\ 0xffffffff,SP,!IO), ps_r32((H+0x2c) /\ 0xffffffff,FP,!IO), ps_r32((H+0x30) /\ 0xffffffff,GP,!IO),
    ps_r32((H+0x34) /\ 0xffffffff,RA,!IO), ps_r32((H+0x38) /\ 0xffffffff,S0,!IO),
    ps_wr(29,SP,!IO), ps_wr(30,FP,!IO), ps_wr(28,GP,!IO), ps_wr(31,RA,!IO), ps_wr(16,S0,!IO), ps_wr(2,1,!IO),
    wr(ps+34,RA,!IO), wr(ps+35,(RA+4) /\ 0xffffffff,!IO).
% strstr, strpbrk, strspn and strcspn of the kernel's C library.
:- pred ps_strstr(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_strstr(H,Nd,L,Left,R,!IO) :-
    ps_r(H,1,Ch,!IO),
    ( if L=0 then R=H
      else if (Ch=0 ; Left=0) then R=0
      else ps_memcmp(H,Nd,L,D,!IO), (if D=0 then R=H else ps_strstr((H+1) /\ 0xffffffff,Nd,L,Left-1,R,!IO)) ).
% How many characters at the start of the text are (In=1) or are not (In=0) in the set; Stop is where that ended.
:- pred ps_strspan(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ps_strspan(A,Set,In,N,Count,Stop,!IO) :-
    ps_r(A,1,Ch,!IO),
    ( if (Ch=0 ; N>=0x10000) then Count=N, Stop=0
      else ps_strchr(Set,Ch,0,0,0,At,!IO),
        ( if (In=1,At=0 ; In=0,At\=0) then Count=N, Stop=A
          else ps_strspan((A+1) /\ 0xffffffff,Set,In,N+1,Count,Stop,!IO) ) ).
:- pred ps_fill_returns(int::in,int::in,io::di,io::uo) is det.
ps_fill_returns(A,N,!IO) :- (if N>0 then wr(ps_ram+(A>>2),0x03e00008,!IO), wr(ps_ram+((A+4)>>2),0,!IO), ps_fill_returns(A+8,N-1,!IO) else true).
% write(file, data, length): file 1 is the terminal, which is kept as printed text; nothing else can be written to.
:- pred ps_tty_n(int::in,int::in,io::di,io::uo) is det.
ps_tty_n(A,N,!IO) :- (if N>0 then ps_r(A,1,Ch,!IO), ps_tty(Ch,!IO), ps_tty_n((A+1) /\ 0xffffffff,N-1,!IO) else true).
:- pred ps_bios(int::in,int::in,io::di,io::uo) is det.
ps_bios(Table,Fn,!IO) :-
    rd(ps+4,A0,!IO), rd(ps+5,A1,!IO), rd(ps+6,A2,!IO), rd(ps+31,RA,!IO),
    T=(if Table=0xa0 then 0 else if Table=0xb0 then 1 else 2),
    wr(ps+60,(T<<8) \/ Fn,!IO),
    rd(ps_calls+T*256+Fn,Seen,!IO), wr(ps_calls+T*256+Fn,Seen+1,!IO),
    ( if T=0,Fn=0x13 then ps_setjmp(A0,!IO), ps_wr(2,0,!IO)
      else if T=0,Fn=0x14 then ps_longjmp(A0,A1,!IO)
      else if T=0,Fn=0x39 then wr(ps+133,A0,!IO), wr(ps+134,A1,!IO)
      else if T=0,Fn=0x3f then ps_printf(A0,1,0,!IO)
      else if (T=0,Fn=0x3e ; T=1,Fn=0x3f) then ps_tty_str(A0,0,!IO)
      else if (T=0,Fn=0x3c ; T=1,Fn=0x3d) then ps_tty(A0,!IO)
      else if T=0,(Fn=0x70 ; Fn=0x72) then true
      else if T=0,(Fn=0x0e ; Fn=0x0f) then ps_wr(2,(if signed(A0,4)<0 then -signed(A0,4) else A0),!IO)
      else if T=0,(Fn=0x10 ; Fn=0x11) then ps_atoi(A0,V,!IO), ps_wr(2,V,!IO)
      else if T=0,Fn=0x15 then ps_strlen(A0,0,L0,!IO), ps_strlen(A1,0,L1,!IO), ps_copy((A0+L0) /\ 0xffffffff,A1,L1+1,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x16 then
        ps_strlen(A0,0,L0,!IO), ps_strlen(A1,0,L1,!IO), L=int.min(L1,A2),
        ps_copy((A0+L0) /\ 0xffffffff,A1,L,!IO), ps_w((A0+L0+L) /\ 0xffffffff,1,0,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x18 then ps_strcmp(A0,A1,0x10001-int.min(A2,0x10000),R,!IO), ps_wr(2,(if A2=0 then 0 else R),!IO)
      else if T=0,Fn=0x48 then ps_gp1(A0,!IO)
      else if T=0,Fn=0x49 then ps_gp0(A0,!IO)
      else if T=0,Fn=0x4d then ps_gpustat(V,!IO), ps_wr(2,V,!IO)
      else if T=0,Fn=0xad then true
      % _card_info: the check is started and its answer comes later as events. No card is in either
      % slot, so the answer is the one a console gives when nothing replies in time: the time-out
      % event (spec $0100) of the hardware card class and then of the software card class, here at
      % the third vertical blank after the call.
      else if T=0,Fn=0xab then wr(ps+420,3,!IO), ps_wr(2,1,!IO)
      else if T=1,Fn=0x12 then wr(ps+410,A0,!IO), wr(ps+411,A1,!IO), wr(ps+412,A2,!IO), rd(ps+7,A3,!IO), wr(ps+413,A3,!IO), ps_wr(2,2,!IO)
      else if T=1,Fn=0x13 then
        wr(ps+414,1,!IO), rd(ps+129,Mk,!IO), wr(ps+129,Mk \/ 1,!IO), ps_irq_update(!IO), ps_wr(2,2,!IO), ps_leave_critical(!IO)
      else if T=1,Fn=0x14 then wr(ps+414,0,!IO), ps_leave_critical(!IO)
      else if T=1,Fn=0x4a then true
      else if T=1,(Fn=0x4b ; Fn=0x4c) then ps_wr(2,1,!IO), ps_leave_critical(!IO)
      else if T=1,Fn=0x56 then ps_wr(2,0x674,!IO)
      else if T=1,Fn=0x57 then ps_wr(2,0x874,!IO)
      else if T=0,Fn=0x1a then ps_strncpy(A0,A1,A2,0,!IO), ps_wr(2,A0,!IO)
      else if T=0,(Fn=0x1c ; Fn=0x1e) then ps_strchr(A0,A1 /\ 0xff,0,0,0,R,!IO), ps_wr(2,R,!IO)
      else if T=0,(Fn=0x1d ; Fn=0x1f) then ps_strchr(A0,A1 /\ 0xff,1,0,0,R,!IO), ps_wr(2,R,!IO)
      else if T=0,Fn=0x25 then ps_wr(2,(if A0>=0x61,A0=<0x7a then A0-0x20 else A0),!IO)
      else if T=0,Fn=0x26 then ps_wr(2,(if A0>=0x41,A0=<0x5a then A0+0x20 else A0),!IO)
      else if T=0,Fn=0x29 then ps_memcmp(A0,A1,A2,R,!IO), ps_wr(2,R,!IO)
      else if T=0,Fn=0x2c then
        ( if A0>A1,A0<A1+A2 then ps_copy_back((A0+A2-1) /\ 0xffffffff,(A1+A2-1) /\ 0xffffffff,A2,!IO) else ps_copy(A0,A1,A2,!IO) ),
        ps_wr(2,A0,!IO)
      else if T=0,Fn=0x2d then ps_memcmp(A0,A1,A2,R,!IO), ps_wr(2,R,!IO)
      else if T=0,Fn=0x2e then ps_memchr(A0,A1 /\ 0xff,A2,R,!IO), ps_wr(2,R,!IO)
      else if T=0,Fn=0x2f then
        rd(ps+400,Seed,!IO), Next=(Seed*0x41c64e6d+0x3039) /\ 0xffffffff, wr(ps+400,Next,!IO), ps_wr(2,(Next>>16) /\ 0x7fff,!IO)
      else if T=0,Fn=0x30 then wr(ps+400,A0,!IO)
      else if T=1,Fn=0x07 then ps_ev_push(1,A0,A1,RA,0,!IO), ps_ev_run(!IO)
      else if T=1,Fn=0x08 then rd(ps+7,A3,!IO), ps_ev_open(0,A0,A1,A2,A3,!IO)
      else if T=1,Fn=0x09 then ps_ev_set(A0,0,0,!IO)
      else if T=1,Fn=0x0a then
        % WaitEvent: a ready event is taken; one still awaited keeps the caller here, interruptibly
        E=ps_ev(A0), rd(E+1,St,!IO),
        ( if St=0x4000 then wr(E+1,0x2000,!IO), ps_wr(2,1,!IO)
          else if St=0x2000 then wr(ps+139,1,!IO)
          else ps_wr(2,0,!IO) )
      else if T=1,Fn=0x0b then
        E=ps_ev(A0), rd(E+1,St,!IO), (if St=0x4000 then wr(E+1,0x2000,!IO), ps_wr(2,1,!IO) else ps_wr(2,0,!IO))
      else if T=1,Fn=0x0c then ps_ev_set(A0,0x2000,1,!IO)
      else if T=1,Fn=0x0d then ps_ev_set(A0,0x1000,1,!IO)
      else if T=1,Fn=0x20 then ps_ev_undeliver(0,A0,A1,!IO)
      else if T=1,Fn=0x17 then rd(ps+421,D0,!IO), wr(ps+320,D0,!IO), ps_bios_return(!IO)     % whatever the kernel had parked for this interrupt is abandoned
      % SysEnqIntRP and SysDeqIntRP: a game's own interrupt handlers, kept in four chains by priority.
      % An entry is four words in the game's memory: the next entry, the handler, a routine that says
      % whether the handler should run, and a spare. A new entry goes to the front of its chain.
      else if T=2,Fn=0x02 then
        rd(ps+424+(A0 /\ 3),Head,!IO),
        (if Head\=A1 then ps_w(A1,4,Head,!IO), wr(ps+424+(A0 /\ 3),A1,!IO) else true), ps_wr(2,0,!IO)
      else if T=2,Fn=0x03 then
        rd(ps+424+(A0 /\ 3),Head,!IO),
        ( if Head=A1,A1\=0 then ps_r32(A1,Next,!IO), wr(ps+424+(A0 /\ 3),Next,!IO), ps_wr(2,A1,!IO)
          else ps_chain_drop(Head,A1,32,R,!IO), ps_wr(2,R,!IO) )
      else if T=1,Fn=0x18 then wr(ps+130,0,!IO)
      else if T=1,Fn=0x19 then wr(ps+130,A0,!IO)
      else if T=1,Fn=0x5b then rd(ps+131,Old,!IO), wr(ps+131,A0 /\ 1,!IO), ps_wr(2,Old,!IO)
      else if T=2,Fn=0x0a then
        Bit=1<<(A0 /\ 3), rd(ps+132,Old,!IO),
        wr(ps+132,(Old /\ (15 `xor` Bit)) \/ (if A1\=0 then Bit else 0),!IO),
        ps_wr(2,(if (Old /\ Bit)\=0 then 1 else 0),!IO)
      else if T=0,Fn=0x2a then ps_copy(A0,A1,A2,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x27 then ps_copy(A1,A0,A2,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x2b then ps_fill(A0,A1,A2,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x28 then ps_fill(A0,0,A1,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x1b then ps_strlen(A0,0,L,!IO), ps_wr(2,L,!IO)
      else if T=0,Fn=0x19 then ps_strlen(A1,0,L,!IO), ps_copy(A0,A1,L+1,!IO), ps_wr(2,A0,!IO)
      else if T=0,Fn=0x17 then ps_strcmp(A0,A1,0,R,!IO), ps_wr(2,R,!IO)
      else if T=0,Fn=0x44 then true
      else if T=0,Fn=0x9f then true                                    % SetMem: the memory is its full size anyway
      else if T=0,Fn=0x43 then ps_exec(A0,A1,A2,RA,!IO)
      else if T=0,Fn=0x51 then ps_load_exec(A0,A1,A2,!IO)
      % PAD_init and PAD_dr, the kernel's older pad interface. PAD_init (its first argument must be
      % $20000000 or $20000001) starts the pad service with buffers of the kernel's own and remembers a
      % variable of the game's; PAD_dr gives the buttons of both pads as one word and leaves it in that
      % variable, and the service does the same at every vertical blank.
      else if T=1,Fn=0x15 then
        ( if (A0=0x20000000 ; A0=0x20000001) then
            wr(ps+440,A1,!IO), wr(ps+410,0,!IO), wr(ps+412,0,!IO),
            wr(ps+414,1,!IO), rd(ps+129,Mk,!IO), wr(ps+129,Mk \/ 1,!IO), ps_irq_update(!IO), ps_wr(2,2,!IO), ps_leave_critical(!IO)
          else ps_wr(2,0,!IO) )
      else if T=1,Fn=0x16 then ps_pad_word(W,!IO), ps_wr(2,W,!IO)
      else if T=0,(Fn=0x0c ; Fn=0x0d) then ps_strtol(A0,A1,A2,V,!IO), ps_wr(2,V,!IO)
      else if T=0,Fn=0x24 then ps_strlen(A1,0,L,!IO), ps_strstr(A0,A1,L,0x10000,R,!IO), ps_wr(2,R,!IO)
      else if T=0,Fn=0x20 then ps_strspan(A0,A1,0,0,_,Stop,!IO), ps_wr(2,Stop,!IO)
      else if T=0,Fn=0x21 then ps_strspan(A0,A1,1,0,Cnt,_,!IO), ps_wr(2,Cnt,!IO)
      else if T=0,Fn=0x22 then ps_strspan(A0,A1,0,0,Cnt,_,!IO), ps_wr(2,Cnt,!IO)
      else if T=1,Fn=0x35 then ( if A0=1 then ps_tty_n(A1,int.min(A2,4096),!IO), ps_wr(2,A2,!IO) else ps_wr(2,0xffffffff,!IO) )
      else rd(ps+61,U,!IO), wr(ps+61,U+1,!IO), wr(ps_calls+T*256+Fn,Seen+0x10001,!IO), ps_wr(2,0,!IO) ),
    % Most calls return to the caller; the ones that resume somewhere else have said so.
    rd(ps+139,Own,!IO),
    (if Own=0 then wr(ps+34,RA,!IO), wr(ps+35,(RA+4) /\ 0xffffffff,!IO) else wr(ps+139,0,!IO)).
% The BIOS's exception handler, reached through the jump kept at the exception vector.
:- pred ps_bios_exception(io::di,io::uo) is det.
ps_bios_exception(!IO) :-
    rd(ps+77,C,!IO), Code=(C>>2) /\ 31, rd(ps+78,EPC,!IO), rd(ps+76,SR,!IO),
    ( if Code=8 then
        % System calls 1 and 2 leave and enter the state in which interrupts are taken. The status
        % register has been pushed by the exception, so the caller's bits sit one place up.
        rd(ps+4,A0,!IO),
        ( if A0=1 then ps_wr(2,(if (SR /\ 0x404)=0x404 then 1 else 0),!IO), SR1=SR /\ 0xfffffbfb
          else if A0=2 then SR1=SR \/ 0x404
          else SR1=SR ),
        wr(ps+76,(SR1 /\ 0xfffffff0) \/ ((SR1>>2) /\ 15),!IO),
        wr(ps+34,(EPC+4) /\ 0xffffffff,!IO), wr(ps+35,(EPC+8) /\ 0xffffffff,!IO)
      else if Code=0 then
        % Save the interrupted program, move to the kernel's stack and run the kernel's handlers.
        ps_cells(ps,ps+512,34,!IO), wr(ps+546,EPC,!IO), wr(ps+547,SR,!IO),
        wr(ps+29,0x8000dff0,!IO),
        rd(ps+128,St0,!IO), rd(ps+129,Mk0,!IO), rd(ps+414,PadOn,!IO),
        (if PadOn=1,(St0 /\ Mk0 /\ 1)\=0 then ps_pad_fill(!IO) else true),
        rd(ps+420,CardW,!IO),
        ( if CardW>0,(St0 /\ Mk0 /\ 1)\=0 then wr(ps+420,CardW-1,!IO), CardNow=(if CardW=1 then 32 else 0) else CardNow=0 ),
        rd(ps+320,Depth,!IO), wr(ps+421,Depth,!IO),
        rd(ps+424,H0,!IO), rd(ps+425,H1,!IO), rd(ps+426,H2,!IO), rd(ps+427,H3,!IO),
        ps_bios_irq(15 \/ CardNow \/ (if (H0\=0 ; H1\=0) then 0x1000 else 0) \/ (if (H2\=0 ; H3\=0) then 0x2000 else 0),!IO), wr(ps+139,0,!IO)
      else wr(19,(5<<16)+0xe000+Code+1,!IO), wr(20,EPC,!IO), wr(ps+41,1,!IO) ).
% ---- BIOS events ----------------------------------------------------------------
% A game opens an event for a class (a device) and a spec (what happened to it), then polls it, waits
% for it or is called back. Status: 0 free, 0x1000 switched off, 0x2000 awaited, 0x4000 happened.
% Mode 0x1000 calls the function instead of marking the event.
:- func ps_ev(int) = int.
ps_ev(Desc) = ps+1024+(Desc /\ 31)*8.
:- pred ps_ev_open(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_ev_open(I,Class,Spec,Mode,Func,!IO) :-
    ( if I>=32 then ps_wr(2,0xffffffff,!IO)
      else E=ps+1024+I*8, rd(E+1,St,!IO),
        ( if St=0 then
            wr(E,Class,!IO), wr(E+1,0x1000,!IO), wr(E+2,Spec,!IO), wr(E+3,Mode,!IO), wr(E+4,Func,!IO),
            ps_wr(2,0xf1000000 \/ I,!IO)
          else ps_ev_open(I+1,Class,Spec,Mode,Func,!IO) ) ).
:- pred ps_ev_set(int::in,int::in,int::in,io::di,io::uo) is det.
ps_ev_set(Desc,New,NeedOpen,!IO) :-
    E=ps_ev(Desc), rd(E+1,St,!IO), (if (NeedOpen=0 ; St\=0) then wr(E+1,New,!IO) else true), ps_wr(2,1,!IO).
:- pred ps_ev_undeliver(int::in,int::in,int::in,io::di,io::uo) is det.
ps_ev_undeliver(I,Class,Spec,!IO) :-
    ( if I<32 then
        E=ps+1024+I*8, rd(E,C,!IO), rd(E+1,St,!IO), rd(E+2,Sp,!IO), rd(E+3,Md,!IO),
        (if C=Class,Sp=Spec,St=0x4000,Md=0x2000 then wr(E+1,0x2000,!IO) else true),
        ps_ev_undeliver(I+1,Class,Spec,!IO)
      else true ).
% Delivering an event may call into the game. The BIOS routine doing so is parked on a small stack
% and picked up again when the callback returns to the trap address it was given. Kind 1 is a
% DeliverEvent call from the game (resume at its return address), kind 2 the kernel's interrupt
% handler working through the timers (Aux: bits 0-3 still to do, bit 4 one was acknowledged).
:- pred ps_ev_push(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_ev_push(Kind,Class,Spec,RA,Aux,!IO) :-
    rd(ps+320,D,!IO), F=ps+328+(D /\ 7)*8, wr(ps+320,D+1,!IO),
    wr(F,Kind,!IO), wr(F+1,0,!IO), wr(F+2,Class,!IO), wr(F+3,Spec,!IO), wr(F+4,RA,!IO), wr(F+5,Aux,!IO).
:- pred ps_ev_run(io::di,io::uo) is det.
ps_ev_run(!IO) :-
    rd(ps+320,D,!IO),
    ( if D=<0 then ps_fault(0xeeee,!IO)
      else F=ps+328+((D-1) /\ 7)*8, rd(F,Kind,!IO),
        ( if Kind>=3 then
            % back from a game's handler chain entry: its check routine (kind 3) or its handler (kind 4)
            rd(F+2,Elem,!IO), rd(F+3,Prio,!IO), rd(F+5,Aux,!IO), rd(ps+2,V0,!IO), ps_r32(Elem+4,F2,!IO),
            ( if Kind=3,V0\=0,F2\=0 then wr(F,4,!IO), ps_call(F2,V0,!IO)
              else wr(ps+320,D-1,!IO), ps_r32(Elem,Next,!IO), ps_chain(Prio,Next,Aux,!IO) )
          else rd(F+1,I,!IO), rd(F+2,Class,!IO), rd(F+3,Spec,!IO), ps_ev_scan(F,I,Class,Spec,!IO) ) ).
% Walking the game's handler chains from the kernel's interrupt handler: each entry's check routine is
% called, and if it answers anything but zero its handler is called with that answer. Priorities 0
% and 1 are walked together, then the kernel's own handlers run, then priorities 2 and 3.
:- pred ps_chain(int::in,int::in,int::in,io::di,io::uo) is det.
ps_chain(Prio,Elem,Aux,!IO) :-
    ( if Elem=0 then
        ( if (Prio=0 ; Prio=2) then rd(ps+425+Prio,H,!IO), ps_chain(Prio+1,H,Aux,!IO) else ps_bios_irq(Aux,!IO) )
      else
        ps_r32(Elem+8,F1,!IO),
        ( if F1\=0 then ps_ev_push(3,Elem,Prio,0,Aux,!IO), ps_call(F1,0,!IO)
          else ps_r32(Elem,Next,!IO), ps_chain(Prio,Next,Aux,!IO) ) ).
:- pred ps_call(int::in,int::in,io::di,io::uo) is det.
ps_call(Func,Arg,!IO) :- wr(ps+4,Arg,!IO), wr(ps+31,0x80000c90,!IO), wr(ps+34,Func,!IO), wr(ps+35,(Func+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO).
:- pred ps_chain_drop(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_chain_drop(Prev,Elem,Left,R,!IO) :-
    ( if (Prev=0 ; Left=<0) then R=0
      else ps_r32(Prev,Next,!IO),
        ( if Next=Elem then ps_r32(Elem,After,!IO), ps_w(Prev,4,After,!IO), R=Elem else ps_chain_drop(Next,Elem,Left-1,R,!IO) ) ).
:- pred ps_ev_scan(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_ev_scan(F,I,Class,Spec,!IO) :-
    ( if I<32 then
        E=ps+1024+I*8, rd(E,C,!IO), rd(E+1,St,!IO), rd(E+2,Sp,!IO), rd(E+3,Md,!IO), rd(E+4,Func,!IO),
        ( if C=Class,Sp=Spec,St=0x2000 then
            ( if Md=0x2000 then wr(E+1,0x4000,!IO), ps_ev_scan(F,I+1,Class,Spec,!IO)
              else if Md=0x1000,Func\=0 then
                wr(F+1,I+1,!IO), wr(ps+31,0x80000c90,!IO),
                wr(ps+34,Func,!IO), wr(ps+35,(Func+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO)
              else ps_ev_scan(F,I+1,Class,Spec,!IO) )
          else ps_ev_scan(F,I+1,Class,Spec,!IO) )
      else
        rd(F,Kind,!IO), rd(F+4,RA,!IO), rd(F+5,Aux,!IO), rd(ps+320,D,!IO), wr(ps+320,D-1,!IO),
        ( if Kind=2 then ps_bios_irq(Aux,!IO)
          else wr(ps+34,RA,!IO), wr(ps+35,(RA+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO) ) ).
% The kernel's timer and vertical-blank handlers, one at a time: tell whoever listens, then
% acknowledge the interrupt if the game has left that switched on (ChangeClearRCnt). Bits 0-3 of Aux
% are the handlers still to run (timers 0-2, vertical blank); bit 4 says one of them acknowledged,
% bits 8-11 the handler whose event has just been delivered.
:- pred ps_bios_irq(int::in,io::di,io::uo) is det.
ps_bios_irq(Aux,!IO) :-
    rd(ps+128,St,!IO), rd(ps+129,Mk,!IO), Act=St /\ Mk, rd(ps+132,Clr,!IO),
    Just=(Aux>>8) /\ 15,
    ( if (Aux /\ 0x1000)\=0 then
        % the game's own handlers of the two highest priorities come before the kernel's (bit 13 keeps
        % the two lowest for after them)
        rd(ps+424,H0,!IO), ps_chain(0,H0,Aux /\ 0xefff,!IO)
      else if (Aux /\ 32)\=0 then
        % the answer to a memory-card check is due: the card did not reply in time, which the kernel
        % reports first for the hardware class, then (bit 6) for the software class
        ps_ev_push(2,0xf0000011,0x0100,0,(Aux /\ 0x201f) \/ 64,!IO), ps_ev_run(!IO)
      else if (Aux /\ 64)\=0 then ps_ev_push(2,0xf4000001,0x0100,0,Aux /\ 0x201f,!IO), ps_ev_run(!IO)
      else if Just\=0 then
        % back from delivering this handler's event
        N=(if Just=1 then 0 else if Just=2 then 1 else if Just=4 then 2 else 3),
        Bit=(if N=3 then 1 else 0x10<<N),
        ( if (Clr /\ Just)\=0 then wr(ps+128,St /\ (0xffffffff `xor` Bit),!IO), ps_irq_update(!IO), ps_bios_irq((Aux /\ 0x200f) \/ 16,!IO)
          else ps_bios_irq(Aux /\ 0x201f,!IO) )
      else if (Aux /\ 15)\=0 then
        Todo=Aux /\ 15, One=(if (Todo /\ 8)\=0 then 8 else if (Todo /\ 1)\=0 then 1 else if (Todo /\ 2)\=0 then 2 else 4),
        N=(if One=1 then 0 else if One=2 then 1 else if One=4 then 2 else 3),
        Bit=(if N=3 then 1 else 0x10<<N), Rest=(Aux /\ 0x201f) /\ (0x201f `xor` One),
        ( if (Act /\ Bit)\=0 then ps_ev_push(2,0xf2000000+N,2,0,Rest \/ (One<<8),!IO), ps_ev_run(!IO)
          else ps_bios_irq(Rest,!IO) )
      else if (Aux /\ 0x2000)\=0 then rd(ps+426,H2,!IO), ps_chain(2,H2,Aux /\ 0xdfff,!IO)
      else
        % All handlers have run. If one acknowledged, the kernel returns at once; otherwise the game's
        % hook takes over, and with no hook everything pending is acknowledged so the machine cannot stick.
        rd(ps+130,Hook,!IO), rd(ps+414,PadOn,!IO), rd(ps+131,PadClr,!IO),
        ( if (Aux /\ 16)\=0 then ps_bios_return(!IO)
          else if PadOn=1,PadClr=1,(Act /\ 1)\=0 then
            % the controller service acknowledges vertical blank when asked to (ChangeClearPAD)
            wr(ps+128,St /\ 0xfffffffe,!IO), ps_irq_update(!IO), ps_bios_return(!IO)
          else if Hook\=0 then ps_longjmp(Hook,1,!IO)
          else wr(ps+128,St /\ (0xffffffff `xor` Act),!IO), ps_irq_update(!IO), ps_bios_return(!IO) ) ).
% The kernel's start and stop routines for controllers and memory cards work inside a critical
% section and leave it when done, so interrupts are on afterwards whatever the caller had.
:- pred ps_leave_critical(io::di,io::uo) is det.
ps_leave_critical(!IO) :- rd(ps+76,SR,!IO), wr(ps+76,SR \/ 0x401,!IO).
% The BIOS controller service: once a frame the first controller's state goes into the buffer the
% game supplied: 0 (answered), 0x41 (digital pad), then two bytes of buttons, low when pressed.
% The second port has nothing connected.
:- pred ps_pad_fill(io::di,io::uo) is det.
ps_pad_fill(!IO) :-
    rd(ps+410,B1,!IO), rd(ps+412,B2,!IO), rd(30,Pad,!IO), Btn=ps_pad_bits(Pad),
    ( if B1\=0 then ps_w(B1,1,0,!IO), ps_w(B1+1,1,0x41,!IO), ps_w(B1+2,1,Btn /\ 255,!IO), ps_w(B1+3,1,Btn>>8,!IO) else true ),
    ( if B2\=0 then ps_w(B2,1,0xff,!IO) else true ),
    rd(ps+440,Dest,!IO), (if Dest\=0 then ps_pad_word(_,!IO) else true).
% The word PAD_dr gives: the first pad's buttons in the low half and the second's in the high, a 0 for a
% button held as on the wire, but each pad's two bytes the other way round (the byte with Select and
% the directions on top). The second pad is not there, which reads as nothing held. The word is also
% left in the variable PAD_init was given (ps+440).
:- pred ps_pad_word(int::out,io::di,io::uo) is det.
ps_pad_word(W,!IO) :-
    rd(30,Pad,!IO), Raw=ps_pad_bits(Pad), W=0xffff0000 \/ ((Raw /\ 0xff)<<8) \/ ((Raw>>8) /\ 0xff),
    rd(ps+440,Dest,!IO), (if Dest\=0 then ps_w(Dest,4,W,!IO) else true).
% Host buttons (Up Down Left Right B C A Start X Y Z L R Mode from bit 0) as the pad's 16 lines: Select
% - - Start Up Right Down Left L2 R2 L1 R1 Triangle Circle Cross Square.
:- func ps_pad_bits(int) = int.
ps_pad_bits(P) = 0xffff `xor`
    ( ((P>>13) /\ 1) \/ (((P>>7) /\ 1)<<3) \/ ((P /\ 1)<<4) \/ (((P>>3) /\ 1)<<5) \/ (((P>>1) /\ 1)<<6) \/ (((P>>2) /\ 1)<<7)
      \/ (((P>>11) /\ 1)<<8) \/ (((P>>12) /\ 1)<<9) \/ (((P>>9) /\ 1)<<10) \/ (((P>>10) /\ 1)<<11)
      \/ (((P>>8) /\ 1)<<12) \/ (((P>>5) /\ 1)<<13) \/ (((P>>4) /\ 1)<<14) \/ (((P>>6) /\ 1)<<15) ).
% ReturnFromException: put back what the handler saved and resume, popping the interrupt-enable bits.
:- pred ps_bios_return(io::di,io::uo) is det.
ps_bios_return(!IO) :-
    ps_cells(ps+512,ps,34,!IO), rd(ps+546,EPC,!IO), rd(ps+547,SR,!IO),
    wr(ps+26,EPC,!IO),
    wr(ps+76,(SR /\ 0xfffffff0) \/ ((SR>>2) /\ 15),!IO),
    wr(ps+34,EPC,!IO), wr(ps+35,(EPC+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO).
:- pred ps_cells(int::in,int::in,int::in,io::di,io::uo) is det.
ps_cells(Src,Dst,N,!IO) :- (if N>0 then rd(Src,V,!IO), wr(Dst,V,!IO), ps_cells(Src+1,Dst+1,N-1,!IO) else true).
% SaveState and RestoreState, and the same buffer layout for the exception hook: return address, stack
% pointer, frame pointer, s0-s7, global pointer.
:- pred ps_setjmp(int::in,io::di,io::uo) is det.
ps_setjmp(Buf,!IO) :-
    rd(ps+31,RA,!IO), rd(ps+29,SP,!IO), rd(ps+30,FP,!IO), rd(ps+28,GP,!IO),
    ps_w(Buf,4,RA,!IO), ps_w(Buf+4,4,SP,!IO), ps_w(Buf+8,4,FP,!IO), ps_jb(Buf+12,0,1,!IO), ps_w(Buf+44,4,GP,!IO).
:- pred ps_longjmp(int::in,int::in,io::di,io::uo) is det.
ps_longjmp(Buf,Val,!IO) :-
    ps_r32(Buf,RA,!IO), ps_r32(Buf+4,SP,!IO), ps_r32(Buf+8,FP,!IO), ps_r32(Buf+44,GP,!IO),
    wr(ps+31,RA,!IO), wr(ps+29,SP,!IO), wr(ps+30,FP,!IO), wr(ps+28,GP,!IO), ps_jb(Buf+12,0,0,!IO),
    wr(ps+2,Val /\ 0xffffffff,!IO), wr(ps+34,RA,!IO), wr(ps+35,(RA+4) /\ 0xffffffff,!IO), wr(ps+139,1,!IO).
:- pred ps_jb(int::in,int::in,int::in,io::di,io::uo) is det.
ps_jb(A,I,Save,!IO) :-
    ( if I<8 then
        (if Save=1 then rd(ps+16+I,V,!IO), ps_w(A+I*4,4,V,!IO) else ps_r32(A+I*4,V,!IO), wr(ps+16+I,V,!IO)),
        ps_jb(A,I+1,Save,!IO)
      else true ).
% Text the game prints through the BIOS is kept for diagnosis.
:- pred ps_tty(int::in,io::di,io::uo) is det.
ps_tty(Ch,!IO) :- rd(ps+138,I,!IO), wr(ps_calls+1024+(I /\ 2047),Ch /\ 0xff,!IO), wr(ps+138,I+1,!IO).
:- pred ps_tty_str(int::in,int::in,io::di,io::uo) is det.
ps_tty_str(A,N,!IO) :-
    ps_r(A,1,V,!IO), (if (V=0 ; N>=256) then true else ps_tty(V,!IO), ps_tty_str((A+1) /\ 0xffffffff,N+1,!IO)).
:- pred ps_tty_num(int::in,int::in,io::di,io::uo) is det.
ps_tty_num(V,Base,!IO) :-
    (if V>=Base then ps_tty_num(V//Base,Base,!IO) else true),
    D=V rem Base, ps_tty((if D<10 then 0x30+D else 0x57+D),!IO).
% Argument I of the call in progress: the first four travel in registers, the rest on the stack.
:- pred ps_arg(int::in,int::out,io::di,io::uo) is det.
ps_arg(I,V,!IO) :- (if I<4 then rd(ps+4+I,V,!IO) else rd(ps+29,SP,!IO), ps_r32((SP+I*4) /\ 0xffffffff,V,!IO)).
:- pred ps_printf(int::in,int::in,int::in,io::di,io::uo) is det.
ps_printf(F,Arg,N,!IO) :-
    ps_r(F,1,Ch,!IO), F1=(F+1) /\ 0xffffffff,
    ( if (Ch=0 ; N>=512) then true
      else if Ch=0x25 then ps_printf_spec(F1,Arg,N+1,!IO)
      else ps_tty(Ch,!IO), ps_printf(F1,Arg,N+1,!IO) ).
:- pred ps_printf_spec(int::in,int::in,int::in,io::di,io::uo) is det.
ps_printf_spec(F,Arg,N,!IO) :-
    ps_r(F,1,Ch,!IO), F1=(F+1) /\ 0xffffffff,
    ( if (Ch=0 ; N>=512) then true
      else if Ch=0x25 then ps_tty(Ch,!IO), ps_printf(F1,Arg,N+1,!IO)
      else if (Ch>=0x30,Ch=<0x39 ; Ch=0x2d ; Ch=0x2e ; Ch=0x6c ; Ch=0x68 ; Ch=0x2b ; Ch=0x20 ; Ch=0x23) then
        ps_printf_spec(F1,Arg,N+1,!IO)
      else
        ps_arg(Arg,V,!IO),
        ( if Ch=0x73 then ps_tty_str(V,0,!IO)
          else if Ch=0x63 then ps_tty(V,!IO)
          else if (Ch=0x64 ; Ch=0x69) then
            SV=signed(V,4), (if SV<0 then ps_tty(0x2d,!IO), ps_tty_num(-SV,10,!IO) else ps_tty_num(SV,10,!IO))
          else if Ch=0x75 then ps_tty_num(V,10,!IO)
          else ps_tty_num(V,16,!IO) ),
        ps_printf(F1,Arg+1,N+1,!IO) ).
:- pred ps_copy(int::in,int::in,int::in,io::di,io::uo) is det.
ps_copy(Dst,Src,N,!IO) :-
    (if N>0,N<0x200000 then ps_r(Src,1,V,!IO), ps_w(Dst,1,V,!IO), ps_copy((Dst+1) /\ 0xffffffff,(Src+1) /\ 0xffffffff,N-1,!IO) else true).
:- pred ps_fill(int::in,int::in,int::in,io::di,io::uo) is det.
ps_fill(Dst,V,N,!IO) :- (if N>0,N<0x200000 then ps_w(Dst,1,V,!IO), ps_fill((Dst+1) /\ 0xffffffff,V,N-1,!IO) else true).
:- pred ps_strlen(int::in,int::in,int::out,io::di,io::uo) is det.
ps_strlen(A,N,L,!IO) :- ps_r(A,1,V,!IO), (if (V=0 ; N>=0x10000) then L=N else ps_strlen((A+1) /\ 0xffffffff,N+1,L,!IO)).
:- pred ps_strcmp(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_strcmp(A,B,N,R,!IO) :-
    ps_r(A,1,X,!IO), ps_r(B,1,Y,!IO),
    ( if X\=Y then R=(X-Y) /\ 0xffffffff
      else if (X=0 ; N>=0x10000) then R=0
      else ps_strcmp((A+1) /\ 0xffffffff,(B+1) /\ 0xffffffff,N+1,R,!IO) ).

:- pred ps_strncpy(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ps_strncpy(Dst,Src,N,Ended,!IO) :-
    ( if N>0,N<0x200000 then
        (if Ended=1 then V=0 else ps_r(Src,1,V,!IO)), ps_w(Dst,1,V,!IO),
        ps_strncpy((Dst+1) /\ 0xffffffff,(Src+1) /\ 0xffffffff,N-1,(if V=0 then 1 else 0),!IO)
      else true ).
% First (Last=0) or last (Last=1) place the character occurs, the terminator included; 0 if none.
:- pred ps_strchr(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_strchr(A,Ch,Last,N,Found,R,!IO) :-
    ps_r(A,1,V,!IO), F1=(if V=Ch then A else Found),
    ( if (V=Ch,Last=0) then R=A
      else if (V=0 ; N>=0x10000) then R=F1
      else ps_strchr((A+1) /\ 0xffffffff,Ch,Last,N+1,F1,R,!IO) ).
:- pred ps_memcmp(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_memcmp(A,B,N,R,!IO) :-
    ( if N>0,N<0x200000 then
        ps_r(A,1,X,!IO), ps_r(B,1,Y,!IO),
        (if X\=Y then R=(X-Y) /\ 0xffffffff else ps_memcmp((A+1) /\ 0xffffffff,(B+1) /\ 0xffffffff,N-1,R,!IO))
      else R=0 ).
:- pred ps_memchr(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_memchr(A,Ch,N,R,!IO) :-
    ( if N>0,N<0x200000 then ps_r(A,1,V,!IO), (if V=Ch then R=A else ps_memchr((A+1) /\ 0xffffffff,Ch,N-1,R,!IO))
      else R=0 ).
:- pred ps_copy_back(int::in,int::in,int::in,io::di,io::uo) is det.
ps_copy_back(Dst,Src,N,!IO) :-
    (if N>0,N<0x200000 then ps_r(Src,1,V,!IO), ps_w(Dst,1,V,!IO), ps_copy_back((Dst-1) /\ 0xffffffff,(Src-1) /\ 0xffffffff,N-1,!IO) else true).
:- pred ps_atoi(int::in,int::out,io::di,io::uo) is det.
ps_atoi(A,V,!IO) :-
    ps_r(A,1,Ch,!IO),
    ( if (Ch=0x20 ; Ch=9) then ps_atoi((A+1) /\ 0xffffffff,V,!IO)
      else if Ch=0x2d then ps_digits((A+1) /\ 0xffffffff,0,0,U,!IO), V=(-U) /\ 0xffffffff
      else if Ch=0x2b then ps_digits((A+1) /\ 0xffffffff,0,0,V,!IO)
      else ps_digits(A,0,0,V,!IO) ).
% strtol and strtoul(text, where to leave the place it stopped, base): blanks, a sign, then digits of the
% base (0: by the text's own prefix, 0x for sixteen and 0 for eight; 16 may have the 0x too).
:- pred ps_strtol(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_strtol(S,End,Base0,V,!IO) :-
    ps_r(S,1,Ch,!IO),
    ( if (Ch=0x20 ; Ch>=9,Ch=<13) then ps_strtol((S+1) /\ 0xffffffff,End,Base0,V,!IO)
      else
        ( if Ch=0x2d then Neg=1, S1=(S+1) /\ 0xffffffff else if Ch=0x2b then Neg=0, S1=(S+1) /\ 0xffffffff else Neg=0, S1=S ),
        ps_r(S1,1,D0,!IO), ps_r((S1+1) /\ 0xffffffff,1,D1,!IO),
        ( if (Base0=0 ; Base0=16),D0=0x30,(D1=0x78 ; D1=0x58) then Base=16, S2=(S1+2) /\ 0xffffffff
          else if Base0=0,D0=0x30 then Base=8, S2=S1
          else if Base0=0 then Base=10, S2=S1
          else Base=Base0, S2=S1 ),
        ps_based(S2,Base,0,0,U,Stop,!IO),
        (if End\=0 then ps_w(End,4,(if Stop=S2 then S else Stop),!IO) else true),
        V=(if Neg=1 then (0-U) /\ 0xffffffff else U) ).
:- pred ps_based(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ps_based(A,Base,Acc,N,V,Stop,!IO) :-
    ps_r(A,1,Ch,!IO),
    D=(if Ch>=0x30,Ch=<0x39 then Ch-0x30 else if Ch>=0x61,Ch=<0x7a then Ch-0x57 else if Ch>=0x41,Ch=<0x5a then Ch-0x37 else 99),
    (if D<Base,N<40 then ps_based((A+1) /\ 0xffffffff,Base,(Acc*Base+D) /\ 0xffffffff,N+1,V,Stop,!IO) else V=Acc, Stop=A).
:- pred ps_digits(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ps_digits(A,Acc,N,V,!IO) :-
    ps_r(A,1,Ch,!IO),
    (if Ch>=0x30,Ch=<0x39,N<12 then ps_digits((A+1) /\ 0xffffffff,(Acc*10+Ch-0x30) /\ 0xffffffff,N+1,V,!IO) else V=Acc).

% ---- disc boot ----------------------------------------------------------------
% SYSTEM.CNF names the executable ("BOOT = cdrom:\NAME;1"); the name is looked up in the ISO 9660
% directory tree and the PS-X EXE it points to is copied into RAM.
:- func ps_upper(int) = int.
ps_upper(C) = (if C>=0x61,C=<0x7a then C-0x20 else C).
:- func ps_sysname(int) = int.
ps_sysname(I) = (if I=0 then 0x53 else if I=1 then 0x59 else if I=2 then 0x53 else if I=3 then 0x54
    else if I=4 then 0x45 else if I=5 then 0x4d else if I=6 then 0x2e else if I=7 then 0x43
    else if I=8 then 0x4e else 0x46).
% Does the directory name at D (NL bytes) equal the L-byte name taken from the image at Src, or from
% the fixed "SYSTEM.CNF" when Src is negative? A version suffix (";1") on either side is ignored.
:- func ps_name_eq(int,int,int,int,int) = int.
ps_name_eq(D,NL,Src,L,I) =
    ( if I>=L then (if (I>=NL ; cart(D+I)=0x3b) then 1 else 0)
      else if I>=NL then 0
      else if ps_upper(cart(D+I))=ps_upper((if Src<0 then ps_sysname(I) else cart(Src+I))) then ps_name_eq(D,NL,Src,L,I+1)
      else 0 ).
:- pred ps_dir_find(int::in,int::in,int::in,int::in,int::out,int::out) is det.
ps_dir_find(Pos,End,Src,L,LBA,Size) :-
    ( if Pos>=End then LBA=0, Size=0
      else RL=cart(Pos),
        ( if RL=0 then ps_dir_find(((Pos>>11)+1)<<11,End,Src,L,LBA,Size)
          else if ps_name_eq(Pos+33,cart(Pos+32),Src,L,0)=1 then LBA=cartle32(Pos+2), Size=cartle32(Pos+10)
          else ps_dir_find(Pos+RL,End,Src,L,LBA,Size) ) ).
% Length of the path component at P: up to a backslash, a version semicolon, or white space.
:- func ps_token(int,int) = int.
ps_token(P,N) = (if (N>=64 ; cart(P+N)=<0x20 ; cart(P+N)=0x5c ; cart(P+N)=0x3b) then N else ps_token(P,N+1)).
:- pred ps_walk(int::in,int::in,int::in,int::in,int::out,int::out) is det.
ps_walk(Dir,DirLen,P,Depth,LBA,Size) :-
    L=ps_token(P,0), ps_dir_find(Dir*2048,Dir*2048+DirLen,P,L,L0,S0),
    ( if L0\=0,cart(P+L)=0x5c,Depth<8 then ps_walk(L0,S0,P+L+1,Depth+1,LBA,Size) else LBA=L0, Size=S0 ).
% First character of the boot path: just past the colon, and past any backslashes after it.
:- func ps_boot_path(int,int) = int.
ps_boot_path(P,End) = (if P>=End then End else if cart(P)=0x3a then ps_skip_slash(P+1) else ps_boot_path(P+1,End)).
:- func ps_skip_slash(int) = int.
ps_skip_slash(P) = (if cart(P)=0x5c then ps_skip_slash(P+1) else P).
:- pred ps_load_words(int::in,int::in,int::in,io::di,io::uo) is det.
ps_load_words(Src,Dst,N,!IO) :-
    (if N>0 then wr(ps_ram+((Dst /\ 0x1ffffc)>>2),cartle32(Src),!IO), ps_load_words(Src+4,Dst+4,N-4,!IO) else true).
:- pred ps_fill_words(int::in,int::in,int::in,io::di,io::uo) is det.
ps_fill_words(A,N,V,!IO) :- (if N>0 then wr(ps_ram+(A>>2),V,!IO), ps_fill_words(A+4,N-1,V,!IO) else true).
:- pred ps_reset(io::di,io::uo) is det.
ps_reset(!IO) :-
    clear(ps,ps_pad+256,!IO), clear(ps_out,ps_out+640*576,!IO),
    wr(23,320,!IO), wr(63,240,!IO), wr(61,640,!IO),
    wr(ps_idle+1,1,!IO),       % waiting loops are skipped; a host may clear this to run every pass
    wr(ps+64+15,2,!IO),
    % The exception vector jumps to the BIOS replacement's handler (lui k0 / addiu k0 / jr k0 / nop),
    % and the kernel's vertical-blank and timer handlers start out acknowledging their interrupts.
    wr(ps_ram+0x20,0x3c1a0000,!IO), wr(ps_ram+0x21,0x275a0c80,!IO), wr(ps_ram+0x22,0x03400008,!IO), wr(ps_ram+0x23,0,!IO),
    wr(ps+132,15,!IO),
    wr(ps_io+0x3c,0x07654321,!IO),      % DMA channel priorities, all channels off
    % The kernel's B and C call tables, which some libraries look up in order to patch kernel code:
    % the entries point at spare kernel memory, the exception handler's at the handler.
    ps_fill_words(0x874,0x5e,0xa000,!IO), ps_fill_words(0x674,0x20,0xa000,!IO), wr(ps_ram+((0x674+6*4)>>2),0xc80,!IO),
    % Libraries also call routines inside the kernel that they find at a fixed distance from a table entry
    % (the pad library's two that switch the kernel's pad reading on and off are $884 and $894 past
    % ChangeClearPad's): the spare memory is filled with returns, so such a call comes straight back.
    ps_fill_returns(0xa000,0x400,!IO),
    ps_gp1(0,!IO), ps_mdec_zz(0,0,0,1,!IO), ps_spu_key(0,0,0xffff,0,!IO), ps_spu_key(0,16,0xff,0,!IO),
    wr(ps_cd+42,2,!IO), wr(ps_cd+36,0x1f,!IO),      % the drive is spinning, its interrupts enabled as the BIOS leaves them
    Root=cartle32(0x8000+158), RootLen=cartle32(0x8000+166),
    ps_dir_find(Root*2048,Root*2048+RootLen,-1,10,Cnf,CnfLen),
    ( if Cnf\=0 then
        Path=ps_boot_path(Cnf*2048,Cnf*2048+int.min(CnfLen,2048)), ps_walk(Root,RootLen,Path,0,Exe,_),
        % the product code's third letter gives the region: SLES Europe, SLPS Japan, SLUS America
        Third=ps_upper(cart(Path+2)), wr(ps_cd+76,(if Third=0x45 then 0x45 else if Third=0x50 then 0x49 else 0x41),!IO)
      else Exe=0 ),
    ( if Exe\=0, cart(Exe*2048)=0x50, cart(Exe*2048+1)=0x53, cart(Exe*2048+2)=0x2d, cart(Exe*2048+3)=0x58 then
        H=Exe*2048,
        Entry=cartle32(H+0x10), GP=cartle32(H+0x14), TAddr=cartle32(H+0x18), TSize=cartle32(H+0x1c),
        SAddr=cartle32(H+0x30), SSize=cartle32(H+0x34),
        ps_load_words(H+0x800,TAddr,int.min(TSize,0x1f0000),!IO),
        SP=(if SAddr\=0 then (SAddr+SSize) /\ 0xffffffff else 0x801fff00),
        wr(ps+28,GP,!IO), wr(ps+29,SP,!IO), wr(ps+30,SP,!IO),
        wr(ps+34,Entry,!IO), wr(ps+35,(Entry+4) /\ 0xffffffff,!IO)
      else wr(19,(5<<16)+1,!IO), wr(20,Exe,!IO), wr(ps+41,1,!IO) ).

% One display line: about 1073 instructions (33.87 MHz at two clocks each over 263 lines), in four
% parts so the timers move several times a line.
:- pred ps_scanline(int::in,io::di,io::uo) is det.
ps_scanline(Y,!IO) :-
    ps_run(268,!IO), ps_timers(536,Y,!IO), ps_sio_tick(!IO),
    ps_run(268,!IO), ps_timers(536,Y,!IO), ps_sio_tick(!IO),
    ps_run(268,!IO), ps_timers(537,Y,!IO), ps_sio_tick(!IO),
    ps_run(269,!IO), ps_timers(537,Y,!IO), ps_sio_tick(!IO),
    ps_hblank(Y,!IO), ps_cd_line(!IO).

% ---- Neo Geo CD (hardware mode 6) -------------------------------------------------
% A 68000 at 12 MHz whose program, sprite tiles, fix tiles, sound samples and Z80 program are all
% RAM filled from files on the disc. The console's system ROM does that loading and offers the games
% a handful of services; no image of it is used here. Its documented behaviour is carried out by the
% core instead: when the 68000 arrives at one of the ROM's entry points (all in $C00000-$C7FFFF) the
% service is performed and the 68000 is sent back. An entry point or ROM address this replacement
% does not know stops the machine with that address reported, rather than guessing.
% Memory (all of it other machines' space, which this one does not use): program RAM one byte a cell,
% sprite tiles and sound samples four bytes a cell, fix tiles and Z80 RAM one byte a cell.
:- func ng = int.       ng = 0x5c0000.
:- func ng_prg = int.   ng_prg = 0x230000.
:- func ng_spr = int.   ng_spr = 0x430000.
:- func ng_pcm = int.   ng_pcm = 0x530000.
:- func ng_fix = int.   ng_fix = 0x570000.
:- func ng_z80 = int.   ng_z80 = 0x590000.
:- func ng_pal = int.   ng_pal = 0x5a0000.      % two banks of 4096 colour words, then the same as host colours
:- func ng_vram = int.  ng_vram = 0x5a8000.
:- func ng_card = int.  ng_card = 0x5b8000.
:- func ng_name = int.  ng_name = ng+0x100.     % a file name being looked for: character codes, upper case, 0 at the end
:- func ng_io = int.    ng_io = ng+0x200.       % the $FF0000 registers as last written
:- func ng_line = int.  ng_line = ng+0x400.     % one line of sprite pixels: colour number + 1, or 0
% Cells at ng: +0 VRAM address, +1 its step, +2 LSPC mode as written, +3 timer reload, +4 timer count,
% +5 interrupts waiting (bit 2 vertical blank, bit 1 timer), +6 palette bank, +7 shadow, +8 animation
% counter, +9 animation timer, +10 sound command, +11 sound reply, +12 which USER request is running,
% +13 layers switched off (bit 0 fix, 1 sprites, 2 everything), +15/+16 count and address of entries
% the replacement does not know, +17/+18 reads of the ROM itself, +19/+20 registers not implemented,
% +21 files loaded, +22 files not found, +24 next place in the log of entry points at +0x80 (64 long).
:- func cart32le(int) = int.
cart32le(A) = cart(A) \/ (cart(A+1)<<8) \/ (cart(A+2)<<16) \/ (cart(A+3)<<24).
% Is there an IPL.TXT among the directory records from P to End?
:- func ng_ipl(int,int) = int.
ng_ipl(P,End) =
    ( if P>=End then 0
      else if cart(P)=0 then ng_ipl(((P//2048)+1)*2048,End)
      else if cart(P+32)>=7,cart(P+33)=0x49,cart(P+34)=0x50,cart(P+35)=0x4c,cart(P+36)=0x2e,
              cart(P+37)=0x54,cart(P+38)=0x58,cart(P+39)=0x54 then 1
      else ng_ipl(P+cart(P),End) ).
:- func ng_upper(int) = int.
ng_upper(C) = (if C>=0x61,C=<0x7a then C-32 else C).
% The file whose name is in the name cells: where it starts on the disc and how long it is (0, 0 if absent).
:- pred ng_find(int::out,int::out,io::di,io::uo) is det.
ng_find(Lba,Size,!IO) :- Root=cart32le(0x809e)*2048, ng_find_at(Root,Root+int.min(cart32le(0x80a6),0x8000),Lba,Size,!IO).
:- pred ng_find_at(int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ng_find_at(P,End,Lba,Size,!IO) :-
    ( if P>=End then Lba=0, Size=0
      else if cart(P)=0 then ng_find_at(((P//2048)+1)*2048,End,Lba,Size,!IO)
      else ng_name_is(P+33,cart(P+32),0,M,!IO),
           (if M=1 then Lba=cart32le(P+2), Size=cart32le(P+10) else ng_find_at(P+cart(P),End,Lba,Size,!IO)) ).
:- pred ng_name_is(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ng_name_is(P,N,I,M,!IO) :-
    rd(ng_name+I,W0,!IO), W=(if W0=0x3b then 0 else W0),          % a name may come with the disc format's ";1" on it
    C0=(if I<N then cart(P+I) else 0), C=(if C0=0x3b then 0 else ng_upper(C0)),
    ( if W=0 then M=(if C=0 then 1 else 0) else if W=C,I<15 then ng_name_is(P,N,I+1,M,!IO) else M=0 ).
% The three letters after the last dot of the name in the name cells, as one number.
:- pred ng_ext(int::in,int::in,int::out,io::di,io::uo) is det.
ng_ext(I,E0,E,!IO) :-
    rd(ng_name+I,C,!IO),
    ( if (C=0 ; C=0x3b ; I>15) then E=E0 else if C=0x2e then ng_ext(I+1,0,E,!IO) else ng_ext(I+1,((E0<<8) \/ C) /\ 0xffffff,E,!IO) ).
% Load the named file as the system ROM does: the extension says which memory, bank and offset where in it.
:- pred ng_load(int::in,int::in,io::di,io::uo) is det.
ng_load(Bank,Off,!IO) :-
    ng_find(Lba,Size,!IO), ng_ext(0,0,E,!IO),
    ( if Size=0 then rd(ng+22,M,!IO), wr(ng+22,M+1,!IO)
      else
        rd(ng+21,N,!IO), wr(ng+21,N+1,!IO), Src=Lba*2048,
        ( if E=0x505247 then ng_copy(0,Size,Src,0,Off,!IO)                                   % PRG
          else if E=0x464958 then ng_copy(0,Size,Src,1,Off>>1,!IO)                           % FIX
          else if E=0x535052 then ng_copy(0,Size,Src,2,(Bank /\ 3)*0x100000+Off,!IO)         % SPR
          else if E=0x5a3830 then ng_copy(0,Size,Src,3,Off>>1,!IO), ng_zreset(!IO)           % Z80: a new driver starts from its reset
          else if E=0x50434d then ng_copy(0,Size,Src,4,(Bank /\ 1)*0x80000+(Off>>1),!IO)     % PCM
          else true ) ).
:- pred ng_copy(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ng_copy(I,N,Src,Kind,Dst,!IO) :-
    ( if I<N then ng_store(Kind,Dst+I,cart(Src+I),!IO), ng_copy(I+1,N,Src,Kind,Dst,!IO) else true ).
% One byte into one of the memories: 0 program, 1 fix, 2 sprite tiles, 3 Z80, 4 samples.
:- pred ng_store(int::in,int::in,int::in,io::di,io::uo) is det.
ng_store(Kind,A,B,!IO) :-
    ( if Kind=0 then wr(ng_prg+(A /\ 0x1fffff),B,!IO)
      else if Kind=1 then wr(ng_fix+(A /\ 0x1ffff),B,!IO)
      else if Kind=3 then wr(ng_z80+(A /\ 0xffff),B,!IO)
      else
        Base=(if Kind=2 then ng_spr+((A /\ 0x3fffff)>>2) else ng_pcm+((A /\ 0xfffff)>>2)), Sh=(A /\ 3)*8,
        rd(Base,W,!IO), wr(Base,(W /\ (\ (255<<Sh))) \/ (B<<Sh),!IO) ).
:- pred ng_fetch(int::in,int::in,int::out,io::di,io::uo) is det.
ng_fetch(Kind,A,B,!IO) :-
    rd(ng+44,Cart,!IO),
    ( if Kind=4,Cart=1 then rd(ng+52,Vo,!IO), rd(ng+53,Vs,!IO), B=cart(Vo+(A rem int.max(1,Vs)))
      else if Kind=0 then rd(ng_prg+(A /\ 0x1fffff),B,!IO)
      else if Kind=1 then rd(ng_fix+(A /\ 0x1ffff),B,!IO)
      else if Kind=3 then rd(ng_z80+(A /\ 0xffff),B,!IO)
      else Base=(if Kind=2 then ng_spr+((A /\ 0x3fffff)>>2) else ng_pcm+((A /\ 0xfffff)>>2)), rd(Base,W,!IO), B=(W>>((A /\ 3)*8)) /\ 255 ).
% IPL.TXT: one file a line, "NAME.EXT,bank,offset", the offset in hexadecimal; the file ends with $1A.
:- pred ng_ipl_run(int::in,int::in,io::di,io::uo) is det.
ng_ipl_run(P,End,!IO) :-
    ( if P<End,cart(P)\=0x1a then ng_ipl_name(P,0,P1,!IO), ng_ipl_hex(P1+2,0,Off,P2,End,!IO),
        Bank=cart(P1)-0x30, ng_load(Bank,Off,!IO), ng_ipl_run(P2,End,!IO)
      else true ).
:- pred ng_ipl_name(int::in,int::in,int::out,io::di,io::uo) is det.
ng_ipl_name(P,I,P1,!IO) :-
    C=cart(P),
    ( if (C=0x2c ; C<0x20 ; I>14) then wr(ng_name+I,0,!IO), P1=P+1 else wr(ng_name+I,ng_upper(C),!IO), ng_ipl_name(P+1,I+1,P1,!IO) ).
:- pred ng_ipl_hex(int::in,int::in,int::out,int::out,int::in,io::di,io::uo) is det.
ng_ipl_hex(P,V0,V,P1,End,!IO) :-
    C=ng_upper(cart(P)),
    ( if P>=End then V=V0, P1=P
      else if C>=0x30,C=<0x39 then ng_ipl_hex(P+1,V0*16+C-0x30,V,P1,End,!IO)
      else if C>=0x41,C=<0x46 then ng_ipl_hex(P+1,V0*16+C-0x37,V,P1,End,!IO)
      else if (C=0x0d ; C=0x0a ; C=0x20 ; C=0x2c) then ng_ipl_hex_skip(P,P1,End,!IO), V=V0
      else V=V0, P1=P ).
:- pred ng_ipl_hex_skip(int::in,int::out,int::in,io::di,io::uo) is det.
ng_ipl_hex_skip(P,P1,End,!IO) :- C=cart(P), (if P<End,(C=0x0d ; C=0x0a ; C=0x20 ; C=0x2c) then ng_ipl_hex_skip(P+1,P1,End,!IO) else P1=P).
% A Neo Geo cartridge is several ROM chips. The host puts them in one image: "NEOGEOCT", then the
% sizes of five regions as 32-bit numbers (program, fix tiles, Z80 program, samples, sprite tiles),
% and from byte 64 the regions in that order: the program with its byte pairs already the 68000's way
% round, the sprite tiles 128 bytes each in the CD console's layout. Cells at ng for a cartridge:
% +44 set, +45 the board's extra chip (0 none, 1 the Metal Slug X counter device, 2 the PVC chip with
% its RAM), +46..+55 where each region starts and how long it is, +56..+59 the Z80's four banked
% windows, +60/+61 the counter device's command and count, +62 where in the program ROM the window
% at $200000 looks.
:- func ng_is_cart = int.
ng_is_cart = (if cart(0)=0x4e,cart(1)=0x45,cart(2)=0x4f,cart(3)=0x47,cart(4)=0x45,cart(5)=0x4f,cart(6)=0x43,cart(7)=0x54 then 1 else 0).
:- func ng_pvc = int.   ng_pvc = ng+0x1000.     % the PVC chip's RAM, 0x1000 words
:- pred ng_cart_reset(io::di,io::uo) is det.
ng_cart_reset(!IO) :-
    P=cart32le(8), S=cart32le(12), M=cart32le(16), V=cart32le(20), C=cart32le(24),
    wr(ng+44,1,!IO), wr(ng+46,64,!IO), wr(ng+47,P,!IO), wr(ng+48,64+P,!IO), wr(ng+49,S,!IO), wr(ng+50,64+P+S,!IO), wr(ng+51,M,!IO),
    wr(ng+52,64+P+S+M,!IO), wr(ng+53,V,!IO), wr(ng+54,64+P+S+M+V,!IO), wr(ng+55,C,!IO),
    ng_copy(0,int.min(S,0x20000),64+P,1,0,!IO),
    Ngh=(cart(64+0x108)<<8) \/ cart(64+0x109),
    wr(ng+45,(if Ngh=0x0250 then 1 else if (Ngh=0x0268 ; Ngh=0x0269 ; Ngh=0x0271) then 2 else 0),!IO),
    % Three boards (Metal Slug 3, 4 and 5) have no character ROM: the text layer's characters are the
    % last 512 KB of the sprite ROMs, their bytes in a different order, and a row of the layer can
    % choose one of four 128 KB sets. An archive may have that end emptied and the characters in a
    % file of their own, which is then what is used (and one set is all there is).
    ( if (Ngh=0x0256 ; Ngh=0x0263 ; Ngh=0x0268),C>=0x80000 then
        ng_tail(0,64+P+S+M+V,C-0x80000,!IO), rd(ng_spr+0x60000,F0,!IO), ng_tail_used(0x60001,F0,Used,!IO),
        ( if Used=1 then wr(ng+64,ng_spr,!IO), wr(ng+65,0x7ffff,!IO), wr(ng+66,1,!IO) else true )
      else true ),
    wr(ng+56,0xf000,!IO), wr(ng+57,0xe000,!IO), wr(ng+58,0xc000,!IO), wr(ng+59,0x8000,!IO), ng_zreset(!IO).
:- pred ng_tail(int::in,int::in,int::in,io::di,io::uo) is det.
ng_tail(I,Co,T,!IO) :-
    ( if I<0x80000 then
        % the byte's place in the sprite ROMs as the chips hold them (first of a pair, second of a pair,
        % turn about), then where the image keeps that byte: 128 bytes a tile, four bytes a row
        R=T+(I /\ (\ 0x1f))+((I /\ 7)<<2)+(((\ I) /\ 8)>>2)+((I /\ 0x10)>>4), K=R>>1,
        wr(ng_spr+I,cart(Co+(K//64)*128+((K rem 64)//16)*32+((K rem 16)//2)*4+(R /\ 1)*2+1-(K /\ 1)),!IO),
        ng_tail(I+1,Co,T,!IO)
      else true ).
:- pred ng_tail_used(int::in,int::in,int::out,io::di,io::uo) is det.
ng_tail_used(I,F,Used,!IO) :-
    ( if I<0x80000 then rd(ng_spr+I,B,!IO), (if B\=F then Used=1 else ng_tail_used(I+1,F,Used,!IO)) else Used=0 ).
:- pred ng_reset(io::di,io::uo) is det.
ng_reset(!IO) :-
    clear(ng_prg,ng_prg+0x200000,!IO), clear(ng_spr,ng_card+0x2000,!IO), clear(ng,ng+0x2000,!IO),
    wr(ng+64,ng_fix,!IO), wr(ng+65,0x1ffff,!IO),
    ( if ng_is_cart=1 then ng_cart_reset(!IO) else ng_disc_reset(!IO) ).
:- pred ng_disc_reset(io::di,io::uo) is det.
ng_disc_reset(!IO) :-
    wr(ng_name,0x49,!IO), wr(ng_name+1,0x50,!IO), wr(ng_name+2,0x4c,!IO), wr(ng_name+3,0x2e,!IO),
    wr(ng_name+4,0x54,!IO), wr(ng_name+5,0x58,!IO), wr(ng_name+6,0x54,!IO), wr(ng_name+7,0,!IO),
    ng_find(Lba,Size,!IO), ng_ipl_run(Lba*2048,Lba*2048+Size,!IO).
% ---- the 68000's view ----
:- pred ng_read(int::in,int::in,int::out,io::di,io::uo) is det.
ng_read(A,S,V,!IO) :-
    rd(ng+44,Cart,!IO),
    ( if Cart=1,A<0x300000 then ng_cart_read(A,S,V,!IO)
      else if A<0x200000 then rd(ng_prg+A,H,!IO), (if S=1 then V=H else rd(ng_prg+((A+1) /\ 0x1fffff),L,!IO), V=(H<<8) \/ L)
      else if A>=0x400000,A<0x402000 then rd(ng+6,Bk,!IO), rd(ng_pal+Bk*4096+((A /\ 0x1ffe)>>1),W,!IO), V=ng_part(A,S,W)
      else if A>=0x3c0000,A<0x3e0000 then ng_lspc_read(A /\ 0xe,W,!IO), V=ng_part(A,S,W)
      else if A>=0x300000,A<0x3a0000 then
        ng_port(A,H,!IO), (if S=1 then V=H else ng_port(A+1,L,!IO), V=(H<<8) \/ L)
      else if A>=0x800000,A<0x804000 then rd(ng_card+((A /\ 0x3ffe)>>1),B,!IO), V=ng_part(A,S,0xff00 \/ B)
      else if A>=0xe00000,A<0xf00000 then ng_up_read(A,S,V,!IO)
      else if A>=0xff0000 then rd(ng_io+(A /\ 0x1fe),W,!IO), V=ng_part(A,S,W)
      else if A>=0xc00000,A<0xc80000 then rd(ng+17,N,!IO), wr(ng+17,N+1,!IO), wr(ng+18,A,!IO), V=mask(S)
      else V=mask(S) ).
:- func ng_part(int,int,int) = int.
ng_part(A,S,W) = (if S=2 then W else if (A /\ 1)=0 then W>>8 else W /\ 255).
% Controller and status ports, a byte at a time; a pressed button reads 0.
:- pred ng_port(int::in,int::out,io::di,io::uo) is det.
ng_port(A,V,!IO) :-
    R=A /\ 0xfe0001, rd(30,Pad,!IO),
    ( if R=0x300000 then V=255 `xor` ((Pad /\ 15) \/ (((Pad>>6) /\ 1)<<4) \/ (((Pad>>4) /\ 1)<<5) \/ (((Pad>>5) /\ 1)<<6) \/ (((Pad>>8) /\ 1)<<7))
      else if R=0x320000 then rd(ng+11,V,!IO)
      else if R=0x380000 then rd(ng+44,Cart,!IO), V=(if Cart=1 then 0x30 else 0) \/ (15 `xor` (((Pad>>7) /\ 1) \/ (((Pad>>13) /\ 1)<<1)))     % a home cartridge console with no memory card in it
      else V=255 ).
:- pred ng_write(int::in,int::in,int::in,io::di,io::uo) is det.
ng_write(A,S,V,!IO) :-
    rd(ng+44,Cart,!IO),
    ( if Cart=1,A<0x300000 then ng_cart_write(A,S,V,!IO)
      else if A<0x200000 then (if S=1 then wr(ng_prg+A,V,!IO) else wr(ng_prg+A,V>>8,!IO), wr(ng_prg+((A+1) /\ 0x1fffff),V /\ 255,!IO))
      else if A>=0x400000,A<0x402000 then
        rd(ng+6,Bk,!IO), I=ng_pal+Bk*4096+((A /\ 0x1ffe)>>1), rd(I,Old,!IO),
        W=(if S=2 then V else if (A /\ 1)=0 then (Old /\ 255) \/ (V<<8) else (Old /\ 0xff00) \/ V),
        wr(I,W,!IO), wr(I+0x2000,ng_rgb(W),!IO)
      else if A>=0x3c0000,A<0x3e0000 then
        (if S=1,(A /\ 1)=1 then true else ng_lspc_write(A /\ 0xe,(if S=2 then V else V*257),!IO))
      else if A>=0x300000,A<0x3c0000 then ng_out((if S=2 then A+1 else A),V /\ 255,!IO), (if S=2 then ng_out(A,V>>8,!IO) else true)
      else if A>=0x800000,A<0x804000 then (if (S=2 ; (A /\ 1)=1) then wr(ng_card+((A /\ 0x3ffe)>>1),V /\ 255,!IO) else true)
      else if A>=0xe00000,A<0xf00000 then ng_up_write(A,S,V,!IO)
      else if A>=0xff0000 then ng_cd_write(A,S,V,!IO)
      else true ).
% A cartridge machine below $300000: the first megabyte of program ROM, 64 KB of RAM repeated up to
% $1FFFFF, and at $200000 a megabyte's window on the rest of the program ROM, chosen by writing a
% bank number at $2FFFF0. Two boards add a chip there. One (Metal Slug X) answers reads at
% $2FFFE0-$2FFFEF with one bit at a time of a table in the program ROM, counted along by the
% program's writes. The other (the PVC chip) puts 8 KB of RAM at $2FE000: a colour written to one of
% its words comes back split into its five-bit parts, parts written come back joined, and the bank
% window is set from the three bytes at $2FFFF1-$2FFFF3.
:- pred ng_cart_read(int::in,int::in,int::out,io::di,io::uo) is det.
ng_cart_read(A,S,V,!IO) :-
    ( if A<0x100000 then rd(ng+46,Po,!IO), H=cart(Po+A), (if S=1 then V=H else V=(H<<8) \/ cart(Po+A+1))
      else if A<0x200000 then rd(ng_prg+0x100000+(A /\ 0xffff),H,!IO), (if S=1 then V=H else rd(ng_prg+0x100000+((A+1) /\ 0xffff),L,!IO), V=(H<<8) \/ L)
      else rd(ng+45,Board,!IO),
        ( if Board=2,A>=0x2fe000 then rd(ng_pvc+((A /\ 0x1ffe)>>1),W,!IO), V=ng_part(A,S,W)
          else if Board=1,A>=0x2fffe0,A<0x2ffff0 then
            rd(ng+60,Cmd,!IO), rd(ng+61,Cnt,!IO), rd(ng+46,Po,!IO),
            ( if Cmd=1 then W=(cart(Po+0xdedd2+((Cnt>>3) /\ 0xfff))>>((Cnt `xor` 7) /\ 7)) /\ 1, wr(ng+61,Cnt+1,!IO)
              else if Cmd=0xfff then rd(ng_prg+0x10f00a,Sh,!IO), rd(ng_prg+0x10f00b,Sl,!IO), Sel=(((Sh<<8) \/ Sl)-1) /\ 0xffffffff,
                W=(cart(Po+0xdedd2+((Sel>>3) /\ 0xfff))>>((Sel `xor` 7) /\ 7)) /\ 1
              else W=0 ),
            V=ng_part(A,S,W)
          % The plain board counts its banks from the second megabyte of the program ROM. The PVC chip
          % gives a whole address, so in a program file laid out as the chip addresses it the window
          % starts at that address.
          else rd(ng+46,Po,!IO), rd(ng+47,Ps,!IO), rd(ng+62,Bank,!IO),
            Of=(if Board=2 then 0 else 0x100000)+Bank+(A /\ 0xfffff),
            (if Of>=Ps then rd(ng+67,Nx,!IO), wr(ng+67,Nx+1,!IO) else true),      % a count of reads past the end of the program, for the tests
            O=Po+(Of rem int.max(1,Ps)),
            H=cart(O), (if S=1 then V=H else V=(H<<8) \/ cart(O+1)) ) ).
:- pred ng_cart_write(int::in,int::in,int::in,io::di,io::uo) is det.
ng_cart_write(A,S,V,!IO) :-
    ( if A<0x100000 then true
      else if A<0x200000 then (if S=1 then wr(ng_prg+0x100000+(A /\ 0xffff),V,!IO) else wr(ng_prg+0x100000+(A /\ 0xffff),V>>8,!IO), wr(ng_prg+0x100000+((A+1) /\ 0xffff),V /\ 255,!IO))
      else rd(ng+45,Board,!IO),
        ( if Board=2,A>=0x2fe000 then
            Ix=(A /\ 0x1ffe)>>1, I=ng_pvc+Ix, rd(I,Old,!IO),
            W=(if S=2 then V else if (A /\ 1)=0 then (Old /\ 255) \/ (V<<8) else (Old /\ 0xff00) \/ V), wr(I,W,!IO),
            ( if Ix=0xff0 then
                wr(ng_pvc+0xff1,(((((W>>4) /\ 15)<<1) \/ ((W>>13) /\ 1))<<8) \/ ((W /\ 15)<<1) \/ ((W>>12) /\ 1),!IO),
                wr(ng_pvc+0xff2,((W>>15)<<8) \/ (((W>>8) /\ 15)<<1) \/ ((W>>14) /\ 1),!IO)
              else if (Ix=0xff4 ; Ix=0xff5) then
                rd(ng_pvc+0xff4,GB,!IO), rd(ng_pvc+0xff5,SR,!IO),
                wr(ng_pvc+0xff6,((GB /\ 0x1e)>>1) \/ ((GB /\ 0x1e00)>>5) \/ ((SR /\ 0x1e)<<7) \/ ((GB /\ 1)<<12) \/ ((GB /\ 0x100)<<5) \/ ((SR /\ 1)<<14) \/ ((SR /\ 0x100)<<7),!IO)
              else if Ix>=0xff8 then
                rd(ng_pvc+0xff8,W8,!IO), rd(ng_pvc+0xff9,W9,!IO), wr(ng+62,((W8>>8) \/ (W9<<8)) /\ 0xffffff,!IO), ng_bank_note(0,((W8>>8) \/ (W9<<8)) /\ 0xffffff,!IO),
                wr(ng_pvc+0xff8,(W8 /\ 0xfe00) \/ 0xa0,!IO), wr(ng_pvc+0xff9,W9 /\ 0x7fff,!IO)
              else true )
          else if Board=1,A>=0x2fffe0,A<0x2ffff0 then
            Of=A /\ 0xe,
            ( if Of=0 then wr(ng+60,0,!IO) else if (Of=2 ; Of=4) then rd(ng+60,Cmd,!IO), wr(ng+60,Cmd \/ V,!IO)
              else if Of=0xa then wr(ng+60,0,!IO), wr(ng+61,0,!IO) else true )
          else if A>=0x2ffff0 then wr(ng+62,(V /\ 7)*0x100000,!IO), ng_bank_note(0,(V /\ 7)*0x100000,!IO)
          else true ) ).
:- pred ng_bank_note(int::in,int::in,io::di,io::uo) is det.
ng_bank_note(I,B,!IO) :-
    rd(ng+68,N,!IO),
    ( if I<N then rd(ng_fbk+I,X,!IO), (if X=B then true else ng_bank_note(I+1,B,!IO))
      else if N<32 then wr(ng_fbk+N,B,!IO), wr(ng+68,N+1,!IO) else true ).
% A colour word (four bits each of red, green, blue, their three lowest bits above that, and a bit that
% darkens all three) as the host's colour.
:- func ng_rgb(int) = int.
ng_rgb(W) = 0xff000000 \/ (ng_c8((W /\ 15)*2+((W>>12) /\ 1),W)<<16) \/ (ng_c8(((W>>4) /\ 15)*2+((W>>13) /\ 1),W)<<8) \/ ng_c8(((W>>8) /\ 15)*2+((W>>14) /\ 1),W).
:- func ng_c8(int,int) = int.
ng_c8(C5,W) = ((C5*2+1-((W>>15) /\ 1))*255)//63.
% Byte-wide outputs: the sound command, and the latches at $3A0001-$3A001F (bit 4 of the address is the data).
:- pred ng_out(int::in,int::in,io::di,io::uo) is det.
ng_out(A,V,!IO) :-
    R=A /\ 0xfe0001,
    ( if R=0x320000 then wr(ng+10,V,!IO), rd(ng+25,N,!IO), wr(ng+25,N+1,!IO), rd(ng+27,En,!IO), (if En=1 then wr(ng+28,1,!IO) else true)
      else if (A /\ 0xfe000f)=0x3a000f then wr(ng+6,(A>>4) /\ 1,!IO)
      else if (A /\ 0xfe000f)=0x3a0001 then wr(ng+7,(A>>4) /\ 1,!IO)
      else true ).
:- pred ng_lspc_read(int::in,int::out,io::di,io::uo) is det.
ng_lspc_read(R,W,!IO) :-
    ( if (R=0 ; R=2 ; R=8 ; R=10) then rd(ng,Ad,!IO), (if Ad<0x8800 then rd(ng_vram+Ad,W,!IO) else W=0xffff)
      else if (R=4 ; R=12) then rd(ng+1,W,!IO)
      else rd(33,Y,!IO), rd(ng+8,An,!IO), W=((if Y<240 then 0x110+Y else 0xf8+(Y-240))<<7) \/ (An /\ 7) ).
:- pred ng_lspc_write(int::in,int::in,io::di,io::uo) is det.
ng_lspc_write(R,W,!IO) :-
    ( if R=0 then wr(ng,W,!IO)
      else if R=2 then rd(ng,Ad,!IO), (if Ad<0x8800 then wr(ng_vram+Ad,W,!IO) else true),
        rd(ng+1,M,!IO), wr(ng,(Ad /\ 0x8000) \/ ((Ad+M) /\ 0x7fff),!IO)
      else if R=4 then wr(ng+1,W,!IO)
      else if R=6 then wr(ng+2,W,!IO)
      else if R=8 then rd(ng+3,T,!IO), wr(ng+3,(T /\ 0xffff) \/ (W<<16),!IO)
      else if R=10 then rd(ng+3,T,!IO), T1=(T /\ 0xffff0000) \/ W, wr(ng+3,T1,!IO), rd(ng+2,Md,!IO), (if (Md /\ 0x20)\=0 then wr(ng+4,T1,!IO) else true)
      else if R=12 then rd(ng+5,P,!IO), P1=P /\ (7 `xor` (W /\ 7)), wr(ng+5,P1,!IO), (if P1=0 then wr(34,0,!IO) else true)
      else true ).
% The CD unit's registers. Kept as written; the few with an effect here act on it.
:- pred ng_cd_write(int::in,int::in,int::in,io::di,io::uo) is det.
ng_cd_write(A,S,V,!IO) :-
    I=ng_io+(A /\ 0x1fe), rd(I,Old,!IO),
    W=(if S=2 then V else if (A /\ 1)=0 then (Old /\ 255) \/ (V<<8) else (Old /\ 0xff00) \/ V), wr(I,W,!IO),
    R=A /\ 0x1fe, B=W /\ 255, rd(ng+13,Dis,!IO),
    ( if R=0x110 then wr(ng+13,(Dis /\ 5) \/ ((B /\ 1)<<1),!IO)
      else if R=0x114 then wr(ng+13,(Dis /\ 6) \/ (B /\ 1),!IO)
      else if R=0x118 then wr(ng+13,(Dis /\ 3) \/ ((1-(B /\ 1))<<2),!IO)
      else if (R=0x60 ; R=0x7e ; (R>=0x80,R<0x90)) then rd(ng+19,N,!IO), wr(ng+19,N+1,!IO), wr(ng+20,A,!IO)
      else true ).
% The upload zone at $E00000: a window on whichever memory $FF0105 selects (0 sprite tiles, 1 samples,
% 4 Z80, 5 fix); the byte-wide ones sit on the odd addresses.
:- pred ng_up_read(int::in,int::in,int::out,io::di,io::uo) is det.
ng_up_read(A,S,V,!IO) :-
    rd(ng_io+0x104,Ar0,!IO), Ar=Ar0 /\ 7, O=A /\ 0xfffff,
    ( if Ar=0 then rd(ng_io+0x1a0,Bk,!IO), ng_fetch(2,(Bk /\ 3)*0x100000+O,H,!IO),
        (if S=1 then V=H else ng_fetch(2,(Bk /\ 3)*0x100000+O+1,L,!IO), V=(H<<8) \/ L)
      else Kind=(if Ar=1 then 4 else if Ar=4 then 3 else 1), rd(ng_io+0x1a2,Pb,!IO),
        ng_fetch(Kind,(if Kind=4 then (Pb /\ 1)*0x80000 else 0)+(O>>1),B,!IO), V=ng_part(A,S,0xff00 \/ B) ).
:- pred ng_up_write(int::in,int::in,int::in,io::di,io::uo) is det.
ng_up_write(A,S,V,!IO) :-
    rd(ng_io+0x104,Ar0,!IO), Ar=Ar0 /\ 7, O=A /\ 0xfffff,
    ( if Ar=0 then rd(ng_io+0x1a0,Bk,!IO), Base=(Bk /\ 3)*0x100000+O,
        (if S=1 then ng_store(2,Base,V,!IO) else ng_store(2,Base,V>>8,!IO), ng_store(2,Base+1,V /\ 255,!IO))
      else if (S=2 ; (A /\ 1)=1) then Kind=(if Ar=1 then 4 else if Ar=4 then 3 else 1), rd(ng_io+0x1a2,Pb,!IO),
        ng_store(Kind,(if Kind=4 then (Pb /\ 1)*0x80000 else 0)+(O>>1),V /\ 255,!IO)
      else true ).
% ---- interrupts and the frame ----
% On a CD system vertical blank is level 2 and the timer level 1. A waiting interrupt stays waiting
% until the program acknowledges it at $3C000C.
:- pred ng_irq_take(io::di,io::uo) is det.
ng_irq_take(!IO) :-
    rd(ng+5,P,!IO), rd(17,F,!IO), Mask=(F>>8) /\ 7, rd(ng+44,Cart,!IO),
    ( if Cart=1 then          % a cartridge machine has the two the other way round
        ( if (P /\ 2)\=0,Mask<2 then interrupt(0,2,!IO) else if (P /\ 4)\=0,Mask<1 then interrupt(0,1,!IO) else true )
      else if (P /\ 4)\=0,Mask<2 then interrupt(0,2,!IO)
      else if (P /\ 2)\=0,Mask<1 then interrupt(0,1,!IO)
      else true ).
:- pred ng_scanline(int::in,io::di,io::uo) is det.
ng_scanline(Y,!IO) :-
    (if Y<224 then ng_render(Y,!IO) else true),
    rd(ng+2,Md,!IO),
    ( if Y=224 then
        rd(ng+5,P,!IO), wr(ng+5,P \/ 4,!IO), wr(34,1,!IO),
        (if (Md /\ 0x40)\=0 then rd(ng+3,T,!IO), wr(ng+4,T,!IO) else true),
        rd(ng+9,At,!IO), (if At=0 then wr(ng+9,Md>>8,!IO), rd(ng+8,An,!IO), wr(ng+8,(An+1) /\ 7,!IO) else wr(ng+9,At-1,!IO))
      else true ),
    % the timer counts pixels, 384 a line
    ( if (Md /\ 0x10)\=0 then
        rd(ng+4,C,!IO), C1=signed(C,4)-384,
        ( if C1<0 then rd(ng+5,P2,!IO), wr(ng+5,P2 \/ 2,!IO), wr(34,1,!IO),
            (if (Md /\ 0x80)\=0 then rd(ng+3,T2,!IO), wr(ng+4,(C1+T2+1) /\ 0xffffffff,!IO) else wr(ng+4,0x7fffffff,!IO))
          else wr(ng+4,C1,!IO) )
      else true ),
    cpu_run(0,768,!IO),
    rd(ng+29,ZOn,!IO), (if ZOn=1 then rd(z+24,ZC,!IO), wr(z+24,(signed(ZC,4)-256) /\ 0xffffffff,!IO), ng_zloop(0,!IO) else true),
    ng_timers(1536,!IO), fm_line_end(!IO).         % the frame loop takes this line's output samples next
% ---- the picture ----
% Which of the 256 lines of a sprite's graphics is shown on line L of it at vertical shrink Z: the tile
% (0-15) in the upper four bits and the row in the lower. The console looks this up in a table ROM of
% its own, which is not available here; at full size it is the line itself, and below that the lines are
% picked evenly, which keeps the height exact but can choose a neighbouring row to the real machine's.
:- func ng_l0(int,int) = int.
ng_l0(Z,L) = (if Z=255 then L else if L>Z then 255 else (L*256)//(Z+1)).
% The pixels of a 16-wide tile row that are kept at each horizontal shrink (bit n: pixel n).
:- func ng_zx(int) = int.
ng_zx(Z) = ( if Z<4 then (0x1114111001100100>>(Z*16)) /\ 0xffff
             else if Z<8 then (0x5555555451545114>>((Z-4)*16)) /\ 0xffff
             else if Z<11 then (0xd75d575d5755>>((Z-8)*16)) /\ 0xffff
             else if Z<14 then (0xf7dff7ddd7dd>>((Z-11)*16)) /\ 0xffff
             else if Z=14 then 0xffdf else 0xffff ).
:- pred ng_render(int::in,io::di,io::uo) is det.
ng_render(Y,!IO) :-
    rd(ng+13,Dis,!IO), rd(ng+6,Bk,!IO), Row=Y*320, Pal=ng_pal+0x2000+Bk*4096,
    ( if (Dis /\ 4)\=0 then fill_line(Row,Row+320,0xff000000,!IO)
      else
        clear(ng_line,ng_line+512,!IO),
        (if (Dis /\ 2)=0 then ng_sprites(0,0,Y,0,0,0,0,!IO) else true),
        rd(Pal+4095,Back,!IO), ng_line_out(0,Row,Pal,Back,!IO),
        ( if (Dis /\ 1)=0 then
            rd(ng+64,FxB,!IO), rd(ng+65,FxM,!IO), rd(ng+66,FxK,!IO),
            (if FxK=1 then ng_fix_bank(0,0,0,Y>>3,FxBank,!IO), FxAdd=0x1000*(FxBank `xor` 3) else FxAdd=0),
            ng_fix_line(0,Y,Row,Pal,FxB,FxM,FxAdd,!IO)
          else true ) ).
% The set of characters a row of the text layer uses on the boards that have four: two runs of video
% RAM are read as a list, from the top row down; an entry of $0200 in the first with $FFxx in the second
% changes the set to the low two bits of xx from that row on, and takes up two rows.
:- pred ng_fix_bank(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ng_fix_bank(K,Yi,Bank,Want,Out,!IO) :-
    ( if Yi<32 then
        rd(ng_vram+0x7500+K,A,!IO), rd(ng_vram+0x7580+K,B,!IO),
        ( if A=0x0200,(B /\ 0xff00)=0xff00 then
            Bank1=B /\ 3,
            ( if (Yi=Want ; Yi+1=Want) then Out=Bank1 else ng_fix_bank(K+2,Yi+2,Bank1,Want,Out,!IO) )
          else ( if Yi=Want then Out=Bank else ng_fix_bank(K+2,Yi+1,Bank,Want,Out,!IO) ) )
      else Out=Bank ).
:- pred ng_line_out(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ng_line_out(X,Row,Pal,Back,!IO) :-
    ( if X<320 then rd(ng_line+X,V,!IO), (if V=0 then wr(fb+Row+X,Back,!IO) else rd(Pal+V-1,C,!IO), wr(fb+Row+X,C,!IO)),
        ng_line_out(X+1,Row,Pal,Back,!IO)
      else true ).
% Sprites in order, later ones over earlier ones, at most 96 on a line. A sprite with the sticky bit
% stands to the right of the one before it and takes that one's vertical place, height and shrink.
:- pred ng_sprites(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ng_sprites(N,Cnt,Y,PX,PY,PR,PZ,!IO) :-
    ( if N<381,Cnt<96 then
        rd(ng_vram+0x8000+N,S2,!IO), rd(ng_vram+0x8200+N,S3,!IO), rd(ng_vram+0x8400+N,S4,!IO), ZX=(S2>>8) /\ 15,
        ( if (S3 /\ 0x40)\=0 then X=PX, SY=PY, Rows=PR, ZY=PZ else X=S4>>7, SY=S3>>7, Rows=S3 /\ 0x3f, ZY=S2 /\ 255 ),
        Line=(Y+16+SY) /\ 0x1ff, NX=(X+ZX+1) /\ 0x1ff,
        ( if Rows\=0,Line<Rows*16 then
            ZL0=Line /\ 255, Inv0=(Line>>8) /\ 1, ZL1=(if Inv0=1 then ZL0 `xor` 255 else ZL0),
            ( if Rows>32 then Per=(ZY+1)*2, ZL2=ZL1 rem Per, (if ZL2>ZY then ZL=Per-1-ZL2, Inv=1-Inv0 else ZL=ZL2, Inv=Inv0)
              else ZL=ZL1, Inv=Inv0 ),
            E=ng_l0(ZY,ZL), Ti=(if Inv=1 then (E>>4) `xor` 31 else E>>4), Ty0=(if Inv=1 then (E /\ 15) `xor` 15 else E /\ 15),
            rd(ng_vram+N*64+Ti*2,C0,!IO), rd(ng_vram+N*64+Ti*2+1,At,!IO), rd(ng+2,Md,!IO), rd(ng+8,An,!IO),
            C1=C0 \/ ((At /\ 0xf0)<<12),
            Code=( if (Md /\ 8)\=0 then C1 else if (At /\ 8)\=0 then (C1 /\ (\ 7)) \/ (An /\ 7) else if (At /\ 4)\=0 then (C1 /\ (\ 3)) \/ (An /\ 3) else C1 ),
            Ty=(if (At /\ 2)\=0 then Ty0 `xor` 15 else Ty0),
            ng_tile(Code,Ty,Left,Right,!IO),
            ng_sprite_px(0,X,ng_zx(ZX),At /\ 1,(At>>8)*16,Left,Right,!IO),
            ng_sprites(N+1,Cnt+1,Y,NX,SY,Rows,ZY,!IO)
          else ng_sprites(N+1,Cnt,Y,NX,SY,Rows,ZY,!IO) )
      else true ).
% The two halves of row Ty of a sprite tile, from the CD console's tile RAM or the cartridge's tile ROM.
:- pred ng_tile(int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ng_tile(Code,Ty,Left,Right,!IO) :-
    rd(ng+44,Cart,!IO), Lower=(Ty>>3) /\ 1,
    ( if Cart=0 then Cell=ng_spr+((Code /\ 0x7fff)*32)+(Ty /\ 7), rd(Cell+(2+Lower)*8,Left,!IO), rd(Cell+Lower*8,Right,!IO)
      else rd(ng+54,Co,!IO), rd(ng+55,Cs,!IO), B=Co+((Code*128) rem int.max(128,Cs))+(Ty /\ 7)*4,
        Left=cart32le(B+(2+Lower)*32), Right=cart32le(B+Lower*32) ).
% Sixteen pixels of a tile row: Left and Right hold eight pixels each as four bit planes (bytes for
% planes 1, 0, 3, 2 from the low byte up), bit 0 the leftmost.
:- pred ng_sprite_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ng_sprite_px(I,X,Keep,Flip,Pal,Left,Right,!IO) :-
    ( if I<16 then
        ( if ((Keep>>I) /\ 1)=1 then
            Sx=(if Flip=1 then 15-I else I), W=(if Sx<8 then Left else Right), Bt=Sx /\ 7,
            Px=((W>>(8+Bt)) /\ 1) \/ (((W>>Bt) /\ 1)<<1) \/ (((W>>(24+Bt)) /\ 1)<<2) \/ (((W>>(16+Bt)) /\ 1)<<3),
            (if Px\=0,X<320 then wr(ng_line+X,Pal+Px+1,!IO) else true),
            ng_sprite_px(I+1,(X+1) /\ 0x1ff,Keep,Flip,Pal,Left,Right,!IO)
          else ng_sprite_px(I+1,X,Keep,Flip,Pal,Left,Right,!IO) )
      else true ).
% The fix layer: 40 columns of 8x8 tiles over everything, the map stored a column at a time 32 tiles
% high with rows 2 to 29 showing. A tile is 32 bytes, two pixels a byte (left one in the low half),
% the four column pairs in the order third, fourth, first, second.
:- pred ng_fix_line(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ng_fix_line(Col,Y,Row,Pal,Fb,Fm,Add,!IO) :-
    ( if Col<40 then
        rd(ng_vram+0x7000+Col*32+(Y>>3)+2,W,!IO), T=Fb+(((((W /\ 0xfff)+Add)*32) \/ (Y /\ 7)) /\ Fm), P=Pal+(W>>12)*16, D=fb+Row+Col*8,
        rd(T+16,B0,!IO), rd(T+24,B1,!IO), rd(T,B2,!IO), rd(T+8,B3,!IO),
        ng_fix_px(D,P,B0,!IO), ng_fix_px(D+2,P,B1,!IO), ng_fix_px(D+4,P,B2,!IO), ng_fix_px(D+6,P,B3,!IO),
        ng_fix_line(Col+1,Y,Row,Pal,Fb,Fm,Add,!IO)
      else true ).
:- pred ng_fix_px(int::in,int::in,int::in,io::di,io::uo) is det.
ng_fix_px(D,P,B,!IO) :-
    (if (B /\ 15)\=0 then rd(P+(B /\ 15),C,!IO), wr(D,C,!IO) else true),
    (if (B>>4)\=0 then rd(P+(B>>4),C2,!IO), wr(D+1,C2,!IO) else true).
% ---- the system ROM's part, carried out here ----
:- pred ngb(int::in,int::out,io::di,io::uo) is det.
ngb(A,V,!IO) :- rd(ng_prg+A,V,!IO).
:- pred ngs(int::in,int::in,io::di,io::uo) is det.
ngs(A,V,!IO) :- wr(ng_prg+A,V /\ 255,!IO).
:- pred ng_rts(io::di,io::uo) is det.
ng_rts(!IO) :- pop(0,4,PC,!IO), wr(16,PC,!IO).
% Called when the 68000 is about to run an instruction at P in the system ROM's space.
:- pred ng_bios(int::in,io::di,io::uo) is det.
ng_bios(P,!IO) :-
    rd(ng+24,Li,!IO), wr(ng+0x80+(Li /\ 63),P,!IO), wr(ng+24,Li+1,!IO),
    ( if P=0xc00402 then ng_boot(!IO)
      else if P=0xc0055e then ng_reset(!IO), ng_boot(!IO)       % back to the console's own menu: here, the disc starts again from its load list
      else if P=0xc00438 then ng_int1(!IO)
      else if P=0xc00444 then rd(ng+12,Cur,!IO), ngb(0x114,Eye,!IO), rd(ng+44,Cart,!IO), rd(ng+46,Po,!IO),
        ng_user((if Cur=0,Cart=1,cart(Po+0x114)=1 then 1 else if Cur=0,Cart=0,Eye=1 then 1 else 2),!IO)
      else if P=0xc0044a then ng_sysio(1,!IO)
      else if P=0xc00700 then ng_rts(!IO)                 % back from a routine of the game that was called from here
      else if (P=0xc0043e ; P=0xc00450 ; P=0xc00456 ; P=0xc0045c ; P=0xc00462 ; P=0xc0046e ; P=0xc00474 ; P=0xc004d4 ; P=0xc004da) then ng_rts(!IO)
      else if P=0xc00468 then ngs(0x10fdc6,0x80,!IO), ng_rts(!IO)                    % memory card: none inserted
      else if P=0xc004c2 then ng_fix_clear(0,!IO), ng_rts(!IO)
      else if P=0xc004c8 then ng_lsp(0,!IO), ng_rts(!IO)
      else if P=0xc004ce then ng_rts(!IO)
      else if (P=0xc00552 ; P=0xc00564) then rd(8,A0,!IO), ng_list(A0 /\ 0x1fffff,0,!IO), ng_rts(!IO)
      else if P=0xc0056a then rd(0,D0,!IO), wr(ng+26,D0 /\ 0xffff,!IO), ng_cdda(D0 /\ 0xffff,!IO), ng_rts(!IO)
      else if P=0xc00570 then rd(0,D0,!IO), wr(ng+13,7 `xor` (D0 /\ 7),!IO), ng_rts(!IO)
      else rd(ng+15,N,!IO), wr(ng+15,N+1,!IO), wr(ng+16,P,!IO), wr(19,0x10000,!IO), wr(20,P,!IO), wr(18,1,!IO) ).
% Start-up: what the ROM leaves in its part of RAM, then the game's USER routine is asked to initialise.
:- pred ng_boot(io::di,io::uo) is det.
ng_boot(!IO) :-
    clear(ng_prg+0x10f300,ng_prg+0x110000,!IO),
    ngs(0x10fd83,1,!IO),                    % nationality: 0 Japan, 1 USA, 2 Europe
    ngs(0x10fd94,1,!IO), ngs(0x10fd9a,1,!IO),
    ngs(0x10f6d9,1,!IO),
    wr(ng+13,0,!IO), ng_fix_clear(0,!IO), ng_lsp(0,!IO), wr(ng+12,0,!IO), wr(ym+534,264,!IO), wr(sat+50,0,!IO),
    ng_user(0,!IO).
% Hand the game a USER request: 0 initialise, 2 run. Coming back from one (a jump to SYSTEM_RETURN) asks for the game.
:- pred ng_user(int::in,io::di,io::uo) is det.
ng_user(Req,!IO) :-
    ngs(0x10fdae,Req,!IO), wr(ng+12,Req,!IO), ngs(0x10fd80,0,!IO),
    wr(15,0x10f300,!IO), set_sr(0,(if Req=0 then 0x2700 else 0x2000),!IO), wr(16,0x122,!IO).
% The ROM's vertical-blank routine, which a game's own handler jumps to while the ROM is in charge.
:- pred ng_int1(io::di,io::uo) is det.
ng_int1(!IO) :-
    rd(ng+5,P,!IO), P1=P /\ 3, wr(ng+5,P1,!IO), (if P1=0 then wr(34,0,!IO) else true),
    % Inferred, not documented: the cartridge games' own start-up animations set the byte at $10FE8C and
    % wait for it to clear while the ROM has the vertical blank, so the ROM's routine must clear it
    % every frame. Done for cartridges only; nothing on a disc has been seen to need it.
    rd(ng+44,CartI,!IO), (if CartI=1 then ngs(0x10fe8c,0,!IO) else true),
    ng_sysio(0,!IO),
    pop(0,2,SR,!IO), pop(0,4,PC,!IO), set_sr(0,SR,!IO), wr(16,PC,!IO).
% SYSTEM_IO: the controllers into RAM as the games expect them (a pressed button is a 1 here), and a
% press of Start by someone not playing is passed to the game's PLAYER_START routine.
:- pred ng_sysio(int::in,io::di,io::uo) is det.
ng_sysio(Called,!IO) :-
    rd(30,Pad,!IO),
    Cur=(Pad /\ 15) \/ (((Pad>>6) /\ 1)<<4) \/ (((Pad>>4) /\ 1)<<5) \/ (((Pad>>5) /\ 1)<<6) \/ (((Pad>>8) /\ 1)<<7),
    ngb(0x10fd96,Prev,!IO), ngb(0x10fd99,Tm,!IO), Chg=Cur /\ (255 `xor` Prev),
    Tm1=(if Cur\=Prev then 16 else if Tm=0 then 8 else Tm-1), Rep=(if Cur=Prev,Tm=0 then Cur else Chg),
    ngs(0x10fd95,Prev,!IO), ngs(0x10fd96,Cur,!IO), ngs(0x10fd97,Chg,!IO), ngs(0x10fd98,Rep,!IO), ngs(0x10fd99,Tm1,!IO),
    St=((Pad>>7) /\ 1) \/ (((Pad>>13) /\ 1)<<1), ngb(0x10fdac,StPrev,!IO), StChg=St /\ (255 `xor` StPrev),
    ngs(0x10fdac,St,!IO), ngs(0x10fdad,StChg,!IO), ngs(0x10fedc,St,!IO), ngs(0x10fedd,StChg,!IO),
    ngb(0x10fe8b,F0,!IO), ngs(0x10fe8b,F0+1,!IO), (if F0=255 then ngb(0x10fe8a,F1,!IO), ngs(0x10fe8a,F1+1,!IO) else true),
    ngb(0x10fdb6,Playing,!IO),
    ( if Called=1,(StChg /\ 1)=1,Playing\=1 then
        ngs(0x10fdb4,1,!IO), push(0,4,0xc00700,!IO), wr(16,0x128,!IO)
      else if Called=1 then ng_rts(!IO)
      else true ).
:- pred ng_fix_clear(int::in,io::di,io::uo) is det.
ng_fix_clear(I,!IO) :-
    ( if I<0x500 then wr(ng_vram+0x7000+I,(if (I<32 ; I>=0x4e0) then 0x20 else 0xff),!IO), ng_fix_clear(I+1,!IO) else true ).
:- pred ng_lsp(int::in,io::di,io::uo) is det.
ng_lsp(I,!IO) :-
    ( if I<512 then wr(ng_vram+0x8000+I,0x0fff,!IO), wr(ng_vram+0x8200+I,0,!IO), wr(ng_vram+0x8400+I,0xbe00,!IO),
        (if I<64 then wr(ng_vram+I,(if (I /\ 1)=0 then 0xff else 0),!IO) else true), ng_lsp(I+1,!IO)
      else true ).
% A list of files to load, as BIOSF_LOADFILE takes it: name ending in 0, bank byte, a byte of padding
% if needed to reach an even address, destination as a long word; a 0 where a name would start ends it.
:- pred ng_list(int::in,int::in,io::di,io::uo) is det.
ng_list(A,K,!IO) :-
    ngb(A,C,!IO),
    ( if (C=0 ; K>=32) then true
      else ng_list_name(A,0,A1,!IO), ngb(A1,Bank,!IO), A2=(A1+2) /\ (\ 1),
        ngb(A2,B3,!IO), ngb(A2+1,B2,!IO), ngb(A2+2,B1,!IO), ngb(A2+3,B0,!IO),
        ng_load(Bank,(B3<<24) \/ (B2<<16) \/ (B1<<8) \/ B0,!IO), ng_list(A2+4,K+1,!IO) ).
:- pred ng_list_name(int::in,int::in,int::out,io::di,io::uo) is det.
ng_list_name(A,I,A1,!IO) :-
    ngb(A,C,!IO),
    ( if (C=0 ; I>14) then wr(ng_name+I,0,!IO), A1=A+1 else wr(ng_name+I,ng_upper(C),!IO), ng_list_name(A+1,I+1,A1,!IO) ).
% ---- Neo Geo CD sound ----
% A Z80 at 4 MHz with 64 KB of RAM holding the driver from the disc, and a YM2610: four FM channels
% (the YM2612 model's channels 1, 2, 4 and 5 at this chip's clock), three square-wave channels with
% noise and an envelope (SSG), six channels of 4-bit ADPCM samples at 18.5 kHz from the sample
% memory, and two timers whose overflow interrupts the Z80. The 68000 hands the Z80 one command byte
% at a time ($320000, which raises the Z80's NMI when that is enabled) and reads one reply byte back.
% More cells at ng: +27 NMI enabled, +28 NMI waiting, +29 Z80 running, +30/+31 timer A's clock and
% count, +32/+33 timer B's, +34 timer flags (bit 0 A, 1 B), +35 ADPCM channels that reached their
% end, +36 ADPCM clock, +38/+39 timer A and B values, +40 timer control, +41 interrupt enable kept
% over an NMI, +43 CD track position kept over a pause.
:- func ng_ssg = int.   ng_ssg = ng+0x600.     % 16 registers, then +16..18 tone clocks, +19..21 tone outputs, +22 noise clock, +23 noise bits, +24 envelope clock, +25 envelope place
:- func ng_ar = int.    ng_ar = ng+0x640.      % ADPCM-A registers $00-$2F
:- func ng_ab = int.    ng_ab = ng+0x6c0.      % ADPCM-B: +0 playing, +1 place in bytes (0x1000000: take the start address at the next fetch), +2 half bytes waiting, +3 how many, +4 place between two samples (16 bits), +5 level, +6 step, +7 output, +8 output before, +9 clock; +0x10..0x1b its registers
:- func ng_fbk = int.   ng_fbk = ng+0x740.     % up to 32 different program bank values seen (a count is in ng+68)
:- func ng_ad = int.    ng_ad = ng+0x680.      % six channels of eight cells: +0 playing, +1 place (in half bytes), +2 end, +3 level, +4 step, +5 output
% The Z80's memory: all RAM on the CD console; on a cartridge its ROM, fixed up to $7FFF, then four
% windows of 16, 8, 4 and 2 KB each showing whichever part of the ROM was last asked for, and 2 KB of RAM.
:- pred ng_zread(int::in,int::out,io::di,io::uo) is det.
ng_zread(A,V,!IO) :-
    rd(ng+44,Cart,!IO),
    ( if (Cart=0 ; A>=0xf800) then rd(ng_z80+A,V,!IO)
      else
        rd(ng+50,Mo,!IO), rd(ng+51,Ms0,!IO), Ms=int.max(1,Ms0),
        ( if A<0x8000 then V=cart(Mo+(A rem Ms))
          else if A<0xc000 then rd(ng+59,B3,!IO), V=cart(Mo+((B3+A-0x8000) rem Ms))
          else if A<0xe000 then rd(ng+58,B2,!IO), V=cart(Mo+((B2+A-0xc000) rem Ms))
          else if A<0xf000 then rd(ng+57,B1,!IO), V=cart(Mo+((B1+A-0xe000) rem Ms))
          else rd(ng+56,B0,!IO), V=cart(Mo+((B0+A-0xf000) rem Ms)) ) ).
:- pred ng_zreset(io::di,io::uo) is det.
ng_zreset(!IO) :- clear(z,z+24,!IO), wr(z+24,0,!IO), wr(ng+27,0,!IO), wr(ng+28,0,!IO), wr(ng+29,1,!IO).
:- pred ng_zloop(int::in,io::di,io::uo) is det.
ng_zloop(Skip,!IO) :-
    rd(z+24,Bal0,!IO), Bal=signed(Bal0,4),
    ( if Bal<0 then
        rd(ng+28,Nmi,!IO), rd(ng+34,Fl,!IO), rd(z+12,IFF,!IO), rd(z+11,Halt,!IO), rd(19,Bad,!IO), rd(z+17,R,!IO),
        ( if Bad\=0 then wr(z+24,0,!IO)
          else if Nmi=1 then
            wr(ng+28,0,!IO), wr(ng+41,IFF,!IO), rd(z+9,PC,!IO), zpush(PC,!IO), wr(z+9,0x66,!IO), wr(z+12,0,!IO), wr(z+11,0,!IO),
            rd(z+24,B1,!IO), wr(z+24,(signed(B1,4)+5) /\ 0xffffffff,!IO), ng_zloop(0,!IO)
          else if (Fl /\ 3)\=0,IFF=1,Skip=0 then
            rd(z+9,PC,!IO), zpush(PC,!IO), wr(z+9,0x38,!IO), wr(z+12,0,!IO), wr(z+11,0,!IO),
            rd(z+24,B1,!IO), wr(z+24,(signed(B1,4)+7) /\ 0xffffffff,!IO), wr(z+17,(R /\ 128) \/ ((R+1) /\ 127),!IO), ng_zloop(0,!IO)
          else if Halt=1 then N=(3-Bal)//4, wr(z+24,(Bal+4*N) /\ 0xffffffff,!IO), wr(z+17,(R /\ 128) \/ ((R+N) /\ 127),!IO)
          else
            rd(z+9,PC,!IO), dbg_pc(1,PC,!IO), ng_zread((PC+1) /\ 65535,O2,!IO), zfetch(O,!IO),
            wr(z+17,(R /\ 128) \/ ((R+(if (O=0xcb ; O=0xed ; O=0xdd ; O=0xfd) then 2 else 1)) /\ 127),!IO),
            zstep(O,!IO),
            (if O=0xed,O2=0x45 then rd(ng+41,Kept,!IO), wr(z+12,Kept,!IO) else true),       % RETN puts the interrupt enable back
            rd(z+9,PC1,!IO), rd(z+24,B2,!IO), wr(z+24,(signed(B2,4)+gg_extra(O,O2,PC,PC1)) /\ 0xffffffff,!IO),
            ng_zloop((if O=0xfb then 1 else 0),!IO) )
      else true ).
% Z80 ports: only address bits 2 and 3 choose on a read; bit 4 as well tells NMI enable from disable on a write.
:- pred ng_zin(int::in,int::out,io::di,io::uo) is det.
ng_zin(Port,V,!IO) :-
    Sel=Port /\ 0x0c, rd(ng+44,Cart,!IO),
    ( if Sel=8,Cart=1 then W=Port /\ 3, wr(ng+56+W,((Port>>8) /\ 255)*(0x800<<W),!IO), V=0      % a read here sets one of the four banked windows
      else if Sel=0 then rd(ng+10,V,!IO), wr(ng+28,0,!IO)
      else if Sel=4 then
        ( if (Port /\ 3)=0 then rd(ng+34,Fl,!IO), V=Fl /\ 3
          else if (Port /\ 3)=1 then rd(45,Adr,!IO), (if Adr<16 then rd(ng_ssg+Adr,V,!IO) else V=0)
          else if (Port /\ 3)=2 then rd(ng+35,E,!IO), rd(ng+69,Hid,!IO), V=E /\ (\ Hid) /\ 0xbf
          else V=0 )
      else V=0 ).
:- pred ng_zout(int::in,int::in,io::di,io::uo) is det.
ng_zout(Port,V,!IO) :-
    Sel=Port /\ 0x0c,
    ( if Sel=0 then wr(ng+10,0,!IO)
      else if Sel=4 then ng_ym(Port /\ 3,V,!IO)
      else if Sel=0x0c then wr(ng+11,V,!IO)
      else wr(ng+27,(if (Port /\ 0x10)=0 then 1 else 0),!IO) ).
% A write to the YM2610: ports 0 and 2 latch a register address in the first or second set, 1 and 3 write it.
:- pred ng_ym(int::in,int::in,io::di,io::uo) is det.
ng_ym(P,V,!IO) :-
    ( if (P /\ 1)=0 then wr(45,V \/ ((P>>1)<<8),!IO)
      else
        rd(45,Adr,!IO), R=Adr /\ 255, Set=Adr>>8,
        ( if Set=0,R<16 then wr(ng_ssg+R,V,!IO), (if R=13 then wr(ng_ssg+24,0,!IO), wr(ng_ssg+25,0,!IO) else true)
          else if Set=0,R=0x1c then rd(ng+35,E,!IO), wr(ng+35,E /\ (\ (V /\ 0xbf)),!IO), wr(ng+69,V /\ 0xbf,!IO)     % end flags named are cleared, and hidden while named
          else if Set=0,R<0x1c then rd(ng+44,CartY,!IO), (if CartY=1 then ng_adb_reg(R,V,!IO) else true)      % the CD console's chip has no ADPCM-B
          else if Set=0,R<0x20 then true
          else if Set=1,R<0x30 then ng_adpcm_reg(R,V,!IO)
          else if Set=0,R=0x24 then rd(ng+38,TA,!IO), wr(ng+38,(TA /\ 3) \/ (V<<2),!IO)
          else if Set=0,R=0x25 then rd(ng+38,TA,!IO), wr(ng+38,(TA /\ 0x3fc) \/ (V /\ 3),!IO)
          else if Set=0,R=0x26 then wr(ng+39,V,!IO)
          else if Set=0,R=0x27 then
            rd(ng+40,Old,!IO), rd(ng+34,Fl,!IO), wr(ng+40,V,!IO),
            wr(ng+34,Fl /\ (\ ((V>>4) /\ 3)),!IO),
            (if (V /\ 1)\=0,(Old /\ 1)=0 then rd(ng+38,TA,!IO), wr(ng+31,TA,!IO) else true),
            (if (V /\ 2)\=0,(Old /\ 2)=0 then rd(ng+39,TB,!IO), wr(ng+33,TB,!IO) else true),
            ym_write(P,V,!IO)
          else ym_write(P,V,!IO) ) ).
% The timers: A counts once every 144 clocks of the chip (432 of the machine's 24 MHz) from its 10-bit
% value up to 1024, B sixteen times slower from its 8-bit value to 256; an overflow reloads the count
% and, if the control register asks, raises the flag that holds the Z80's interrupt line.
:- pred ng_timers(int::in,io::di,io::uo) is det.
ng_timers(Mclk,!IO) :-
    rd(ng+40,Ctl,!IO),
    ( if (Ctl /\ 1)\=0 then rd(ng+30,A0,!IO), A1=A0+Mclk, wr(ng+30,A1 rem 432,!IO), ng_timer_a(A1//432,Ctl,!IO) else true ),
    ( if (Ctl /\ 2)\=0 then rd(ng+32,B0,!IO), B1=B0+Mclk, wr(ng+32,B1 rem 6912,!IO), ng_timer_b(B1//6912,Ctl,!IO) else true ).
:- pred ng_timer_a(int::in,int::in,io::di,io::uo) is det.
ng_timer_a(N,Ctl,!IO) :-
    ( if N>0 then rd(ng+31,C,!IO),
        ( if C>=1023 then rd(ng+38,TA,!IO), wr(ng+31,TA,!IO), (if (Ctl /\ 4)\=0 then rd(ng+34,Fl,!IO), wr(ng+34,Fl \/ 1,!IO) else true)
          else wr(ng+31,C+1,!IO) ),
        ng_timer_a(N-1,Ctl,!IO)
      else true ).
:- pred ng_timer_b(int::in,int::in,io::di,io::uo) is det.
ng_timer_b(N,Ctl,!IO) :-
    ( if N>0 then rd(ng+33,C,!IO),
        ( if C>=255 then rd(ng+39,TB,!IO), wr(ng+33,TB,!IO), (if (Ctl /\ 8)\=0 then rd(ng+34,Fl,!IO), wr(ng+34,Fl \/ 2,!IO) else true)
          else wr(ng+33,C+1,!IO) ),
        ng_timer_b(N-1,Ctl,!IO)
      else true ).
% ADPCM-A. Register 0 starts (bit 7 clear) or stops (bit 7 set) the channels named in bits 0-5; a
% start takes the channel's start and end addresses, which count in 256-byte steps.
:- pred ng_adpcm_reg(int::in,int::in,io::di,io::uo) is det.
ng_adpcm_reg(R,V,!IO) :- wr(ng_ar+R,V,!IO), (if R=0 then ng_adpcm_key(0,V,!IO) else true).
:- pred ng_adpcm_key(int::in,int::in,io::di,io::uo) is det.
ng_adpcm_key(C,V,!IO) :-
    ( if C<6 then
        ( if ((V>>C) /\ 1)=1 then
            ( if (V /\ 0x80)=0 then
                rd(ng_ar+0x10+C,SL,!IO), rd(ng_ar+0x18+C,SH,!IO), rd(ng_ar+0x20+C,EL,!IO), rd(ng_ar+0x28+C,EH,!IO), D=ng_ad+C*8,
                wr(D,1,!IO), wr(D+1,((SL \/ (SH<<8))<<8)*2,!IO), wr(D+2,(((EL \/ (EH<<8))<<8) \/ 255)*2,!IO), wr(D+3,0,!IO), wr(D+4,0,!IO), wr(D+5,0,!IO),
                rd(ng+35,E,!IO), wr(ng+35,E /\ (\ (1<<C)),!IO)
              else wr(ng_ad+C*8,0,!IO) )
          else true ),
        ng_adpcm_key(C+1,V,!IO)
      else true ).
% The 49 step sizes of the chip's ADPCM.
:- func ng_step(int) = int.
ng_step(I) =
    ( if I<3 then (0x001300110010>>((I-0)*16)) /\ 0xffff
      else if I<6 then (0x001900170015>>((I-3)*16)) /\ 0xffff
      else if I<9 then (0x0022001f001c>>((I-6)*16)) /\ 0xffff
      else if I<12 then (0x002d00290025>>((I-9)*16)) /\ 0xffff
      else if I<15 then (0x003c00370032>>((I-12)*16)) /\ 0xffff
      else if I<18 then (0x005000490042>>((I-15)*16)) /\ 0xffff
      else if I<21 then (0x006b00610058>>((I-18)*16)) /\ 0xffff
      else if I<24 then (0x008f00820076>>((I-21)*16)) /\ 0xffff
      else if I<27 then (0x00be00ad009d>>((I-24)*16)) /\ 0xffff
      else if I<30 then (0x00fd00e600d1>>((I-27)*16)) /\ 0xffff
      else if I<33 then (0x015101330117>>((I-30)*16)) /\ 0xffff
      else if I<36 then (0x01c101980173>>((I-33)*16)) /\ 0xffff
      else if I<39 then (0x0256022001ee>>((I-36)*16)) /\ 0xffff
      else if I<42 then (0x031c02d40292>>((I-39)*16)) /\ 0xffff
      else if I<45 then (0x042403c3036c>>((I-42)*16)) /\ 0xffff
      else if I<48 then (0x05830502048e>>((I-45)*16)) /\ 0xffff
      else 1552 ).
% One step of every playing channel: the next half byte (the upper one first) moves the level by an
% odd multiple of an eighth of the step size, the level wraps as a 12-bit number, and the step size
% follows the half byte's size. The output is the level scaled by the channel and master volumes.
:- pred ng_adpcm_step(int::in,io::di,io::uo) is det.
ng_adpcm_step(C,!IO) :-
    ( if C<6 then D=ng_ad+C*8, rd(D,On,!IO),
        ( if On=1 then
            rd(D+1,At,!IO), rd(D+2,End,!IO),
            ( if (At /\ 0x1fffff)=(End /\ 0x1fffff) then wr(D,0,!IO), wr(D+5,0,!IO), rd(ng+35,E,!IO), wr(ng+35,E \/ (1<<C),!IO)
              else
                ng_fetch(4,At>>1,Byte,!IO), Nib=(if (At /\ 1)=0 then Byte>>4 else Byte /\ 15), wr(D+1,At+1,!IO),
                rd(D+3,Acc0,!IO), rd(D+4,St,!IO), Mag=(ng_step(St)*(2*(Nib /\ 7)+1))//8,
                Acc1=(signed(Acc0,4)+(if (Nib /\ 8)\=0 then 0-Mag else Mag)) /\ 0xfff, Acc=(if Acc1>=0x800 then Acc1-0x1000 else Acc1),
                St1=St+(if (Nib /\ 7)<4 then -1 else if (Nib /\ 7)=4 then 2 else if (Nib /\ 7)=5 then 5 else if (Nib /\ 7)=6 then 7 else 9),
                wr(D+3,Acc /\ 0xffffffff,!IO), wr(D+4,int.max(0,int.min(48,St1)),!IO),
                rd(ng_ar+8+C,Lv,!IO), rd(ng_ar+1,Tl,!IO), Vol=((Lv /\ 31) `xor` 31)+((Tl /\ 63) `xor` 63),
                Out=(if Vol>=63 then 0 else ((Acc*(15-(Vol /\ 7)))>>(1+(Vol>>3))) /\ (\ 3)),
                wr(D+5,Out /\ 0xffffffff,!IO) )
          else true ),
        ng_adpcm_step(C+1,!IO)
      else true ).
:- pred ng_adpcm_mix(int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ng_adpcm_mix(C,LA,RA,L,R,!IO) :-
    ( if C<6 then rd(ng_ad+C*8+5,O0,!IO), O=signed(O0,4), rd(ng_ar+8+C,Lv,!IO),
        ng_adpcm_mix(C+1,LA+(if (Lv /\ 0x80)\=0 then O else 0),RA+(if (Lv /\ 0x40)\=0 then O else 0),L,R,!IO)
      else L=LA, R=RA ).
% ADPCM-B: one channel, any rate. Register $10 starts it (bit 7; bit 4 to repeat) or stops it (bit 0),
% $11 has left and right, $12-$15 the start and end addresses in 256-byte steps, $19-$1A the rate (out
% of 65536, of the chip's 55.5 kHz), $1B the volume.
:- pred ng_adb_reg(int::in,int::in,io::di,io::uo) is det.
ng_adb_reg(R,V,!IO) :-
    wr(ng_ab+R,V,!IO),
    ( if R=0x10 then
        rd(ng_ab,Pl,!IO),
        ( if (V /\ 1)\=0 then
            (if Pl=1 then rd(ng+35,E,!IO), wr(ng+35,E \/ 0x80,!IO) else true), wr(ng_ab,0,!IO)
          else
            wr(ng_ab+1,0x1000000,!IO),
            ( if (V /\ 0x80)\=0 then
                wr(ng_ab,1,!IO), wr(ng_ab+2,0,!IO), wr(ng_ab+3,0,!IO), wr(ng_ab+4,0,!IO), wr(ng_ab+5,0,!IO), wr(ng_ab+6,127,!IO), wr(ng_ab+7,0,!IO),
                rd(ng+35,E,!IO), wr(ng+35,E /\ 0x7f,!IO)
              else wr(ng_ab,0,!IO) ) )
      else true ).
% One of the chip's 55.5 kHz steps. The place between samples moves on by the rate; each time it
% passes a whole sample the next half byte (upper first) moves the level by an odd multiple of an
% eighth of the step size, the level held within 16 bits, and scales the step size (never under 127
% or over 24576). A byte is fetched whenever fewer than three half bytes wait. Fetching the last
% byte of the end address drops three half bytes; playing the last one left sets the end flag,
% and the sample stops there or, repeating, goes on from its start with level and step size reset.
:- pred ng_adb_tick(io::di,io::uo) is det.
ng_adb_tick(!IO) :-
    rd(ng_ab,Pl,!IO),
    ( if Pl=0 then rd(ng_ab+7,O,!IO), wr(ng_ab+8,O,!IO), wr(ng_ab+4,0,!IO)
      else
        rd(ng_ab+4,Pos,!IO), rd(ng_ab+0x19,DL,!IO), rd(ng_ab+0x1a,DH,!IO), Pos1=Pos+(DL \/ (DH<<8)), wr(ng_ab+4,Pos1 /\ 0xffff,!IO),
        ( if Pos1>=0x10000 then ng_adb_nibble(!IO), ng_adb_fill(!IO) else true ) ).
:- func ng_adb_scale(int) = int.
ng_adb_scale(D) = (if D<4 then 57 else if D=4 then 77 else if D=5 then 102 else if D=6 then 128 else 153).
:- pred ng_adb_nibble(io::di,io::uo) is det.
ng_adb_nibble(!IO) :-
    rd(ng_ab+3,N,!IO),
    ( if N>0 then
        rd(ng_ab+2,Buf,!IO), D=(Buf>>(4*(N-1))) /\ 15, wr(ng_ab+2,Buf /\ ((1<<(4*(N-1)))-1),!IO), wr(ng_ab+3,N-1,!IO),
        rd(ng_ab+5,A0,!IO), rd(ng_ab+6,St,!IO),
        Dl=((2*(D /\ 7)+1)*St)//8, Acc=int.max(-32768,int.min(32767,signed(A0,4)+(if (D /\ 8)\=0 then 0-Dl else Dl))),
        St1=int.max(127,int.min(24576,(St*ng_adb_scale(D /\ 7))//64)),
        rd(ng_ab+7,O,!IO), wr(ng_ab+8,O,!IO), wr(ng_ab+7,Acc /\ 0xffffffff,!IO),
        ( if N=1 then
            wr(ng_ab+5,0,!IO), wr(ng_ab+6,127,!IO), rd(ng+35,E,!IO), wr(ng+35,E \/ 0x80,!IO),
            rd(ng_ab+0x10,Ctl,!IO), (if (Ctl /\ 0x10)=0 then wr(ng_ab,0,!IO) else true)
          else wr(ng_ab+5,Acc /\ 0xffffffff,!IO), wr(ng_ab+6,St1,!IO) )
      else true ).
:- pred ng_adb_fill(io::di,io::uo) is det.
ng_adb_fill(!IO) :-
    rd(ng_ab,Pl,!IO), rd(ng_ab+3,N,!IO),
    ( if Pl=1,N<3 then
        rd(ng_ab+1,Cur0,!IO), rd(ng_ab+0x12,SL,!IO), rd(ng_ab+0x13,SH,!IO), Start=(SL \/ (SH<<8))<<8,
        Cur=(if Cur0=0x1000000 then Start else Cur0),
        ng_fetch(4,Cur,Byte,!IO), rd(ng_ab+2,Buf,!IO), Buf1=(Buf<<8) \/ Byte, N1=N+2,
        rd(ng_ab+0x14,EL,!IO), rd(ng_ab+0x15,EH,!IO),
        ( if (Cur /\ 255)=255,(Cur>>8)=(EL \/ (EH<<8)) then
            Left=int.max(0,N1-3), wr(ng_ab+2,Buf1 /\ ((1<<(4*Left))-1),!IO), wr(ng_ab+3,Left,!IO),
            rd(ng_ab+0x10,Ctl,!IO), wr(ng_ab+1,(if (Ctl /\ 0x10)\=0 then Start else Cur),!IO)
          else wr(ng_ab+2,Buf1,!IO), wr(ng_ab+3,N1,!IO), wr(ng_ab+1,(Cur+1) /\ 0xffffff,!IO) )
      else true ).
:- pred ng_adb_run(int::in,io::di,io::uo) is det.
ng_adb_run(Ph,!IO) :- ( if Ph>=345600 then ng_adb_tick(!IO), ng_adb_run(Ph-345600,!IO) else wr(ng_ab+9,Ph,!IO) ).
% Its output: a straight line between the last two samples, times the volume.
:- pred ng_adb_out(int::out,int::out,io::di,io::uo) is det.
ng_adb_out(L,R,!IO) :-
    rd(ng_ab+4,Pos,!IO), rd(ng_ab+7,O0,!IO), rd(ng_ab+8,P0,!IO), rd(ng_ab+0x1b,Lv,!IO), rd(ng_ab+0x11,Pan,!IO),
    Res=(signed(P0,4)*(0x10000-Pos)+signed(O0,4)*Pos)>>16, V=(Res*Lv)>>9,
    L=(if (Pan /\ 0x80)\=0 then V else 0), R=(if (Pan /\ 0x40)\=0 then V else 0).
% SSG, one output sample's worth: its counters run at an eighth of its 2 MHz clock, 5.28 ticks an output sample.
:- func ng_ssg_amp(int) = int.
ng_ssg_amp(L) = ( if L=0 then 0 else if L<8 then (0x50382814100e0a>>((L-1)*8)) /\ 255 else if L=8 then 113 else if L=9 then 160 else if L=10 then 226
                  else if L=11 then 320 else if L=12 then 452 else if L=13 then 640 else if L=14 then 905 else 1280 ).
:- pred ng_ssg_sample(int::out,io::di,io::uo) is det.
ng_ssg_sample(Out,!IO) :-
    S=ng_ssg, rd(S+7,Mix,!IO),
    ng_ssg_tone(0,!IO), ng_ssg_tone(1,!IO), ng_ssg_tone(2,!IO),
    rd(S+6,NP0,!IO), NP=int.max(1,NP0 /\ 31)*200, rd(S+22,NC,!IO), NC1=NC+528, wr(S+22,NC1 rem NP,!IO), rd(S+23,Lf0,!IO),
    Lf=ng_ssg_shift(NC1//NP,(if Lf0=0 then 1 else Lf0)), wr(S+23,Lf,!IO),
    rd(S+11,E0,!IO), rd(S+12,E1,!IO), EP=int.max(1,E0 \/ (E1<<8))*200, rd(S+24,EC,!IO), EC1=EC+528, wr(S+24,EC1 rem EP,!IO),
    rd(S+25,Pos0,!IO), Pos=int.min(Pos0+(EC1//EP),0x7fff), wr(S+25,Pos,!IO), rd(S+13,Shape,!IO),
    Env=ng_ssg_env(Shape,Pos), N=Lf /\ 1,
    ng_ssg_ch(0,Mix,N,Env,V0,!IO), ng_ssg_ch(1,Mix,N,Env,V1,!IO), ng_ssg_ch(2,Mix,N,Env,V2,!IO), Out=V0+V1+V2.
:- pred ng_ssg_tone(int::in,io::di,io::uo) is det.
ng_ssg_tone(C,!IO) :-
    S=ng_ssg, rd(S+2*C,Lo,!IO), rd(S+2*C+1,Hi,!IO), TP=int.max(1,Lo \/ ((Hi /\ 15)<<8))*100,
    rd(S+16+C,Cn,!IO), Cn1=Cn+528, wr(S+16+C,Cn1 rem TP,!IO), rd(S+19+C,O,!IO), wr(S+19+C,(O+(Cn1//TP)) /\ 1,!IO).
:- func ng_ssg_shift(int,int) = int.
ng_ssg_shift(K,L) = (if K=<0 then L else ng_ssg_shift(K-1,(L>>1) \/ (((L `xor` (L>>3)) /\ 1)<<16))).
% The envelope's level (0-15) at step Pos for shape bits: 8 continue, 4 attack, 2 alternate, 1 hold.
:- func ng_ssg_env(int,int) = int.
ng_ssg_env(Shape,Pos) = Lv :-
    Step=Pos /\ 15, Cyc=Pos>>4, Att=(Shape>>2) /\ 1, Up=(if Att=1 then Step else 15-Step),
    ( if Cyc=0 then Lv=Up
      else if (Shape /\ 8)=0 then Lv=0
      else if (Shape /\ 1)\=0 then Lv=(if (Att `xor` ((Shape>>1) /\ 1))=1 then 15 else 0)
      else if (Shape /\ 2)\=0 then Lv=(if (Cyc /\ 1)=1 then 15-Up else Up)
      else Lv=Up ).
:- pred ng_ssg_ch(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ng_ssg_ch(C,Mix,N,Env,V,!IO) :-
    rd(ng_ssg+19+C,T,!IO), rd(ng_ssg+8+C,Vol,!IO),
    On=(T \/ ((Mix>>C) /\ 1)) /\ (N \/ ((Mix>>(3+C)) /\ 1)),
    V=(if On=1 then ng_ssg_amp(if (Vol /\ 16)\=0 then Env else Vol /\ 15) else 0).
% One output sample: FM, SSG and the two kinds of ADPCM together (ADPCM-A steps 18,518 times a second of
% the chip's time, ADPCM-B 55,556 times: 1296 and 432 of the machine's clocks against the 405,504 in a frame of 800 samples).
:- pred ng_sample(int::out,int::out,io::di,io::uo) is det.
ng_sample(L,R,!IO) :-
    fm_sample(FL,FR,!IO), ng_ssg_sample(S,!IO),
    rd(ng+36,Ph,!IO), Ph1=Ph+405504,
    (if Ph1>=1036800 then wr(ng+36,Ph1-1036800,!IO), ng_adpcm_step(0,!IO) else wr(ng+36,Ph1,!IO)),
    ng_adpcm_mix(0,0,0,AL,AR,!IO),
    rd(ng+44,Cart,!IO),
    ( if Cart=1 then rd(ng_ab+9,Bp,!IO), ng_adb_run(Bp+405504,!IO), ng_adb_out(BL,BR,!IO) else BL=0, BR=0 ),
    dc_block(ym+535,(FL//2)+S+AL+BL,L,!IO), dc_block(ym+537,(FR//2)+S+AR+BR,R,!IO).
% BIOSF_CDDACMD: command in the upper byte (0 play and repeat, 1 play once, 2 pause, 3 resume; bit 2 only
% asks the game to wait for the drive), track number in decimal digits in the lower. The host mixes the
% track in from the cells it shares with the other CD machines.
:- pred ng_cdda(int::in,io::di,io::uo) is det.
ng_cdda(D0,!IO) :-
    Cmd=(D0>>8) /\ 0xff, T=((D0>>4) /\ 15)*10+(D0 /\ 15),
    ( if Cmd>7 then true
      else if (Cmd /\ 3)<2 then
        E=toc_word(T-1),
        ( if T>=1,T=<99,E\=0xffffffff,(E /\ 0x40000000)=0 then
            N=toc_word(T), End=(if T<99,N\=0xffffffff then N /\ 0xffffff else toc_word(101) /\ 0xffffff),
            wr(sat+51,E /\ 0xffffff,!IO), wr(sat+52,End,!IO), wr(sat+53,(if (Cmd /\ 3)=0 then 1 else 0),!IO), wr(sat+54,E /\ 0xffffff,!IO), wr(sat+50,1,!IO)
          else wr(sat+50,0,!IO) )
      else if (Cmd /\ 3)=2 then rd(sat+54,Cur,!IO), wr(ng+43,Cur,!IO), wr(sat+50,0,!IO)
      else rd(ng+43,Cur,!IO), rd(sat+52,End,!IO), (if Cur\=0,Cur<End then wr(sat+51,Cur,!IO), wr(sat+50,1,!IO) else true) ).

% ---- Game Boy Advance (hardware mode 8) -------------------------------------------
% An ARM7TDMI at 16.78 MHz with 256 KB and 32 KB of work RAM, 96 KB of video RAM, a cartridge of up to
% 32 MB read in place, and no BIOS image: the services games ask of the BIOS (software interrupts)
% and its interrupt entry are carried out by the core, as for the other machines without their ROMs.
% A call the replacement does not have stops the machine and names it.
% Memory, each region a base and a length so that none runs into the next (all of it other machines'
% space, unused by this one):
:- func ga_ew = int.    ga_ew = 0x230000.     % work RAM at $2000000: 256 KB, four bytes a cell (0x10000 cells)
:- func ga_iw = int.    ga_iw = 0x240000.     % work RAM at $3000000: 32 KB, four bytes a cell (0x2000 cells)
:- func ga_vr = int.    ga_vr = 0x242000.     % video RAM: 96 KB, two bytes a cell (0xc000 cells)
:- func ga_pal = int.   ga_pal = 0x24e000.    % 512 colours, two bytes a cell; then (+0x200) the same as host colours
:- func ga_oam = int.   ga_oam = 0x24e400.    % sprite attributes: 1 KB, two bytes a cell (0x200 cells)
:- func ga_io = int.    ga_io = 0x24e800.     % registers at $4000000-$40003FF, two bytes a cell (0x200 cells)
:- func ga = int.       ga = 0x24f000.        % state, 0x1000 cells; the processor's come first
:- func ga_sav = int.   ga_sav = 0x250000.    % save memory, one byte a cell (0x10000 cells)
:- func ga_ln = int.    ga_ln = 0x260000.     % one line of each layer while a picture line is made (0x1000 cells)
:- func ga_au = int.    ga_au = 0x261000.     % a frame of sound: 800 pairs (to 0x261640)
% Processor state at arm(Cp), written for any ARM7TDMI and not only this machine's: +0..15 registers
% (15 as an instruction sees it: its own address plus 8, or plus 4 in Thumb state), +16 the status
% register's mode, state and interrupt-mask bits, +17..20 the N, Z, C and V flags, +21 the saved
% status register of the current mode, +22 halted (2: stopped for good), +23 clocks still to run
% (signed), +24 address of the instruction being executed, +25 address of the next one, +26 the last
% value written to r15 before it was lined up, +27 clocks
% the current instruction has taken, +28 instructions run, +29 the clock balance at which to stop
% and let the rest of the machine catch up, +30 an interrupt is asked for and allowed, +31 an
% interrupt is asked for (wakes a halted processor), +60.. r13 and r14 of the six register banks
% (user/system, FIQ, IRQ, supervisor, abort, undefined), +72.. their saved status registers,
% +80..84 FIQ's r8-r12, +85..89 everyone else's.
:- func arm(int) = int.
arm(Cp) = ga+Cp*0x100.
% Machine state from ga+0x100: +0x100 the clock balance when timers and sound were last brought up to
% date, +0x101 clocks into the frame at that moment, +0x110.. four timers of four cells (count,
% reload, control, clocks towards the next count), +0x120.. four DMA channels of four cells (source,
% destination, words left, running), +0x130..133 the two rotating layers' reference points as they
% stand on this line, +0x134 interrupts the game waits for in IntrWait, +0x1f0 cartridge bytes,
% +0x1f1/+0x1f2 clocks for a following and a first access to the cartridge, +0x1f3 software
% interrupts carried out, +0x1f4 the last one, +0x1f5 reads below $4000 (the BIOS), +0x1f6 kind of
% save memory (0 none seen yet, 1 EEPROM of 512 bytes, 2 of 8 KB, 3 battery RAM of 32 KB, 4 and 5 flash
% memory of 64 and 128 KB), +0x1f9 how far a flash command has got, +0x1fa flash says who it is, +0x1fb
% its half shown, +0x1fc an erase is armed, +0x1f7 the first frame has been run,
% +0x1f8 lines done in the host's current frame.
:- func ga_part(int,int,int) = int.
ga_part(W,A,S) = (if S=4 then W else if S=2 then (W>>((A /\ 2)*8)) /\ 0xffff else (W>>((A /\ 3)*8)) /\ 0xff).
:- func ga_hpart(int,int,int) = int.
ga_hpart(H,A,S) = (if S=1 then (H>>((A /\ 1)*8)) /\ 0xff else H).
:- func ga_vaddr(int) = int.
ga_vaddr(A) = (if O>=0x18000 then O-0x8000 else O) :- O=A /\ 0x1ffff.
% A read of S bytes (1, 2 or 4) at an address already lined up for its size.
:- pred ga_r(int::in,int::in,int::out,io::di,io::uo) is det.
ga_r(A,S,V,!IO) :-
    R=(A>>24) /\ 0xff,
    ( if R=3 then rd(ga_iw+((A /\ 0x7ffc)>>2),W,!IO), V=ga_part(W,A,S)
      else if R=2 then rd(ga_ew+((A /\ 0x3fffc)>>2),W,!IO), V=ga_part(W,A,S)
      else if R>=8,R<0xe then
        rd(ga+0x1f0,Size,!IO), O=A /\ 0x1ffffff,
        ( if R=0xd,Size=<0x1000000 then
            rd(ga+0x1f6,Sv,!IO),
            ( if Sv<3 then ga_ee_r(V,!IO)
              else if O+S=<Size then V=(if S=4 then cart_le32(O) else if S=2 then cart_le16(O) else cart(O))
              else V=mask(S) )
          else if O+S=<Size then V=(if S=4 then cart_le32(O) else if S=2 then cart_le16(O) else cart(O))
          else H=(O>>1) /\ 0xffff, V=(if S=4 then H \/ (((H+1) /\ 0xffff)<<16) else if S=2 then H else (H>>((A /\ 1)*8)) /\ 0xff) )
      else if R=4 then
        ( if (A /\ 0xfffc00)=0 then
            ( if S=4 then ga_io_r(A /\ 0x3fc,Lo,!IO), ga_io_r((A /\ 0x3fc)+2,Hi,!IO), V=Lo \/ (Hi<<16)
              else ga_io_r(A /\ 0x3fe,H,!IO), V=ga_hpart(H,A,S) )
          else V=0 )
      else if R=5 then I=ga_pal+((A /\ 0x3fe)>>1), rd(I,Lo,!IO), (if S=4 then rd(I+1,Hi,!IO), V=Lo \/ (Hi<<16) else V=ga_hpart(Lo,A,S))
      else if R=6 then I=ga_vr+(ga_vaddr(A)>>1), rd(I,Lo,!IO), (if S=4 then rd(I+1,Hi,!IO), V=Lo \/ (Hi<<16) else V=ga_hpart(Lo,A,S))
      else if R=7 then I=ga_oam+((A /\ 0x3fe)>>1), rd(I,Lo,!IO), (if S=4 then rd(I+1,Hi,!IO), V=Lo \/ (Hi<<16) else V=ga_hpart(Lo,A,S))
      else if R=0xe then ga_sv_r(A,B,!IO), V=(B*0x01010101) /\ mask(S)      % (the memory is a byte wide and repeats across the bus)
      else if R<2 then rd(ga+0x1f5,N,!IO), wr(ga+0x1f5,N+1,!IO), V=0      % the BIOS cannot be read from outside itself
      else V=0 ).
:- pred ga_merge(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_merge(I,A,S,V,!IO) :-
    ( if S=4 then wr(I,V /\ 0xffffffff,!IO)
      else Sh=(if S=2 then (A /\ 2)*8 else (A /\ 3)*8), M=mask(S)<<Sh, rd(I,Old,!IO), wr(I,(Old /\ (0xffffffff `xor` M)) \/ ((V /\ mask(S))<<Sh),!IO) ).
:- pred ga_w(int::in,int::in,int::in,io::di,io::uo) is det.
ga_w(A,S,V,!IO) :-
    R=(A>>24) /\ 0xff,
    ( if R=3 then ga_merge(ga_iw+((A /\ 0x7ffc)>>2),A,S,V,!IO)
      else if R=2 then ga_merge(ga_ew+((A /\ 0x3fffc)>>2),A,S,V,!IO)
      else if R=4 then
        ( if (A /\ 0xfffc00)=0 then
            ( if S=4 then ga_io_w(A /\ 0x3fc,V /\ 0xffff,0xffff,!IO), ga_io_w((A /\ 0x3fc)+2,(V>>16) /\ 0xffff,0xffff,!IO)
              else if S=2 then ga_io_w(A /\ 0x3fe,V /\ 0xffff,0xffff,!IO)
              else ga_io_w(A /\ 0x3fe,(V /\ 0xff)<<((A /\ 1)*8),0xff<<((A /\ 1)*8),!IO) )
          else true )
      else if R=5 then I=(A /\ 0x3fe)>>1,
        ( if S=4 then ga_pal_w(I,V /\ 0xffff,!IO), ga_pal_w(I+1,(V>>16) /\ 0xffff,!IO)
          else if S=2 then ga_pal_w(I,V /\ 0xffff,!IO) else ga_pal_w(I,(V /\ 0xff)*0x101,!IO) )
      else if R=6 then O=ga_vaddr(A), I=ga_vr+(O>>1),
        ( if S=4 then wr(I,V /\ 0xffff,!IO), wr(I+1,(V>>16) /\ 0xffff,!IO)
          else if S=2 then wr(I,V /\ 0xffff,!IO)
          else rd(ga_io,Dc,!IO), (if O<(if (Dc /\ 7)>=3 then 0x14000 else 0x10000) then wr(I,(V /\ 0xff)*0x101,!IO) else true) )   % a byte written goes to both halves, and not at all to sprite tiles
      else if R=7 then I=ga_oam+((A /\ 0x3fe)>>1),
        ( if S=4 then wr(I,V /\ 0xffff,!IO), wr(I+1,(V>>16) /\ 0xffff,!IO) else if S=2 then wr(I,V /\ 0xffff,!IO) else true )
      else if R=0xd then ga_ee_w(V /\ 1,!IO)
      else if R=0xe then ga_sv_w(A /\ 0xffff,V /\ 0xff,!IO)
      else true ).
% A colour as written (five bits each of red, green, blue from bit 0) and as the host shows it.
:- pred ga_pal_w(int::in,int::in,io::di,io::uo) is det.
ga_pal_w(I,V,!IO) :- wr(ga_pal+(I /\ 0x1ff),V,!IO), wr(ga_pal+0x200+(I /\ 0x1ff),ga_rgb(V),!IO).
:- func ga_rgb(int) = int.
ga_rgb(V) = 0xff000000 \/ (ga_c8((V>>10) /\ 31)<<16) \/ (ga_c8((V>>5) /\ 31)<<8) \/ ga_c8(V /\ 31).
:- func ga_c8(int) = int.
ga_c8(C) = (C<<3) \/ (C>>2).
% ---- registers ----
:- pred ga_io_r(int::in,int::out,io::di,io::uo) is det.
ga_io_r(O,V,!IO) :-
    ( if O=0x006 then rd(33,V,!IO)
      else if O=0x130 then rd(30,Pad,!IO), V=0x3ff `xor` ga_keys(Pad)
      else if (O=0x100 ; O=0x104 ; O=0x108 ; O=0x10c) then ga_sync(!IO), rd(ga+0x110+(O-0x100),V,!IO)
      else if (O=0x0a0 ; O=0x0a2 ; O=0x0a4 ; O=0x0a6) then V=0
      else if O=0x084 then rd(ga_io+(O>>1),X,!IO), rd(ga_t+0,T1,!IO), rd(ga_t+16,T2,!IO), rd(ga_t+32,T3,!IO), rd(ga_t+48,T4,!IO), V=(X /\ 0x80) \/ T1 \/ (T2<<1) \/ (T3<<2) \/ (T4<<3)
      else if O>=0x090,O<0x0a0 then rd(ga_io+(0x070>>1),W3,!IO), Bk=1-((W3>>6) /\ 1), rd(ga_t+80+Bk*16+(O-0x090),Lo,!IO), rd(ga_t+80+Bk*16+(O-0x090)+1,Hi,!IO), V=Lo \/ (Hi<<8)
      else rd(ga_io+(O>>1),V,!IO) ).
% Host buttons (Up Down Left Right B C A Start X Y Z L R Mode from bit 0) as the console's ten keys: A B
% Select Start Right Left Up Down R L. The host's A is the console's B and the host's B its A, so that the
% three keys in a row come out as fire, jump and (the right shoulder) the third button of the same games
% on other machines; the host's own L and R are the shoulders too.
:- func ga_keys(int) = int.
ga_keys(P) = ((P>>4) /\ 1) \/ (((P>>6) /\ 1)<<1) \/ (((P>>13) /\ 1)<<2) \/ (((P>>7) /\ 1)<<3) \/ (((P>>3) /\ 1)<<4) \/ (((P>>2) /\ 1)<<5)
             \/ ((P /\ 1)<<6) \/ (((P>>1) /\ 1)<<7) \/ ((((P>>5) \/ (P>>12)) /\ 1)<<8) \/ (((P>>11) /\ 1)<<9).
% A write of the bits in Mask (a whole register or one of its bytes) to the register at offset O.
:- pred ga_io_w(int::in,int::in,int::in,io::di,io::uo) is det.
ga_io_w(O,V0,Mask,!IO) :-
    I=ga_io+(O>>1), rd(I,Old,!IO), V=(Old /\ (0xffff `xor` Mask)) \/ (V0 /\ Mask),
    ( if O=0x004 then wr(I,(Old /\ 7) \/ (V /\ 0xfff8),!IO)
      else if (O=0x006 ; O=0x130) then true
      else if O=0x202 then wr(I,Old /\ (0xffff `xor` (V0 /\ Mask)),!IO), ga_irq_update(!IO)      % a 1 written acknowledges that interrupt
      else if (O=0x200 ; O=0x208) then wr(I,V,!IO), ga_irq_update(!IO)
      else if O=0x204 then wr(I,V,!IO), ga_waits(V,!IO)
      else if O=0x300 then wr(I,V /\ 0xff,!IO), (if (Mask /\ 0xff00)\=0 then wr(ga+22,1,!IO) else true)      % a write to $4000301 halts until an interrupt
      else if O>=0x100,O<0x110 then
        T=(O-0x100)>>2, Tm=ga+0x110+T*4,
        ( if (O /\ 2)=0 then wr(Tm+1,V,!IO), wr(I,V,!IO)
          else ga_sync(!IO), wr(I,V,!IO), rd(Tm+2,Was,!IO), wr(Tm+2,V,!IO),
            (if (V /\ 0x80)\=0,(Was /\ 0x80)=0 then rd(Tm+1,Rl,!IO), wr(Tm,Rl,!IO), wr(Tm+3,0,!IO) else true) )
      else if (O=0x0ba ; O=0x0c6 ; O=0x0d2 ; O=0x0de) then
        Ch=(O-0x0ba)//12, wr(I,V,!IO),
        ( if (V /\ 0x8000)\=0,(Old /\ 0x8000)=0 then ga_dma_latch(Ch,!IO), (if (V /\ 0x3000)=0 then ga_dma_run(Ch,!IO) else true)
          else if (V /\ 0x8000)=0 then wr(ga+0x120+Ch*4+3,0,!IO) else true )
      else if (O>=0x028,O<0x030 ; O>=0x038,O<0x040) then wr(I,V,!IO), ga_ref_latch(O,!IO)
      else if (O=0x0a0 ; O=0x0a2) then ga_fifo_w(0,V0,Mask,!IO)
      else if (O=0x0a4 ; O=0x0a6) then ga_fifo_w(1,V0,Mask,!IO)
      else if O=0x082 then
        wr(I,V /\ 0x770f,!IO),
        (if (V /\ 0x0800)\=0 then ga_fifo_clear(0,!IO) else true), (if (V /\ 0x8000)\=0 then ga_fifo_clear(1,!IO) else true)
      else if O>=0x060,O<0x0a0 then ga_snd_w(O,V,Old,Mask,!IO)
      else wr(I,V,!IO) ).
% A rotating layer's reference point takes effect when it is written (and again at the top of a picture).
:- pred ga_ref_latch(int::in,io::di,io::uo) is det.
ga_ref_latch(O,!IO) :-
    B=(if O<0x030 then 0x028 else 0x038), K=(if (O /\ 4)=0 then 0 else 1),
    rd(ga_io+((B+K*4)>>1),Lo,!IO), rd(ga_io+((B+K*4+2)>>1),Hi,!IO),
    wr(ga+0x130+(if B=0x028 then 0 else 2)+K,signed28(Lo \/ (Hi<<16)) /\ 0xffffffff,!IO).
:- func signed28(int) = int.
signed28(V) = (if (V /\ 0x8000000)\=0 then (V /\ 0xfffffff)-0x10000000 else V /\ 0xfffffff).
% WAITCNT: the cartridge's first and following access times for its main address range.
:- pred ga_waits(int::in,io::di,io::uo) is det.
ga_waits(V,!IO) :-
    F=(V>>2) /\ 3, wr(ga+0x1f2,1+(if F=0 then 4 else if F=1 then 3 else if F=2 then 2 else 8),!IO),
    wr(ga+0x1f1,1+(if (V /\ 0x10)=0 then 2 else 1),!IO).
% ---- interrupts ----
% Bits of the request register: 0 vertical blank, 1 horizontal blank, 2 line match, 3-6 timers, 8-11 DMA, 12 keys.
:- pred ga_irq(int::in,io::di,io::uo) is det.
ga_irq(Bit,!IO) :- rd(ga_io+0x101,F,!IO), wr(ga_io+0x101,F \/ (1<<Bit),!IO), ga_irq_update(!IO).
:- pred ga_irq_update(io::di,io::uo) is det.
ga_irq_update(!IO) :-
    rd(ga_io+0x100,IE,!IO), rd(ga_io+0x101,IF,!IO), rd(ga_io+0x104,IME,!IO), Any=(if (IE /\ IF /\ 0x3fff)\=0 then 1 else 0),
    wr(ga+31,Any,!IO), wr(ga+30,Any /\ IME /\ 1,!IO).
% The BIOS's interrupt entry, done here: into interrupt mode, r0-r3, r12 and the return address pushed on
% that mode's stack, r0 pointing at the registers, and on to the handler whose address the game keeps
% at $3007FFC, which returns to a place in the BIOS ($138) where the same is undone.
:- pred ga_irq_enter(io::di,io::uo) is det.
ga_irq_enter(!IO) :-
    A=arm(0), rd(A+25,Next,!IO), arm_cpsr(0,Old,!IO), arm_switch(0,Old /\ 0x1f,0x12,!IO),
    wr(A+16,0x92,!IO), wr(A+21,Old,!IO),
    rd(A+13,Sp,!IO), rd(A,R0,!IO), rd(A+1,R1,!IO), rd(A+2,R2,!IO), rd(A+3,R3,!IO), rd(A+12,R12,!IO), Sp1=(Sp-24) /\ 0xffffffff,
    ga_w(Sp1 /\ 0xfffffffc,4,R0,!IO), ga_w((Sp1+4) /\ 0xfffffffc,4,R1,!IO), ga_w((Sp1+8) /\ 0xfffffffc,4,R2,!IO),
    ga_w((Sp1+12) /\ 0xfffffffc,4,R3,!IO), ga_w((Sp1+16) /\ 0xfffffffc,4,R12,!IO), ga_w((Sp1+20) /\ 0xfffffffc,4,(Next+4) /\ 0xffffffff,!IO),
    wr(A+13,Sp1,!IO), wr(A,0x04000000,!IO), wr(A+14,0x138,!IO),
    ga_r(0x03007ffc,4,H,!IO), wr(A+25,H /\ 0xfffffffc,!IO), arm_cyc(0,7,!IO).
% The processor has arrived in the BIOS's address range. Only the return from an interrupt handler is there.
:- pred ga_bios_at(int::in,io::di,io::uo) is det.
ga_bios_at(PC,!IO) :-
    A=arm(0),
    ( if PC=0x138 then
        rd(A+13,Sp,!IO),
        ga_r(Sp /\ 0xfffffffc,4,R0,!IO), ga_r((Sp+4) /\ 0xfffffffc,4,R1,!IO), ga_r((Sp+8) /\ 0xfffffffc,4,R2,!IO),
        ga_r((Sp+12) /\ 0xfffffffc,4,R3,!IO), ga_r((Sp+16) /\ 0xfffffffc,4,R12,!IO), ga_r((Sp+20) /\ 0xfffffffc,4,Lr,!IO),
        wr(A,R0,!IO), wr(A+1,R1,!IO), wr(A+2,R2,!IO), wr(A+3,R3,!IO), wr(A+12,R12,!IO), wr(A+13,(Sp+24) /\ 0xffffffff,!IO),
        rd(A+21,Saved,!IO), arm_cpsr_w(0,Saved,!IO), arm_s(0,15,(Lr-4) /\ 0xffffffff,!IO), arm_cyc(0,7,!IO)
      else wr(19,0x70000+0x200,!IO), wr(20,PC,!IO), wr(18,1,!IO), wr(A+22,2,!IO) ).
% ---- timers and DMA ----
% Bring the timers (and the sound made so far) up to the clock the processor has reached.
:- pred ga_sync(io::di,io::uo) is det.
ga_sync(!IO) :-
    rd(ga+23,B0,!IO), rd(ga+0x100,L0,!IO), E=signed(L0,4)-signed(B0,4),
    ( if E>0 then wr(ga+0x100,B0,!IO), rd(ga+0x101,T,!IO), wr(ga+0x101,T+E,!IO), ga_timers(0,E,!IO) else true ).
:- func ga_tshift(int) = int.
ga_tshift(C) = (if (C /\ 3)=0 then 0 else if (C /\ 3)=1 then 6 else if (C /\ 3)=2 then 8 else 10).
:- pred ga_timers(int::in,int::in,io::di,io::uo) is det.
ga_timers(T,E,!IO) :-
    ( if T<4 then Tm=ga+0x110+T*4, rd(Tm+2,C,!IO),
        ( if (C /\ 0x80)\=0,((C /\ 4)=0 ; T=0) then
            Sh=ga_tshift(C), rd(Tm+3,Rem,!IO), Acc=Rem+E, wr(Tm+3,Acc /\ ((1<<Sh)-1),!IO), ga_timer_add(T,Acc>>Sh,!IO)
          else true ),
        ga_timers(T+1,E,!IO)
      else true ).
:- pred ga_timer_add(int::in,int::in,io::di,io::uo) is det.
ga_timer_add(T,N,!IO) :-
    ( if N>0 then Tm=ga+0x110+T*4, rd(Tm,Cnt,!IO), Sum=Cnt+N,
        ( if Sum>0xffff then
            rd(Tm+1,Rl,!IO), rd(Tm+2,C,!IO), wr(Tm,Rl,!IO),
            (if (C /\ 0x40)\=0 then ga_irq(3+T,!IO) else true),
            (if T<2 then ga_fifo_clock(T,!IO) else true),
            ( if T<3 then rd(ga+0x110+(T+1)*4+2,C1,!IO), (if (C1 /\ 0x84)=0x84 then ga_timer_add(T+1,1,!IO) else true) else true ),
            ga_timer_add(T,Sum-0x10000,!IO)
          else wr(Tm,Sum,!IO) )
      else true ).
% Clocks until the first timer that counts clocks runs over (at most Lim).
:- pred ga_next(int::in,int::in,int::out,io::di,io::uo) is det.
ga_next(T,Lim,Ev,!IO) :-
    ( if T<4 then Tm=ga+0x110+T*4, rd(Tm+2,C,!IO),
        ( if (C /\ 0x80)\=0,((C /\ 4)=0 ; T=0) then rd(Tm,Cnt,!IO), rd(Tm+3,Rem,!IO), Left=((0x10000-Cnt)<<ga_tshift(C))-Rem, ga_next(T+1,int.min(Lim,int.max(1,Left)),Ev,!IO)
          else ga_next(T+1,Lim,Ev,!IO) )
      else Ev=Lim ).
% A channel switched on takes its addresses and count; kinds of start: 0 at once, 1 at the vertical
% blank, 2 at each horizontal blank, 3 when a sound queue runs low (channels 1 and 2).
:- pred ga_dma_latch(int::in,io::di,io::uo) is det.
ga_dma_latch(Ch,!IO) :-
    B=(0x0b0+Ch*12)>>1, D=ga+0x120+Ch*4,
    rd(ga_io+B,SL,!IO), rd(ga_io+B+1,SH,!IO), rd(ga_io+B+2,DL,!IO), rd(ga_io+B+3,DH,!IO),
    wr(D,(SL \/ (SH<<16)) /\ (if Ch=0 then 0x07ffffff else 0x0fffffff),!IO), wr(D+1,(DL \/ (DH<<16)) /\ (if Ch=3 then 0x0fffffff else 0x07ffffff),!IO), wr(D+3,1,!IO).
:- pred ga_dma_start(int::in,int::in,io::di,io::uo) is det.
ga_dma_start(Ch,Kind,!IO) :-
    ( if Ch<4 then rd(ga_io+((0x0ba+Ch*12)>>1),C,!IO), rd(ga+0x120+Ch*4+3,On,!IO),
        (if (C /\ 0x8000)\=0,On=1,((C>>12) /\ 3)=Kind then ga_dma_run(Ch,!IO) else true),
        ga_dma_start(Ch+1,Kind,!IO)
      else true ).
:- pred ga_dma_run(int::in,io::di,io::uo) is det.
ga_dma_run(Ch,!IO) :-
    CI=ga_io+((0x0ba+Ch*12)>>1), D=ga+0x120+Ch*4, rd(CI,C,!IO), rd(CI-1,N0,!IO),
    Sound=(if ((C>>12) /\ 3)=3,(Ch=1 ; Ch=2) then 1 else 0),
    N=(if Sound=1 then 4 else if N0=0 then (if Ch=3 then 0x10000 else 0x4000) else N0 /\ (if Ch=3 then 0xffff else 0x3fff)),
    W=(if (Sound=1 ; (C /\ 0x0400)\=0) then 4 else 2),
    rd(D,Src,!IO), rd(D+1,Dst,!IO), rd(ga+0x1f6,Sv,!IO),
    (if Ch=3,(Dst>>24)=0xd,Sv=0 then wr(ga+0x1f6,(if (N=17 ; N=81) then 2 else 1),!IO) else true),      % the first request to an EEPROM tells its size by the length of its address (6 or 14 bits)
    ga_dma_move(N,W,Src,Dst,(C>>7) /\ 3,(if Sound=1 then 2 else (C>>5) /\ 3),Src1,Dst1,!IO),
    wr(D,Src1,!IO), (if ((C>>5) /\ 3)=3 then true else wr(D+1,Dst1,!IO)),
    arm_cyc(0,2+N*2,!IO),
    (if (C /\ 0x4000)\=0 then ga_irq(8+Ch,!IO) else true),
    ( if (C /\ 0x0200)\=0,(C /\ 0x3000)\=0 then (if ((C>>5) /\ 3)=3 then ga_dma_latch_dst(Ch,!IO) else true)
      else wr(CI,C /\ 0x7fff,!IO), wr(D+3,0,!IO) ).
:- pred ga_dma_latch_dst(int::in,io::di,io::uo) is det.
ga_dma_latch_dst(Ch,!IO) :-
    B=(0x0b0+Ch*12)>>1, rd(ga_io+B+2,DL,!IO), rd(ga_io+B+3,DH,!IO), wr(ga+0x120+Ch*4+1,(DL \/ (DH<<16)) /\ (if Ch=3 then 0x0fffffff else 0x07ffffff),!IO).
:- pred ga_dma_move(int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ga_dma_move(N,W,Src,Dst,SC,DC,Src1,Dst1,!IO) :-
    ( if N>0 then
        ga_r(Src /\ (0xffffffff-(W-1)),W,V,!IO), ga_w(Dst /\ (0xffffffff-(W-1)),W,V,!IO),
        ga_dma_move(N-1,W,(Src+(if SC=0 then W else if SC=1 then 0-W else 0)) /\ 0xffffffff,
                    (Dst+(if (DC=0 ; DC=3) then W else if DC=1 then 0-W else 0)) /\ 0xffffffff,SC,DC,Src1,Dst1,!IO)
      else Src1=Src, Dst1=Dst ).
% ---- save memory: a serial EEPROM answered through the top of the cartridge's range ----
% A request is a run of bits: 11 and an address to read, 10, an address and 64 bits to write, each ended
% by a 0. A read answers four bits of nothing and then the 64; otherwise the answer is 1 (ready).
% Cells at ga+0x160: +0 bits gathered, +1 how many, +2 reading (bits still to send), +3 the address
% being read. The address has 6 bits on a 512-byte chip and 14 on an 8 KB one.
% The other kinds of save memory, at $E000000. Games carry the name of the library that drives theirs
% (SRAM_V..., FLASH_V..., FLASH512_V..., FLASH1M_V...), and nothing else says which a cartridge has. A cell
% of ga_sav holds the byte, of a 128 KB flash memory that of its second half above it.
:- func ga_find_save(int,int) = int.
ga_find_save(O,Size) = K :-
    ( if O+12>Size then K=0
      else W=cart_le32(O),
        ( if W=0x53414c46 then      % "FLAS"
            X=cart_le32(O+4),
            ( if X=0x5f4d3148 then K=5 else if X=0x32313548 then K=4 else if (X /\ 0xffffff)=0x565f48 then K=4 else K=ga_find_save(O+4,Size) )
          else if W=0x4d415253 then      % "SRAM"
            X=cart_le32(O+4),
            ( if ((X /\ 0xffff)=0x565f ; X=0x565f465f) then K=3 else K=ga_find_save(O+4,Size) )
          else K=ga_find_save(O+4,Size) ) ).
:- pred ga_sv_r(int::in,int::out,io::di,io::uo) is det.
ga_sv_r(A,B,!IO) :-
    rd(ga+0x1f6,Kind,!IO),
    ( if Kind=3 then rd(ga_sav+(A /\ 0x7fff),B,!IO)
      else if Kind>3 then
        rd(ga+0x1fa,Id,!IO), X=A /\ 0xffff,
        ( if Id=1,X<2 then B=(if Kind=5 then (if X=0 then 0xc2 else 0x09) else (if X=0 then 0x32 else 0x1b))
          else rd(ga+0x1fb,Half,!IO), rd(ga_sav+X,C,!IO), B=(C>>(Half*8)) /\ 0xff )
      else B=0xff ).
:- pred ga_sv_w(int::in,int::in,io::di,io::uo) is det.
ga_sv_w(A,B,!IO) :-
    rd(ga+0x1f6,Kind,!IO),
    ( if Kind=3 then wr(ga_sav+(A /\ 0x7fff),B,!IO)
      else if Kind>3 then
        rd(ga+0x1f9,Step,!IO), rd(ga+0x1fc,Armed,!IO),
        ( if Step=3 then
            % a byte written: bits can only be cleared
            rd(ga+0x1fb,Half,!IO), Sh=Half*8, rd(ga_sav+A,C,!IO),
            wr(ga_sav+A,C /\ ((B<<Sh) \/ (0xffff `xor` (0xff<<Sh))),!IO), wr(ga+0x1f9,0,!IO)
          else if Step=4 then (if A=0 then wr(ga+0x1fb,B /\ 1,!IO) else true), wr(ga+0x1f9,0,!IO)
          else if Step=2 then
            wr(ga+0x1f9,0,!IO),
            ( if B=0x30,Armed=1 then rd(ga+0x1fb,Half,!IO), ga_fl_erase(ga_sav+(A /\ 0xf000),0x1000,0xff<<(Half*8),!IO), wr(ga+0x1fc,0,!IO)
              else if A=0x5555 then
                ( if B=0x90 then wr(ga+0x1fa,1,!IO)
                  else if B=0xf0 then wr(ga+0x1fa,0,!IO), wr(ga+0x1fc,0,!IO)
                  else if B=0x80 then wr(ga+0x1fc,1,!IO)
                  else if B=0x10,Armed=1 then ga_fl_erase(ga_sav,0x10000,0xffff,!IO), wr(ga+0x1fc,0,!IO)
                  else if B=0xa0 then wr(ga+0x1f9,3,!IO)
                  else if B=0xb0,Kind=5 then wr(ga+0x1f9,4,!IO)
                  else true )
              else true )
          else if Step=1 then wr(ga+0x1f9,(if A=0x2aaa,B=0x55 then 2 else 0),!IO)
          else if A=0x5555,B=0xaa then wr(ga+0x1f9,1,!IO)
          else if B=0xf0 then wr(ga+0x1fa,0,!IO), wr(ga+0x1fc,0,!IO)
          else true )
      else true ).
:- pred ga_fl_erase(int::in,int::in,int::in,io::di,io::uo) is det.
ga_fl_erase(C,N,Bits,!IO) :- ( if N>0 then rd(C,V,!IO), wr(C,V \/ Bits,!IO), ga_fl_erase(C+1,N-1,Bits,!IO) else true ).
:- pred ga_ee_w(int::in,io::di,io::uo) is det.
ga_ee_w(Bit,!IO) :-
    E=ga+0x160, rd(E+1,N,!IO), rd(ga+0x1f6,Sv,!IO), Ab=(if Sv=2 then 14 else 6),
    ( if N<128 then wr(ga_sav+0xff00+N,Bit,!IO), wr(E+1,N+1,!IO) else true ),
    N1=N+1, rd(ga_sav+0xff00,B0,!IO), rd(ga_sav+0xff01,B1,!IO),
    ( if N1=2+Ab+1,B0=1,B1=1 then ga_ee_addr(2,Ab,0,Ad,!IO), wr(E+3,(Ad /\ 0x3ff)*8,!IO), wr(E+2,68,!IO), wr(E+1,0,!IO)
      else if N1=2+Ab+64+1,B0=1,B1=0 then ga_ee_addr(2,Ab,0,Ad,!IO), ga_ee_store(0,(Ad /\ 0x3ff)*8,2+Ab,!IO), wr(E+1,0,!IO)
      else if N1>2+Ab+65 then wr(E+1,0,!IO)
      else true ).
:- pred ga_ee_addr(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ga_ee_addr(I,Left,Acc,Ad,!IO) :- ( if Left>0 then rd(ga_sav+0xff00+I,B,!IO), ga_ee_addr(I+1,Left-1,(Acc<<1) \/ B,Ad,!IO) else Ad=Acc ).
:- pred ga_ee_store(int::in,int::in,int::in,io::di,io::uo) is det.
ga_ee_store(K,At,From,!IO) :-
    ( if K<64 then rd(ga_sav+0xff00+From+K,B,!IO), I=ga_sav+((At+(K>>3)) /\ 0x1fff), rd(I,Old,!IO), Sh=7-(K /\ 7),
        wr(I,(Old /\ (255 `xor` (1<<Sh))) \/ (B<<Sh),!IO), ga_ee_store(K+1,At,From,!IO)
      else true ).
:- pred ga_ee_r(int::out,io::di,io::uo) is det.
ga_ee_r(V,!IO) :-
    E=ga+0x160, rd(E+2,Left,!IO),
    ( if Left>0 then wr(E+2,Left-1,!IO),
        ( if Left>64 then V=0 else K=64-Left, rd(E+3,At,!IO), rd(ga_sav+((At+(K>>3)) /\ 0x1fff),B,!IO), V=(B>>(7-(K /\ 7))) /\ 1 )
      else V=1 ).
% ---- the machine's reset and its lines ----
:- pred ga_reset(io::di,io::uo) is det.
ga_reset(!IO) :-
    clear(ga_ew,ga_au+1600,!IO), ga_fill(ga_sav,ga_sav+0x2000,0xff,!IO),
    A=arm(0), wr(A+16,0x1f,!IO), wr(A+13,0x03007f00,!IO), wr(A+60,0x03007f00,!IO), wr(A+64,0x03007fa0,!IO), wr(A+66,0x03007fe0,!IO),
    wr(A+25,0x08000000,!IO), wr(ga+0x1f0,rom_size,!IO), ga_waits(0,!IO),
    Save=ga_find_save(0,rom_size), wr(ga+0x1f6,Save,!IO),
    ( if Save=3 then ga_fill(ga_sav,ga_sav+0x8000,0xff,!IO) else if Save>3 then ga_fill(ga_sav,ga_sav+0x10000,0xffff,!IO) else true ),
    wr(ga_io,0x0080,!IO), wr(ga_io+(0x020>>1),0x100,!IO), wr(ga_io+(0x026>>1),0x100,!IO), wr(ga_io+(0x030>>1),0x100,!IO), wr(ga_io+(0x036>>1),0x100,!IO),
    wr(ga_io+(0x088>>1),0x200,!IO), wr(ga_io+(0x300>>1),1,!IO),
    wr(23,240,!IO), wr(63,160,!IO), wr(61,320,!IO), wr(58,0,!IO).
:- pred ga_fill(int::in,int::in,int::in,io::di,io::uo) is det.
ga_fill(I,E,V,!IO) :- (if I<E then wr(I,V,!IO), ga_fill(I+1,E,V,!IO) else true).
% One of the 228 lines of a frame: 960 clocks of picture, then the horizontal blank's 272. Lines 0-159
% show; the vertical blank starts with line 160.
:- pred ga_scanline(int::in,io::di,io::uo) is det.
ga_scanline(Y,!IO) :-
    rd(ga_io+2,St0,!IO),
    Match=(if (St0>>8)=Y then 4 else 0), Vb=(if Y>=160,Y<227 then 1 else 0),
    wr(ga_io+2,(St0 /\ 0xfff8) \/ Vb \/ Match,!IO),
    (if Match\=0,(St0 /\ 0x20)\=0 then ga_irq(2,!IO) else true),
    ( if Y=160 then (if (St0 /\ 8)\=0 then ga_irq(0,!IO) else true), ga_dma_start(0,1,!IO), ga_ref_top(!IO) else true ),
    ga_run(960,!IO),
    (if Y<160 then ga_line(Y,!IO) else true),
    rd(ga_io+2,St1,!IO), wr(ga_io+2,St1 \/ 2,!IO),
    (if (St1 /\ 0x10)\=0 then ga_irq(1,!IO) else true),
    (if Y<160 then ga_dma_start(0,2,!IO) else true),
    ga_run(272,!IO),
    % sound is made up to the end of this line of the host's frame; the frame ends with the picture
    ga_sync(!IO), rd(ga+0x1f8,Ln,!IO), rd(ga+0x101,T,!IO), ga_snd_to(int.max(T,(Ln+1)*1232),!IO), wr(ga+0x1f8,Ln+1,!IO),
    (if Y=159 then ga_snd_to(280896,!IO), wr(ga+0x101,0,!IO), wr(ga+0x1f8,0,!IO), ga_snd_frame(!IO) else true).
% At the top of a picture the rotating layers start again from their reference points.
:- pred ga_ref_top(io::di,io::uo) is det.
ga_ref_top(!IO) :- ga_ref_latch(0x028,!IO), ga_ref_latch(0x02c,!IO), ga_ref_latch(0x038,!IO), ga_ref_latch(0x03c,!IO).
% Run the processor for some clocks, stopping whenever a timer is due so that it runs over at its moment.
:- pred ga_run(int::in,io::di,io::uo) is det.
ga_run(Cyc,!IO) :-
    rd(ga+23,B,!IO), rd(ga+0x100,L,!IO), wr(ga+23,(signed(B,4)+Cyc) /\ 0xffffffff,!IO), wr(ga+0x100,(signed(L,4)+Cyc) /\ 0xffffffff,!IO),
    ga_chunks(!IO).
:- pred ga_chunks(io::di,io::uo) is det.
ga_chunks(!IO) :-
    rd(ga+23,B0,!IO), B=signed(B0,4), rd(ga+22,Dead,!IO),
    ( if B>0,Dead<2 then ga_next(0,B,Ev,!IO), wr(ga+29,(B-Ev) /\ 0xffffffff,!IO), arm_loop(0,!IO), ga_sync(!IO), ga_chunks(!IO)
      else if Dead>=2 then wr(ga+23,0,!IO), wr(ga+0x100,0,!IO)
      else true ).

% ---- ARM7TDMI ------------------------------------------------------------------------
:- pred arm_g(int::in,int::in,int::out,io::di,io::uo) is det.
arm_g(Cp,R,V,!IO) :- rd(arm(Cp)+R,V,!IO).
% A register written; r15 written is a jump (to an even address, a multiple of four in ARM state).
:- pred arm_s(int::in,int::in,int::in,io::di,io::uo) is det.
arm_s(Cp,R,V,!IO) :-
    ( if R=15 then A=arm(Cp), rd(A+16,Ps,!IO), wr(A+26,V /\ 0xffffffff,!IO), wr(A+25,V /\ (if (Ps /\ 0x20)\=0 then 0xfffffffe else 0xfffffffc),!IO), arm_cyc(Cp,3,!IO)
      else wr(arm(Cp)+R,V /\ 0xffffffff,!IO) ).
:- pred arm_cyc(int::in,int::in,io::di,io::uo) is det.
arm_cyc(Cp,N,!IO) :- rd(arm(Cp)+27,C,!IO), wr(arm(Cp)+27,C+N,!IO).
:- pred arm_nz(int::in,int::in,io::di,io::uo) is det.
arm_nz(Cp,V,!IO) :- wr(arm(Cp)+17,(V>>31) /\ 1,!IO), wr(arm(Cp)+18,(if (V /\ 0xffffffff)=0 then 1 else 0),!IO).
% The whole status register read, and written (which may change mode, and with it the registers in view).
:- pred arm_cpsr(int::in,int::out,io::di,io::uo) is det.
arm_cpsr(Cp,V,!IO) :-
    A=arm(Cp), rd(A+16,Ps,!IO), rd(A+17,N,!IO), rd(A+18,Z,!IO), rd(A+19,C,!IO), rd(A+20,Vf,!IO),
    V=Ps \/ (N<<31) \/ (Z<<30) \/ (C<<29) \/ (Vf<<28).
:- pred arm_cpsr_w(int::in,int::in,io::di,io::uo) is det.
arm_cpsr_w(Cp,V,!IO) :-
    A=arm(Cp), rd(A+16,Ps,!IO), arm_switch(Cp,Ps /\ 0x1f,V /\ 0x1f,!IO),
    wr(A+16,(V /\ 0xff) \/ 0x10,!IO), wr(A+17,(V>>31) /\ 1,!IO), wr(A+18,(V>>30) /\ 1,!IO), wr(A+19,(V>>29) /\ 1,!IO), wr(A+20,(V>>28) /\ 1,!IO).
:- func arm_bank(int) = int.
arm_bank(M) = (if M=0x11 then 1 else if M=0x12 then 2 else if M=0x13 then 3 else if M=0x17 then 4 else if M=0x1b then 5 else 0).
:- pred arm_switch(int::in,int::in,int::in,io::di,io::uo) is det.
arm_switch(Cp,Old,New,!IO) :-
    OB=arm_bank(Old), NB=arm_bank(New),
    ( if OB=NB then true
      else A=arm(Cp),
        rd(A+13,R13,!IO), rd(A+14,R14,!IO), rd(A+21,Sp,!IO), wr(A+60+OB*2,R13,!IO), wr(A+61+OB*2,R14,!IO), wr(A+72+OB,Sp,!IO),
        (if OB=1 then copy_cells(A+8,A+80,5,!IO), copy_cells(A+85,A+8,5,!IO) else true),
        (if NB=1 then copy_cells(A+8,A+85,5,!IO), copy_cells(A+80,A+8,5,!IO) else true),
        rd(A+60+NB*2,N13,!IO), rd(A+61+NB*2,N14,!IO), rd(A+72+NB,NSp,!IO), wr(A+13,N13,!IO), wr(A+14,N14,!IO), wr(A+21,NSp,!IO) ).
% Sum of two 32-bit numbers and a carry: the result, the carry out and the signed overflow.
:- pred arm_add(int::in,int::in,int::in,int::out,int::out,int::out) is det.
arm_add(X,Y,Cin,R,C,V) :- S=X+Y+Cin, R=S /\ 0xffffffff, C=(S>>32) /\ 1, V=(((X `xor` R) /\ (Y `xor` R))>>31) /\ 1.
:- func ror32(int,int) = int.
ror32(V,N) = (if N=0 then V else ((V>>N) \/ (V<<(32-N))) /\ 0xffffffff).
:- func asr32(int,int) = int.
asr32(V,N) = (if (V /\ 0x80000000)\=0 then ((V>>N) \/ (0xffffffff<<(32-N))) /\ 0xffffffff else V>>N).
% A shift of kind T (0 left, 1 right, 2 right keeping the sign, 3 rotate) by N places, as a register
% shift does it (N of 0 changes nothing; 32 and more have their own results).
:- pred arm_shift(int::in,int::in,int::in,int::in,int::out,int::out) is det.
arm_shift(T,V,N,Cin,R,C) :-
    ( if N=0 then R=V, C=Cin
      else if T=0 then (if N<32 then R=(V<<N) /\ 0xffffffff, C=(V>>(32-N)) /\ 1 else if N=32 then R=0, C=V /\ 1 else R=0, C=0)
      else if T=1 then (if N<32 then R=V>>N, C=(V>>(N-1)) /\ 1 else if N=32 then R=0, C=(V>>31) /\ 1 else R=0, C=0)
      else if T=2 then (if N<32 then R=asr32(V,N), C=(V>>(N-1)) /\ 1 else C=(V>>31) /\ 1, R=(if C=1 then 0xffffffff else 0))
      else M=N /\ 31, (if M=0 then R=V, C=(V>>31) /\ 1 else R=ror32(V,M), C=(V>>(M-1)) /\ 1) ).
% The same with the amount written in the instruction, where 0 means 32 for the right shifts and a
% rotate through the carry by one place for the rotate.
:- pred arm_shift_imm(int::in,int::in,int::in,int::in,int::out,int::out) is det.
arm_shift_imm(T,V,N,Cin,R,C) :-
    ( if N\=0 then arm_shift(T,V,N,Cin,R,C)
      else if T=0 then R=V, C=Cin
      else if T=3 then R=(V>>1) \/ (Cin<<31), C=V /\ 1
      else arm_shift(T,V,32,Cin,R,C) ).
:- pred arm_test(int::in,int::in,int::out,io::di,io::uo) is det.
arm_test(Cp,Cond,Go,!IO) :-
    A=arm(Cp),
    ( if Cond=14 then Go=1
      else rd(A+17,N,!IO), rd(A+18,Z,!IO), rd(A+19,C,!IO), rd(A+20,V,!IO), K=Cond>>1,
        T=( if K=0 then Z else if K=1 then C else if K=2 then N else if K=3 then V else if K=4 then C /\ (1-Z)
            else if K=5 then (if N=V then 1 else 0) else if K=6 then (if Z=0,N=V then 1 else 0) else 1 ),
        Go=(if Cond=15 then 0 else if (Cond /\ 1)=1 then 1-T else T) ).
% Clocks an access takes by where it is: the cartridge's own times, three for the large work RAM, one elsewhere.
:- pred arm_wait(int::in,int::in,int::in,io::di,io::uo) is det.
arm_wait(Cp,Addr,First,!IO) :-
    R=(Addr>>24) /\ 0xff,
    ( if R>=8,R<0xe then rd(ga+0x1f1+First,W,!IO), arm_cyc(Cp,W,!IO) else arm_cyc(Cp,(if R=2 then 3 else 1),!IO) ).
:- pred arm_ld(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
arm_ld(Cp,Addr,S,V,!IO) :- arm_wait(Cp,Addr,1,!IO), ga_r(Addr /\ (0xffffffff-(S-1)),S,V,!IO).
:- pred arm_st(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
arm_st(Cp,Addr,S,V,!IO) :- arm_wait(Cp,Addr,1,!IO), ga_w(Addr /\ (0xffffffff-(S-1)),S,V,!IO).
% Run until the clock balance reaches the stopping point. A halted processor waits there for an interrupt.
:- pred arm_loop(int::in,io::di,io::uo) is det.
arm_loop(Cp,!IO) :-
    A=arm(Cp), rd(A+23,B0,!IO), rd(A+29,S0,!IO),
    ( if signed(B0,4)>signed(S0,4) then
        rd(A+22,Halt,!IO),
        ( if Halt=1 then rd(A+31,Wake,!IO), (if Wake\=0 then wr(A+22,0,!IO), arm_loop(Cp,!IO) else wr(A+23,S0,!IO))
          else if Halt>1 then wr(A+23,S0,!IO)
          else
            rd(A+30,Irq,!IO), rd(A+16,Ps,!IO), wr(A+27,0,!IO),
            (if Irq\=0,(Ps /\ 0x80)=0 then ga_irq_enter(!IO) else true),
            arm_step(Cp,!IO),
            rd(A+27,Cy,!IO), rd(A+23,B1,!IO), wr(A+23,(signed(B1,4)-int.max(1,Cy)) /\ 0xffffffff,!IO),
            arm_loop(Cp,!IO) )
      else true ).
:- pred arm_step(int::in,io::di,io::uo) is det.
arm_step(Cp,!IO) :-
    A=arm(Cp), rd(A+25,PC,!IO), rd(A+16,Ps,!IO), rd(A+28,Ic,!IO), wr(A+28,Ic+1,!IO),
    ( if PC<0x4000 then ga_bios_at(PC,!IO)
      else if (Ps /\ 0x20)\=0 then
        arm_wait(Cp,PC,0,!IO), ga_r(PC,2,O,!IO),
        wr(A+24,PC,!IO), wr(A+15,(PC+4) /\ 0xffffffff,!IO), wr(A+25,(PC+2) /\ 0xffffffff,!IO), arm_thumb(Cp,O,!IO)
      else
        arm_wait(Cp,PC,0,!IO), ga_r(PC,4,O,!IO),
        wr(A+24,PC,!IO), wr(A+15,(PC+8) /\ 0xffffffff,!IO), wr(A+25,(PC+4) /\ 0xffffffff,!IO),
        arm_test(Cp,O>>28,Go,!IO), (if Go=1 then arm_arm(Cp,O,!IO) else true) ).
:- pred arm_undef(int::in,int::in,io::di,io::uo) is det.
arm_undef(Cp,O,!IO) :- A=arm(Cp), rd(A+24,PC,!IO), wr(19,0x80000+1+(O /\ 0xffff),!IO), wr(20,PC,!IO), wr(18,1,!IO), wr(A+22,2,!IO).
% BX: to the address in a register, in Thumb state if its lowest bit is set.
:- pred arm_bx(int::in,int::in,io::di,io::uo) is det.
arm_bx(Cp,T,!IO) :-
    A=arm(Cp), rd(A+16,Ps,!IO), wr(A+16,(Ps /\ 0xdf) \/ ((T /\ 1)<<5),!IO), arm_s(Cp,15,T,!IO).
% ---- ARM instructions ----
:- pred arm_arm(int::in,int::in,io::di,io::uo) is det.
arm_arm(Cp,O,!IO) :-
    K=(O>>25) /\ 7,
    ( if K=5 then
        A=arm(Cp), rd(A+15,P,!IO), Off=O /\ 0xffffff, D=(if Off>=0x800000 then Off-0x1000000 else Off)*4,
        (if (O /\ 0x1000000)\=0 then rd(A+24,Cur,!IO), wr(A+14,(Cur+4) /\ 0xffffffff,!IO) else true),
        arm_s(Cp,15,(P+D) /\ 0xffffffff,!IO)
      else if K=0 then
        ( if (O /\ 0x0ffffff0)=0x012fff10 then arm_g(Cp,O /\ 15,T,!IO), arm_bx(Cp,T,!IO)
          else if (O /\ 0x0fc000f0)=0x00000090 then arm_mul(Cp,O,!IO)
          else if (O /\ 0x0f8000f0)=0x00800090 then arm_mull(Cp,O,!IO)
          else if (O /\ 0x0fb00ff0)=0x01000090 then arm_swp(Cp,O,!IO)
          else if (O /\ 0x90)=0x90 then arm_ldrh(Cp,O,!IO)
          else if (O /\ 0x01900000)=0x01000000 then arm_psr(Cp,O,!IO)
          else arm_dp(Cp,O,!IO) )
      else if K=1 then ( if (O /\ 0x01900000)=0x01000000 then arm_psr(Cp,O,!IO) else arm_dp(Cp,O,!IO) )
      else if K=2 then arm_ldr(Cp,O,!IO)
      else if K=3 then ( if (O /\ 0x10)\=0 then arm_undef(Cp,O,!IO) else arm_ldr(Cp,O,!IO) )
      else if K=4 then arm_ldm(Cp,O,!IO)
      else if K=7,(O /\ 0x1000000)\=0 then arm_swi(Cp,(O>>16) /\ 0xff,!IO)
      else arm_undef(Cp,O,!IO) ).
% The second operand of a data-processing instruction, and the carry its shift produces.
:- pred arm_op2(int::in,int::in,int::out,int::out,io::di,io::uo) is det.
arm_op2(Cp,O,V,C,!IO) :-
    A=arm(Cp), rd(A+19,Cin,!IO),
    ( if (O /\ 0x02000000)\=0 then Rot=((O>>8) /\ 15)*2, V=ror32(O /\ 255,Rot), C=(if Rot=0 then Cin else (V>>31) /\ 1)
      else
        Rm=O /\ 15, rd(A+Rm,M0,!IO), T=(O>>5) /\ 3,
        ( if (O /\ 0x10)\=0 then
            rd(A+((O>>8) /\ 15),Rs,!IO), M=(if Rm=15 then (M0+4) /\ 0xffffffff else M0), arm_cyc(Cp,1,!IO),
            arm_shift(T,M,Rs /\ 255,Cin,V,C)
          else arm_shift_imm(T,M0,(O>>7) /\ 31,Cin,V,C) ) ).
:- pred arm_dp(int::in,int::in,io::di,io::uo) is det.
arm_dp(Cp,O,!IO) :-
    A=arm(Cp), Op=(O>>21) /\ 15, S=(O>>20) /\ 1, Rn=(O>>16) /\ 15, Rd=(O>>12) /\ 15,
    arm_op2(Cp,O,B,Sc,!IO), rd(A+Rn,N0,!IO),
    X=(if Rn=15,(O /\ 0x02000010)=0x10 then (N0+4) /\ 0xffffffff else N0), rd(A+19,Cin,!IO), NB=B `xor` 0xffffffff, NX=X `xor` 0xffffffff,
    ( if Op=0 then R=X /\ B, C=Sc, V=(-1)
      else if Op=1 then R=X `xor` B, C=Sc, V=(-1)
      else if Op=2 then arm_add(X,NB,1,R,C,V)
      else if Op=3 then arm_add(B,NX,1,R,C,V)
      else if Op=4 then arm_add(X,B,0,R,C,V)
      else if Op=5 then arm_add(X,B,Cin,R,C,V)
      else if Op=6 then arm_add(X,NB,Cin,R,C,V)
      else if Op=7 then arm_add(B,NX,Cin,R,C,V)
      else if Op=8 then R=X /\ B, C=Sc, V=(-1)
      else if Op=9 then R=X `xor` B, C=Sc, V=(-1)
      else if Op=10 then arm_add(X,NB,1,R,C,V)
      else if Op=11 then arm_add(X,B,0,R,C,V)
      else if Op=12 then R=X \/ B, C=Sc, V=(-1)
      else if Op=13 then R=B, C=Sc, V=(-1)
      else if Op=14 then R=X /\ NB, C=Sc, V=(-1)
      else R=NB, C=Sc, V=(-1) ),
    ( if S=1,Rd=15,(Op<8 ; Op>11) then rd(A+21,Saved,!IO), arm_cpsr_w(Cp,Saved,!IO)
      else if S=1 then arm_nz(Cp,R,!IO), wr(A+19,C,!IO), (if V>=0 then wr(A+20,V,!IO) else true)
      else true ),
    ( if (Op<8 ; Op>11) then arm_s(Cp,Rd,R,!IO) else true ).
% MRS and MSR: the status registers read into a register, or written from one (or from a number)
% a part at a time: bit 19 of the instruction lets the flags be written, bit 16 the rest.
:- pred arm_psr(int::in,int::in,io::di,io::uo) is det.
arm_psr(Cp,O,!IO) :-
    A=arm(Cp), Sp=(O>>22) /\ 1,
    ( if (O /\ 0x00200000)=0 then
        (if Sp=1 then rd(A+21,V,!IO) else arm_cpsr(Cp,V,!IO)), arm_s(Cp,(O>>12) /\ 15,V,!IO)
      else
        ( if (O /\ 0x02000000)\=0 then V=ror32(O /\ 255,((O>>8) /\ 15)*2) else rd(A+(O /\ 15),V,!IO) ),
        rd(A+16,Ps,!IO), Priv=(if (Ps /\ 0x1f)=0x10 then 0 else 1),
        M=(if (O /\ 0x80000)\=0 then 0xf0000000 else 0) \/ (if (O /\ 0x10000)\=0,Priv=1 then 0xff else 0),
        ( if Sp=1 then rd(A+21,Old,!IO), wr(A+21,(Old /\ (0xffffffff `xor` M)) \/ (V /\ M),!IO)
          else arm_cpsr(Cp,Old,!IO), arm_cpsr_w(Cp,(Old /\ (0xffffffff `xor` M)) \/ (V /\ M),!IO) ) ).
:- func mul32(int,int) = int.
mul32(X,Y) = (((X /\ 0xffff)*Y)+((((X>>16)*Y) /\ 0xffff)<<16)) /\ 0xffffffff.
:- pred umul64(int::in,int::in,int::out,int::out) is det.
umul64(X,Y,Hi,Lo) :-
    X0=X /\ 0xffff, X1=X>>16, Y0=Y /\ 0xffff, Y1=Y>>16, P00=X0*Y0, Mid=X0*Y1+X1*Y0+(P00>>16),
    Lo=(P00 /\ 0xffff) \/ ((Mid /\ 0xffff)<<16), Hi=(X1*Y1+(Mid>>16)) /\ 0xffffffff.
:- pred arm_mul(int::in,int::in,io::di,io::uo) is det.
arm_mul(Cp,O,!IO) :-
    A=arm(Cp), rd(A+(O /\ 15),M,!IO), rd(A+((O>>8) /\ 15),S,!IO), rd(A+((O>>12) /\ 15),N,!IO),
    R=(mul32(M,S)+(if (O /\ 0x200000)\=0 then N else 0)) /\ 0xffffffff, arm_cyc(Cp,2,!IO),
    arm_s(Cp,(O>>16) /\ 15,R,!IO), (if (O /\ 0x100000)\=0 then arm_nz(Cp,R,!IO) else true).
:- pred arm_mull(int::in,int::in,io::di,io::uo) is det.
arm_mull(Cp,O,!IO) :-
    A=arm(Cp), rd(A+(O /\ 15),M,!IO), rd(A+((O>>8) /\ 15),S,!IO), RdHi=(O>>16) /\ 15, RdLo=(O>>12) /\ 15,
    umul64(M,S,H0,L0),
    H1=(if (O /\ 0x400000)\=0 then (H0-(if (M /\ 0x80000000)\=0 then S else 0)-(if (S /\ 0x80000000)\=0 then M else 0)) /\ 0xffffffff else H0),
    ( if (O /\ 0x200000)\=0 then rd(A+RdLo,AL,!IO), rd(A+RdHi,AH,!IO), LS=L0+AL, L=LS /\ 0xffffffff, H=(H1+AH+(LS>>32)) /\ 0xffffffff
      else L=L0, H=H1 ),
    arm_cyc(Cp,3,!IO), arm_s(Cp,RdLo,L,!IO), arm_s(Cp,RdHi,H,!IO),
    (if (O /\ 0x100000)\=0 then wr(A+17,(H>>31) /\ 1,!IO), wr(A+18,(if H=0,L=0 then 1 else 0),!IO) else true).
:- pred arm_swp(int::in,int::in,io::di,io::uo) is det.
arm_swp(Cp,O,!IO) :-
    A=arm(Cp), rd(A+((O>>16) /\ 15),Ad,!IO), rd(A+(O /\ 15),M,!IO),
    ( if (O /\ 0x400000)\=0 then arm_ld(Cp,Ad,1,V,!IO), arm_st(Cp,Ad,1,M,!IO)
      else arm_ld(Cp,Ad,4,W,!IO), V=ror32(W,(Ad /\ 3)*8), arm_st(Cp,Ad,4,M,!IO) ),
    arm_cyc(Cp,1,!IO), arm_s(Cp,(O>>12) /\ 15,V,!IO).
% LDR, STR and their byte forms.
:- pred arm_ldr(int::in,int::in,io::di,io::uo) is det.
arm_ldr(Cp,O,!IO) :-
    A=arm(Cp), Rn=(O>>16) /\ 15, Rd=(O>>12) /\ 15, rd(A+Rn,Base,!IO),
    ( if (O /\ 0x02000000)=0 then Off=O /\ 0xfff else rd(A+(O /\ 15),M,!IO), rd(A+19,Cin,!IO), arm_shift_imm((O>>5) /\ 3,M,(O>>7) /\ 31,Cin,Off,_) ),
    Moved=(if (O /\ 0x800000)\=0 then Base+Off else Base-Off) /\ 0xffffffff, Pre=(O>>24) /\ 1,
    Ad=(if Pre=1 then Moved else Base), Back=(if (Pre=0 ; (O /\ 0x200000)\=0),Rn\=15 then 1 else 0),
    ( if (O /\ 0x100000)\=0 then
        ( if (O /\ 0x400000)\=0 then arm_ld(Cp,Ad,1,V,!IO) else arm_ld(Cp,Ad,4,W,!IO), V=ror32(W,(Ad /\ 3)*8) ),
        (if Back=1 then wr(A+Rn,Moved,!IO) else true), arm_cyc(Cp,1,!IO), arm_s(Cp,Rd,V,!IO)
      else
        rd(A+Rd,V0,!IO), V=(if Rd=15 then (V0+4) /\ 0xffffffff else V0),
        (if (O /\ 0x400000)\=0 then arm_st(Cp,Ad,1,V,!IO) else arm_st(Cp,Ad,4,V,!IO)),
        (if Back=1 then wr(A+Rn,Moved,!IO) else true) ).
% The 16-bit and signed loads and the 16-bit store.
:- pred arm_ldrh(int::in,int::in,io::di,io::uo) is det.
arm_ldrh(Cp,O,!IO) :-
    A=arm(Cp), Rn=(O>>16) /\ 15, Rd=(O>>12) /\ 15, rd(A+Rn,Base,!IO), Kind=(O>>5) /\ 3,
    ( if (O /\ 0x400000)\=0 then Off=((O>>4) /\ 0xf0) \/ (O /\ 15) else rd(A+(O /\ 15),Off,!IO) ),
    Moved=(if (O /\ 0x800000)\=0 then Base+Off else Base-Off) /\ 0xffffffff, Pre=(O>>24) /\ 1,
    Ad=(if Pre=1 then Moved else Base), Back=(if (Pre=0 ; (O /\ 0x200000)\=0),Rn\=15 then 1 else 0),
    ( if (O /\ 0x100000)\=0 then
        ( if Kind=1 then arm_ld(Cp,Ad,2,H,!IO), V=(if (Ad /\ 1)=0 then H else (H>>8) \/ ((H /\ 0xff)<<24))
          else if Kind=2 then arm_ld(Cp,Ad,1,B,!IO), V=signed(B,1) /\ 0xffffffff
          else if Kind=3 then (if (Ad /\ 1)=0 then arm_ld(Cp,Ad,2,H,!IO), V=signed(H,2) /\ 0xffffffff else arm_ld(Cp,Ad,1,B,!IO), V=signed(B,1) /\ 0xffffffff)
          else V=0 ),
        ( if Kind=0 then arm_undef(Cp,O,!IO) else (if Back=1 then wr(A+Rn,Moved,!IO) else true), arm_cyc(Cp,1,!IO), arm_s(Cp,Rd,V,!IO) )
      else if Kind=1 then
        rd(A+Rd,V0,!IO), arm_st(Cp,Ad,2,(if Rd=15 then V0+4 else V0) /\ 0xffff,!IO), (if Back=1 then wr(A+Rn,Moved,!IO) else true)
      else arm_undef(Cp,O,!IO) ).
:- func bits_set(int) = int.
bits_set(L) = (if L=0 then 0 else (L /\ 1)+bits_set(L>>1)).
% LDM and STM: several registers to or from memory, lowest register at the lowest address.
:- pred arm_ldm(int::in,int::in,io::di,io::uo) is det.
arm_ldm(Cp,O,!IO) :-
    A=arm(Cp), Rn=(O>>16) /\ 15, rd(A+Rn,Base,!IO), L0=O /\ 0xffff, List=(if L0=0 then 0x8000 else L0), Cnt=(if L0=0 then 16 else bits_set(L0)),
    Up=(O>>23) /\ 1, Pre=(O>>24) /\ 1, Load=(O>>20) /\ 1, Wb=(O>>21) /\ 1, Sb=(O>>22) /\ 1,
    Start=(if Up=1 then (if Pre=1 then Base+4 else Base) else (if Pre=1 then Base-4*Cnt else Base-4*Cnt+4)) /\ 0xffffffff,
    New=(if Up=1 then Base+4*Cnt else Base-4*Cnt) /\ 0xffffffff,
    rd(A+16,Ps,!IO), Usr=(if Sb=1,(Load=0 ; (List /\ 0x8000)=0) then 1 else 0),
    (if Usr=1 then arm_switch(Cp,Ps /\ 0x1f,0x10,!IO) else true),
    ( if Load=1 then
        (if Wb=1,Usr=0 then wr(A+Rn,New,!IO) else true),
        arm_ldm_in(Cp,0,List,Start,!IO), arm_cyc(Cp,1,!IO),
        (if Usr=1 then arm_switch(Cp,0x10,Ps /\ 0x1f,!IO), (if Wb=1,((List>>Rn) /\ 1)=0 then wr(A+Rn,New,!IO) else true) else true),
        (if Sb=1,(List /\ 0x8000)\=0 then rd(A+21,Saved,!IO), rd(A+26,To,!IO), arm_cpsr_w(Cp,Saved,!IO), arm_s(Cp,15,To,!IO) else true)
      else
        arm_stm_out(Cp,0,List,Start,Rn,(if Wb=1 then New else Base),(if (List /\ ((1<<Rn)-1))=0 then Base else (if Wb=1 then New else Base)),!IO),
        (if Usr=1 then arm_switch(Cp,0x10,Ps /\ 0x1f,!IO) else true),
        (if Wb=1 then wr(A+Rn,New,!IO) else true) ).
:- pred arm_ldm_in(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
arm_ldm_in(Cp,I,List,Ad,!IO) :-
    ( if I<16 then
        ( if ((List>>I) /\ 1)=1 then arm_ld(Cp,Ad,4,V,!IO), arm_s(Cp,I,V,!IO), arm_ldm_in(Cp,I+1,List,(Ad+4) /\ 0xffffffff,!IO)
          else arm_ldm_in(Cp,I+1,List,Ad,!IO) )
      else true ).
:- pred arm_stm_out(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
arm_stm_out(Cp,I,List,Ad,Rn,Later,First,!IO) :-
    ( if I<16 then
        ( if ((List>>I) /\ 1)=1 then
            rd(arm(Cp)+I,V0,!IO), V=(if I=15 then (V0+4) /\ 0xffffffff else if I=Rn then First else V0),
            arm_st(Cp,Ad,4,V,!IO), arm_stm_out(Cp,I+1,List,(Ad+4) /\ 0xffffffff,Rn,Later,Later,!IO)
          else arm_stm_out(Cp,I+1,List,Ad,Rn,Later,First,!IO) )
      else true ).
% ---- Thumb instructions ----
:- pred arm_flags_add(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
arm_flags_add(Cp,X,Y,Cin,R,!IO) :- arm_add(X,Y,Cin,R,C,V), arm_nz(Cp,R,!IO), wr(arm(Cp)+19,C,!IO), wr(arm(Cp)+20,V,!IO).
:- pred arm_thumb(int::in,int::in,io::di,io::uo) is det.
arm_thumb(Cp,O,!IO) :-
    A=arm(Cp), T=O>>11,
    ( if T<3 then
        rd(A+((O>>3) /\ 7),V,!IO), rd(A+19,Cin,!IO), arm_shift_imm(T,V,(O>>6) /\ 31,Cin,R,C), wr(A+(O /\ 7),R,!IO), arm_nz(Cp,R,!IO), wr(A+19,C,!IO)
      else if T=3 then
        rd(A+((O>>3) /\ 7),X,!IO), (if (O /\ 0x400)\=0 then Y=(O>>6) /\ 7 else rd(A+((O>>6) /\ 7),Y,!IO)),
        (if (O /\ 0x200)\=0 then arm_flags_add(Cp,X,Y `xor` 0xffffffff,1,R,!IO) else arm_flags_add(Cp,X,Y,0,R,!IO)), wr(A+(O /\ 7),R,!IO)
      else if T<8 then
        Rd=(O>>8) /\ 7, Im=O /\ 255, rd(A+Rd,X,!IO),
        ( if T=4 then wr(A+Rd,Im,!IO), arm_nz(Cp,Im,!IO)
          else if T=5 then arm_flags_add(Cp,X,Im `xor` 0xffffffff,1,_,!IO)
          else if T=6 then arm_flags_add(Cp,X,Im,0,R,!IO), wr(A+Rd,R,!IO)
          else arm_flags_add(Cp,X,Im `xor` 0xffffffff,1,R,!IO), wr(A+Rd,R,!IO) )
      else if T=8 then ( if (O /\ 0x400)=0 then arm_t_alu(Cp,O,!IO) else arm_t_hi(Cp,O,!IO) )
      else if T=9 then rd(A+15,P,!IO), arm_ld(Cp,(P /\ 0xfffffffc)+(O /\ 255)*4,4,V,!IO), arm_cyc(Cp,1,!IO), wr(A+((O>>8) /\ 7),V,!IO)
      else if T<12 then
        rd(A+((O>>3) /\ 7),B,!IO), rd(A+((O>>6) /\ 7),X,!IO), Ad=(B+X) /\ 0xffffffff, Rd=O /\ 7, K=(O>>9) /\ 7,
        ( if K=0 then rd(A+Rd,V,!IO), arm_st(Cp,Ad,4,V,!IO)
          else if K=1 then rd(A+Rd,V,!IO), arm_st(Cp,Ad,2,V /\ 0xffff,!IO)
          else if K=2 then rd(A+Rd,V,!IO), arm_st(Cp,Ad,1,V /\ 0xff,!IO)
          else if K=3 then arm_ld(Cp,Ad,1,V,!IO), wr(A+Rd,signed(V,1) /\ 0xffffffff,!IO), arm_cyc(Cp,1,!IO)
          else if K=4 then arm_ld(Cp,Ad,4,W,!IO), wr(A+Rd,ror32(W,(Ad /\ 3)*8),!IO), arm_cyc(Cp,1,!IO)
          else if K=5 then arm_ld(Cp,Ad,2,H,!IO), wr(A+Rd,(if (Ad /\ 1)=0 then H else (H>>8) \/ ((H /\ 0xff)<<24)),!IO), arm_cyc(Cp,1,!IO)
          else if K=6 then arm_ld(Cp,Ad,1,V,!IO), wr(A+Rd,V,!IO), arm_cyc(Cp,1,!IO)
          else (if (Ad /\ 1)=0 then arm_ld(Cp,Ad,2,H,!IO), wr(A+Rd,signed(H,2) /\ 0xffffffff,!IO) else arm_ld(Cp,Ad,1,V,!IO), wr(A+Rd,signed(V,1) /\ 0xffffffff,!IO)), arm_cyc(Cp,1,!IO) )
      else if T<16 then
        rd(A+((O>>3) /\ 7),B,!IO), Rd=O /\ 7, Byte=(O>>12) /\ 1, Ad=(B+((O>>6) /\ 31)*(if Byte=1 then 1 else 4)) /\ 0xffffffff,
        ( if (O /\ 0x800)\=0 then
            (if Byte=1 then arm_ld(Cp,Ad,1,V,!IO) else arm_ld(Cp,Ad,4,W,!IO), V=ror32(W,(Ad /\ 3)*8)), wr(A+Rd,V,!IO), arm_cyc(Cp,1,!IO)
          else rd(A+Rd,V,!IO), (if Byte=1 then arm_st(Cp,Ad,1,V /\ 0xff,!IO) else arm_st(Cp,Ad,4,V,!IO)) )
      else if T<18 then
        rd(A+((O>>3) /\ 7),B,!IO), Rd=O /\ 7, Ad=(B+((O>>6) /\ 31)*2) /\ 0xffffffff,
        ( if T=17 then arm_ld(Cp,Ad,2,H,!IO), wr(A+Rd,(if (Ad /\ 1)=0 then H else (H>>8) \/ ((H /\ 0xff)<<24)),!IO), arm_cyc(Cp,1,!IO)
          else rd(A+Rd,V,!IO), arm_st(Cp,Ad,2,V /\ 0xffff,!IO) )
      else if T<20 then
        rd(A+13,Sp,!IO), Rd=(O>>8) /\ 7, Ad=(Sp+(O /\ 255)*4) /\ 0xffffffff,
        ( if T=19 then arm_ld(Cp,Ad,4,W,!IO), wr(A+Rd,ror32(W,(Ad /\ 3)*8),!IO), arm_cyc(Cp,1,!IO) else rd(A+Rd,V,!IO), arm_st(Cp,Ad,4,V,!IO) )
      else if T<22 then
        (if T=21 then rd(A+13,B,!IO) else rd(A+15,P,!IO), B=P /\ 0xfffffffc), wr(A+((O>>8) /\ 7),(B+(O /\ 255)*4) /\ 0xffffffff,!IO)
      else if T<24 then arm_t_stack(Cp,O,!IO)
      else if T<26 then
        Rb=(O>>8) /\ 7, rd(A+Rb,Base,!IO), L0=O /\ 255, List=(if L0=0 then 0x8000 else L0), Cnt=(if L0=0 then 16 else bits_set(L0)), New=(Base+4*Cnt) /\ 0xffffffff,
        ( if T=25 then arm_ldm_in(Cp,0,List,Base,!IO), arm_cyc(Cp,1,!IO), (if ((List>>Rb) /\ 1)=0 then wr(A+Rb,New,!IO) else true)
          else arm_stm_out(Cp,0,List,Base,Rb,New,(if (List /\ ((1<<Rb)-1))=0 then Base else New),!IO), wr(A+Rb,New,!IO) )
      else if T<28 then
        Cond=(O>>8) /\ 15,
        ( if Cond=15 then arm_swi(Cp,O /\ 255,!IO)
          else if Cond=14 then arm_undef(Cp,O,!IO)
          else arm_test(Cp,Cond,Go,!IO), (if Go=1 then rd(A+15,P,!IO), arm_s(Cp,15,(P+signed(O /\ 255,1)*2) /\ 0xffffffff,!IO) else true) )
      else if T=28 then rd(A+15,P,!IO), Off=O /\ 0x7ff, arm_s(Cp,15,(P+(if Off>=0x400 then Off-0x800 else Off)*2) /\ 0xffffffff,!IO)
      else if T=30 then rd(A+15,P,!IO), Off=O /\ 0x7ff, wr(A+14,(P+((if Off>=0x400 then Off-0x800 else Off)<<12)) /\ 0xffffffff,!IO)
      else if T=31 then rd(A+14,Lr,!IO), rd(A+25,Next,!IO), wr(A+14,Next \/ 1,!IO), arm_s(Cp,15,(Lr+(O /\ 0x7ff)*2) /\ 0xffffffff,!IO)
      else arm_undef(Cp,O,!IO) ).
:- pred arm_t_alu(int::in,int::in,io::di,io::uo) is det.
arm_t_alu(Cp,O,!IO) :-
    A=arm(Cp), Rd=O /\ 7, rd(A+Rd,X,!IO), rd(A+((O>>3) /\ 7),Y,!IO), Op=(O>>6) /\ 15, rd(A+19,Cin,!IO),
    ( if Op=0 then R=X /\ Y, wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO)
      else if Op=1 then R=X `xor` Y, wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO)
      else if (Op=2 ; Op=3 ; Op=4 ; Op=7) then
        arm_shift((if Op=2 then 0 else if Op=3 then 1 else if Op=4 then 2 else 3),X,Y /\ 255,Cin,R,C), wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO), wr(A+19,C,!IO), arm_cyc(Cp,1,!IO)
      else if Op=5 then arm_flags_add(Cp,X,Y,Cin,R,!IO), wr(A+Rd,R,!IO)
      else if Op=6 then arm_flags_add(Cp,X,Y `xor` 0xffffffff,Cin,R,!IO), wr(A+Rd,R,!IO)
      else if Op=8 then arm_nz(Cp,X /\ Y,!IO)
      else if Op=9 then arm_flags_add(Cp,0,Y `xor` 0xffffffff,1,R,!IO), wr(A+Rd,R,!IO)
      else if Op=10 then arm_flags_add(Cp,X,Y `xor` 0xffffffff,1,_,!IO)
      else if Op=11 then arm_flags_add(Cp,X,Y,0,_,!IO)
      else if Op=12 then R=X \/ Y, wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO)
      else if Op=13 then R=mul32(X,Y), wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO), arm_cyc(Cp,2,!IO)
      else if Op=14 then R=X /\ (Y `xor` 0xffffffff), wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO)
      else R=Y `xor` 0xffffffff, wr(A+Rd,R,!IO), arm_nz(Cp,R,!IO) ).
% ADD, CMP and MOV with the upper registers, and BX.
:- pred arm_t_hi(int::in,int::in,io::di,io::uo) is det.
arm_t_hi(Cp,O,!IO) :-
    A=arm(Cp), Rd=(O /\ 7) \/ ((O>>4) /\ 8), Rs=(O>>3) /\ 15, Op=(O>>8) /\ 3, rd(A+Rs,Y,!IO), rd(A+Rd,X,!IO),
    ( if Op=0 then arm_s(Cp,Rd,(X+Y) /\ 0xffffffff,!IO)
      else if Op=1 then arm_flags_add(Cp,X,Y `xor` 0xffffffff,1,_,!IO)
      else if Op=2 then arm_s(Cp,Rd,Y,!IO)
      else arm_bx(Cp,Y,!IO) ).
% ADD to the stack pointer, PUSH and POP.
:- pred arm_t_stack(int::in,int::in,io::di,io::uo) is det.
arm_t_stack(Cp,O,!IO) :-
    A=arm(Cp), rd(A+13,Sp,!IO),
    ( if (O /\ 0xff00)=0xb000 then wr(A+13,(if (O /\ 0x80)\=0 then Sp-(O /\ 0x7f)*4 else Sp+(O /\ 0x7f)*4) /\ 0xffffffff,!IO)
      else if (O /\ 0xfe00)=0xb400 then
        List=(O /\ 255) \/ (if (O /\ 0x100)\=0 then 0x4000 else 0), New=(Sp-4*bits_set(List)) /\ 0xffffffff,
        arm_stm_out(Cp,0,List,New,13,New,New,!IO), wr(A+13,New,!IO)
      else if (O /\ 0xfe00)=0xbc00 then
        List=(O /\ 255) \/ (if (O /\ 0x100)\=0 then 0x8000 else 0),
        wr(A+13,(Sp+4*bits_set(List)) /\ 0xffffffff,!IO), arm_ldm_in(Cp,0,List,Sp,!IO), arm_cyc(Cp,1,!IO)
      else arm_undef(Cp,O,!IO) ).
:- pred arm_swi(int::in,int::in,io::di,io::uo) is det.
arm_swi(Cp,N,!IO) :- ( if Cp=0 then ga_swi(N,!IO) else arm_undef(Cp,0xdf00+N,!IO) ).

% ---- the BIOS's software interrupts, carried out here ----
% One byte read or written anywhere, for the BIOS routines that work a byte at a time (a byte written
% to video memory by a program goes to both halves of its word; these routines write real bytes).
:- pred ga_peek(int::in,int::out,io::di,io::uo) is det.
ga_peek(Ad,V,!IO) :- ga_r(Ad /\ 0xffffffff,1,V,!IO).
:- pred ga_poke(int::in,int::in,io::di,io::uo) is det.
ga_poke(Ad0,V,!IO) :-
    Ad=Ad0 /\ 0xffffffff, R=(Ad>>24) /\ 0xff,
    ( if (R=5 ; R=6 ; R=7) then ga_r(Ad /\ 0xfffffffe,2,H,!IO), Sh=(Ad /\ 1)*8, ga_w(Ad /\ 0xfffffffe,2,(H /\ (0xffff `xor` (0xff<<Sh))) \/ ((V /\ 0xff)<<Sh),!IO)
      else ga_w(Ad,1,V /\ 0xff,!IO) ).
:- pred ga_r16(int::in,int::out,io::di,io::uo) is det.
ga_r16(Ad,V,!IO) :- ga_r(Ad /\ 0xfffffffe,2,V,!IO).
:- pred ga_r32(int::in,int::out,io::di,io::uo) is det.
ga_r32(Ad,V,!IO) :- ga_r(Ad /\ 0xfffffffc,4,V,!IO).
:- pred ga_swi(int::in,io::di,io::uo) is det.
ga_swi(N,!IO) :-
    A=arm(0), rd(ga+0x1f3,Cnt,!IO), wr(ga+0x1f3,Cnt+1,!IO), wr(ga+0x1f4,N,!IO),
    rd(A,R0,!IO), rd(A+1,R1,!IO), rd(A+2,R2,!IO), rd(A+3,R3,!IO), arm_cyc(0,24,!IO),
    ( if N=0x00 then ga_soft_reset(!IO)
      else if N=0x01 then ga_ram_reset(R0,!IO)
      else if (N=0x02 ; N=0x03) then wr(A+22,1,!IO)
      else if N=0x04 then ga_intr_wait(R0,R1 /\ 0x3fff,!IO)
      else if N=0x05 then ga_intr_wait(1,1,!IO)
      else if N=0x06 then ga_div(signed(R0,4),signed(R1,4),!IO)
      else if N=0x07 then ga_div(signed(R1,4),signed(R0,4),!IO)
      else if N=0x08 then wr(A,ga_sqrt(R0,0,0x8000),!IO)
      else if N=0x09 then ga_atan(signed(R0,4),At,Sq,Pl), wr(A,At /\ 0xffffffff,!IO), wr(A+1,Sq /\ 0xffffffff,!IO), wr(A+3,Pl /\ 0xffffffff,!IO)
      else if N=0x0a then wr(A,ga_atan2(signed(R0,4),signed(R1,4)) /\ 0xffff,!IO), wr(A+3,0x170,!IO)
      else if N=0x0b then
        W=(if (R2 /\ 0x04000000)\=0 then 4 else 2), ga_cpuset(R2 /\ 0x1fffff,W,R0 /\ (0xffffffff-(W-1)),R1 /\ (0xffffffff-(W-1)),(R2>>24) /\ 1,!IO)
      else if N=0x0c then ga_cpuset(((R2 /\ 0x1fffff)+7) /\ 0x1ffff8,4,R0 /\ 0xfffffffc,R1 /\ 0xfffffffc,(R2>>24) /\ 1,!IO)
      else if N=0x0d then wr(A,0xbaae187f,!IO)
      else if N=0x0e then ga_bg_affine_set(R0,R1,R2,!IO)
      else if N=0x0f then ga_obj_affine_set(R0,R1,R2,R3,!IO)
      else if N=0x10 then ga_bit_unpack(R0,R1,R2,!IO)
      else if (N=0x11 ; N=0x12) then ga_r32(R0,Hd,!IO), ga_lz77(R0+4,R1,Hd>>8,!IO)
      else if N=0x13 then ga_huff(R0,R1,!IO)
      else if (N=0x14 ; N=0x15) then ga_r32(R0,Hd,!IO), ga_rl(R0+4,R1,Hd>>8,!IO)
      else if (N=0x16 ; N=0x17) then ga_r32(R0,Hd,!IO), ga_peek(R0+4,First,!IO), ga_poke(R1,First,!IO), ga_diff8(R0+5,R1+1,(Hd>>8)-1,First,!IO)
      else if N=0x18 then ga_r32(R0,Hd,!IO), ga_r16(R0+4,First,!IO), ga_w(R1 /\ 0xfffffffe,2,First,!IO), ga_diff16(R0+6,R1+2,((Hd>>8)//2)-1,First,!IO)
      else if N=0x19 then rd(ga_io+(0x088>>1),Sb,!IO), wr(ga_io+(0x088>>1),(Sb /\ 0xfc00) \/ (if R0\=0 then 0x200 else 0),!IO)
      else rd(A+24,PC,!IO), wr(19,0x70000+N+1,!IO), wr(20,PC,!IO), wr(18,1,!IO), wr(A+22,2,!IO) ).
% IntrWait: interrupts are let through and the processor halts until one of the wanted ones has been
% noted by the game's handler in the word at $3007FF8. The call is entered again after every interrupt
% (the cell at ga+0x134 says a wait is under way) until then.
:- pred ga_intr_wait(int::in,int::in,io::di,io::uo) is det.
ga_intr_wait(Discard,Mask,!IO) :-
    A=arm(0), wr(ga_io+0x104,1,!IO), ga_irq_update(!IO),
    ga_r16(0x03007ff8,Seen,!IO), rd(ga+0x134,Waiting,!IO),
    ( if Waiting\=0 then
        ( if (Seen /\ Waiting)\=0 then ga_w(0x03007ff8,2,Seen /\ (0xffff `xor` Waiting),!IO), wr(ga+0x134,0,!IO)
          else rd(A+24,PC,!IO), wr(A+25,PC,!IO), wr(A+22,1,!IO) )
      else if Discard=0,(Seen /\ Mask)\=0 then ga_w(0x03007ff8,2,Seen /\ (0xffff `xor` Mask),!IO)
      else
        (if Discard\=0 then ga_w(0x03007ff8,2,Seen /\ (0xffff `xor` Mask),!IO) else true),
        wr(ga+0x134,(if Mask=0 then 0x3fff else Mask),!IO), rd(A+24,PC,!IO), wr(A+25,PC,!IO), wr(A+22,1,!IO) ).
:- pred ga_div(int::in,int::in,io::di,io::uo) is det.
ga_div(Num,Den,!IO) :-
    A=arm(0),
    ( if Den=0 then wr(A,(if Num<0 then 0xffffffff else 1),!IO), wr(A+1,Num /\ 0xffffffff,!IO), wr(A+3,1,!IO)
      else Q=Num//Den, wr(A,Q /\ 0xffffffff,!IO), wr(A+1,(Num rem Den) /\ 0xffffffff,!IO), wr(A+3,(if Q<0 then 0-Q else Q) /\ 0xffffffff,!IO) ).
:- func ga_sqrt(int,int,int) = int.
ga_sqrt(V,R,Bit) = (if Bit=0 then R else (if (R+Bit)*(R+Bit)=<V then ga_sqrt(V,R+Bit,Bit>>1) else ga_sqrt(V,R,Bit>>1))).
% The arc tangent as the BIOS works it out: a polynomial in the square of the tangent (1.14 fixed point);
% a right angle is $4000. Also given back: minus the square, and the polynomial's value.
:- pred ga_atan(int::in,int::out,int::out,int::out) is det.
ga_atan(I,R,Sq,P) :-
    Sq=0-((I*I)>>14),
    P1=((0xa9*Sq)>>14)+0x390, P2=((P1*Sq)>>14)+0x91c, P3=((P2*Sq)>>14)+0xfb6, P4=((P3*Sq)>>14)+0x16aa,
    P5=((P4*Sq)>>14)+0x2081, P6=((P5*Sq)>>14)+0x3651, P=((P6*Sq)>>14)+0xa2f9,
    R=(I*P)>>16.
:- func ga_at(int) = int.
ga_at(I) = R :- ga_atan(I,R,_,_).
:- func ga_atan2(int,int) = int.
ga_atan2(X,Y) =
    ( if Y=0 then (if X>=0 then 0 else 0x8000)
      else if X=0 then (if Y>=0 then 0x4000 else 0xc000)
      else if Y>=0 then
        ( if X>=0 then (if X>=Y then ga_at((Y<<14)//X) else 0x4000-ga_at((X<<14)//Y))
          else (if 0-X>=Y then ga_at((Y<<14)//X)+0x8000 else 0x4000-ga_at((X<<14)//Y)) )
      else
        ( if X=<0 then (if 0-X>0-Y then ga_at((Y<<14)//X)+0x8000 else 0xc000-ga_at((X<<14)//Y))
          else (if X>=0-Y then ga_at((Y<<14)//X)+0x10000 else 0xc000-ga_at((X<<14)//Y)) ) ).
% CpuSet and CpuFastSet: N units of W bytes copied, or the first one written N times.
:- pred ga_cpuset(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_cpuset(N,W,Src,Dst,Fill,!IO) :-
    ( if N>0 then ga_r(Src /\ 0xffffffff,W,V,!IO), ga_w(Dst /\ 0xffffffff,W,V,!IO), ga_cpuset(N-1,W,(if Fill=1 then Src else Src+W),Dst+W,Fill,!IO) else true ).
% SoftReset and RegisterRamReset.
:- pred ga_soft_reset(io::di,io::uo) is det.
ga_soft_reset(!IO) :-
    A=arm(0), ga_peek(0x03007ffa,Flag,!IO), ga_zero(0x03007e00,0x200,!IO), arm_cpsr_w(0,0x1f,!IO),
    clear(A,A+15,!IO), wr(A+13,0x03007f00,!IO), wr(A+60,0x03007f00,!IO), wr(A+64,0x03007fa0,!IO), wr(A+66,0x03007fe0,!IO),
    wr(A+16,0x1f,!IO), wr(A+25,(if Flag\=0 then 0x02000000 else 0x08000000),!IO).
:- pred ga_zero(int::in,int::in,io::di,io::uo) is det.
ga_zero(Ad,N,!IO) :- (if N>0 then ga_w(Ad,4,0,!IO), ga_zero(Ad+4,N-4,!IO) else true).
:- pred ga_ram_reset(int::in,io::di,io::uo) is det.
ga_ram_reset(F,!IO) :-
    wr(ga_io,0x0080,!IO),
    (if (F /\ 1)\=0 then clear(ga_ew,ga_ew+0x10000,!IO) else true),
    (if (F /\ 2)\=0 then clear(ga_iw,ga_iw+0x1f80,!IO) else true),
    (if (F /\ 4)\=0 then clear(ga_pal,ga_pal+0x200,!IO), ga_fill(ga_pal+0x200,ga_pal+0x400,0xff000000,!IO) else true),
    (if (F /\ 8)\=0 then clear(ga_vr,ga_vr+0xc000,!IO) else true),
    (if (F /\ 0x10)\=0 then clear(ga_oam,ga_oam+0x200,!IO) else true),
    (if (F /\ 0x20)\=0 then clear(ga_io+(0x120>>1),ga_io+(0x130>>1),!IO), wr(ga_io+(0x134>>1),0x8000,!IO) else true),
    (if (F /\ 0x40)\=0 then clear(ga_io+(0x060>>1),ga_io+(0x0b0>>1),!IO), wr(ga_io+(0x088>>1),0x200,!IO), ga_fifo_clear(0,!IO), ga_fifo_clear(1,!IO) else true),
    ( if (F /\ 0x80)\=0 then
        clear(ga_io+2,ga_io+(0x060>>1),!IO), clear(ga_io+(0x0b0>>1),ga_io+(0x110>>1),!IO), clear(ga+0x110,ga+0x130,!IO),
        wr(ga_io+(0x020>>1),0x100,!IO), wr(ga_io+(0x026>>1),0x100,!IO), wr(ga_io+(0x030>>1),0x100,!IO), wr(ga_io+(0x036>>1),0x100,!IO),
        wr(ga_io+0x100,0,!IO), wr(ga_io+0x101,0,!IO), wr(ga_io+0x102,0,!IO), wr(ga_io+0x104,0,!IO), ga_waits(0,!IO), ga_irq_update(!IO)
      else true ).
% The sine of an angle given in 256ths of a turn, 1.0 being $4000 (a quarter wave of rounded values).
:- func ga_sin(int) = int.
ga_sin(T0) = (if T>=128 then 0-ga_sin(T-128) else if T>64 then ga_sin(128-T) else if T=64 then 0x4000 else (ga_sin_row(T>>2)>>((T /\ 3)*16)) /\ 0xffff) :- T=T0 /\ 255.
:- func ga_sin_row(int) = int.
ga_sin_row(R) =
    ( if R=0 then 0x4b5032401920000 else if R=1 then 0xaf1096407d60646 else if R=2 then 0x11120f8d0e060c7c else if R=3 then 0x1709159014131294 else if R=4 then 0x1cc61b5d19ef187e else if R=5 then 0x223d20e71f8c1e2b else if R=6 then 0x2760262024da238e else if R=7 then 0x2c212afb29ce289a else if R=8 then 0x30762f6c2e5a2d41 else if R=9 then 0x3453336832743179 else if R=10 then 0x37b036e536123537 else if R=11 then 0x3a8239db392b3871 else if R=12 then 0x3cc53c423bb63b21 else if R=13 then 0x3e723e153daf3d3f else if R=14 then 0x3f853f4f3f0f3ec5 else 0x3ffb3fec3fd43fb1 ).
% BgAffineSet and ObjAffineSet: rotation and scaling parameters from sizes and an angle (whose top eight bits count).
:- pred ga_bg_affine_set(int::in,int::in,int::in,io::di,io::uo) is det.
ga_bg_affine_set(Src,Dst,N,!IO) :-
    ( if N>0 then
        ga_r32(Src,Ox0,!IO), ga_r32(Src+4,Oy0,!IO), ga_r16(Src+8,Cx0,!IO), ga_r16(Src+10,Cy0,!IO), ga_r16(Src+12,Sx0,!IO), ga_r16(Src+14,Sy0,!IO), ga_r16(Src+16,Th,!IO),
        Ox=signed(Ox0,4), Oy=signed(Oy0,4), Cx=signed(Cx0,2), Cy=signed(Cy0,2), Sx=signed(Sx0,2), Sy=signed(Sy0,2),
        Sn=ga_sin(Th>>8), Cs=ga_sin((Th>>8)+64),
        Pa=(Sx*Cs)>>14, Pb=0-((Sx*Sn)>>14), Pc=(Sy*Sn)>>14, Pd=(Sy*Cs)>>14,
        ga_w(Dst /\ 0xfffffffe,2,Pa /\ 0xffff,!IO), ga_w((Dst+2) /\ 0xfffffffe,2,Pb /\ 0xffff,!IO), ga_w((Dst+4) /\ 0xfffffffe,2,Pc /\ 0xffff,!IO), ga_w((Dst+6) /\ 0xfffffffe,2,Pd /\ 0xffff,!IO),
        ga_w((Dst+8) /\ 0xfffffffc,4,(Ox-Pa*Cx-Pb*Cy) /\ 0xffffffff,!IO), ga_w((Dst+12) /\ 0xfffffffc,4,(Oy-Pc*Cx-Pd*Cy) /\ 0xffffffff,!IO),
        ga_bg_affine_set(Src+20,Dst+16,N-1,!IO)
      else true ).
:- pred ga_obj_affine_set(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_obj_affine_set(Src,Dst,N,Step,!IO) :-
    ( if N>0 then
        ga_r16(Src,Sx0,!IO), ga_r16(Src+2,Sy0,!IO), ga_r16(Src+4,Th,!IO), Sx=signed(Sx0,2), Sy=signed(Sy0,2),
        Sn=ga_sin(Th>>8), Cs=ga_sin((Th>>8)+64),
        ga_w(Dst /\ 0xfffffffe,2,((Sx*Cs)>>14) /\ 0xffff,!IO), ga_w((Dst+Step) /\ 0xfffffffe,2,(0-((Sx*Sn)>>14)) /\ 0xffff,!IO),
        ga_w((Dst+2*Step) /\ 0xfffffffe,2,((Sy*Sn)>>14) /\ 0xffff,!IO), ga_w((Dst+3*Step) /\ 0xfffffffe,2,((Sy*Cs)>>14) /\ 0xffff,!IO),
        ga_obj_affine_set(Src+8,Dst+4*Step,N-1,Step,!IO)
      else true ).
% LZ77: a flag byte for every eight items, highest bit first; a 0 is a byte as it is, a 1 two bytes that
% say how many bytes (3-18) to repeat from how far back (1-4096).
:- pred ga_lz77(int::in,int::in,int::in,io::di,io::uo) is det.
ga_lz77(Src,Dst,Left,!IO) :- ( if Left>0 then ga_peek(Src,Fl,!IO), ga_lz_items(Src+1,Dst,Left,Fl,8,!IO) else true ).
:- pred ga_lz_items(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_lz_items(Src,Dst,Left,Fl,K,!IO) :-
    ( if Left=<0 then true
      else if K=0 then ga_lz77(Src,Dst,Left,!IO)
      else if (Fl /\ 0x80)\=0 then
        ga_peek(Src,B0,!IO), ga_peek(Src+1,B1,!IO), Len=int.min(Left,(B0>>4)+3), Back=(((B0 /\ 15)<<8) \/ B1)+1,
        ga_lz_copy(Dst,Back,Len,!IO), ga_lz_items(Src+2,Dst+Len,Left-Len,(Fl<<1) /\ 0xff,K-1,!IO)
      else ga_peek(Src,B,!IO), ga_poke(Dst,B,!IO), ga_lz_items(Src+1,Dst+1,Left-1,(Fl<<1) /\ 0xff,K-1,!IO) ).
:- pred ga_lz_copy(int::in,int::in,int::in,io::di,io::uo) is det.
ga_lz_copy(Dst,Back,N,!IO) :- ( if N>0 then ga_peek(Dst-Back,B,!IO), ga_poke(Dst,B,!IO), ga_lz_copy(Dst+1,Back,N-1,!IO) else true ).
% Run lengths: a flag byte with bit 7 set repeats the next byte 3-130 times, clear copies 1-128 bytes.
:- pred ga_rl(int::in,int::in,int::in,io::di,io::uo) is det.
ga_rl(Src,Dst,Left,!IO) :-
    ( if Left>0 then ga_peek(Src,Fl,!IO),
        ( if (Fl /\ 0x80)\=0 then N=int.min(Left,(Fl /\ 0x7f)+3), ga_peek(Src+1,B,!IO), ga_rl_fill(Dst,B,N,!IO), ga_rl(Src+2,Dst+N,Left-N,!IO)
          else N=int.min(Left,(Fl /\ 0x7f)+1), ga_rl_copy(Src+1,Dst,N,!IO), ga_rl(Src+1+N,Dst+N,Left-N,!IO) )
      else true ).
:- pred ga_rl_fill(int::in,int::in,int::in,io::di,io::uo) is det.
ga_rl_fill(Dst,B,N,!IO) :- ( if N>0 then ga_poke(Dst,B,!IO), ga_rl_fill(Dst+1,B,N-1,!IO) else true ).
:- pred ga_rl_copy(int::in,int::in,int::in,io::di,io::uo) is det.
ga_rl_copy(Src,Dst,N,!IO) :- ( if N>0 then ga_peek(Src,B,!IO), ga_poke(Dst,B,!IO), ga_rl_copy(Src+1,Dst+1,N-1,!IO) else true ).
:- pred ga_diff8(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_diff8(Src,Dst,N,Prev,!IO) :- ( if N>0 then ga_peek(Src,D,!IO), V=(Prev+D) /\ 0xff, ga_poke(Dst,V,!IO), ga_diff8(Src+1,Dst+1,N-1,V,!IO) else true ).
:- pred ga_diff16(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_diff16(Src,Dst,N,Prev,!IO) :- ( if N>0 then ga_r16(Src,D,!IO), V=(Prev+D) /\ 0xffff, ga_w(Dst /\ 0xfffffffe,2,V,!IO), ga_diff16(Src+2,Dst+2,N-1,V,!IO) else true ).
% BitUnPack: units of a few bits (lowest first in each byte) widened to units of more bits, with a number
% added to each that is not zero (or to every one, if the top bit of that number says so); 32 bits out at a time.
:- pred ga_bit_unpack(int::in,int::in,int::in,io::di,io::uo) is det.
ga_bit_unpack(Src,Dst,Info,!IO) :-
    ga_r16(Info,Len,!IO), ga_peek(Info+2,Sw,!IO), ga_peek(Info+3,Dw,!IO), ga_r32(Info+4,Off,!IO),
    ( if Sw>0,Sw=<8,Dw>0,Dw=<32 then ga_bup(Src,Dst,Len,Sw,Dw,Off /\ 0x7fffffff,Off>>31,0,0,0,0,!IO) else true ).
:- pred ga_bup(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_bup(Src,Dst,Len,Sw,Dw,Off,Zero,Byte,Have,Out,Bits,!IO) :-
    ( if Have=0 then ( if Len>0 then ga_peek(Src,B,!IO), ga_bup(Src+1,Dst,Len-1,Sw,Dw,Off,Zero,B,8,Out,Bits,!IO) else true )
      else
        U=Byte /\ ((1<<Sw)-1), V=(if (U\=0 ; Zero=1) then U+Off else U), Out1=(Out \/ (V<<Bits)) /\ 0xffffffff, Bits1=Bits+Dw,
        ( if Bits1>=32 then ga_w(Dst /\ 0xfffffffc,4,Out1,!IO), ga_bup(Src,Dst+4,Len,Sw,Dw,Off,Zero,Byte>>Sw,Have-Sw,0,0,!IO)
          else ga_bup(Src,Dst,Len,Sw,Dw,Off,Zero,Byte>>Sw,Have-Sw,Out1,Bits1,!IO) ) ).
% Huffman: a tree of byte nodes after the header, then the code bits in 32-bit words, highest bit first.
% A node's low six bits lead to its two children; bits 7 and 6 say that the left or right child is a value.
:- pred ga_huff(int::in,int::in,io::di,io::uo) is det.
ga_huff(Src,Dst,!IO) :-
    ga_r32(Src,Hd,!IO), Bits=Hd /\ 15, ga_peek(Src+4,Ts,!IO),
    ( if (Bits=4 ; Bits=8) then ga_huff_word(Src+4+(Ts+1)*2,Dst,Hd>>8,Bits,Src+5,Src+5,0,0,!IO) else true ).
:- pred ga_huff_word(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_huff_word(Src,Dst,Left,Bits,Root,Node,Out,Got,!IO) :-
    ( if Left>0 then ga_r32(Src,W,!IO), ga_huff_bits(Src+4,Dst,Left,Bits,Root,Node,Out,Got,W,32,!IO) else true ).
:- pred ga_huff_bits(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_huff_bits(Src,Dst,Left,Bits,Root,Node,Out,Got,W,K,!IO) :-
    ( if Left=<0 then true
      else if K=0 then ga_huff_word(Src,Dst,Left,Bits,Root,Node,Out,Got,!IO)
      else
        ga_peek(Node,Nd,!IO), Bit=(W>>31) /\ 1, Next=(Node /\ 0xfffffffe)+(Nd /\ 0x3f)*2+2+Bit, W1=(W<<1) /\ 0xffffffff,
        ( if (Nd /\ (0x80>>Bit))\=0 then
            ga_peek(Next,Val,!IO), Out1=(Out \/ ((Val /\ ((1<<Bits)-1))<<Got)) /\ 0xffffffff, Got1=Got+Bits,
            ( if Got1>=32 then ga_w(Dst /\ 0xfffffffc,4,Out1,!IO), ga_huff_bits(Src,Dst+4,Left-4,Bits,Root,Root,0,0,W1,K-1,!IO)
              else ga_huff_bits(Src,Dst,Left,Bits,Root,Root,Out1,Got1,W1,K-1,!IO) )
          else ga_huff_bits(Src,Dst,Left,Bits,Root,Next,Out,Got,W1,K-1,!IO) ) ).

% ---- sound: the two sample queues ----
% Each queue holds up to 32 bytes; a timer running over takes the next byte as the queue's output and,
% when 16 or fewer are left, has the DMA channel pointed at the queue bring four more words.
% Cells: queue F at ga+0x140+F*8: +0 place of the next byte, +1 bytes waiting, +2 the output (signed);
% its bytes at ga+0x180+F*32. Sound out at ga+0x150: +0 clocks into the frame up to which sound has
% been made, +1/+2 left and right sums for the sample under way, +3 samples finished this frame.
:- pred ga_fifo_w(int::in,int::in,int::in,io::di,io::uo) is det.
ga_fifo_w(F,V,Mask,!IO) :-
    (if (Mask /\ 0xff)\=0 then ga_fifo_push(F,V /\ 0xff,!IO) else true),
    (if (Mask /\ 0xff00)\=0 then ga_fifo_push(F,(V>>8) /\ 0xff,!IO) else true).
:- pred ga_fifo_push(int::in,int::in,io::di,io::uo) is det.
ga_fifo_push(F,B,!IO) :-
    Q=ga+0x140+F*8, rd(Q,At,!IO), rd(Q+1,N,!IO),
    ( if N<32 then wr(ga+0x180+F*32+((At+N) /\ 31),B,!IO), wr(Q+1,N+1,!IO) else true ).
:- pred ga_fifo_clear(int::in,io::di,io::uo) is det.
ga_fifo_clear(F,!IO) :- Q=ga+0x140+F*8, wr(Q,0,!IO), wr(Q+1,0,!IO).
:- pred ga_fifo_clock(int::in,io::di,io::uo) is det.
ga_fifo_clock(T,!IO) :-
    rd(ga_io+(0x082>>1),Ch,!IO), rd(ga+0x101,Now,!IO),
    ( if (((Ch>>10) /\ 1)=T ; ((Ch>>14) /\ 1)=T) then ga_snd_to(Now,!IO) else true ),
    (if ((Ch>>10) /\ 1)=T then ga_fifo_next(0,!IO) else true),
    (if ((Ch>>14) /\ 1)=T then ga_fifo_next(1,!IO) else true).
:- pred ga_fifo_next(int::in,io::di,io::uo) is det.
ga_fifo_next(F,!IO) :-
    Q=ga+0x140+F*8, rd(Q,At,!IO), rd(Q+1,N,!IO),
    ( if N>0 then rd(ga+0x180+F*32+At,B,!IO), wr(Q+2,signed(B,1) /\ 0xffffffff,!IO), wr(Q,(At+1) /\ 31,!IO), wr(Q+1,N-1,!IO) else true ),
    rd(Q+1,N1,!IO), ( if N1=<16 then ga_fifo_dma(F,1,!IO) else true ).
:- pred ga_fifo_dma(int::in,int::in,io::di,io::uo) is det.
ga_fifo_dma(F,Ch,!IO) :-
    ( if Ch<3 then rd(ga_io+((0x0ba+Ch*12)>>1),C,!IO), rd(ga+0x120+Ch*4+3,On,!IO), rd(ga+0x120+Ch*4+1,Dst,!IO),
        ( if (C /\ 0xb000)=0xb000,On=1,Dst=0x040000a0+F*4 then ga_dma_run(Ch,!IO) else ga_fifo_dma(F,Ch+1,!IO) )
      else true ).
% ---- sound: the four tone and noise channels ----
% Two square waves (the first with a frequency sweep), a 4-bit wave from a table of 32 or 64 steps, and
% noise from a shift register; each has a length counter, and all but the wave a volume envelope, all
% stepped by a 512 Hz sequencer (length on every other step, sweep on steps 2 and 6, envelopes on
% step 7). Cells at ga_t: channel C (0-3) at +C*16: +0 playing, +1 frequency number, +2 clocks into
% its cycle (or towards the noise's next step), +3 volume, +4 envelope count, +5 length left,
% +6 sweep count, +7 the sweep's own frequency, +9 place in the wave or the noise's shift register;
% +64 clocks towards the sequencer's next step, +65 the step; +80.. the wave's two tables of 16 bytes.
:- func ga_t = int.     ga_t = ga+0x200.
:- pred ga_snd_w(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_snd_w(O,V,_,Mask,!IO) :-
    ga_sync(!IO), rd(ga+0x101,Now,!IO), ga_snd_to(Now,!IO), I=ga_io+(O>>1),
    ( if O=0x084 then
        wr(I,V /\ 0x80,!IO),
        (if (V /\ 0x80)=0 then clear(ga_io+(0x060>>1),ga_io+(0x082>>1),!IO), clear(ga_t,ga_t+80,!IO) else true)
      else if O>=0x090 then
        rd(ga_io+(0x070>>1),W3,!IO), B=ga_t+80+(1-((W3>>6) /\ 1))*16+(O-0x090),
        (if (Mask /\ 0xff)\=0 then wr(B,V /\ 0xff,!IO) else true), (if (Mask /\ 0xff00)\=0 then wr(B+1,(V>>8) /\ 0xff,!IO) else true)
      else if (O=0x062 ; O=0x068 ; O=0x078) then
        C=(if O=0x062 then 0 else if O=0x068 then 1 else 3), wr(I,V,!IO),
        (if (Mask /\ 0xff)\=0 then wr(ga_t+C*16+5,64-(V /\ 63),!IO) else true),
        (if (V /\ 0xf800)=0 then wr(ga_t+C*16,0,!IO) else true)
      else if O=0x070 then wr(I,V,!IO), (if (V /\ 0x80)=0 then wr(ga_t+32,0,!IO) else true)
      else if O=0x072 then wr(I,V,!IO), (if (Mask /\ 0xff)\=0 then wr(ga_t+32+5,256-(V /\ 255),!IO) else true)
      else if (O=0x064 ; O=0x06c ; O=0x074 ; O=0x07c) then
        C=(if O=0x064 then 0 else if O=0x06c then 1 else if O=0x074 then 2 else 3), T=ga_t+C*16, wr(I,V /\ 0x7fff,!IO), wr(T+1,V /\ 0x7ff,!IO),
        ( if (V /\ Mask /\ 0x8000)\=0 then
            rd(ga_io+((if C=0 then 0x062 else if C=1 then 0x068 else 0x078)>>1),En,!IO), rd(ga_io+(0x070>>1),W3,!IO), rd(T+5,Len,!IO),
            wr(T,(if C=2 then (W3>>7) /\ 1 else if (En /\ 0xf800)\=0 then 1 else 0),!IO),
            wr(T+2,0,!IO), wr(T+3,En>>12,!IO), wr(T+4,(En>>8) /\ 7,!IO), (if Len=0 then wr(T+5,(if C=2 then 256 else 64),!IO) else true),
            wr(T+9,(if C=3 then (if (V /\ 8)\=0 then 0x40 else 0x4000) else 0),!IO),
            ( if C=0 then rd(ga_io+(0x060>>1),Sw,!IO), wr(T+7,V /\ 0x7ff,!IO), wr(T+6,(if ((Sw>>4) /\ 7)=0 then 8 else (Sw>>4) /\ 7),!IO),
                (if (Sw /\ 7)\=0,(Sw /\ 8)=0,(V /\ 0x7ff)+((V /\ 0x7ff)>>(Sw /\ 7))>2047 then wr(T,0,!IO) else true)
              else true )
          else true )
      else wr(I,V,!IO) ).
% One step of the 512 Hz sequencer.
:- pred ga_seq(io::di,io::uo) is det.
ga_seq(!IO) :-
    rd(ga_t+65,St,!IO), wr(ga_t+65,(St+1) /\ 7,!IO),
    ( if (St /\ 1)=0 then ga_seq_len(0,0x064,!IO), ga_seq_len(1,0x06c,!IO), ga_seq_len(2,0x074,!IO), ga_seq_len(3,0x07c,!IO) else true ),
    ( if (St=2 ; St=6) then
        T=ga_t, rd(ga_io+(0x060>>1),Sw,!IO), rd(T+6,Cn,!IO), Per=(Sw>>4) /\ 7,
        ( if Cn>1 then wr(T+6,Cn-1,!IO)
          else wr(T+6,(if Per=0 then 8 else Per),!IO), rd(T+7,Sh,!IO), rd(T,On,!IO),
            ( if Per\=0,On=1 then
                New=(if (Sw /\ 8)\=0 then Sh-(Sh>>(Sw /\ 7)) else Sh+(Sh>>(Sw /\ 7))),
                ( if New>2047 then wr(T,0,!IO)
                  else if (Sw /\ 7)\=0 then wr(T+7,New,!IO), wr(T+1,New,!IO), (if (Sw /\ 8)=0,New+(New>>(Sw /\ 7))>2047 then wr(T,0,!IO) else true)
                  else true )
              else true ) )
      else true ),
    ( if St=7 then ga_seq_env(0,0x062,!IO), ga_seq_env(1,0x068,!IO), ga_seq_env(3,0x078,!IO) else true ).
:- pred ga_seq_len(int::in,int::in,io::di,io::uo) is det.
ga_seq_len(C,O,!IO) :-
    rd(ga_io+(O>>1),Ctl,!IO), rd(ga_t+C*16+5,L,!IO),
    ( if (Ctl /\ 0x4000)\=0,L>0 then wr(ga_t+C*16+5,L-1,!IO), (if L=1 then wr(ga_t+C*16,0,!IO) else true) else true ).
:- pred ga_seq_env(int::in,int::in,io::di,io::uo) is det.
ga_seq_env(C,O,!IO) :-
    rd(ga_io+(O>>1),En,!IO), Per=(En>>8) /\ 7, T=ga_t+C*16, rd(T+4,Cn,!IO),
    ( if Per=0 then true
      else if Cn>1 then wr(T+4,Cn-1,!IO)
      else wr(T+4,Per,!IO), rd(T+3,Vol,!IO), (if (En /\ 0x800)\=0 then wr(T+3,int.min(15,Vol+1),!IO) else wr(T+3,int.max(0,Vol-1),!IO)) ).
% A square channel over N clocks: the sum of its output (plus or minus its volume) times the clocks it lasted.
:- pred ga_sq(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ga_sq(C,O,N,Sum,!IO) :-
    T=ga_t+C*16, rd(T,On,!IO),
    ( if On=0 then Sum=0
      else rd(T+1,F,!IO), rd(T+2,Ph,!IO), rd(T+3,Vol,!IO), rd(ga_io+(O>>1),En,!IO), D=(En>>6) /\ 3,
        Pat=(if D=0 then 0x80 else if D=1 then 0x81 else if D=2 then 0xe1 else 0x7e), Ts=16*(2048-F),
        ga_sq_go(Ph rem (8*Ts),N,Ts,Pat,0,High,Ph1), wr(T+2,Ph1,!IO), Sum=Vol*(2*High-N) ).      % the place is kept within one cycle of the present frequency
:- pred ga_sq_go(int::in,int::in,int::in,int::in,int::in,int::out,int::out) is det.
ga_sq_go(Ph,N,Ts,Pat,H0,H,Ph1) :-
    ( if N>0 then Take=int.min(N,Ts-(Ph rem Ts)),
        ga_sq_go((Ph+Take) rem (8*Ts),N-Take,Ts,Pat,H0+(if ((Pat>>(Ph//Ts)) /\ 1)=1 then Take else 0),H,Ph1)
      else H=H0, Ph1=Ph ).
% The wave channel: 4-bit steps from its table (one of 32, or both tables as 64), at full, half or a
% quarter of its level (or three quarters, by its own bit).
:- pred ga_wave(int::in,int::out,io::di,io::uo) is det.
ga_wave(N,Sum,!IO) :-
    T=ga_t+32, rd(T,On,!IO), rd(ga_io+(0x072>>1),Vc,!IO), Lv=(Vc>>13) /\ 7,
    ( if (On=0 ; Lv=0) then Sum=0
      else rd(T+1,F,!IO), rd(T+2,Ph,!IO), rd(T+9,Ix,!IO), rd(ga_io+(0x070>>1),W3,!IO),
        ga_wave_go(int.min(Ph,8*(2048-F)-1),Ix,N,8*(2048-F),(W3>>5) /\ 1,(W3>>6) /\ 1,0,S0,Ph1,Ix1,!IO), wr(T+2,Ph1,!IO), wr(T+9,Ix1,!IO),
        Sum=(if Lv>=4 then (S0*3)//4 else if Lv=1 then S0 else if Lv=2 then S0//2 else S0//4) ).
:- pred ga_wave_go(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,int::out,io::di,io::uo) is det.
ga_wave_go(Ph,Ix,N,Tw,Two,Bank,S0,S,Ph1,Ix1,!IO) :-
    ( if N>0 then
        Take=int.min(N,Tw-Ph), Bk=(if Two=1 then (Bank+(Ix>>5)) /\ 1 else Bank), rd(ga_t+80+Bk*16+((Ix /\ 31)>>1),By,!IO),
        V=(if (Ix /\ 1)=0 then By>>4 else By /\ 15),
        ( if Ph+Take>=Tw then ga_wave_go(0,(Ix+1) /\ (if Two=1 then 63 else 31),N-Take,Tw,Two,Bank,S0+(2*V-15)*Take,S,Ph1,Ix1,!IO)
          else ga_wave_go(Ph+Take,Ix,N-Take,Tw,Two,Bank,S0+(2*V-15)*Take,S,Ph1,Ix1,!IO) )
      else S=S0, Ph1=Ph, Ix1=Ix ).
% The noise channel: a 15-bit (or 7-bit) shift register stepped at a rate set by a divider and a shift.
:- pred ga_noise(int::in,int::out,io::di,io::uo) is det.
ga_noise(N,Sum,!IO) :-
    T=ga_t+48, rd(T,On,!IO),
    ( if On=0 then Sum=0
      else rd(ga_io+(0x07c>>1),Ctl,!IO), rd(T+2,Ph,!IO), rd(T+3,Vol,!IO), rd(T+9,Sr,!IO), R=Ctl /\ 7, Sh=(Ctl>>4) /\ 15,
        ( if Sh>=14 then Sum=(if (Sr /\ 1)=1 then Vol*N else 0-Vol*N)
          else Tn=(if R=0 then 16 else 32*R)<<(Sh+1), ga_noise_go(int.min(Ph,Tn-1),Sr,N,Tn,(if (Ctl /\ 8)\=0 then 0x60 else 0x6000),0,High,Ph1,Sr1), wr(T+2,Ph1,!IO), wr(T+9,Sr1,!IO), Sum=Vol*(2*High-N) ) ).
:- pred ga_noise_go(int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,int::out) is det.
ga_noise_go(Ph,Sr,N,Tn,Tap,H0,H,Ph1,Sr1) :-
    ( if N>0 then Take=int.min(N,Tn-Ph), H1=H0+(if (Sr /\ 1)=1 then Take else 0),
        ( if Ph+Take>=Tn then ga_noise_go(0,(if (Sr /\ 1)=1 then (Sr>>1) `xor` Tap else Sr>>1),N-Take,Tn,Tap,H1,H,Ph1,Sr1)
          else ga_noise_go(Ph+Take,Sr,N-Take,Tn,Tap,H1,H,Ph1,Sr1) )
      else H=H0, Ph1=Ph, Sr1=Sr ).
% The sound over the next N clocks, left and right, as sums of level times clocks: the two queues (a
% queue's byte at full or half volume, to the sides it is switched to) and the four channels (each to
% the sides and at the master volumes the control registers give, the whole at a quarter, half or
% full level). Full scale is 512 either way. The sequencer is stepped as its 32768 clocks go by.
:- pred ga_snd_span(int::in,int::out,int::out,io::di,io::uo) is det.
ga_snd_span(N,L,R,!IO) :-
    rd(ga_io+(0x082>>1),C,!IO), rd(ga_io+(0x084>>1),X,!IO), rd(ga+0x142,A0,!IO), rd(ga+0x14a,B0,!IO), rd(ga_io+(0x080>>1),Pc,!IO),
    ( if (X /\ 0x80)=0 then L=0, R=0
      else
        Av=signed(A0,4)*(if (C /\ 4)\=0 then 4 else 2), Bv=signed(B0,4)*(if (C /\ 8)\=0 then 4 else 2),
        ga_sq(0,0x062,N,S1,!IO), ga_sq(1,0x068,N,S2,!IO), ga_wave(N,S3,!IO), ga_noise(N,S4,!IO),
        PL=((if (Pc /\ 0x1000)\=0 then S1 else 0)+(if (Pc /\ 0x2000)\=0 then S2 else 0)+(if (Pc /\ 0x4000)\=0 then S3 else 0)+(if (Pc /\ 0x8000)\=0 then S4 else 0))*(((Pc>>4) /\ 7)+1),
        PR=((if (Pc /\ 0x0100)\=0 then S1 else 0)+(if (Pc /\ 0x0200)\=0 then S2 else 0)+(if (Pc /\ 0x0400)\=0 then S3 else 0)+(if (Pc /\ 0x0800)\=0 then S4 else 0))*((Pc /\ 7)+1),
        Q=(if (C /\ 3)=0 then 4 else if (C /\ 3)=1 then 2 else 1),
        L=((if (C /\ 0x200)\=0 then Av else 0)+(if (C /\ 0x2000)\=0 then Bv else 0))*N+PL//Q,
        R=((if (C /\ 0x100)\=0 then Av else 0)+(if (C /\ 0x1000)\=0 then Bv else 0))*N+PR//Q ),
    rd(ga_t+64,Sq,!IO), ga_seq_run(Sq+N,!IO).
:- pred ga_seq_run(int::in,io::di,io::uo) is det.
ga_seq_run(Sq,!IO) :- ( if Sq>=32768 then ga_seq(!IO), ga_seq_run(Sq-32768,!IO) else wr(ga_t+64,Sq,!IO) ).
% Make the host's samples up to a clock in the frame: each of the 800 is the average of the sound over
% its 351 clocks, held within the console's own full scale and brought to the host's.
:- pred ga_snd_to(int::in,io::di,io::uo) is det.
ga_snd_to(Now,!IO) :-
    S=ga+0x150, rd(S,Last,!IO), rd(S+3,K,!IO),
    ( if K<800,Now>Last then
        Begin=(K*280896)//800, End=((K+1)*280896)//800, rd(S+1,AL0,!IO), rd(S+2,AR0,!IO),
        ( if Now>=End then
            ga_snd_span(End-Last,L,R,!IO), AL=signed(AL0,4)+L, AR=signed(AR0,4)+R, Wd=End-Begin,
            wr(ga_au+2*K,(int.max(-512,int.min(511,AL//Wd))*44) /\ 0xffffffff,!IO), wr(ga_au+2*K+1,(int.max(-512,int.min(511,AR//Wd))*44) /\ 0xffffffff,!IO),
            wr(S,End,!IO), wr(S+1,0,!IO), wr(S+2,0,!IO), wr(S+3,K+1,!IO), ga_snd_to(Now,!IO)
          else ga_snd_span(Now-Last,L,R,!IO), wr(S+1,(signed(AL0,4)+L) /\ 0xffffffff,!IO), wr(S+2,(signed(AR0,4)+R) /\ 0xffffffff,!IO), wr(S,Now,!IO) )
      else true ).
:- pred ga_snd_frame(io::di,io::uo) is det.
ga_snd_frame(!IO) :- S=ga+0x150, wr(S,0,!IO), wr(S+3,0,!IO).

% ---- the picture ----
% One line: each layer that is on is drawn into its own row of cells at ga_ln (layer L at +L*256, the
% sprites at +4*256 with their priority and blending bits at +5*256 and the sprite window at +6*256);
% a cell is a 15-bit colour, or $10000 where the layer shows nothing. Then the rows are put together
% by priority with the windows and colour effects, and the line goes to the frame at 240 pixels wide.
:- pred ga_line(int::in,io::di,io::uo) is det.
ga_line(Y,!IO) :-
    rd(ga_io,Dc,!IO), Mode=Dc /\ 7,
    ( if (Dc /\ 0x80)\=0 then ga_fill(fb+Y*320,fb+Y*320+240,0xffffffff,!IO)
      else
        ( if Mode=0 then ga_text_if(0,Y,Dc,!IO), ga_text_if(1,Y,Dc,!IO), ga_text_if(2,Y,Dc,!IO), ga_text_if(3,Y,Dc,!IO)
          else if Mode=1 then ga_text_if(0,Y,Dc,!IO), ga_text_if(1,Y,Dc,!IO), (if (Dc /\ 0x400)\=0 then ga_rot(2,0,0,!IO) else true)
          else if Mode=2 then (if (Dc /\ 0x400)\=0 then ga_rot(2,0,0,!IO) else true), (if (Dc /\ 0x800)\=0 then ga_rot(3,0,0,!IO) else true)
          else if Mode<6 then (if (Dc /\ 0x400)\=0 then ga_rot(2,Mode,0,!IO) else true)
          else true ),
        ga_fill(ga_ln+4*256,ga_ln+4*256+240,0x10000,!IO), clear(ga_ln+5*256,ga_ln+7*256,!IO),
        (if (Dc /\ 0x1000)\=0 then ga_objs(0,Y,Dc,!IO) else true),
        ga_order(Dc,Mode,!IO), ga_compose(0,Y,Dc,!IO) ),
    % the rotating layers' reference points move on a line whether or not they were drawn
    rd(ga+0x130,X2,!IO), rd(ga+0x131,Y2,!IO), rd(ga_io+(0x022>>1),Pb2,!IO), rd(ga_io+(0x026>>1),Pd2,!IO),
    wr(ga+0x130,(signed(X2,4)+signed(Pb2,2)) /\ 0xffffffff,!IO), wr(ga+0x131,(signed(Y2,4)+signed(Pd2,2)) /\ 0xffffffff,!IO),
    rd(ga+0x132,X3,!IO), rd(ga+0x133,Y3,!IO), rd(ga_io+(0x032>>1),Pb3,!IO), rd(ga_io+(0x036>>1),Pd3,!IO),
    wr(ga+0x132,(signed(X3,4)+signed(Pb3,2)) /\ 0xffffffff,!IO), wr(ga+0x133,(signed(Y3,4)+signed(Pd3,2)) /\ 0xffffffff,!IO).
:- pred ga_text_if(int::in,int::in,int::in,io::di,io::uo) is det.
ga_text_if(Bg,Y,Dc,!IO) :- ( if ((Dc>>(8+Bg)) /\ 1)=1 then ga_text(Bg,Y,!IO) else true ).
% A tile layer: a map of 32x32-tile screens (one, two side by side, two one above the other, or four),
% scrolled; a map entry is a tile number, two flips and a palette; tiles are 8x8 in 16 or 256 colours.
:- pred ga_text(int::in,int::in,io::di,io::uo) is det.
ga_text(Bg,Y,!IO) :-
    rd(ga_io+4+Bg,Cnt,!IO), rd(ga_io+8+Bg*2,Hs,!IO), rd(ga_io+9+Bg*2,Vs,!IO),
    Wide=(Cnt>>14) /\ 1, Tall=(Cnt>>15) /\ 1, Sy=(Y+Vs) /\ (if Tall=1 then 511 else 255),
    ga_text_x(Bg,0,Hs /\ 511,Sy,Cnt,Wide,(Sy>>8)*(1+Wide),!IO).
:- pred ga_text_x(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_text_x(Bg,X,Hs,Sy,Cnt,Wide,RowBlock,!IO) :-
    ( if X<240 then
        Sx=(X+Hs) /\ (if Wide=1 then 511 else 255),
        rd(ga_vr+((((Cnt>>8) /\ 31)*0x800+(RowBlock+(Sx>>8))*0x800+(((Sy>>3) /\ 31)*32+((Sx>>3) /\ 31))*2)>>1),E,!IO),
        Row=(if (E /\ 0x800)\=0 then 7-(Sy /\ 7) else Sy /\ 7), Flip=(E>>10) /\ 1, In=Sx /\ 7, N=int.min(8-In,240-X), D=ga_ln+Bg*256+X,
        ( if (Cnt /\ 0x80)=0 then
            T=((((Cnt>>2) /\ 3)*0x4000+(E /\ 0x3ff)*32+Row*4) /\ 0xffff)>>1, rd(ga_vr+T,Lo,!IO), rd(ga_vr+T+1,Hi,!IO),
            ga_text_px4(D,N,In,Flip,Lo \/ (Hi<<16),ga_pal+(E>>12)*16,!IO)
          else
            T=((((Cnt>>2) /\ 3)*0x4000+(E /\ 0x3ff)*64+Row*8) /\ 0xffff)>>1,
            ga_text_px8(D,N,In,Flip,ga_vr+T,!IO) ),
        ga_text_x(Bg,X+N,Hs,Sy,Cnt,Wide,RowBlock,!IO)
      else true ).
:- pred ga_text_px4(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_text_px4(D,N,In,Flip,Bits,Pal,!IO) :-
    ( if N>0 then
        C=(Bits>>((if Flip=1 then 7-In else In)*4)) /\ 15,
        (if C=0 then wr(D,0x10000,!IO) else rd(Pal+C,Col,!IO), wr(D,Col,!IO)),
        ga_text_px4(D+1,N-1,In+1,Flip,Bits,Pal,!IO)
      else true ).
:- pred ga_text_px8(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_text_px8(D,N,In,Flip,T,!IO) :-
    ( if N>0 then
        K=(if Flip=1 then 7-In else In), rd(T+(K>>1),H,!IO), C=(H>>((K /\ 1)*8)) /\ 0xff,
        (if C=0 then wr(D,0x10000,!IO) else rd(ga_pal+C,Col,!IO), wr(D,Col,!IO)),
        ga_text_px8(D+1,N-1,In+1,Flip,T,!IO)
      else true ).
% A rotating and scaling layer: for each pixel across the line a place in the layer is worked out from
% the reference point and the two parameters for a step to the right. Kind 0 is a map of 8-bit tile
% numbers (16 to 128 tiles square, repeating or not); kinds 3, 4 and 5 are the bitmap modes: 240x160 in
% 15-bit colours, 240x160 in 256 colours with two pages, 160x128 in 15-bit colours with two pages.
:- pred ga_rot(int::in,int::in,int::in,io::di,io::uo) is det.
ga_rot(Bg,Kind,_,!IO) :-
    K=(if Bg=2 then 0 else 2), rd(ga+0x130+K,Rx,!IO), rd(ga+0x131+K,Ry,!IO),
    rd(ga_io+((if Bg=2 then 0x020 else 0x030)>>1),Pa,!IO), rd(ga_io+((if Bg=2 then 0x024 else 0x034)>>1),Pc,!IO),
    rd(ga_io+4+Bg,Cnt,!IO), rd(ga_io,Dc,!IO),
    ga_rot_x(Bg,0,signed(Rx,4),signed(Ry,4),signed(Pa,2),signed(Pc,2),Kind,Cnt,(Dc>>4) /\ 1,!IO).
:- pred ga_rot_x(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_rot_x(Bg,X,Fx,Fy,Pa,Pc,Kind,Cnt,Page,!IO) :-
    ( if X<240 then
        Px=Fx>>8, Py=Fy>>8, D=ga_ln+Bg*256+X,
        ( if Kind=0 then
            Size=128<<((Cnt>>14) /\ 3), Wrap=(Cnt>>13) /\ 1,
            ( if (Wrap=1 ; (Px>=0,Px<Size,Py>=0,Py<Size)) then
                Qx=Px /\ (Size-1), Qy=Py /\ (Size-1), MA=((Cnt>>8) /\ 31)*0x800+(Qy>>3)*(Size>>3)+(Qx>>3),
                rd(ga_vr+((MA /\ 0xffff)>>1),MH,!IO), Tile=(MH>>((MA /\ 1)*8)) /\ 0xff,
                TA=(((Cnt>>2) /\ 3)*0x4000+Tile*64+(Qy /\ 7)*8+(Qx /\ 7)) /\ 0xffff, rd(ga_vr+(TA>>1),TH,!IO), C=(TH>>((TA /\ 1)*8)) /\ 0xff,
                (if C=0 then wr(D,0x10000,!IO) else rd(ga_pal+C,Col,!IO), wr(D,Col,!IO))
              else wr(D,0x10000,!IO) )
          else if Kind=3 then
            ( if Px>=0,Px<240,Py>=0,Py<160 then rd(ga_vr+Py*240+Px,Col,!IO), wr(D,Col /\ 0x7fff,!IO) else wr(D,0x10000,!IO) )
          else if Kind=4 then
            ( if Px>=0,Px<240,Py>=0,Py<160 then
                BA=Page*0xa000+Py*240+Px, rd(ga_vr+(BA>>1),BH,!IO), C=(BH>>((BA /\ 1)*8)) /\ 0xff,
                (if C=0 then wr(D,0x10000,!IO) else rd(ga_pal+C,Col,!IO), wr(D,Col,!IO))
              else wr(D,0x10000,!IO) )
          else
            ( if Px>=0,Px<160,Py>=0,Py<128 then rd(ga_vr+Page*0x5000+Py*160+Px,Col,!IO), wr(D,Col /\ 0x7fff,!IO) else wr(D,0x10000,!IO) ) ),
        ga_rot_x(Bg,X+1,Fx+Pa,Fy+Pc,Pa,Pc,Kind,Cnt,Page,!IO)
      else true ).
% Sprites: 128 of them, each a block of tiles 8 to 64 pixels a side, plain (with flips) or rotated and
% scaled by one of 32 sets of parameters kept among the attributes; a sprite may instead be part of
% the sprite window, or be marked for blending. A lower priority number wins a pixel, then a lower
% sprite number.
:- func ga_obj_w(int,int) = int.
ga_obj_w(Shape,Size) = (if Shape=0 then 8<<Size else if Shape=1 then (if Size=0 then 16 else if Size=3 then 64 else 32) else (if Size<2 then 8 else if Size=2 then 16 else 32)).
:- func ga_obj_h(int,int) = int.
ga_obj_h(Shape,Size) = (if Shape=0 then 8<<Size else if Shape=2 then (if Size=0 then 16 else if Size=3 then 64 else 32) else (if Size<2 then 8 else if Size=2 then 16 else 32)).
:- pred ga_objs(int::in,int::in,int::in,io::di,io::uo) is det.
ga_objs(N,Y,Dc,!IO) :-
    ( if N<128 then
        rd(ga_oam+N*4,A0,!IO),
        ( if (A0 /\ 0x300)=0x200 then true
          else if (A0 /\ 0xc00)=0xc00 then true
          else
            rd(ga_oam+N*4+1,A1,!IO), W=ga_obj_w(A0>>14,A1>>14), H=ga_obj_h(A0>>14,A1>>14),
            Dbl=(if (A0 /\ 0x300)=0x300 then 1 else 0), Bh=H<<Dbl, Y0=(if (A0 /\ 255)>=160 then (A0 /\ 255)-256 else A0 /\ 255), Ly=Y-Y0,
            ( if Ly>=0,Ly<Bh then
                rd(ga_oam+N*4+2,A2,!IO), X0=(if (A1 /\ 511)>=240 then (A1 /\ 511)-512 else A1 /\ 511),
                ( if (Dc /\ 7)>=3,(A2 /\ 0x3ff)<512 then true
                  else if (A0 /\ 0x100)\=0 then
                    G=ga_oam+((A1>>9) /\ 31)*16, rd(G+3,Pa,!IO), rd(G+7,Pb,!IO), rd(G+11,Pc,!IO), rd(G+15,Pd,!IO), Bw=W<<Dbl, Dy=Ly-(Bh>>1),
                    ga_obj_rot(0,Bw,X0,signed(Pa,2),signed(Pc,2),signed(Pa,2)*(0-(Bw>>1))+signed(Pb,2)*Dy,signed(Pc,2)*(0-(Bw>>1))+signed(Pd,2)*Dy,W,H,A0,A2,Dc,!IO)
                  else
                    Ty=(if (A1 /\ 0x2000)\=0 then H-1-Ly else Ly), ga_obj_row(0,W,X0,(A1>>12) /\ 1,Ty,W,A0,A2,Dc,!IO) )
              else true ) ),
        ga_objs(N+1,Y,Dc,!IO)
      else true ).
% The colour number (0 for nothing) at a place in a sprite's block of tiles. With tiles in a row, the
% block's tiles follow one another. With tiles in a grid 32 wide, a row of the block is a row of the
% grid: going right wraps round within the grid's row instead of running into the next, and a
% 256-colour sprite's tile number has its lowest bit ignored.
:- pred ga_obj_px(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ga_obj_px(Tx,Ty,W,A0,A2,Dc,C,!IO) :-
    Deep=(A0>>13) /\ 1, Across=(Tx>>3)*(32<<Deep)+(if Deep=1 then Tx /\ 7 else (Tx /\ 7)>>1), Down=(Ty /\ 7)*(4<<Deep),
    ( if (Dc /\ 0x40)\=0 then Ad=((A2 /\ 0x3ff)*32+(Ty>>3)*((W>>3)<<Deep)*32+Down+Across) /\ 0x7fff
      else Base=((A2 /\ 0x3ff) /\ (0x3ff-Deep))*32, Ad=((Base /\ 0x7c00)+(Ty>>3)*0x400+Down+((Base+Across) /\ 0x3ff)) /\ 0x7fff ),
    rd(ga_vr+((0x10000+Ad)>>1),Hh,!IO),
    C=(if Deep=1 then (Hh>>((Ad /\ 1)*8)) /\ 0xff else (Hh>>((Ad /\ 1)*8+(Tx /\ 1)*4)) /\ 15).
:- pred ga_obj_put(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_obj_put(X,C,A0,A2,!IO) :-
    ( if (A0 /\ 0xc00)=0x800 then (if C\=0 then wr(ga_ln+6*256+X,1,!IO) else true)
      else
        rd(ga_ln+4*256+X,Have,!IO), rd(ga_ln+5*256+X,At,!IO), Pr=(A2>>10) /\ 3,
        ( if C\=0 then
            ( if (Have=0x10000 ; Pr<(At /\ 3)) then
                rd(ga_pal+256+(if (A0 /\ 0x2000)\=0 then C else (A2>>12)*16+C),Col,!IO),
                wr(ga_ln+4*256+X,Col,!IO), wr(ga_ln+5*256+X,Pr \/ (if (A0 /\ 0xc00)=0x400 then 4 else 0),!IO)
              else true )
          % the console's own oddity: a sprite that would have won the pixel but shows nothing there still
          % leaves its priority on the pixel an earlier sprite put there
          else if Have\=0x10000,Pr<(At /\ 3) then wr(ga_ln+5*256+X,(At /\ 4) \/ Pr,!IO)
          else true ) ).
:- pred ga_obj_row(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_obj_row(I,N,X0,Flip,Ty,W,A0,A2,Dc,!IO) :-
    ( if I<N then X=X0+I,
        ( if X>=0,X<240 then ga_obj_px((if Flip=1 then W-1-I else I),Ty,W,A0,A2,Dc,C,!IO), ga_obj_put(X,C,A0,A2,!IO) else true ),
        ga_obj_row(I+1,N,X0,Flip,Ty,W,A0,A2,Dc,!IO)
      else true ).
:- pred ga_obj_rot(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_obj_rot(I,N,X0,Pa,Pc,Fx,Fy,W,H,A0,A2,Dc,!IO) :-
    ( if I<N then X=X0+I, Tx=(Fx>>8)+(W>>1), Ty=(Fy>>8)+(H>>1),
        ( if X>=0,X<240,Tx>=0,Tx<W,Ty>=0,Ty<H then ga_obj_px(Tx,Ty,W,A0,A2,Dc,C,!IO), ga_obj_put(X,C,A0,A2,!IO) else true ),
        ga_obj_rot(I+1,N,X0,Pa,Pc,Fx+Pa,Fy+Pc,W,H,A0,A2,Dc,!IO)
      else true ).
% The order in which layers are looked at for a pixel, front first: for each priority 0-3 the sprites
% of that priority (entry 8+priority), then the tile layers with that priority, lowest number first.
% Kept at ga+0x1c1.., how many at ga+0x1c0.
:- pred ga_order(int::in,int::in,io::di,io::uo) is det.
ga_order(Dc,Mode,!IO) :- wr(ga+0x1c0,0,!IO), ga_order_p(0,Dc,Mode,!IO).
:- pred ga_order_p(int::in,int::in,int::in,io::di,io::uo) is det.
ga_order_p(P,Dc,Mode,!IO) :-
    ( if P<4 then
        (if (Dc /\ 0x1000)\=0 then ga_order_add(8+P,!IO) else true),
        ga_order_bg(0,P,Dc,Mode,!IO), ga_order_p(P+1,Dc,Mode,!IO)
      else true ).
:- pred ga_order_bg(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ga_order_bg(Bg,P,Dc,Mode,!IO) :-
    ( if Bg<4 then
        rd(ga_io+4+Bg,Cnt,!IO),
        Used=(if Mode=0 then 1 else if Mode=1 then (if Bg<3 then 1 else 0) else if Mode=2 then (if Bg>=2 then 1 else 0) else if Mode<6 then (if Bg=2 then 1 else 0) else 0),
        (if Used=1,((Dc>>(8+Bg)) /\ 1)=1,(Cnt /\ 3)=P then ga_order_add(Bg,!IO) else true),
        ga_order_bg(Bg+1,P,Dc,Mode,!IO)
      else true ).
:- pred ga_order_add(int::in,io::di,io::uo) is det.
ga_order_add(E,!IO) :- rd(ga+0x1c0,N,!IO), wr(ga+0x1c1+N,E,!IO), wr(ga+0x1c0,N+1,!IO).
% Is a line or a pixel inside a window's range? The range runs from the first number up to but not
% including the second, and round the edge if the first is the larger.
:- func ga_in(int,int,int) = int.
ga_in(V,Lo,Hi) = (if Lo=<Hi then (if V>=Lo,V<Hi then 1 else 0) else (if (V>=Lo ; V<Hi) then 1 else 0)).
% Put a pixel together. The windows choose which layers may show and whether colour effects apply;
% the frontmost layer showing something is the pixel, and the one behind it matters only for blending.
:- pred ga_compose(int::in,int::in,int::in,io::di,io::uo) is det.
ga_compose(X,Y,Dc,!IO) :-
    ( if X<240 then
        ( if (Dc /\ 0xe000)=0 then Wf=0x3f
          else
            rd(ga_io+(0x040>>1),H0,!IO), rd(ga_io+(0x044>>1),V0,!IO), rd(ga_io+(0x042>>1),H1,!IO), rd(ga_io+(0x046>>1),V1,!IO),
            rd(ga_io+(0x048>>1),Wi,!IO), rd(ga_io+(0x04a>>1),Wo,!IO), rd(ga_ln+6*256+X,Ow,!IO),
            Wf=( if (Dc /\ 0x2000)\=0,ga_in(Y,V0>>8,V0 /\ 255)=1,ga_in(X,H0>>8,H0 /\ 255)=1 then Wi /\ 0x3f
                 else if (Dc /\ 0x4000)\=0,ga_in(Y,V1>>8,V1 /\ 255)=1,ga_in(X,H1>>8,H1 /\ 255)=1 then (Wi>>8) /\ 0x3f
                 else if (Dc /\ 0x8000)\=0,Ow=1 then (Wo>>8) /\ 0x3f
                 else Wo /\ 0x3f ) ),
        rd(ga+0x1c0,N,!IO), rd(ga_pal,Back,!IO),
        ga_pick(0,N,X,Wf,5,Back,Top,TopCol,Next,!IO),
        rd(ga_io+(0x050>>1),Bl,!IO), Fx=(Bl>>6) /\ 3, rd(ga_ln+5*256+X,OAt,!IO),
        Semi=(if Top=4,(OAt /\ 4)\=0 then 1 else 0),
        ( if (Wf /\ 0x20)\=0,(Semi=1 ; (Fx\=0,((Bl>>Top) /\ 1)=1)) then
            ( if (Semi=1 ; Fx=1) then
                ga_pick(Next,N,X,Wf,5,Back,Sec,SecCol,_,!IO),
                ( if ((Bl>>(8+Sec)) /\ 1)=1 then rd(ga_io+(0x052>>1),Al,!IO), Out=ga_blend(TopCol,SecCol,int.min(16,Al /\ 31),int.min(16,(Al>>8) /\ 31))
                  else if Fx>=2,((Bl>>Top) /\ 1)=1 then rd(ga_io+(0x054>>1),By,!IO), Out=ga_fade(TopCol,Fx,int.min(16,By /\ 31))
                  else Out=TopCol )
              else rd(ga_io+(0x054>>1),By,!IO), Out=ga_fade(TopCol,Fx,int.min(16,By /\ 31)) )
          else Out=TopCol ),
        wr(fb+Y*320+X,ga_rgb(Out),!IO),
        ga_compose(X+1,Y,Dc,!IO)
      else true ).
% The first layer from place I of the order that shows something at X and that the window lets through:
% which layer (0-3, 4 for sprites, 5 for the backdrop), its colour, and where to go on looking from.
:- pred ga_pick(int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,int::out,io::di,io::uo) is det.
ga_pick(I,N,X,Wf,BL,BC,L,C,Next,!IO) :-
    ( if I<N then rd(ga+0x1c1+I,E,!IO),
        ( if E>=8 then
            rd(ga_ln+4*256+X,Col,!IO), rd(ga_ln+5*256+X,At,!IO),
            ( if (Wf /\ 0x10)\=0,Col\=0x10000,(At /\ 3)=E-8 then L=4, C=Col, Next=I+1 else ga_pick(I+1,N,X,Wf,BL,BC,L,C,Next,!IO) )
          else
            rd(ga_ln+E*256+X,Col,!IO),
            ( if ((Wf>>E) /\ 1)=1,Col\=0x10000 then L=E, C=Col, Next=I+1 else ga_pick(I+1,N,X,Wf,BL,BC,L,C,Next,!IO) ) )
      else L=BL, C=BC, Next=N ).
:- func ga_blend(int,int,int,int) = int.
ga_blend(A,B,Ea,Eb) = int.min(31,((A /\ 31)*Ea+(B /\ 31)*Eb)>>4) \/ (int.min(31,(((A>>5) /\ 31)*Ea+((B>>5) /\ 31)*Eb)>>4)<<5) \/ (int.min(31,(((A>>10) /\ 31)*Ea+((B>>10) /\ 31)*Eb)>>4)<<10).
:- func ga_fade(int,int,int) = int.
ga_fade(A,Fx,E) = ga_fade1(A /\ 31,Fx,E) \/ (ga_fade1((A>>5) /\ 31,Fx,E)<<5) \/ (ga_fade1((A>>10) /\ 31,Fx,E)<<10).
:- func ga_fade1(int,int,int) = int.
ga_fade1(C,Fx,E) = (if Fx=2 then C+(((31-C)*E)>>4) else C-((C*E)>>4)).

% ---- Super NES (hardware mode 7) ---------------------------------------------------
% Memory, each region a base and a length so that none can run into the next: work RAM 0x20000 bytes,
% video RAM 0x8000 words, save RAM up to 0x20000, the sound module's RAM 0x10000, sprite table and
% colours, the sound chip's last samples (at 0x290800), then the machine's state. All of it is space
% other machines use and this one does not.
:- func sn_wram = int.  sn_wram = 0x230000.
:- func sn_vram = int.  sn_vram = 0x250000.
:- func sn_sram = int.  sn_sram = 0x260000.
:- func sn_aram = int.  sn_aram = 0x280000.
:- func sn_oam = int.   sn_oam = 0x290000.       % 0x220 bytes
:- func sn_cg = int.    sn_cg = 0x290400.        % 256 colour words, then the same as host colours
:- func sn = int.       sn = 0x292000.           % 0x2000 cells of state
% The 65816. Cells at sn: +0 A (all 16 bits), +1 X, +2 Y, +3 S, +4 D, +5 PC, +6 program bank,
% +7 data bank, +8 P (N V M X D I Z C from the top), +9 E, +10 0 running / 1 waiting for an interrupt
% / 2 stopped, +11 clock balance in master clocks, +12 NMI waiting, +13 IRQ line, +14 instructions run,
% +15 an index cycle was taken, +16 what was last read (it stays on the bus), +17 and +18 a word access
% in hand and its clocks, +20 the work RAM port's address, +21 the vertical-blank flag.
% The cartridge. In the one layout (LoROM) the ROM is seen in the upper half of every bank, 32 KB a bank,
% and the save RAM in banks $70-$7D; in the other (HiROM) a bank is 64 KB of ROM, banks $00-$3F show
% its upper half, and the save RAM is at $6000-$7FFF of banks $20-$3F. Which it is (sn+19: 0 or 1) is read
% from the header at reset: the one whose checksum agrees and whose layout byte fits its place, else the one
% whose reset vector points into the ROM. A ROM whose size is not a power of two repeats its last part.
:- func sn_layout = int.
sn_layout = ( if sn_hdr(0x7fc0)=1,(cart(0x7fd5) /\ 1)=0 then 0
              else if sn_hdr(0xffc0)=1,(cart(0xffd5) /\ 1)=1 then 1
              else if sn_hdr(0x7fc0)=1 then 0 else if sn_hdr(0xffc0)=1 then 1
              else if cart(0x7ffd)>=0x80 then 0 else if rom_size>0xffff,cart(0xfffd)>=0x80 then 1 else 0 ).
:- func sn_mirror(int,int,int) = int.
sn_mirror(A,Size,Mask) = (if A<Size then A else if (A /\ Mask)=0 then sn_mirror(A,Size,Mask>>1)
                          else if Size>Mask then Mask+sn_mirror(A-Mask,Size-Mask,Mask>>1) else sn_mirror(A-Mask,Size,Mask>>1)).
:- pred sn_rom(int::in,int::out,io::di,io::uo) is det.
sn_rom(A,V,!IO) :-
    rd(sn+19,Hi,!IO),
    ( if (A /\ 0x70c000)>=0x308000,(A /\ 0x700000)=0x300000,Hi=0 then rd(dp1,Dsp,!IO) else Dsp=0 ),
    ( if Dsp=3 then dp_r((A>>14) /\ 1,V,!IO) else sn_rom_at(A,Hi,V) ).
:- pred sn_rom_at(int::in,int::in,int::out) is det.
sn_rom_at(A,Hi,V) :-
    Off=(if Hi=0 then (((A>>16) /\ 0x7f)<<15) \/ (A /\ 0x7fff) else A /\ 0x3fffff),
    Sz=int.max(1,rom_size), V=cart(if Off<Sz then Off else sn_mirror(Off,Sz,0x400000)).
:- pred sn_sram_size(int::out,io::di,io::uo) is det.
sn_sram_size(Sz,!IO) :- rd(sn+19,Hi,!IO), B=cart((if Hi=0 then 0x7fd8 else 0xffd8)), Sz=(if (B=0 ; B>12) then 0 else 1024<<int.min(7,B)).
% The save RAM's cell for an address, or -1 where there is none.
:- pred sn_sram_at(int::in,int::out,io::di,io::uo) is det.
sn_sram_at(A,C,!IO) :-
    rd(sn+19,Hi,!IO), sn_sram_size(Sz,!IO), Bk=(A>>16) /\ 0x7f, Ad=A /\ 0xffff,
    ( if Sz=0 then C = -1
      else if Hi=0 then (if Bk>=0x70,Ad<0x8000 then C=sn_sram+((((Bk-0x70)<<15) \/ Ad) rem Sz) else C = -1)
      else if Bk>=0x20,Bk<0x40,Ad>=0x6000,Ad<0x8000 then C=sn_sram+((((Bk-0x20)<<13) \/ (Ad-0x6000)) rem Sz)
      else C = -1 ).
% What a bus access costs in master clocks: 8 for work RAM, save RAM and the cartridge (6 in the upper
% half of the map once the cartridge is declared fast), 6 for the registers, 12 for the old-style
% controller ports. An internal cycle of the processor is 6. The time is counted after the access is
% made, so a register that tells the time is read as of the start of its cycle (as the reference has it).
:- pred sn_speed(int::in,int::out,io::di,io::uo) is det.
sn_speed(A,S,!IO) :-
    Ad=A /\ 0xffff,
    ( if (A /\ 0x408000)\=0 then (if (A /\ 0x800000)\=0 then rd(sn+0x200+0x20d,F,!IO), S=(if (F /\ 1)\=0 then 6 else 8) else S=8)
      else if (Ad<0x2000 ; Ad>=0x6000) then S=8
      else if Ad>=0x4000,Ad<0x4200 then S=12
      else S=6 ).
:- pred sn_cost(int::in,io::di,io::uo) is det.
sn_cost(A,!IO) :-
    sn_speed(A,S,!IO), rd(sn+17,H,!IO), Ad=A /\ 0xffff,
    ( if H\=0,((A /\ 0x400000)\=0 ; Ad<0x2000 ; Ad>=0x6000) then rd(sn+18,P,!IO), wr(sn+18,P+S,!IO) else sn_tick(S,!IO) ).
% The two bytes of a word (an operand, a value in memory, a pointer, a push or a pull) pass as one stretch
% of time: what is due at a place in the line is done after both, not between them. Registers are the
% exception, each byte of theirs being its own access. (sn+17 counts the stretches open, sn+18 their clocks.)
:- pred sn_hold(io::di,io::uo) is det.
sn_hold(!IO) :- rd(sn+17,H,!IO), wr(sn+17,H+1,!IO).
:- pred sn_free(io::di,io::uo) is det.
sn_free(!IO) :- rd(sn+17,H,!IO), wr(sn+17,H-1,!IO), (if H=1 then rd(sn+18,P,!IO), (if P\=0 then wr(sn+18,0,!IO), sn_tick(P,!IO) else true) else true).
% The fetch of an instruction's first byte: its clocks are counted, but what is due at a place in the line
% waits for the instruction's next clock (as in the reference).
:- pred sn_op8(int::out,io::di,io::uo) is det.
sn_op8(V,!IO) :-
    rd(sn+5,PC,!IO), rd(sn+6,K,!IO), A=(K<<16) \/ PC, sn_rb0(A,V,!IO), wr(sn+16,V,!IO), wr(sn+5,(PC+1) /\ 0xffff,!IO),
    sn_speed(A,S,!IO), rd(sn+11,T,!IO), wr(sn+11,T+S,!IO).
:- pred sn_io(int::in,io::di,io::uo) is det.
sn_io(N,!IO) :- (if N=0 then true else sn_tick(6*N,!IO)).
% Time passes for the processor. The balance is kept against the next place of interest in the line, and
% is no longer negative once the place is reached; what is due at that place (sv+59: 1 the
% picture line, 2 the 40-clock stop while the work RAM is refreshed, 3 HDMA's writes, 4 HDMA's start,
% 5 the line's end, where the sound module and its chip are brought up to date)
% is done there and then, though the instruction has more to do.
:- pred sn_tick(int::in,io::di,io::uo) is det.
sn_tick(S,!IO) :-
    rd(sn+11,T,!IO), T1=T+S, wr(sn+11,T1,!IO),
    ( if (T1 /\ 0x80000000)=0 then
        rd(sv+59,Ev,!IO),
        ( if Ev\=0 then rd(sv+37,B,!IO), rd(sv+60,Ep,!IO), (if B=Ep then wr(sv+59,0,!IO), sn_event(Ev,!IO) else true) else true )
      else true ).
:- pred sn_event(int::in,io::di,io::uo) is det.
sn_event(Ev,!IO) :-
    ( if Ev=1 then rd(33,Y,!IO), sn_line(Y,!IO)
      else if Ev=2 then rd(sn+11,T,!IO), wr(sn+11,T+40,!IO)
      else if Ev=3 then sn_hdma_timed(0,!IO)
      else if Ev=4 then sn_hdma_timed(1,!IO)
      else sm_sync(!IO), dsp_sync(!IO) ).
:- pred sn_rb(int::in,int::out,io::di,io::uo) is det.
sn_rb(A,V,!IO) :- sn_rb0(A,V,!IO), wr(sn+16,V,!IO), sn_cost(A,!IO).      % (sn+16: what was last read stays on the bus)
:- pred sn_rb0(int::in,int::out,io::di,io::uo) is det.
sn_rb0(A,V,!IO) :-
    Bk=(A>>16) /\ 255, Ad=A /\ 0xffff,
    ( if (Bk=0x7e ; Bk=0x7f) then rd(sn_wram+(A /\ 0x1ffff),V,!IO)
      else if Ad>=0x8000 then sn_rom(A,V,!IO)
      else if (Bk /\ 0x7f)<0x40 then
        ( if Ad<0x2000 then rd(sn_wram+Ad,V,!IO)
          else if Ad>=0x2100,Ad<0x2200 then sn_io_r(Ad,V,!IO)
          else if Ad>=0x4000,Ad<0x4400 then sn_io_r(Ad,V,!IO)
          else if Ad>=0x6000 then
            rd(dp1,Dsp,!IO),
            ( if Dsp=1,(Bk /\ 0x7f)<0x20 then dp_r((Ad>>12) /\ 1,V,!IO)
              else sn_sram_at(A,C,!IO), (if C<0 then V=0 else rd(C,V,!IO)) )
          else V=0 )
      else
        rd(dp1,Dsp,!IO),
        ( if Dsp=2,(Bk /\ 0x7f)>=0x60,(Bk /\ 0x7f)<0x70 then dp_r((Ad>>14) /\ 1,V,!IO)
          else sn_sram_at(A,C,!IO), (if C<0 then sn_rom(A,V,!IO) else rd(C,V,!IO)) ) ).
:- pred sn_wb(int::in,int::in,io::di,io::uo) is det.
sn_wb(A,V0,!IO) :- sn_wb0(A,V0,!IO), sn_cost(A,!IO).
:- pred sn_wb0(int::in,int::in,io::di,io::uo) is det.
sn_wb0(A,V0,!IO) :-
    Bk=(A>>16) /\ 255, Ad=A /\ 0xffff, V=V0 /\ 255,
    ( if (Bk=0x7e ; Bk=0x7f) then wr(sn_wram+(A /\ 0x1ffff),V,!IO)
      else if Ad>=0x8000 then
        rd(dp1,Dsp,!IO), (if Dsp=3,(Bk /\ 0x70)=0x30,Ad<0xc000 then dp_w(V,!IO) else true)
      else if (Bk /\ 0x7f)<0x40 then
        ( if Ad<0x2000 then wr(sn_wram+Ad,V,!IO)
          else if Ad>=0x2100,Ad<0x2200 then sn_io_w(Ad,V,!IO)
          else if Ad>=0x4000,Ad<0x4400 then sn_io_w(Ad,V,!IO)
          else if Ad>=0x6000 then
            rd(dp1,Dsp,!IO),
            ( if Dsp=1,(Bk /\ 0x7f)<0x20 then (if Ad<0x7000 then dp_w(V,!IO) else true)
              else sn_sram_at(A,C,!IO), (if C<0 then true else wr(C,V,!IO)) )
          else true )
      else
        rd(dp1,Dsp,!IO),
        ( if Dsp=2,(Bk /\ 0x7f)>=0x60,(Bk /\ 0x7f)<0x70 then (if Ad<0x4000 then dp_w(V,!IO) else true)
          else sn_sram_at(A,C,!IO), (if C<0 then true else wr(C,V,!IO)) ) ).
% Registers: the picture processor's at $2100-$213F, the sound module's ports, the work RAM port at
% $2180-$2183, the controller ports, and the processor's own at $4200-$437F (kept at +0x200.. as written).
:- pred sn_io_r(int::in,int::out,io::di,io::uo) is det.
sn_io_r(Ad,V,!IO) :-
    ( if Ad=0x2180 then rd(sn+20,WA,!IO), rd(sn_wram+(WA /\ 0x1ffff),V,!IO), wr(sn+20,(WA+1) /\ 0x1ffff,!IO)
      else if Ad>=0x2134,Ad<0x2140 then sn_ppu_r(Ad /\ 0xff,V,!IO)
      else if Ad>=0x2140,Ad<0x2180 then sm_port_r(Ad /\ 3,V,!IO)
      else if Ad<0x2200 then V=0
      else if Ad=0x4016 then
        rd(sv+33,St,!IO),
        ( if St=1 then rd(30,Pad,!IO), V=(sn_pad(Pad)>>15) /\ 1
          else rd(sv+32,Sh,!IO), V=(Sh>>15) /\ 1, wr(sv+32,((Sh<<1) \/ 1) /\ 0xffff,!IO) )
      else if Ad=0x4017 then V=0x1c
      % (the bits these three registers do not drive show what was last on the bus)
      else if Ad=0x4210 then rd(sn+21,N,!IO), wr(sn+21,0,!IO), rd(sn+16,Ob,!IO), V=(N<<7) \/ (Ob /\ 0x70) \/ 2
      else if Ad=0x4211 then rd(sn+13,I,!IO), wr(sn+13,0,!IO), rd(sn+16,Ob,!IO), V=(I<<7) \/ (Ob /\ 0x7f)
      else if Ad=0x4212 then
        sn_vh(Y,H,!IO),
        rd(sn+16,Ob,!IO), V=(if Y>=225 then 0x80 else 0) \/ (if (H>=1096 ; H<4) then 0x40 else 0) \/ (if (Y>=225,Y<228) then 1 else 0) \/ (Ob /\ 0x3e)
      else rd(sn+0x200+(Ad /\ 0x3ff),V,!IO) ).
:- pred sn_io_w(int::in,int::in,io::di,io::uo) is det.
sn_io_w(Ad,V,!IO) :-
    ( if Ad=0x2180 then rd(sn+20,WA,!IO), wr(sn_wram+(WA /\ 0x1ffff),V,!IO), wr(sn+20,(WA+1) /\ 0x1ffff,!IO)
      else if Ad=0x2181 then rd(sn+20,WA,!IO), wr(sn+20,(WA /\ 0x1ff00) \/ V,!IO)
      else if Ad=0x2182 then rd(sn+20,WA,!IO), wr(sn+20,(WA /\ 0x100ff) \/ (V<<8),!IO)
      else if Ad=0x2183 then rd(sn+20,WA,!IO), wr(sn+20,(WA /\ 0xffff) \/ ((V /\ 1)<<16),!IO)
      else if Ad>=0x2140,Ad<0x2180 then sm_port_w(Ad /\ 3,V,!IO)
      else if Ad<0x2140 then sn_ppu_w(Ad /\ 0xff,V,!IO)
      else if Ad<0x2200 then true
      else if Ad=0x4016 then
        % the controllers take a copy of their buttons when the strobe falls
        rd(sv+33,Old,!IO), wr(sv+33,V /\ 1,!IO), (if Old=1,(V /\ 1)=0 then rd(30,Pad,!IO), wr(sv+32,sn_pad(Pad),!IO) else true)
      else if Ad=0x4200 then
        % switching the vertical-blank interrupt on while its flag is up raises it at once
        rd(sn+0x200+0x200,Old,!IO), wr(sn+0x200+0x200,V,!IO), rd(sn+21,Nf,!IO),
        (if (Old /\ 0x80)=0,(V /\ 0x80)\=0,Nf=1 then wr(sn+12,1,!IO) else true),
        (if (V /\ 0x30)=0 then wr(sn+13,0,!IO) else true)
      else if Ad=0x420b then sn_dma(0,V,!IO)
      else
        wr(sn+0x200+(Ad /\ 0x3ff),V,!IO),
        ( if Ad=0x4203 then rd(sn+0x200+0x202,M1,!IO), Pr=M1*V, wr(sn+0x200+0x216,Pr /\ 255,!IO), wr(sn+0x200+0x217,Pr>>8,!IO)
          else if Ad=0x4206 then
            rd(sn+0x200+0x204,DL,!IO), rd(sn+0x200+0x205,DH,!IO), Dd=DL \/ (DH<<8),
            Q=(if V=0 then 0xffff else Dd//V), Rm=(if V=0 then Dd else Dd rem V),
            wr(sn+0x200+0x214,Q /\ 255,!IO), wr(sn+0x200+0x215,Q>>8,!IO), wr(sn+0x200+0x216,Rm /\ 255,!IO), wr(sn+0x200+0x217,Rm>>8,!IO)
          else true ) ).
% ---- the Super NES sound module's processor (SPC700) --------------------------------
% State at sm: +0 A, +1 X, +2 Y, +3 SP, +4 PC, +5 PSW (N V P B H I Z C from bit 7), +6 time owed to it
% (in 328125ths of one of its clocks), +7 stopped by SLEEP or STOP, +8 the loader's step (0: the program
% in RAM runs), +9 the loader's count, +10 the main processor's clock balance when this one was last
% brought up to date,
% +12..15 the four ports as the main processor wrote them, +16..19 as this one wrote them, +20 control,
% +21 the DSP register address, +24..26 timer targets, +27..29 the timers' 4-bit outputs, +30..32 their
% counts, +33 clocks towards the next 64 kHz step, +34 64 kHz steps towards the next 8 kHz one,
% +35 instructions run, +36 and +37 an instruction's clocks already given to the timers and its length,
% +38..+40 the loader's byte in hand and the sign and equality of its last comparison.
:- func sm = int.       sm = sn+0x800.
:- pred sm_rd(int::in,int::out,io::di,io::uo) is det.
sm_rd(A0,V,!IO) :-
    A=A0 /\ 0xffff,
    ( if A>=0xf0,A<0x100 then
        ( if A=0xf2 then rd(sm+21,V,!IO)
          else if A=0xf3 then sm_pre(!IO), dsp_sync(!IO), rd(sm+21,DA,!IO), rd(sd+(DA /\ 0x7f),V,!IO)
          else if A>=0xf4,A=<0xf7 then rd(sm+12+(A-0xf4),V,!IO)
          else if A>=0xfd then sm_pre(!IO), rd(sm+27+(A-0xfd),V,!IO), wr(sm+27+(A-0xfd),0,!IO)
          else if (A=0xf8 ; A=0xf9) then rd(sn_aram+A,V,!IO)
          else V=0 )
      else rd(sn_aram+A,V,!IO) ).
:- pred sm_wr(int::in,int::in,io::di,io::uo) is det.
sm_wr(A0,V0,!IO) :-
    A=A0 /\ 0xffff, V=V0 /\ 255, wr(sn_aram+A,V,!IO),
    ( if A>=0xf0,A<0x100 then
        ( if A=0xf1 then sm_pre(!IO), sm_control(V,!IO)
          else if A=0xf2 then wr(sm+21,V,!IO)
          else if A=0xf3 then sm_pre(!IO), dsp_sync(!IO), rd(sm+21,DA,!IO), (if DA<0x80 then dsp_write(DA,V,!IO) else true)
          else if A>=0xf4,A=<0xf7 then wr(sm+16+(A-0xf4),V,!IO)
          else if A>=0xfa,A=<0xfc then sm_pre(!IO), wr(sm+24+(A-0xfa),V,!IO)
          else true )
      else true ).
% Control: bits 0-2 switch the timers on (a timer switched on starts from nothing), bits 4 and 5 clear
% the ports the main processor wrote, two at a time; bit 7 puts the loader's ROM at the top of memory.
% An instruction reaches a timer's registers, or the sound chip's, on its last clock, so the timers and
% the chip are first moved on by all of the instruction's clocks (sm+37 the instruction's clocks, sm+36
% those already given).
:- pred sm_pre(io::di,io::uo) is det.
sm_pre(!IO) :- rd(sm+37,C0,!IO), rd(sm+36,Ap,!IO), N=C0-Ap, (if N>0 then sm_timers(N,!IO), wr(sm+36,Ap+N,!IO) else true).
:- pred sm_control(int::in,io::di,io::uo) is det.
sm_control(V,!IO) :-
    rd(sm+20,Old,!IO), wr(sm+20,V,!IO),
    sm_timer_on(0,V,Old,!IO), sm_timer_on(1,V,Old,!IO), sm_timer_on(2,V,Old,!IO),
    (if (V /\ 0x10)\=0 then wr(sm+12,0,!IO), wr(sm+13,0,!IO) else true),
    (if (V /\ 0x20)\=0 then wr(sm+14,0,!IO), wr(sm+15,0,!IO) else true).
:- pred sm_timer_on(int::in,int::in,int::in,io::di,io::uo) is det.
sm_timer_on(T,V,Old,!IO) :- (if ((V>>T) /\ 1)=1,((Old>>T) /\ 1)=0 then wr(sm+27+T,0,!IO), wr(sm+30+T,0,!IO) else true).
% The timers: the third steps every 16 clocks, the first two every 128. A timer counts steps up to its
% target (0 means 256), then starts again and adds one to its 4-bit output, which a read clears.
:- pred sm_timers(int::in,io::di,io::uo) is det.
sm_timers(Cyc,!IO) :- rd(sm+33,C0,!IO), C1=C0+Cyc, wr(sm+33,C1 rem 16,!IO), sm_ticks(C1//16,!IO),
    rd(sd+0xa3,Owed,!IO), wr(sd+0xa3,Owed+Cyc,!IO).       % the sound chip runs on the same clock
:- pred sm_ticks(int::in,io::di,io::uo) is det.
sm_ticks(N,!IO) :-
    ( if N>0 then
        sm_tick(2,!IO), rd(sm+34,D,!IO),
        (if D>=7 then wr(sm+34,0,!IO), sm_tick(0,!IO), sm_tick(1,!IO) else wr(sm+34,D+1,!IO)),
        sm_ticks(N-1,!IO)
      else true ).
:- pred sm_tick(int::in,io::di,io::uo) is det.
sm_tick(T,!IO) :-
    rd(sm+20,Ctl,!IO),
    ( if ((Ctl>>T) /\ 1)=1 then
        rd(sm+30+T,I,!IO), rd(sm+24+T,Tg,!IO), I1=(I+1) /\ 255,
        ( if I1=Tg then wr(sm+30+T,0,!IO), rd(sm+27+T,Out,!IO), wr(sm+27+T,(Out+1) /\ 15,!IO) else wr(sm+30+T,I1,!IO) )
      else true ).
:- pred sm_pc8(int::out,io::di,io::uo) is det.
sm_pc8(V,!IO) :- rd(sm+4,PC,!IO), sm_rd(PC,V,!IO), wr(sm+4,(PC+1) /\ 0xffff,!IO).
:- pred sm_pc16(int::out,io::di,io::uo) is det.
sm_pc16(V,!IO) :- sm_pc8(L,!IO), sm_pc8(H,!IO), V=L \/ (H<<8).
:- pred sm_push(int::in,io::di,io::uo) is det.
sm_push(V,!IO) :- rd(sm+3,S,!IO), wr(sn_aram+0x100+S,V /\ 255,!IO), wr(sm+3,(S-1) /\ 255,!IO).
:- pred sm_pop(int::out,io::di,io::uo) is det.
sm_pop(V,!IO) :- rd(sm+3,S,!IO), S1=(S+1) /\ 255, wr(sm+3,S1,!IO), rd(sn_aram+0x100+S1,V,!IO).
:- pred sm_flag(int::in,int::in,io::di,io::uo) is det.
sm_flag(M,On,!IO) :- rd(sm+5,P,!IO), wr(sm+5,(if On\=0 then P \/ M else P /\ (255 `xor` M)),!IO).
:- pred sm_nz(int::in,io::di,io::uo) is det.
sm_nz(V,!IO) :- rd(sm+5,P,!IO), wr(sm+5,(P /\ 0x7d) \/ (V /\ 0x80) \/ (if (V /\ 255)=0 then 2 else 0),!IO).
:- pred sm_nz16(int::in,io::di,io::uo) is det.
sm_nz16(V,!IO) :- rd(sm+5,P,!IO), wr(sm+5,(P /\ 0x7d) \/ ((V>>8) /\ 0x80) \/ (if (V /\ 0xffff)=0 then 2 else 0),!IO).
:- pred sm_dp(int::out,io::di,io::uo) is det.
sm_dp(D,!IO) :- rd(sm+5,P,!IO), D=(P /\ 0x20)<<3.
% Where an operand is: 0 dp, 1 !abs, 2 (X), 3 [dp+X], 4 dp+X, 5 !abs+X, 6 !abs+Y, 7 [dp]+Y, 8 dp+Y.
:- pred sm_ea(int::in,int::out,io::di,io::uo) is det.
sm_ea(M,Ad,!IO) :-
    sm_dp(D,!IO),
    ( if M=0 then sm_pc8(O,!IO), Ad=D \/ O
      else if M=1 then sm_pc16(Ad,!IO)
      else if M=2 then rd(sm+1,X,!IO), Ad=D \/ X
      else if M=3 then sm_pc8(O,!IO), rd(sm+1,X,!IO), sm_rd(D \/ ((O+X) /\ 255),L,!IO), sm_rd(D \/ ((O+X+1) /\ 255),H,!IO), Ad=L \/ (H<<8)
      else if M=4 then sm_pc8(O,!IO), rd(sm+1,X,!IO), Ad=D \/ ((O+X) /\ 255)
      else if M=5 then sm_pc16(W,!IO), rd(sm+1,X,!IO), Ad=(W+X) /\ 0xffff
      else if M=6 then sm_pc16(W,!IO), rd(sm+2,Y,!IO), Ad=(W+Y) /\ 0xffff
      else if M=7 then sm_pc8(O,!IO), rd(sm+2,Y,!IO), sm_rd(D \/ O,L,!IO), sm_rd(D \/ ((O+1) /\ 255),H,!IO), Ad=((L \/ (H<<8))+Y) /\ 0xffff
      else sm_pc8(O,!IO), rd(sm+2,Y,!IO), Ad=D \/ ((O+Y) /\ 255) ).
:- func sm_mode(int) = int.
sm_mode(L) = (if L=0x04 then 0 else if L=0x05 then 1 else if L=0x06 then 2 else if L=0x07 then 3 else if L=0x14 then 4 else if L=0x15 then 5 else if L=0x16 then 6 else 7).
% OR, AND, EOR, CMP, ADC, SBC (0-5) of two bytes. CMP leaves the first as it was.
:- pred sm_alu(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sm_alu(Op,A,B,R,!IO) :-
    ( if Op=0 then R=A \/ B, sm_nz(R,!IO)
      else if Op=1 then R=A /\ B, sm_nz(R,!IO)
      else if Op=2 then R=A `xor` B, sm_nz(R,!IO)
      else if Op=3 then T=A-B, sm_flag(1,(if T>=0 then 1 else 0),!IO), sm_nz(T /\ 255,!IO), R=A
      else
        B1=(if Op=4 then B else B `xor` 255), rd(sm+5,P,!IO), C=P /\ 1, T=A+B1+C, R=T /\ 255,
        Ov=(if ((A `xor` T) /\ (B1 `xor` T) /\ 0x80)\=0 then 1 else 0), Hc=(if (A /\ 15)+(B1 /\ 15)+C>15 then 1 else 0),
        wr(sm+5,(P /\ 0x34) \/ (if T>255 then 1 else 0) \/ (Ov<<6) \/ (Hc<<3) \/ (R /\ 0x80) \/ (if R=0 then 2 else 0),!IO) ).
% ASL, ROL, LSR, ROR, DEC, INC (0-5) of one byte.
:- pred sm_rmw(int::in,int::in,int::out,io::di,io::uo) is det.
sm_rmw(Op,V,R,!IO) :-
    rd(sm+5,P,!IO), Cin=P /\ 1,
    ( if Op=0 then R=(V<<1) /\ 255, sm_flag(1,V>>7,!IO)
      else if Op=1 then R=((V<<1) \/ Cin) /\ 255, sm_flag(1,V>>7,!IO)
      else if Op=2 then R=V>>1, sm_flag(1,V /\ 1,!IO)
      else if Op=3 then R=(V>>1) \/ (Cin<<7), sm_flag(1,V /\ 1,!IO)
      else if Op=4 then R=(V-1) /\ 255
      else R=(V+1) /\ 255 ),
    sm_nz(R,!IO).
:- pred sm_branch(int::in,int::out,io::di,io::uo) is det.
sm_branch(Take,Extra,!IO) :-
    sm_pc8(Rel,!IO),
    ( if Take\=0 then rd(sm+4,PC,!IO), wr(sm+4,(PC+(if Rel>=128 then Rel-256 else Rel)) /\ 0xffff,!IO), Extra=2 else Extra=0 ).
:- pred sm_call(int::in,io::di,io::uo) is det.
sm_call(To,!IO) :- rd(sm+4,PC,!IO), sm_push(PC>>8,!IO), sm_push(PC,!IO), wr(sm+4,To /\ 0xffff,!IO).
:- pred sm_cmp(int::in,int::in,io::di,io::uo) is det.
sm_cmp(A,B,!IO) :- sm_alu(3,A,B,_,!IO).
% A bit of memory named by a 16-bit operand: 13 bits of address, 3 of bit number.
:- pred sm_bit(int::out,int::out,int::out,io::di,io::uo) is det.
sm_bit(Ad,Bit,V,!IO) :- sm_pc16(W,!IO), Ad=W /\ 0x1fff, Bit=W>>13, sm_rd(Ad,M,!IO), V=(M>>Bit) /\ 1.
:- func sm_cycles(int) = int.
sm_cycles(O) = (Half>>((O /\ 7)*4)) /\ 15 :-
    R=O>>4, Up=(O>>3) /\ 1,
    ( if Up=0 then Half=(if R=0xa then 0x63435483 else if R=0xc then 0x74545483 else if R=0xd then 0x76655482 else if (R /\ 1)=0 then 0x63435482 else 0x65545482)
      else Half=( if R=0 then 0x86454562 else if R=1 then 0x64225655 else if R=2 then 0x45454562 else if R=3 then 0x83225655
                  else if R=4 then 0x66454462 else if R=5 then 0x34225455 else if R=6 then 0x55454462 else if R=7 then 0x63225555
                  else if R=8 then 0x54254562 else if R=9 then 0x5c225555 else if R=0xa then 0x44254462 else if R=0xb then 0x43225555
                  else if R=0xc then 0x94254652 else if R=0xd then 0x36225554 else if R=0xe then 0x34343542 else 0x34224543 ) ).
% One instruction; Cyc is how many of its 1.024 MHz clocks it took.
:- pred sm_step(int::out,io::di,io::uo) is det.
sm_step(Cyc,!IO) :-
    sm_pc8(O,!IO), L=O /\ 0x1f, Hi=O>>5, C0=sm_cycles(O), wr(sm+37,C0,!IO), wr(sm+36,0,!IO),
    ( if (L=0x04 ; L=0x05 ; L=0x06 ; L=0x07 ; L=0x14 ; L=0x15 ; L=0x16 ; L=0x17) then
        sm_ea(sm_mode(L),Ad,!IO), rd(sm,A,!IO),
        ( if Hi=6 then sm_wr(Ad,A,!IO)
          else sm_rd(Ad,B,!IO), ( if Hi=7 then wr(sm,B,!IO), sm_nz(B,!IO) else sm_alu(Hi,A,B,R,!IO), wr(sm,R,!IO) ) ),
        Cyc=C0
      else if L=0x08,Hi<6 then sm_pc8(B,!IO), rd(sm,A,!IO), sm_alu(Hi,A,B,R,!IO), wr(sm,R,!IO), Cyc=C0
      else if L=0x09,Hi<6 then
        sm_pc8(Sr,!IO), sm_pc8(Ds,!IO), sm_dp(D,!IO), sm_rd(D \/ Sr,B,!IO), sm_rd(D \/ Ds,A,!IO), sm_alu(Hi,A,B,R,!IO),
        (if Hi\=3 then sm_wr(D \/ Ds,R,!IO) else true), Cyc=C0
      else if L=0x18,Hi<6 then
        sm_pc8(B,!IO), sm_pc8(Ds,!IO), sm_dp(D,!IO), sm_rd(D \/ Ds,A,!IO), sm_alu(Hi,A,B,R,!IO),
        (if Hi\=3 then sm_wr(D \/ Ds,R,!IO) else true), Cyc=C0
      else if L=0x19,Hi<6 then
        sm_dp(D,!IO), rd(sm+1,X,!IO), rd(sm+2,Y,!IO), sm_rd(D \/ Y,B,!IO), sm_rd(D \/ X,A,!IO), sm_alu(Hi,A,B,R,!IO),
        (if Hi\=3 then sm_wr(D \/ X,R,!IO) else true), Cyc=C0
      else if L=0x1c,Hi<6 then rd(sm,A,!IO), sm_rmw(Hi,A,R,!IO), wr(sm,R,!IO), Cyc=C0
      else if (L=0x0b ; L=0x0c ; L=0x1b),Hi<6 then
        sm_ea((if L=0x0b then 0 else if L=0x0c then 1 else 4),Ad,!IO), sm_rd(Ad,V,!IO), sm_rmw(Hi,V,R,!IO), sm_wr(Ad,R,!IO), Cyc=C0
      else if (L=0x02 ; L=0x12) then
        sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), sm_wr(Ad,(if L=0x02 then V \/ (1<<Hi) else V /\ (255 `xor` (1<<Hi))),!IO), Cyc=C0
      else if (L=0x03 ; L=0x13) then
        sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), Set=(V>>Hi) /\ 1, sm_branch((if L=0x03 then Set else 1-Set),Ex,!IO), Cyc=C0+Ex
      else if (O /\ 15)=1 then
        N=O>>4, rd(sn_aram+0xffde-2*N,Lo,!IO), rd(sn_aram+0xffdf-2*N,Hh,!IO), sm_call(Lo \/ (Hh<<8),!IO), Cyc=C0
      else if L=0x10 then
        rd(sm+5,P,!IO),
        F=(if Hi<2 then (P>>7) /\ 1 else if Hi<4 then (P>>6) /\ 1 else if Hi<6 then P /\ 1 else (P>>1) /\ 1),
        sm_branch((if (Hi /\ 1)=1 then F else 1-F),Ex,!IO), Cyc=C0+Ex
      else if O<0x80 then sm_other1(O,Ex,!IO), Cyc=C0+Ex
      else if O<0xc0 then sm_other2(O,Ex,!IO), Cyc=C0+Ex
      else sm_other3(O,Ex,!IO), Cyc=C0+Ex ).
:- pred sm_other1(int::in,int::out,io::di,io::uo) is det.
sm_other1(O,Ex,!IO) :-
    ( if O=0x00 then Ex=0
      else if (O=0x0a ; O=0x2a) then sm_bit(_,_,V,!IO), rd(sm+5,P,!IO), wr(sm+5,P \/ (if O=0x0a then V else 1-V),!IO), Ex=0
      else if (O=0x4a ; O=0x6a) then sm_bit(_,_,V,!IO), rd(sm+5,P,!IO), wr(sm+5,P /\ (0xfe \/ (if O=0x4a then V else 1-V)),!IO), Ex=0
      else if O=0x0d then rd(sm+5,P,!IO), sm_push(P,!IO), Ex=0
      else if O=0x2d then rd(sm,A,!IO), sm_push(A,!IO), Ex=0
      else if O=0x4d then rd(sm+1,X,!IO), sm_push(X,!IO), Ex=0
      else if O=0x6d then rd(sm+2,Y,!IO), sm_push(Y,!IO), Ex=0
      else if (O=0x0e ; O=0x4e) then
        sm_pc16(Ad,!IO), sm_rd(Ad,V,!IO), rd(sm,A,!IO), sm_nz((A-V) /\ 255,!IO),
        sm_wr(Ad,(if O=0x0e then V \/ A else V /\ (255 `xor` A)),!IO), Ex=0
      else if O=0x0f then
        rd(sm+4,PC,!IO), sm_push(PC>>8,!IO), sm_push(PC,!IO), rd(sm+5,P,!IO), sm_push(P,!IO), wr(sm+5,(P \/ 0x10) /\ 0xfb,!IO),
        rd(sn_aram+0xffde,Lo,!IO), rd(sn_aram+0xffdf,Hh,!IO), wr(sm+4,Lo \/ (Hh<<8),!IO), Ex=0
      else if (O=0x1a ; O=0x3a) then
        sm_ea(0,Ad,!IO), sm_dp(D,!IO), Ad2=D \/ ((Ad+1) /\ 255), sm_rd(Ad,Lo,!IO), sm_rd(Ad2,Hh,!IO),
        W=((Lo \/ (Hh<<8))+(if O=0x1a then 0xffff else 1)) /\ 0xffff, sm_wr(Ad,W /\ 255,!IO), sm_wr(Ad2,W>>8,!IO), sm_nz16(W,!IO), Ex=0
      else if (O=0x1d ; O=0x3d) then rd(sm+1,X,!IO), X1=(X+(if O=0x1d then 255 else 1)) /\ 255, wr(sm+1,X1,!IO), sm_nz(X1,!IO), Ex=0
      else if O=0x1e then sm_ea(1,Ad,!IO), sm_rd(Ad,V,!IO), rd(sm+1,X,!IO), sm_cmp(X,V,!IO), Ex=0
      else if O=0x3e then sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), rd(sm+1,X,!IO), sm_cmp(X,V,!IO), Ex=0
      else if O=0x5e then sm_ea(1,Ad,!IO), sm_rd(Ad,V,!IO), rd(sm+2,Y,!IO), sm_cmp(Y,V,!IO), Ex=0
      else if O=0x7e then sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), rd(sm+2,Y,!IO), sm_cmp(Y,V,!IO), Ex=0
      else if O=0x1f then sm_ea(5,Ad,!IO), sm_rd(Ad,Lo,!IO), sm_rd(Ad+1,Hh,!IO), wr(sm+4,Lo \/ (Hh<<8),!IO), Ex=0
      else if O=0x5f then sm_pc16(Ad,!IO), wr(sm+4,Ad,!IO), Ex=0
      else if O=0x20 then sm_flag(0x20,0,!IO), Ex=0
      else if O=0x40 then sm_flag(0x20,1,!IO), Ex=0
      else if O=0x60 then sm_flag(1,0,!IO), Ex=0
      else if O=0x2e then sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), rd(sm,A,!IO), sm_branch((if A\=V then 1 else 0),Ex,!IO)
      else if O=0x2f then sm_branch(1,_,!IO), Ex=0
      else if O=0x3f then sm_pc16(Ad,!IO), sm_call(Ad,!IO), Ex=0
      else if O=0x4f then sm_pc8(Up,!IO), sm_call(0xff00 \/ Up,!IO), Ex=0
      else if O=0x5a then
        sm_ea(0,Ad,!IO), sm_dp(D,!IO), sm_rd(Ad,Lo,!IO), sm_rd(D \/ ((Ad+1) /\ 255),Hh,!IO), rd(sm,A,!IO), rd(sm+2,Y,!IO),
        T=(A \/ (Y<<8))-(Lo \/ (Hh<<8)), sm_flag(1,(if T>=0 then 1 else 0),!IO), sm_nz16(T /\ 0xffff,!IO), Ex=0
      else if O=0x5d then rd(sm,A,!IO), wr(sm+1,A,!IO), sm_nz(A,!IO), Ex=0
      else if O=0x7d then rd(sm+1,X,!IO), wr(sm,X,!IO), sm_nz(X,!IO), Ex=0
      else if O=0x6e then sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), V1=(V-1) /\ 255, sm_wr(Ad,V1,!IO), sm_branch((if V1\=0 then 1 else 0),Ex,!IO)
      else if O=0x6f then sm_pop(Lo,!IO), sm_pop(Hh,!IO), wr(sm+4,Lo \/ (Hh<<8),!IO), Ex=0
      else if O=0x7f then sm_pop(P,!IO), wr(sm+5,P,!IO), sm_pop(Lo,!IO), sm_pop(Hh,!IO), wr(sm+4,Lo \/ (Hh<<8),!IO), Ex=0
      else if O=0x7a then
        sm_ea(0,Ad,!IO), sm_dp(D,!IO), sm_rd(Ad,Lo,!IO), sm_rd(D \/ ((Ad+1) /\ 255),Hh,!IO), rd(sm,A,!IO), rd(sm+2,Y,!IO),
        YA=A \/ (Y<<8), W=Lo \/ (Hh<<8), T=YA+W, R=T /\ 0xffff, rd(sm+5,P,!IO),
        wr(sm+5,(P /\ 0x34) \/ (if T>0xffff then 1 else 0) \/ (if ((YA `xor` T) /\ (W `xor` T) /\ 0x8000)\=0 then 0x40 else 0)
                \/ (if (YA /\ 0xfff)+(W /\ 0xfff)>0xfff then 8 else 0) \/ ((R>>8) /\ 0x80) \/ (if R=0 then 2 else 0),!IO),
        wr(sm,R /\ 255,!IO), wr(sm+2,R>>8,!IO), Ex=0
      else wr(19,0x60000+O+1,!IO), rd(sm+4,PC,!IO), wr(20,PC,!IO), wr(18,1,!IO), Ex=0 ).
:- pred sm_other2(int::in,int::out,io::di,io::uo) is det.
sm_other2(O,Ex,!IO) :-
    ( if O=0x80 then sm_flag(1,1,!IO), Ex=0
      else if O=0x8a then sm_bit(_,_,V,!IO), rd(sm+5,P,!IO), wr(sm+5,P `xor` V,!IO), Ex=0
      else if O=0xaa then sm_bit(_,_,V,!IO), sm_flag(1,V,!IO), Ex=0
      else if O=0x8d then sm_pc8(V,!IO), wr(sm+2,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0x8e then sm_pop(P,!IO), wr(sm+5,P,!IO), Ex=0
      else if O=0xae then sm_pop(V,!IO), wr(sm,V,!IO), Ex=0
      else if O=0x8f then sm_pc8(V,!IO), sm_ea(0,Ad,!IO), sm_wr(Ad,V,!IO), Ex=0
      else if O=0x9a then
        sm_ea(0,Ad,!IO), sm_dp(D,!IO), sm_rd(Ad,Lo,!IO), sm_rd(D \/ ((Ad+1) /\ 255),Hh,!IO), rd(sm,A,!IO), rd(sm+2,Y,!IO),
        YA=A \/ (Y<<8), W=Lo \/ (Hh<<8), T=YA-W, R=T /\ 0xffff, rd(sm+5,P,!IO),
        wr(sm+5,(P /\ 0x34) \/ (if T>=0 then 1 else 0) \/ (if ((YA `xor` W) /\ (YA `xor` R) /\ 0x8000)\=0 then 0x40 else 0)
                \/ (if (YA /\ 0xfff)-(W /\ 0xfff)>=0 then 8 else 0) \/ ((R>>8) /\ 0x80) \/ (if R=0 then 2 else 0),!IO),
        wr(sm,R /\ 255,!IO), wr(sm+2,R>>8,!IO), Ex=0
      else if O=0x9d then rd(sm+3,S,!IO), wr(sm+1,S,!IO), sm_nz(S,!IO), Ex=0
      else if O=0xbd then rd(sm+1,X,!IO), wr(sm+3,X,!IO), Ex=0
      else if O=0x9e then
        rd(sm,A,!IO), rd(sm+1,X,!IO), rd(sm+2,Y,!IO), YA=A \/ (Y<<8),
        sm_flag(8,(if (Y /\ 15)>=(X /\ 15) then 1 else 0),!IO), sm_flag(0x40,(if Y>=X then 1 else 0),!IO),
        ( if Y<(X<<1) then Q=YA//int.max(1,X), Rm=YA rem int.max(1,X)
          else Q=255-((YA-(X<<9))//(256-X)), Rm=X+((YA-(X<<9)) rem (256-X)) ),
        wr(sm,Q /\ 255,!IO), wr(sm+2,Rm /\ 255,!IO), sm_nz(Q /\ 255,!IO), Ex=0
      else if O=0x9f then rd(sm,A,!IO), R=((A<<4) \/ (A>>4)) /\ 255, wr(sm,R,!IO), sm_nz(R,!IO), Ex=0
      else if O=0xa0 then sm_flag(4,1,!IO), Ex=0
      else if O=0xad then sm_pc8(V,!IO), rd(sm+2,Y,!IO), sm_cmp(Y,V,!IO), Ex=0
      else if O=0xaf then sm_dp(D,!IO), rd(sm+1,X,!IO), rd(sm,A,!IO), sm_wr(D \/ X,A,!IO), wr(sm+1,(X+1) /\ 255,!IO), Ex=0
      else if O=0xbf then sm_dp(D,!IO), rd(sm+1,X,!IO), sm_rd(D \/ X,V,!IO), wr(sm,V,!IO), wr(sm+1,(X+1) /\ 255,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xba then
        sm_ea(0,Ad,!IO), sm_dp(D,!IO), sm_rd(Ad,Lo,!IO), sm_rd(D \/ ((Ad+1) /\ 255),Hh,!IO), wr(sm,Lo,!IO), wr(sm+2,Hh,!IO), sm_nz16(Lo \/ (Hh<<8),!IO), Ex=0
      else if (O=0xbe ; O=0xdf) then Ex=0, sm_decimal(O,!IO)
      else wr(19,0x60000+O+1,!IO), rd(sm+4,PC,!IO), wr(20,PC,!IO), wr(18,1,!IO), Ex=0 ).
:- pred sm_decimal(int::in,io::di,io::uo) is det.
sm_decimal(O,!IO) :-
    rd(sm,A,!IO), rd(sm+5,P,!IO), C=P /\ 1, H=(P>>3) /\ 1,
    ( if O=0xdf then
        (if (C=1 ; A>0x99) then A1=A+0x60, C1=1 else A1=A, C1=C),
        (if (H=1 ; (A1 /\ 15)>9) then A2=A1+6 else A2=A1)
      else
        (if (C=0 ; A>0x99) then A1=A-0x60, C1=0 else A1=A, C1=C),
        (if (H=0 ; (A1 /\ 15)>9) then A2=A1-6 else A2=A1) ),
    R=A2 /\ 255, wr(sm,R,!IO), sm_flag(1,C1,!IO), sm_nz(R,!IO).
:- pred sm_other3(int::in,int::out,io::di,io::uo) is det.
sm_other3(O,Ex,!IO) :-
    ( if O=0xc0 then sm_flag(4,0,!IO), Ex=0
      else if O=0xc8 then sm_pc8(V,!IO), rd(sm+1,X,!IO), sm_cmp(X,V,!IO), Ex=0
      else if O=0xc9 then sm_ea(1,Ad,!IO), rd(sm+1,X,!IO), sm_wr(Ad,X,!IO), Ex=0
      else if O=0xca then sm_bit(Ad,Bit,_,!IO), sm_rd(Ad,M,!IO), rd(sm+5,P,!IO), sm_wr(Ad,(M /\ (255 `xor` (1<<Bit))) \/ ((P /\ 1)<<Bit),!IO), Ex=0
      else if O=0xea then sm_bit(Ad,Bit,_,!IO), sm_rd(Ad,M,!IO), sm_wr(Ad,M `xor` (1<<Bit),!IO), Ex=0
      else if O=0xcb then sm_ea(0,Ad,!IO), rd(sm+2,Y,!IO), sm_wr(Ad,Y,!IO), Ex=0
      else if O=0xcc then sm_ea(1,Ad,!IO), rd(sm+2,Y,!IO), sm_wr(Ad,Y,!IO), Ex=0
      else if O=0xcd then sm_pc8(V,!IO), wr(sm+1,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xce then sm_pop(V,!IO), wr(sm+1,V,!IO), Ex=0
      else if O=0xee then sm_pop(V,!IO), wr(sm+2,V,!IO), Ex=0
      else if O=0xcf then rd(sm,A,!IO), rd(sm+2,Y,!IO), Pr=A*Y, wr(sm,Pr /\ 255,!IO), wr(sm+2,Pr>>8,!IO), sm_nz(Pr>>8,!IO), Ex=0
      else if O=0xd8 then sm_ea(0,Ad,!IO), rd(sm+1,X,!IO), sm_wr(Ad,X,!IO), Ex=0
      else if O=0xd9 then sm_ea(8,Ad,!IO), rd(sm+1,X,!IO), sm_wr(Ad,X,!IO), Ex=0
      else if O=0xda then sm_ea(0,Ad,!IO), sm_dp(D,!IO), rd(sm,A,!IO), rd(sm+2,Y,!IO), sm_wr(Ad,A,!IO), sm_wr(D \/ ((Ad+1) /\ 255),Y,!IO), Ex=0
      else if O=0xdb then sm_ea(4,Ad,!IO), rd(sm+2,Y,!IO), sm_wr(Ad,Y,!IO), Ex=0
      else if (O=0xdc ; O=0xfc) then rd(sm+2,Y,!IO), Y1=(Y+(if O=0xdc then 255 else 1)) /\ 255, wr(sm+2,Y1,!IO), sm_nz(Y1,!IO), Ex=0
      else if O=0xdd then rd(sm+2,Y,!IO), wr(sm,Y,!IO), sm_nz(Y,!IO), Ex=0
      else if O=0xfd then rd(sm,A,!IO), wr(sm+2,A,!IO), sm_nz(A,!IO), Ex=0
      else if O=0xde then sm_ea(4,Ad,!IO), sm_rd(Ad,V,!IO), rd(sm,A,!IO), sm_branch((if A\=V then 1 else 0),Ex,!IO)
      else if O=0xdf then sm_decimal(O,!IO), Ex=0
      else if O=0xe0 then sm_flag(0x48,0,!IO), Ex=0
      else if O=0xe8 then sm_pc8(V,!IO), wr(sm,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xe9 then sm_ea(1,Ad,!IO), sm_rd(Ad,V,!IO), wr(sm+1,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xeb then sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), wr(sm+2,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xec then sm_ea(1,Ad,!IO), sm_rd(Ad,V,!IO), wr(sm+2,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xed then rd(sm+5,P,!IO), wr(sm+5,P `xor` 1,!IO), Ex=0
      else if (O=0xef ; O=0xff) then wr(sm+7,1,!IO), Ex=0
      else if O=0xf8 then sm_ea(0,Ad,!IO), sm_rd(Ad,V,!IO), wr(sm+1,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xf9 then sm_ea(8,Ad,!IO), sm_rd(Ad,V,!IO), wr(sm+1,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xfa then sm_pc8(Sr,!IO), sm_pc8(Ds,!IO), sm_dp(D,!IO), sm_rd(D \/ Sr,V,!IO), sm_wr(D \/ Ds,V,!IO), Ex=0
      else if O=0xfb then sm_ea(4,Ad,!IO), sm_rd(Ad,V,!IO), wr(sm+2,V,!IO), sm_nz(V,!IO), Ex=0
      else if O=0xfe then rd(sm+2,Y,!IO), Y1=(Y-1) /\ 255, wr(sm+2,Y1,!IO), sm_branch((if Y1\=0 then 1 else 0),Ex,!IO)
      else wr(19,0x60000+O+1,!IO), rd(sm+4,PC,!IO), wr(20,PC,!IO), wr(18,1,!IO), Ex=0 ).
% ---- the sound module's boot loader and its link to the main processor ----
% The module starts in a 64-byte program of Nintendo's that takes a program from the main processor
% through the four ports. That program is not used here; what it does is documented and is done by
% the core instead, as a state machine:
%   after reset it clears its low memory, puts $AA and $BB in ports 0 and 1 and waits for $CC in port 0;
%   then, and at every later block: the word in ports 2 and 3 is an address, port 0 is echoed, and if
%     port 1 is not zero a block of bytes follows, else the processor starts running at the address;
%   a block: it waits for 0 in port 0, then takes a byte from port 1 every time port 0 equals its
%     count, storing it at the address plus the count, echoing the count and adding one to it; a
%     port 0 ahead of the count (by its sign as a byte) announces the next block instead.
% The machine takes its steps in the module's own time, each as long as the module takes over it (a look
% at a port and the decision after it are separate steps of 3 to 5 and 2 or 4 clocks, a byte stored is
% 7, and so on), so a transfer lasts as long as on the console and the game on the other side sees its
% echoes when it would. sm+8 is the step (0: the program in RAM runs), sm+9 the count, sm+38 the byte
% in hand, sm+39 and sm+40 the sign and the equality of the last comparison.
% A program that jumps back to the loader's start gets it again.
:- pred sm_reset(io::di,io::uo) is det.
sm_reset(!IO) :-
    clear(sm,sm+0x80,!IO), clear(sd,sn_au+0x600,!IO), dsp_reset(0,!IO),
    wr(sm+3,0xef,!IO), wr(sm+20,0xb0,!IO), wr(sm+8,1,!IO).
% One step of the loader; C is the module clocks it takes.
:- pred sm_ipl_step(int::in,int::out,io::di,io::uo) is det.
sm_ipl_step(St,C,!IO) :-
    rd(sm+12,I0,!IO), rd(sm+13,I1,!IO), rd(sm+9,Y,!IO), rd(sm+38,A,!IO), rd(sm+39,Nf,!IO), rd(sm+40,Zf,!IO),
    % (low memory is cleared a byte a step, from $EF down to $01, as the count of clocks owed cannot hold it all at once)
    ( if St=1 then wr(sm+3,0xef,!IO), wr(sm+9,0xef,!IO), C=6, wr(sm+8,7,!IO)
      else if St=7 then wr(sn_aram+Y,0,!IO), wr(sm+9,Y-1,!IO), (if Y=1 then C=8, wr(sm+8,5,!IO) else C=10)
      % (what the module writes to a port is also kept in the RAM under it, where the sound chip can come across it)
      else if St=5 then wr(sm+16,0xaa,!IO), wr(sn_aram+0xf4,0xaa,!IO), C=5, wr(sm+8,6,!IO)
      else if St=6 then wr(sm+17,0xbb,!IO), wr(sn_aram+0xf5,0xbb,!IO), C=5, wr(sm+8,2,!IO)
      % waiting for $CC
      else if St=2 then wr(sm+40,(if I0=0xcc then 1 else 0),!IO), C=5, wr(sm+8,3,!IO)
      else if St=3 then (if Zf=1 then C=2, wr(sm+8,4,!IO) else C=4, wr(sm+8,2,!IO))
      else if St=4 then C=4, wr(sm+8,10,!IO)
      % a block's address and whether bytes follow
      else if St=10 then rd(sm+14,I2,!IO), wr(sm+38,I2,!IO), C=4, wr(sm+8,18,!IO)
      else if St=18 then rd(sm+15,I3,!IO), wr(sm+9,I3,!IO), C=1, wr(sm+8,11,!IO)
      else if St=11 then wr(sn_aram,A,!IO), wr(sn_aram+1,Y,!IO), C=5, wr(sm+8,12,!IO)
      else if St=12 then wr(sm+38,I0,!IO), C=4, wr(sm+8,19,!IO)
      else if St=19 then wr(sm+9,I1,!IO), C=1, wr(sm+8,13,!IO)
      else if St=13 then wr(sm+16,A,!IO), wr(sn_aram+0xf4,A,!IO), C=4, wr(sm+8,14,!IO)
      else if St=14 then wr(sm+38,Y,!IO), C=2, wr(sm+8,15,!IO)
      else if St=15 then C=2, wr(sm+8,16,!IO)
      else if St=16 then (if A\=0 then C=4, wr(sm+8,20,!IO) else C=2, wr(sm+8,17,!IO))
      else if St=17 then
        rd(sn_aram,AL,!IO), rd(sn_aram+1,AH,!IO), C=6,
        wr(sm+8,0,!IO), wr(sm,0,!IO), wr(sm+1,0,!IO), wr(sm+2,0,!IO), wr(sm+5,2,!IO), wr(sm+7,0,!IO), wr(sm+4,AL \/ (AH<<8),!IO)
      % waiting for a count of 0
      else if St=20 then wr(sm+9,I0,!IO), C=3, wr(sm+8,21,!IO)
      else if St=21 then (if Y\=0 then C=4, wr(sm+8,20,!IO) else C=2, wr(sm+8,30,!IO))
      % the bytes
      else if St=30 then D=(Y-I0) /\ 0xff, wr(sm+40,(if D=0 then 1 else 0),!IO), wr(sm+39,D>>7,!IO), C=3, wr(sm+8,31,!IO)
      else if St=31 then (if Zf=1 then C=2, wr(sm+8,32,!IO) else C=4, wr(sm+8,37,!IO))
      else if St=32 then wr(sm+38,I1,!IO), C=3, wr(sm+8,33,!IO)
      else if St=33 then wr(sm+16,Y,!IO), wr(sn_aram+0xf4,Y,!IO), C=4, wr(sm+8,34,!IO)
      else if St=34 then rd(sn_aram,AL,!IO), rd(sn_aram+1,AH,!IO), sm_wr((AL \/ (AH<<8))+Y,A,!IO), C=7, wr(sm+8,35,!IO)
      else if St=35 then Y1=(Y+1) /\ 0xff, wr(sm+9,Y1,!IO), wr(sm+39,Y1>>7,!IO), C=2, wr(sm+8,36,!IO)
      else if St=36 then (if Y\=0 then C=4, wr(sm+8,30,!IO) else C=2, wr(sm+8,38,!IO))
      else if St=38 then rd(sn_aram+1,AH,!IO), H1=(AH+1) /\ 0xff, wr(sn_aram+1,H1,!IO), wr(sm+39,H1>>7,!IO), C=4, wr(sm+8,37,!IO)
      else if St=37 then (if Nf=0 then C=4, wr(sm+8,30,!IO) else C=2, wr(sm+8,39,!IO))
      else if St=39 then wr(sm+39,((Y-I0) /\ 0xff)>>7,!IO), C=3, wr(sm+8,40,!IO)
      else (if Nf=0 then C=4, wr(sm+8,30,!IO) else C=2, wr(sm+8,10,!IO)) ).
% The program has jumped into the loader's ROM.
:- pred sm_enter(int::in,io::di,io::uo) is det.
sm_enter(PC,!IO) :-
    ( if PC=0xffc0 then wr(sm+8,1,!IO)
      else wr(19,0x60000+0x200,!IO), wr(20,PC,!IO), wr(18,1,!IO), wr(sm+7,1,!IO) ).
% Bring the module up to the main processor's clock. The module's crystal is nominally 24.576 MHz, a
% clock of its processor being 24 of those; consoles measure a little fast (32,040 samples a second
% rather than 32,000), which is the rate used here: 15,664 of the module's clocks for 328,125 of the
% machine's. An instruction that moves a byte to or from memory is run once the whole of it fits in the
% time that has passed, so that what the main processor reads and writes at a port lands on the right
% side of what the module does there; other instructions are run as soon as they are due to begin (which
% for one that compares a port lets it look a clock or two early, a simplification the reference shares).
:- pred sm_sync(io::di,io::uo) is det.
sm_sync(!IO) :- rd(sn+11,T,!IO), rd(sm+10,L,!IO), E=signed(T,4)-signed(L,4), wr(sm+10,T,!IO), sm_sync_n(E,!IO).
:- pred sm_sync_n(int::in,io::di,io::uo) is det.      % (in pieces, so that a long DMA does not overflow the count)
sm_sync_n(E,!IO) :- ( if E>0 then Ch=int.min(E,4096), rd(sm+6,Acc,!IO), sm_go(signed(Acc,4)+Ch*15664,!IO), sm_sync_n(E-Ch,!IO) else true ).
:- pred sm_go(int::in,io::di,io::uo) is det.
sm_go(Acc,!IO) :-
    rd(sm+7,Stop,!IO),
    ( if Stop=0 then
        rd(sm+8,St,!IO),
        ( if St\=0 then
            ( if Acc>=sm_ipl_need(St)*328125 then sm_ipl_step(St,Cyc,!IO), sm_timers(Cyc,!IO), sm_go(Acc-Cyc*328125,!IO) else wr(sm+6,Acc /\ 0xffffffff,!IO) )
          else
            rd(sm+4,PC,!IO), rd(sm+20,Ctl,!IO),
            ( if PC>=0xffc0,(Ctl /\ 0x80)\=0 then sm_enter(PC,!IO), sm_go(Acc,!IO)
              else rd(sn_aram+PC,Op,!IO),
                ( if Acc>=sm_need(Op)*328125 then
                    sm_step(Cyc,!IO), rd(sm+36,Ap,!IO), sm_timers(Cyc-Ap,!IO), wr(sm+36,0,!IO), wr(sm+37,1,!IO), rd(sm+35,N,!IO), wr(sm+35,N+1,!IO), sm_go(Acc-Cyc*328125,!IO)
                  else wr(sm+6,Acc /\ 0xffffffff,!IO) ) ) )
      else wr(sm+6,0,!IO) ).
% How much time must have passed before a loader step is taken: for a step that moves a byte to or from
% a port, or compares the count with one, the clocks up to the one on which the port is touched; the
% other steps are taken as soon as they have begun.
:- func sm_ipl_need(int) = int.
sm_ipl_need(St) =
    ( if (St=10 ; St=12 ; St=20 ; St=30 ; St=32 ; St=39) then 3
      else if (St=13 ; St=33) then 4
      else if (St=5 ; St=6) then 5
      else if St=34 then 7
      else 1 ).
% The same for an instruction of a program: the moves, and the comparison of Y with memory, touch memory
% on their last clock and are taken when all of them has passed; the rest when they have begun.
:- func sm_need(int) = int.
sm_need(O) = (if ((W>>(O /\ 31)) /\ 1)=1 then sm_cycles(O) else 1) :-
    R=O>>5, W=(if R=3 then 0x40000000 else if R=4 then 0x00008000 else if R=5 then 0x84008400 else if R=6 then 0x0ff01ef0 else if R=7 then 0x0ff01af0 else 0).
% A port read by the main processor: what the module last wrote there. A port written: kept for the module to read.
:- pred sm_port_r(int::in,int::out,io::di,io::uo) is det.
sm_port_r(N,V,!IO) :- sm_sync(!IO), rd(sm+16+N,V,!IO).
:- pred sm_port_w(int::in,int::in,io::di,io::uo) is det.
sm_port_w(N,V,!IO) :- sm_sync(!IO), wr(sm+12+N,V,!IO).
:- pred sn_reset(io::di,io::uo) is det.
sn_reset(!IO) :-
    clear(sn_vram,sn+0x2000,!IO), sn_fill(sn_wram,sn_wram+0x20000,0x55,!IO),
    wr(sn+3,0x1ff,!IO), wr(sn+8,0x34,!IO), wr(sn+9,1,!IO), wr(sn+0x100,0x80,!IO), wr(sv+37,1364,!IO), wr(58,0,!IO), sm_reset(!IO),
    wr(sv+34,1,!IO),            % (the first frame is an even one)
    sn_fill(sn+0x200+0x300,sn+0x200+0x380,0xff,!IO),      % the DMA registers come up as all ones
    wr(63,224,!IO), wr(61,320,!IO),
    wr(sn+11,198,!IO),          % the processor fetches its first instruction 198 clocks into the first line (182, and the reset vector's two bytes)
    wr(sn+19,sn_layout,!IO), clear(dp1,dp1+0x100,!IO),
    % the header's kind of cartridge: 3, 4 and 5 are ROM with the chip, with RAM or a battery
    Kh=(if sn_layout=0 then 0x7fd6 else 0xffd6), Kind=cart(Kh),
    ( if Kind>=3,Kind=<5 then wr(dp1,(if sn_layout=1 then 1 else if rom_size>0x100000 then 2 else 3),!IO), wr(dp1+2,1,!IO), dp_tables(0,!IO) else true ),
    sn_rom(0xfffc,RL,!IO), sn_rom(0xfffd,RH,!IO), wr(sn+5,RL \/ (RH<<8),!IO).
:- pred sn_fill(int::in,int::in,int::in,io::di,io::uo) is det.
sn_fill(I,E,V,!IO) :- (if I<E then wr(I,V,!IO), sn_fill(I+1,E,V,!IO) else true).
:- pred sn_pc8(int::out,io::di,io::uo) is det.
sn_pc8(V,!IO) :- rd(sn+5,PC,!IO), rd(sn+6,K,!IO), sn_rb((K<<16) \/ PC,V,!IO), wr(sn+5,(PC+1) /\ 0xffff,!IO).
:- pred sn_pc16(int::out,io::di,io::uo) is det.
sn_pc16(V,!IO) :- sn_hold(!IO), sn_pc8(L,!IO), sn_pc8(H,!IO), sn_free(!IO), V=L \/ (H<<8).
% The address after EA: in the same bank for direct-page and stack data, straight on otherwise.
:- func sn_next(int,int) = int.
sn_next(EA,Wrap) = (if Wrap=1 then (EA /\ 0xff0000) \/ ((EA+1) /\ 0xffff) else (EA+1) /\ 0xffffff).
:- pred sn_rdn(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sn_rdn(EA,Wrap,Wide,V,!IO) :- (if Wide=1 then sn_hold(!IO), sn_rb(EA,L,!IO), sn_rb(sn_next(EA,Wrap),H,!IO), sn_free(!IO), V=L \/ (H<<8) else sn_rb(EA,V,!IO)).
:- pred sn_wrn(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_wrn(EA,Wrap,Wide,V,!IO) :- (if Wide=1 then sn_hold(!IO), sn_wb(EA,V,!IO), sn_wb(sn_next(EA,Wrap),V>>8,!IO), sn_free(!IO) else sn_wb(EA,V,!IO)).
:- pred sn_push(int::in,io::di,io::uo) is det.
sn_push(V,!IO) :- rd(sn+3,S,!IO), sn_wb(S,V,!IO), rd(sn+9,E,!IO), wr(sn+3,(if E=1 then 0x100 \/ ((S-1) /\ 255) else (S-1) /\ 0xffff),!IO).
:- pred sn_pull(int::out,io::di,io::uo) is det.
sn_pull(V,!IO) :- rd(sn+3,S,!IO), rd(sn+9,E,!IO), S1=(if E=1 then 0x100 \/ ((S+1) /\ 255) else (S+1) /\ 0xffff), wr(sn+3,S1,!IO), sn_rb(S1,V,!IO).
% The instructions the 65816 added do not keep the stack inside page 1 while they push or pull in
% emulation mode; the pointer is put back in the page when they have finished (sn_p_fix).
:- pred sn_pushn(int::in,io::di,io::uo) is det.
sn_pushn(V,!IO) :- rd(sn+3,S,!IO), sn_wb(S,V,!IO), wr(sn+3,(S-1) /\ 0xffff,!IO).
:- pred sn_pulln(int::out,io::di,io::uo) is det.
sn_pulln(V,!IO) :- rd(sn+3,S,!IO), S1=(S+1) /\ 0xffff, wr(sn+3,S1,!IO), sn_rb(S1,V,!IO).
:- pred sn_pushn16(int::in,io::di,io::uo) is det.
sn_pushn16(V,!IO) :- sn_hold(!IO), sn_pushn(V>>8,!IO), sn_pushn(V,!IO), sn_free(!IO), sn_p_fix(!IO).
:- pred sn_push16(int::in,io::di,io::uo) is det.
sn_push16(V,!IO) :- sn_hold(!IO), sn_push(V>>8,!IO), sn_push(V,!IO), sn_free(!IO).
:- pred sn_pull16(int::out,io::di,io::uo) is det.
sn_pull16(V,!IO) :- sn_hold(!IO), sn_pull(L,!IO), sn_pull(H,!IO), sn_free(!IO), V=L \/ (H<<8).
% Effective address for mode M: 1 dp, 2 dp,X, 3 dp,Y, 4 (dp), 5 (dp,X), 6 (dp),Y, 7 [dp], 8 [dp],Y,
% 9 abs, 10 abs,X, 11 abs,Y, 12 long, 13 long,X, 14 sr,S, 15 (sr,S),Y.
:- pred sn_ea(int::in,int::out,int::out,io::di,io::uo) is det.
sn_ea(M,EA,Wrap,!IO) :-
    rd(sn+4,D,!IO), rd(sn+7,B,!IO), rd(sn+1,X,!IO), rd(sn+2,Y,!IO), rd(sn+9,E,!IO), rd(sn+8,Pf,!IO),
    % in emulation mode, with the direct page on a page boundary, an indexed direct address stays in that page as on a 6502
    Pg=(if E=1,(D /\ 255)=0 then 1 else 0),
    % internal cycles: one when the direct page does not start on a page boundary, one for an index added to
    % a direct or a stack address, one for an index added to an absolute address or a pointer if the index
    % registers are 16 bits wide or the addition carries out of the low byte (sn+15 notes that it was taken)
    (if M=<8,(D /\ 255)\=0 then sn_io(1,!IO) else true), wr(sn+15,0,!IO),
    ( if M=1 then sn_pc8(O,!IO), EA=(D+O) /\ 0xffff, Wrap=1
      else if M=2 then sn_pc8(O,!IO), sn_io(1,!IO), EA=(if Pg=1 then D \/ ((O+X) /\ 255) else (D+O+X) /\ 0xffff), Wrap=1
      else if M=3 then sn_pc8(O,!IO), sn_io(1,!IO), EA=(if Pg=1 then D \/ ((O+Y) /\ 255) else (D+O+Y) /\ 0xffff), Wrap=1
      else if M=4 then sn_pc8(O,!IO), sn_rdn((D+O) /\ 0xffff,1,1,P,!IO), EA=(B<<16) \/ P, Wrap=0
      else if M=5 then sn_pc8(O,!IO), sn_io(1,!IO), sn_rdn((if Pg=1 then D \/ ((O+X) /\ 255) else (D+O+X) /\ 0xffff),1,1,P,!IO), EA=(B<<16) \/ P, Wrap=0
      else if M=6 then sn_pc8(O,!IO), sn_rdn((D+O) /\ 0xffff,1,1,P,!IO), sn_idx(P,Y,Pf,!IO), EA=((B<<16)+P+Y) /\ 0xffffff, Wrap=0
      else if M=7 then sn_pc8(O,!IO), sn_rdn((D+O) /\ 0xffff,1,1,P,!IO), sn_rb((D+O+2) /\ 0xffff,H,!IO), EA=P \/ (H<<16), Wrap=0
      else if M=8 then sn_pc8(O,!IO), sn_rdn((D+O) /\ 0xffff,1,1,P,!IO), sn_rb((D+O+2) /\ 0xffff,H,!IO), EA=((P \/ (H<<16))+Y) /\ 0xffffff, Wrap=0
      else if M=9 then sn_pc16(O,!IO), EA=(B<<16) \/ O, Wrap=0
      else if M=10 then sn_pc16(O,!IO), sn_idx(O,X,Pf,!IO), EA=((B<<16)+O+X) /\ 0xffffff, Wrap=0
      else if M=11 then sn_pc16(O,!IO), sn_idx(O,Y,Pf,!IO), EA=((B<<16)+O+Y) /\ 0xffffff, Wrap=0
      else if M=12 then sn_hold(!IO), sn_pc16(L,!IO), sn_pc8(H,!IO), sn_free(!IO), EA=L \/ (H<<16), Wrap=0
      else if M=13 then sn_hold(!IO), sn_pc16(L,!IO), sn_pc8(H,!IO), sn_free(!IO), EA=((L \/ (H<<16))+X) /\ 0xffffff, Wrap=0
      else if M=14 then sn_pc8(O,!IO), sn_io(1,!IO), rd(sn+3,S,!IO), EA=(S+O) /\ 0xffff, Wrap=1
      else sn_pc8(O,!IO), sn_io(1,!IO), rd(sn+3,S,!IO), sn_rdn((S+O) /\ 0xffff,1,1,P,!IO), sn_io(1,!IO), EA=((B<<16)+P+Y) /\ 0xffffff, Wrap=0 ).
:- pred sn_idx(int::in,int::in,int::in,io::di,io::uo) is det.
sn_idx(Base,Idx,Pf,!IO) :- (if ((Pf /\ 0x10)=0 ; (Base /\ 255)+(Idx /\ 255)>=0x100) then sn_io(1,!IO), wr(sn+15,1,!IO) else true).
% The address for an instruction that writes: the index cycle is always taken.
:- pred sn_eaw(int::in,int::out,int::out,io::di,io::uo) is det.
sn_eaw(M,EA,Wrap,!IO) :- sn_ea(M,EA,Wrap,!IO), (if (M=6 ; M=10 ; M=11) then rd(sn+15,Done,!IO), (if Done=0 then sn_io(1,!IO) else true) else true).
% Internal cycles an instruction has whatever its operand: one for the one-byte instructions, for a
% read-modify-write between the read and the write, for a push, for the calls and the indexed jump; two
% for a pull, for the far return and the return from interrupt, for swapping the accumulator's halves
% and for each byte of a block move; three for the near return.
:- func sn_idle(int) = int.
sn_idle(O) = N :-
    L=O /\ 0x1f,
    ( if (O=0x60) then N=3
      else if (O=0xeb ; O=0x68 ; O=0xfa ; O=0x7a ; O=0x28 ; O=0xab ; O=0x2b ; O=0x6b ; O=0x40 ; O=0x44 ; O=0x54) then N=2
      else if (L=0x06 ; L=0x0e ; L=0x16 ; L=0x1e),(O<0x80 ; O>=0xc0) then N=1
      else if (O=0x04 ; O=0x0c ; O=0x14 ; O=0x1c) then N=1
      else if (O=0x0a ; O=0x2a ; O=0x4a ; O=0x6a ; O=0x1a ; O=0x3a ; O=0x18 ; O=0x38 ; O=0x58 ; O=0x78 ; O=0xd8 ; O=0xf8 ; O=0xb8 ; O=0xc2 ; O=0xe2 ; O=0xfb ; O=0xea ; O=0xcb) then N=1
      else if (O=0xe8 ; O=0xca ; O=0xc8 ; O=0x88 ; O=0xaa ; O=0xa8 ; O=0x8a ; O=0x98 ; O=0x9b ; O=0xbb ; O=0x9a ; O=0xba ; O=0x1b ; O=0x3b ; O=0x5b ; O=0x7b) then N=1
      else if (O=0x48 ; O=0xda ; O=0x5a ; O=0x08 ; O=0x8b ; O=0x0b ; O=0x4b ; O=0x62 ; O=0x82 ; O=0x7c ; O=0xfc ; O=0x20 ; O=0x22) then N=1
      else N=0 ).
% The mode of an accumulator instruction from the low five bits of its opcode (0 = immediate).
:- func sn_mode1(int) = int.
sn_mode1(L) = ( if L=0x01 then 5 else if L=0x03 then 14 else if L=0x05 then 1 else if L=0x07 then 7 else if L=0x09 then 0
                else if L=0x0d then 9 else if L=0x0f then 12 else if L=0x11 then 6 else if L=0x12 then 4 else if L=0x13 then 15
                else if L=0x15 then 2 else if L=0x17 then 8 else if L=0x19 then 11 else if L=0x1d then 10 else 13 ).
:- pred sn_flag(int::in,int::in,io::di,io::uo) is det.      % set (1) or clear (0) the P bits in Mask
sn_flag(Mask,On,!IO) :- rd(sn+8,P,!IO), wr(sn+8,(if On=1 then P \/ Mask else P /\ (0xff `xor` Mask)),!IO).
:- pred sn_nz(int::in,int::in,io::di,io::uo) is det.        % N and Z from a value of the given width
sn_nz(V,Wide,!IO) :- rd(sn+8,P,!IO), Top=(if Wide=1 then (V>>15) /\ 1 else (V>>7) /\ 1), Zr=(if (V /\ (if Wide=1 then 0xffff else 0xff))=0 then 2 else 0),
    wr(sn+8,(P /\ 0x7d) \/ (Top<<7) \/ Zr,!IO).
% Widths now in force: 1 when the accumulator (index registers) are 16 bits.
:- pred sn_wm(int::out,io::di,io::uo) is det.
sn_wm(W,!IO) :- rd(sn+8,P,!IO), W=1-((P>>5) /\ 1).
:- pred sn_wx(int::out,io::di,io::uo) is det.
sn_wx(W,!IO) :- rd(sn+8,P,!IO), W=1-((P>>4) /\ 1).
% P has changed: in emulation mode M and X stay set, and 8-bit index registers lose their upper halves.
:- pred sn_p_fix(io::di,io::uo) is det.
sn_p_fix(!IO) :- rd(sn+8,P0,!IO), rd(sn+9,E,!IO), P=(if E=1 then P0 \/ 0x30 else P0), wr(sn+8,P,!IO),
    ( if (P /\ 0x10)\=0 then rd(sn+1,X,!IO), rd(sn+2,Y,!IO), wr(sn+1,X /\ 255,!IO), wr(sn+2,Y /\ 255,!IO) else true ),
    ( if E=1 then rd(sn+3,S,!IO), wr(sn+3,0x100 \/ (S /\ 255),!IO) else true ).
% An operand of the accumulator's or the index registers' width: immediate or from memory.
:- pred sn_operand(int::in,int::in,int::out,io::di,io::uo) is det.
sn_operand(M,Wide,V,!IO) :- ( if M=0 then (if Wide=1 then sn_pc16(V,!IO) else sn_pc8(V,!IO)) else sn_ea(M,EA,Wr,!IO), sn_rdn(EA,Wr,Wide,V,!IO) ).
:- pred sn_seta(int::in,int::in,io::di,io::uo) is det.      % the accumulator (its low byte only when narrow), with N and Z
sn_seta(V,Wide,!IO) :- rd(sn,A,!IO), wr(sn,(if Wide=1 then V /\ 0xffff else (A /\ 0xff00) \/ (V /\ 255)),!IO), sn_nz(V,Wide,!IO).
% Add with carry, binary or decimal a digit at a time; subtraction is addition of the complement.
:- pred sn_adc(int::in,int::in,int::in,io::di,io::uo) is det.   % (operand, wide, 0 add / 1 subtract)
sn_adc(V0,Wide,Sub,!IO) :-
    rd(sn,A0,!IO), rd(sn+8,P,!IO), Mask=(if Wide=1 then 0xffff else 0xff), Sign=(if Wide=1 then 0x8000 else 0x80),
    A=A0 /\ Mask, V=(if Sub=1 then (V0 `xor` Mask) /\ Mask else V0 /\ Mask), C0=P /\ 1,
    ( if (P /\ 8)=0 then R=A+V+C0, Ov=(if (((A `xor` V) `xor` Mask) /\ (A `xor` R) /\ Sign)\=0 then 1 else 0), C=(if R>Mask then 1 else 0), Res=R
      else sn_bcd(0,(if Wide=1 then 4 else 2),A,V,C0,0,Sub,Sign,Mask,Res,C,Ov) ),
    rd(sn+8,P1,!IO), wr(sn+8,(P1 /\ 0xbe) \/ C \/ (Ov<<6),!IO), sn_seta(Res,Wide,!IO).
:- pred sn_bcd(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,int::out) is det.
sn_bcd(I,N,A,V,C0,R0,Sub,Sign,Mask,Res,C,Ov) :-
    Sh=I*4, Dm=15<<Sh, Low=(1<<Sh)-1, R1=(A /\ Dm)+(V /\ Dm)+(C0<<Sh)+(R0 /\ Low), Lim=(16<<Sh)-1,
    ( if I=N-1 then
        Ov=(if (((A `xor` V) `xor` Mask) /\ (A `xor` R1) /\ Sign)\=0 then 1 else 0),
        R2=(if Sub=0 then (if R1>((10<<Sh)-1) then R1+(6<<Sh) else R1) else (if R1=<Lim then R1-(6<<Sh) else R1)),
        C=(if R2>Lim then 1 else 0), Res=R2 /\ Mask
      else
        R2=(if Sub=0 then (if R1>((10<<Sh)-1) then R1+(6<<Sh) else R1) else (if R1=<Lim then R1-(6<<Sh) else R1)),
        C1=(if R2>Lim then 1 else 0), sn_bcd(I+1,N,A,V,C1,R2,Sub,Sign,Mask,Res,C,Ov) ).
:- pred sn_cmp(int::in,int::in,int::in,io::di,io::uo) is det.   % compare a register with an operand
sn_cmp(Reg,V,Wide,!IO) :- Mask=(if Wide=1 then 0xffff else 0xff), R=(Reg /\ Mask)-(V /\ Mask), sn_flag(1,(if R>=0 then 1 else 0),!IO), sn_nz(R /\ Mask,Wide,!IO).
% Shifts, rotates, increment and decrement of a value: Op 0 ASL, 1 ROL, 2 LSR, 3 ROR, 6 DEC, 7 INC.
:- pred sn_rmw(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sn_rmw(Op,V,Wide,R,!IO) :-
    rd(sn+8,P,!IO), Cin=P /\ 1, Mask=(if Wide=1 then 0xffff else 0xff), Top=(if Wide=1 then 15 else 7),
    ( if Op=0 then R=(V<<1) /\ Mask, sn_flag(1,(V>>Top) /\ 1,!IO)
      else if Op=1 then R=((V<<1) \/ Cin) /\ Mask, sn_flag(1,(V>>Top) /\ 1,!IO)
      else if Op=2 then R=V>>1, sn_flag(1,V /\ 1,!IO)
      else if Op=3 then R=(V>>1) \/ (Cin<<Top), sn_flag(1,V /\ 1,!IO)
      else if Op=6 then R=(V-1) /\ Mask
      else R=(V+1) /\ Mask ),
    sn_nz(R,Wide,!IO).
:- pred sn_branch(int::in,io::di,io::uo) is det.
sn_branch(Take,!IO) :- sn_pc8(O,!IO),
    % a branch taken has an internal cycle, and in emulation mode another when it leaves the page
    ( if Take=1 then rd(sn+5,PC,!IO), N=(PC+signed(O,1)) /\ 0xffff, wr(sn+5,N,!IO), rd(sn+9,E,!IO), sn_io((if E=1,(N>>8)\=(PC>>8) then 2 else 1),!IO) else true ).
% An interrupt or software break through the vector at 00:Vec (the emulation-mode one when E is set).
:- pred sn_vector(int::in,int::in,int::in,io::di,io::uo) is det.
sn_vector(Native,Emu,Brk,!IO) :-
    rd(sn+9,E,!IO), rd(sn+5,PC,!IO), rd(sn+6,K,!IO), rd(sn+8,P,!IO),
    ( if E=0 then sn_push(K,!IO), sn_push16(PC,!IO), sn_push(P,!IO), Vec=Native
      else sn_push16(PC,!IO), sn_push((if Brk=1 then P \/ 0x10 else P /\ 0xef),!IO), Vec=Emu ),
    sn_rom(Vec,VL,!IO), sn_rom(Vec+1,VH,!IO),
    sn_flag(4,1,!IO), sn_flag(8,0,!IO), wr(sn+6,0,!IO), wr(sn+5,VL \/ (VH<<8),!IO), wr(sn+10,0,!IO),
    rd(sn+11,T,!IO), wr(sn+11,T+16,!IO).
:- pred sn_step(io::di,io::uo) is det.
sn_step(!IO) :-
    rd(sn+14,Cnt,!IO), wr(sn+14,Cnt+1,!IO),
    sn_op8(O,!IO), L=O /\ 0x1f, Hi=O>>5, sn_io(sn_idle(O),!IO),
    ( if (L=0x01 ; L=0x03 ; L=0x05 ; L=0x07 ; L=0x09 ; L=0x0d ; L=0x0f ; L=0x11 ; L=0x12 ; L=0x13 ; L=0x15 ; L=0x17 ; L=0x19 ; L=0x1d ; L=0x1f),O\=0x89 then
        sn_wm(W,!IO), M=sn_mode1(L),
        ( if Hi=4 then sn_eaw(M,EA,Wr,!IO), rd(sn,A,!IO), sn_wrn(EA,Wr,W,A,!IO)
          else sn_operand(M,W,V,!IO), rd(sn,A,!IO),
            ( if Hi=0 then sn_seta((A \/ V),W,!IO)
              else if Hi=1 then sn_seta((A /\ (V \/ (if W=1 then 0 else 0xff00))),W,!IO)
              else if Hi=2 then sn_seta((A `xor` V),W,!IO)
              else if Hi=3 then sn_adc(V,W,0,!IO)
              else if Hi=5 then sn_seta(V,W,!IO)
              else if Hi=6 then sn_cmp(A,V,W,!IO)
              else sn_adc(V,W,1,!IO) ) )
      else if (L=0x06 ; L=0x0e ; L=0x16 ; L=0x1e),(Hi<4 ; Hi>5) then
        sn_wm(W,!IO), sn_eaw((if L=0x06 then 1 else if L=0x0e then 9 else if L=0x16 then 2 else 10),EA,Wr,!IO),
        sn_rdn(EA,Wr,W,V,!IO), sn_rmw(Hi,V,W,R,!IO), sn_wrn(EA,Wr,W,R,!IO)
      else if (O=0x0a ; O=0x2a ; O=0x4a ; O=0x6a ; O=0x1a ; O=0x3a) then
        sn_wm(W,!IO), rd(sn,A,!IO), sn_rmw((if O=0x1a then 7 else if O=0x3a then 6 else Hi),A /\ (if W=1 then 0xffff else 0xff),W,R,!IO),
        wr(sn,(if W=1 then R else (A /\ 0xff00) \/ R),!IO)
      else sn_other(O,!IO) ).
:- pred sn_other(int::in,io::di,io::uo) is det.
sn_other(O,!IO) :-
    rd(sn+8,P,!IO),
    ( if O=0x10 then sn_branch(1-((P>>7) /\ 1),!IO) else if O=0x30 then sn_branch((P>>7) /\ 1,!IO)
      else if O=0x50 then sn_branch(1-((P>>6) /\ 1),!IO) else if O=0x70 then sn_branch((P>>6) /\ 1,!IO)
      else if O=0x90 then sn_branch(1-(P /\ 1),!IO) else if O=0xb0 then sn_branch(P /\ 1,!IO)
      else if O=0xd0 then sn_branch(1-((P>>1) /\ 1),!IO) else if O=0xf0 then sn_branch((P>>1) /\ 1,!IO)
      else if O=0x80 then sn_branch(1,!IO)
      else if O=0x82 then sn_pc16(D16,!IO), rd(sn+5,PC,!IO), wr(sn+5,(PC+D16) /\ 0xffff,!IO)
      else if O=0x18 then sn_flag(1,0,!IO) else if O=0x38 then sn_flag(1,1,!IO)
      else if O=0x58 then sn_flag(4,0,!IO) else if O=0x78 then sn_flag(4,1,!IO)
      else if O=0xd8 then sn_flag(8,0,!IO) else if O=0xf8 then sn_flag(8,1,!IO)
      else if O=0xb8 then sn_flag(0x40,0,!IO)
      else if O=0xc2 then sn_pc8(Mk,!IO), sn_flag(Mk,0,!IO), sn_p_fix(!IO)
      else if O=0xe2 then sn_pc8(Mk,!IO), sn_flag(Mk,1,!IO), sn_p_fix(!IO)
      else if O=0xfb then rd(sn+9,E,!IO), wr(sn+9,P /\ 1,!IO), wr(sn+8,(P /\ 0xfe) \/ E,!IO), sn_p_fix(!IO)
      else if O=0xeb then rd(sn,A,!IO), R=((A<<8) \/ (A>>8)) /\ 0xffff, wr(sn,R,!IO), sn_nz(R,0,!IO)
      else if (O=0xea ; O=0x42) then (if O=0x42 then sn_pc8(_,!IO) else true)
      else if O=0xcb then rd(sn+5,Pw,!IO), wr(sn+5,(Pw-1) /\ 0xffff,!IO), wr(sn+10,1,!IO)
      else if O=0xdb then wr(sn+10,2,!IO)
      else sn_other2(O,!IO) ).
:- pred sn_other2(int::in,io::di,io::uo) is det.
sn_other2(O,!IO) :-
    sn_wm(WM,!IO), sn_wx(WX,!IO), rd(sn,A,!IO), rd(sn+1,X,!IO), rd(sn+2,Y,!IO), XM=(if WX=1 then 0xffff else 0xff),
    ( % loads, stores and compares of the index registers
      if (O=0xa2 ; O=0xa6 ; O=0xae ; O=0xb6 ; O=0xbe) then sn_operand((if O=0xa2 then 0 else if O=0xa6 then 1 else if O=0xae then 9 else if O=0xb6 then 3 else 11),WX,V,!IO), wr(sn+1,V,!IO), sn_nz(V,WX,!IO)
      else if (O=0xa0 ; O=0xa4 ; O=0xac ; O=0xb4 ; O=0xbc) then sn_operand((if O=0xa0 then 0 else if O=0xa4 then 1 else if O=0xac then 9 else if O=0xb4 then 2 else 10),WX,V,!IO), wr(sn+2,V,!IO), sn_nz(V,WX,!IO)
      else if (O=0x86 ; O=0x8e ; O=0x96) then sn_ea((if O=0x86 then 1 else if O=0x8e then 9 else 3),EA,Wr,!IO), sn_wrn(EA,Wr,WX,X,!IO)
      else if (O=0x84 ; O=0x8c ; O=0x94) then sn_ea((if O=0x84 then 1 else if O=0x8c then 9 else 2),EA,Wr,!IO), sn_wrn(EA,Wr,WX,Y,!IO)
      else if (O=0x64 ; O=0x74 ; O=0x9c ; O=0x9e) then sn_eaw((if O=0x64 then 1 else if O=0x74 then 2 else if O=0x9c then 9 else 10),EA,Wr,!IO), sn_wrn(EA,Wr,WM,0,!IO)
      else if (O=0xe0 ; O=0xe4 ; O=0xec) then sn_operand((if O=0xe0 then 0 else if O=0xe4 then 1 else 9),WX,V,!IO), sn_cmp(X,V,WX,!IO)
      else if (O=0xc0 ; O=0xc4 ; O=0xcc) then sn_operand((if O=0xc0 then 0 else if O=0xc4 then 1 else 9),WX,V,!IO), sn_cmp(Y,V,WX,!IO)
      else if O=0xe8 then R=(X+1) /\ XM, wr(sn+1,R,!IO), sn_nz(R,WX,!IO) else if O=0xca then R=(X-1) /\ XM, wr(sn+1,R,!IO), sn_nz(R,WX,!IO)
      else if O=0xc8 then R=(Y+1) /\ XM, wr(sn+2,R,!IO), sn_nz(R,WX,!IO) else if O=0x88 then R=(Y-1) /\ XM, wr(sn+2,R,!IO), sn_nz(R,WX,!IO)
      % transfers
      else if O=0xaa then R=A /\ XM, wr(sn+1,R,!IO), sn_nz(R,WX,!IO) else if O=0xa8 then R=A /\ XM, wr(sn+2,R,!IO), sn_nz(R,WX,!IO)
      else if O=0x8a then sn_seta(X,WM,!IO) else if O=0x98 then sn_seta(Y,WM,!IO)
      else if O=0x9b then wr(sn+2,X,!IO), sn_nz(X,WX,!IO) else if O=0xbb then wr(sn+1,Y,!IO), sn_nz(Y,WX,!IO)
      else if O=0x9a then wr(sn+3,X,!IO), sn_p_fix(!IO)
      else if O=0xba then rd(sn+3,S,!IO), R=S /\ XM, wr(sn+1,R,!IO), sn_nz(R,WX,!IO)
      else if O=0x1b then wr(sn+3,A,!IO), sn_p_fix(!IO)
      else if O=0x3b then rd(sn+3,S,!IO), wr(sn,S,!IO), sn_nz(S,1,!IO)
      else if O=0x5b then wr(sn+4,A,!IO), sn_nz(A,1,!IO)
      else if O=0x7b then rd(sn+4,D,!IO), wr(sn,D,!IO), sn_nz(D,1,!IO)
      % bit tests
      else if (O=0x24 ; O=0x2c ; O=0x34 ; O=0x3c ; O=0x89) then
        sn_operand((if O=0x24 then 1 else if O=0x2c then 9 else if O=0x34 then 2 else if O=0x3c then 10 else 0),WM,V,!IO),
        Am=A /\ (if WM=1 then 0xffff else 0xff), sn_flag(2,(if (Am /\ V)=0 then 1 else 0),!IO),
        ( if O=0x89 then true else Sh=(if WM=1 then 8 else 0), sn_flag(0x80,(V>>(7+Sh)) /\ 1,!IO), sn_flag(0x40,(V>>(6+Sh)) /\ 1,!IO) )
      else if (O=0x04 ; O=0x0c ; O=0x14 ; O=0x1c) then
        sn_ea((if (O=0x04 ; O=0x14) then 1 else 9),EA,Wr,!IO), sn_rdn(EA,Wr,WM,V,!IO), Am=A /\ (if WM=1 then 0xffff else 0xff),
        sn_flag(2,(if (Am /\ V)=0 then 1 else 0),!IO), sn_wrn(EA,Wr,WM,(if O<0x10 then V \/ Am else V /\ (0xffff `xor` Am)),!IO)
      else sn_other3(O,!IO) ).
:- pred sn_other3(int::in,io::di,io::uo) is det.
sn_other3(O,!IO) :-
    sn_wm(WM,!IO), sn_wx(WX,!IO), rd(sn,A,!IO), rd(sn+1,X,!IO), rd(sn+2,Y,!IO), rd(sn+5,PC,!IO), rd(sn+6,K,!IO), rd(sn+8,P,!IO),
    ( % the stack
      if O=0x48 then (if WM=1 then sn_push16(A,!IO) else sn_push(A,!IO))
      else if O=0x68 then (if WM=1 then sn_pull16(V,!IO) else sn_pull(V,!IO)), sn_seta(V,WM,!IO)
      else if O=0xda then (if WX=1 then sn_push16(X,!IO) else sn_push(X,!IO))
      else if O=0xfa then (if WX=1 then sn_pull16(V,!IO) else sn_pull(V,!IO)), wr(sn+1,V,!IO), sn_nz(V,WX,!IO)
      else if O=0x5a then (if WX=1 then sn_push16(Y,!IO) else sn_push(Y,!IO))
      else if O=0x7a then (if WX=1 then sn_pull16(V,!IO) else sn_pull(V,!IO)), wr(sn+2,V,!IO), sn_nz(V,WX,!IO)
      else if O=0x08 then sn_push(P,!IO)
      else if O=0x28 then sn_pull(V,!IO), wr(sn+8,V,!IO), sn_p_fix(!IO)
      else if O=0x8b then rd(sn+7,B,!IO), sn_push(B,!IO)
      else if O=0xab then sn_pull(V,!IO), wr(sn+7,V,!IO), sn_nz(V,0,!IO)
      else if O=0x0b then rd(sn+4,D,!IO), sn_pushn16(D,!IO)
      else if O=0x2b then sn_hold(!IO), sn_pulln(Lo,!IO), sn_pulln(Hh,!IO), sn_free(!IO), V=Lo \/ (Hh<<8), sn_p_fix(!IO), wr(sn+4,V,!IO), sn_nz(V,1,!IO)
      else if O=0x4b then sn_push(K,!IO)
      else if O=0xf4 then sn_pc16(V,!IO), sn_pushn16(V,!IO)
      else if O=0xd4 then sn_ea(1,EA,Wr,!IO), sn_rdn(EA,Wr,1,V,!IO), sn_pushn16(V,!IO)
      else if O=0x62 then sn_pc16(V,!IO), rd(sn+5,PC1,!IO), sn_pushn16((PC1+V) /\ 0xffff,!IO)
      % jumps and calls
      else if O=0x4c then sn_pc16(V,!IO), wr(sn+5,V,!IO)
      else if O=0x5c then sn_hold(!IO), sn_pc16(V,!IO), sn_pc8(H,!IO), sn_free(!IO), wr(sn+5,V,!IO), wr(sn+6,H,!IO)
      else if O=0x6c then sn_pc16(V,!IO), sn_rdn(V,1,1,T,!IO), wr(sn+5,T,!IO)
      else if O=0x7c then sn_pc16(V,!IO), sn_rdn((K<<16) \/ ((V+X) /\ 0xffff),1,1,T,!IO), wr(sn+5,T,!IO)
      else if O=0xdc then sn_pc16(V,!IO), sn_rdn(V,1,1,T,!IO), sn_rb((V+2) /\ 0xffff,H,!IO), wr(sn+5,T,!IO), wr(sn+6,H,!IO)
      else if O=0x20 then sn_pc16(V,!IO), sn_push16((PC+1) /\ 0xffff,!IO), wr(sn+5,V,!IO)
      else if O=0xfc then sn_pc16(V,!IO), sn_pushn16((PC+1) /\ 0xffff,!IO), sn_rdn((K<<16) \/ ((V+X) /\ 0xffff),1,1,T,!IO), wr(sn+5,T,!IO)
      else if O=0x22 then sn_hold(!IO), sn_pc16(V,!IO), sn_pc8(H,!IO), sn_free(!IO), sn_pushn(K,!IO), sn_pushn16((PC+2) /\ 0xffff,!IO), wr(sn+5,V,!IO), wr(sn+6,H,!IO)
      else if O=0x60 then sn_pull16(V,!IO), wr(sn+5,(V+1) /\ 0xffff,!IO)
      else if O=0x6b then sn_hold(!IO), sn_pulln(Lo,!IO), sn_pulln(Hh,!IO), sn_free(!IO), sn_pulln(H,!IO), sn_p_fix(!IO), wr(sn+5,((Lo \/ (Hh<<8))+1) /\ 0xffff,!IO), wr(sn+6,H,!IO)
      else if O=0x40 then
        sn_pull(Np,!IO), wr(sn+8,Np,!IO), sn_pull16(V,!IO), wr(sn+5,V,!IO), rd(sn+9,E,!IO),
        (if E=0 then sn_pull(H,!IO), wr(sn+6,H,!IO) else true), sn_p_fix(!IO)
      else if O=0x00 then sn_pc8(_,!IO), sn_vector(0xffe6,0xfffe,1,!IO)
      else if O=0x02 then sn_pc8(_,!IO), sn_vector(0xffe4,0xfff4,0,!IO)
      % block moves: one byte a turn, the instruction repeating until the count runs out
      else if (O=0x44 ; O=0x54) then
        sn_pc8(Dst,!IO), sn_pc8(Src,!IO), wr(sn+7,Dst,!IO), sn_rb((Src<<16) \/ X,V,!IO), sn_wb((Dst<<16) \/ Y,V,!IO),
        XM=(if WX=1 then 0xffff else 0xff), St=(if O=0x54 then 1 else -1),
        wr(sn+1,(X+St) /\ XM,!IO), wr(sn+2,(Y+St) /\ XM,!IO), wr(sn,(A-1) /\ 0xffff,!IO),
        (if A\=0 then wr(sn+5,(PC-1) /\ 0xffff,!IO) else true)
      else wr(19,0x90000+O+1,!IO), wr(20,(K<<16) \/ ((PC-1) /\ 0xffff),!IO), wr(sn+10,2,!IO) ).
% Run the processor until its clock balance is used up. WAI is an instruction that is done again and
% again (14 clocks a time) until an interrupt is waiting; leaving it takes another 14. An interrupt from
% outside spends 14 clocks before its pushes.
:- pred sn_run(io::di,io::uo) is det.
sn_run(!IO) :-
    rd(sn+11,T,!IO),
    ( if signed(T,4)<0 then
        rd(sn+10,W,!IO), rd(sn+12,Nmi,!IO), rd(sn+13,Irq,!IO), rd(sn+8,P,!IO),
        ( if W=2 then wr(sn+11,0,!IO)
          else if Nmi=1 then wr(sn+12,0,!IO), sn_wake(W,!IO), sn_tick(14,!IO), sn_vector(0xffea,0xfffa,0,!IO), sn_run(!IO)
          else if Irq=1,(W=1 ; (P /\ 4)=0) then
            sn_wake(W,!IO), (if (P /\ 4)=0 then sn_tick(14,!IO), sn_vector(0xffee,0xfffe,0,!IO) else true), sn_run(!IO)
          else sn_step(!IO), sn_run(!IO) )
      else true ).
:- pred sn_wake(int::in,io::di,io::uo) is det.
sn_wake(W,!IO) :- (if W=1 then wr(sn+10,0,!IO), rd(sn+5,PC,!IO), wr(sn+5,(PC+1) /\ 0xffff,!IO), sn_tick(14,!IO) else true).
% ---- Super NES: the sound chip ------------------------------------------------------------------------
% Eight voices play samples kept in the module's RAM in a 9-byte block form (a header, then sixteen
% 4-bit steps through one of four predictors), at any pitch by Gaussian interpolation over four points,
% each under an envelope (attack, decay, sustain and release, or the plain gain forms), mixed in stereo
% with an echo: a delay line in the module's RAM through an 8-tap filter, fed back. A voice can play
% noise instead, or have its pitch moved by the voice before it. A sample comes out every 32 of the
% module's clocks, and the chip's work is spread over those clocks in a fixed order (which voice's
% registers it reads and writes on which clock); that order is kept here, a clock at a time, because a
% program can see it: the end, envelope and output registers change on particular clocks.
% Cells at sd: +0..+0x7f the registers; then +0x80 the clock within the sample, +0x81 the counter all the
% rates are taken from, +0x82 noise, +0x83 every other sample, +0x84 keys on (in force), +0x85 keys on (as
% written), +0x86.. the values latched for the sample in hand: keys off, pitch modulation, noise, echo
% enables, directory page, +0x8b the directory entry's address, +0x8c source number, +0x8d the address a
% sample's loop goes to, +0x8e first envelope register, +0x8f pitch, +0x90 a sample byte, +0x91 its
% block's header, +0x92 the voice's output, +0x93 looped, +0x94..+0x96 what will go to the end, envelope
% and output registers, +0x97/+0x98 the mix, +0x99/+0x9a what goes into the echo, +0x9b/+0x9c what came
% out of it, +0x9d echo address, +0x9e echo page, +0x9f place in the echo, +0xa0 its length, +0xa1 echo
% writes off, +0xa2 place in the filter's history, +0xa3 clocks the chip is owed; +0xc0.. the history
% (eight stereo points). A voice at dv: +0..+11 its last twelve decoded points, +12 where the next four
% go, +13 the place between points (4.12), +14 block address, +15 place in the block, +16 envelope,
% +17 the envelope before its limits, +18 its stage (0 release, 1 attack, 2 decay, 3 sustain), +19 the
% count down after a key on, +20 the envelope as the register will show it.
:- func sd = int.      sd = sn+0x1800.
:- func sn_au = int.   sn_au = sn+0x1a00.
:- func sn_ring = int. sn_ring = 0x290800.        % 1024 stereo samples, in the space after the colours
:- func dv(int) = int.
dv(V) = sd+0x100+V*0x20.
:- func sn_gauss(int) = int.
:- pragma foreign_proc("C", sn_gauss(I::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = md_sn_gauss[I & 511];").
:- func sn_dsp_power(int) = int.
:- pragma foreign_proc("C", sn_dsp_power(I::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = md_sn_power[I & 127];").
:- pred dsp_s(int::in,int::out,io::di,io::uo) is det.        % a cell as a signed number
dsp_s(A,V,!IO) :- rd(A,V0,!IO), V=signed(V0,4).
:- func dsp_c16(int) = int.
dsp_c16(V) = int.max(-32768,int.min(32767,V)).
:- func dsp_i16(int) = int.
dsp_i16(V) = signed(V /\ 0xffff,2).
:- pred dsp_ram(int::in,int::out,io::di,io::uo) is det.
dsp_ram(A,V,!IO) :- rd(sn_aram+(A /\ 0xffff),V,!IO).
:- pred dsp_reset(int::in,io::di,io::uo) is det.
dsp_reset(I,!IO) :-
    ( if I<128 then wr(sd+I,sn_dsp_power(I),!IO), dsp_reset(I+1,!IO)
      else
        rd(sd+0x4c,Kon,!IO), wr(sd+0x85,Kon,!IO), rd(sd+0x5d,Dir,!IO), wr(sd+0x8a,Dir,!IO), rd(sd+0x6d,Esa,!IO), wr(sd+0x9e,Esa,!IO),
        wr(sd+0x6c,0xe0,!IO), wr(sd+0x82,0x4000,!IO), wr(sd+0x83,1,!IO),
        wr(dv(0)+15,1,!IO), wr(dv(1)+15,1,!IO), wr(dv(2)+15,1,!IO), wr(dv(3)+15,1,!IO), wr(dv(4)+15,1,!IO), wr(dv(5)+15,1,!IO), wr(dv(6)+15,1,!IO), wr(dv(7)+15,1,!IO) ).
% A register written by the program: the end register clears whatever is written; the others keep the
% value, and a write to an envelope or output register replaces what the chip was about to put there.
:- pred dsp_write(int::in,int::in,io::di,io::uo) is det.
dsp_write(A,V,!IO) :-
    wr(sd+A,V,!IO), L=A /\ 15,
    ( if L=8 then wr(sd+0x95,V,!IO)
      else if L=9 then wr(sd+0x96,V,!IO)
      else if A=0x4c then wr(sd+0x85,V,!IO)
      else if A=0x7c then wr(sd+0x94,0,!IO), wr(sd+0x7c,0,!IO)
      else true ).
% Bring the chip up to the module's processor.
:- pred dsp_sync(io::di,io::uo) is det.
dsp_sync(!IO) :- rd(sd+0xa3,N,!IO), (if N>0 then wr(sd+0xa3,0,!IO), dsp_run(N,!IO) else true).
:- pred dsp_run(int::in,io::di,io::uo) is det.
dsp_run(N,!IO) :- ( if N>0 then rd(sd+0x80,P,!IO), dsp_clock(P,!IO), wr(sd+0x80,(P+1) /\ 31,!IO), dsp_run(N-1,!IO) else true ).
% What is done on each of a sample's 32 clocks. From clock 2 to 21 three voices are served at once, each a
% stage further on than the next; around the sample's end the first voice's stages are spread out, and
% the echo and the registers common to all voices take their turns.
:- pred dsp_clock(int::in,io::di,io::uo) is det.
dsp_clock(P,!IO) :-
    ( if P>=2,P=<21 then
        K=(P-2)//3, Sub=(P-2) rem 3,
        ( if Sub=0 then dsp_v7(K,!IO), dsp_v1((K+3) /\ 7,!IO), dsp_v4(K+1,!IO)
          else if Sub=1 then dsp_v8(K,!IO), dsp_v5(K+1,!IO), dsp_v2((K+2) /\ 7,!IO)
          else dsp_v9(K,!IO), dsp_v6(!IO), dsp_v3a(K+2,!IO), dsp_v3b(K+2,!IO), dsp_v3c(K+2,!IO) )
      else if P=0 then dsp_v5(0,!IO), dsp_v2(1,!IO)
      else if P=1 then dsp_v6(!IO), dsp_v3a(1,!IO), dsp_v3b(1,!IO), dsp_v3c(1,!IO)
      else if P=22 then dsp_v3a(0,!IO), dsp_v9(6,!IO), dsp_v6(!IO), dsp_e22(!IO)
      else if P=23 then dsp_v7(7,!IO), dsp_e23(!IO)
      else if P=24 then dsp_v8(7,!IO), dsp_e24(!IO)
      else if P=25 then dsp_v3b(0,!IO), dsp_v9(7,!IO), dsp_e25(!IO)
      else if P=26 then dsp_e26(!IO)
      else if P=27 then rd(sd+0x2d,Pm,!IO), wr(sd+0x87,Pm /\ 0xfe,!IO), dsp_e27(!IO)
      else if P=28 then rd(sd+0x3d,Non,!IO), wr(sd+0x88,Non,!IO), rd(sd+0x4d,Eon,!IO), wr(sd+0x89,Eon,!IO), rd(sd+0x5d,Dir,!IO), wr(sd+0x8a,Dir,!IO), rd(sd+0x6c,Fl,!IO), wr(sd+0xa1,Fl,!IO)
      else if P=29 then
        % keys on are taken up every other sample, and a key seen is dropped from those waiting
        rd(sd+0x83,Eo,!IO), wr(sd+0x83,1-Eo,!IO), (if Eo=0 then rd(sd+0x85,Nk,!IO), rd(sd+0x84,Kon,!IO), wr(sd+0x85,Nk /\ (0xff `xor` Kon),!IO) else true),
        dsp_e29(!IO)
      else if P=30 then
        rd(sd+0x83,Eo,!IO), (if Eo\=0 then rd(sd+0x85,Nk,!IO), wr(sd+0x84,Nk,!IO), rd(sd+0x5c,Koff,!IO), wr(sd+0x86,Koff,!IO) else true),
        rd(sd+0x81,C,!IO), wr(sd+0x81,(if C=0 then 30719 else C-1),!IO),
        rd(sd+0x6c,Fl,!IO), dsp_rate(Fl /\ 0x1f,Fire,!IO),
        (if Fire=0 then rd(sd+0x82,Nz,!IO), wr(sd+0x82,((((Nz<<13) `xor` (Nz<<14)) /\ 0x4000) `xor` (Nz>>1)),!IO) else true),
        dsp_v3c(0,!IO), dsp_ewrite(1,!IO)
      else dsp_v4(0,!IO), dsp_v1(2,!IO) ).
% The counter that paces envelopes and noise: 0 when the rate's turn has come. Rates run from 1 (every
% 2048 samples) to 31 (every sample) in steps of three to the octave, each third with its own offset;
% rate 0 never comes.
:- pred dsp_rate(int::in,int::out,io::di,io::uo) is det.
dsp_rate(R,Fire,!IO) :-
    rd(sd+0x81,C,!IO),
    ( if R=0 then Fire=1
      else
        Per=(if R=31 then 1 else (if R rem 3=1 then 2048 else if R rem 3=2 then 1536 else 1280)>>((R-1)//3)),
        Off=(if R>=30 then 0 else if R rem 3=1 then 0 else if R rem 3=2 then 1040 else 536),
        Fire=(C+Off) rem Per ).
:- pred dsp_v1(int::in,io::di,io::uo) is det.
dsp_v1(V,!IO) :- rd(sd+0x8a,Dir,!IO), rd(sd+0x8c,Sr,!IO), wr(sd+0x8b,(Dir*0x100+Sr*4) /\ 0xffff,!IO), rd(sd+V*16+4,S1,!IO), wr(sd+0x8c,S1,!IO).
:- pred dsp_v2(int::in,io::di,io::uo) is det.
dsp_v2(V,!IO) :-
    rd(sd+0x8b,Da,!IO), rd(dv(V)+19,Kd,!IO), E=(if Kd=0 then Da+2 else Da), dsp_ram(E,L,!IO), dsp_ram(E+1,H,!IO), wr(sd+0x8d,L \/ (H<<8),!IO),
    rd(sd+V*16+5,Ad,!IO), wr(sd+0x8e,Ad,!IO), rd(sd+V*16+2,Pl,!IO), wr(sd+0x8f,Pl,!IO).
:- pred dsp_v3a(int::in,io::di,io::uo) is det.
dsp_v3a(V,!IO) :- rd(sd+0x8f,P,!IO), rd(sd+V*16+3,Ph,!IO), wr(sd+0x8f,P+((Ph /\ 0x3f)<<8),!IO).
:- pred dsp_v3b(int::in,io::di,io::uo) is det.
dsp_v3b(V,!IO) :- rd(dv(V)+14,Ba,!IO), rd(dv(V)+15,Bo,!IO), dsp_ram(Ba+Bo,B,!IO), wr(sd+0x90,B,!IO), dsp_ram(Ba,Hd,!IO), wr(sd+0x91,Hd,!IO).
% The voice's sample for this turn: pitch modulation, the wait after a key on, interpolation or noise,
% the envelope applied; then keys off and on, and the envelope's next step.
:- pred dsp_v3c(int::in,io::di,io::uo) is det.
dsp_v3c(V,!IO) :-
    B=dv(V), Bit=1<<V, rd(sd+0x87,Pmon,!IO), rd(sd+0x8f,Pitch0,!IO), dsp_s(sd+0x92,Prev,!IO),
    Pitch1=(if (Pmon /\ Bit)\=0 then Pitch0+(((Prev>>5)*Pitch0)>>10) else Pitch0),
    rd(B+19,Kd0,!IO),
    ( if Kd0\=0 then
        ( if Kd0=5 then rd(sd+0x8d,Next,!IO), wr(B+14,Next,!IO), wr(B+15,1,!IO), wr(B+12,0,!IO), wr(sd+0x91,0,!IO) else true ),
        wr(B+16,0,!IO), wr(B+17,0,!IO), wr(B+19,Kd0-1,!IO), wr(B+13,(if ((Kd0-1) /\ 3)\=0 then 0x4000 else 0),!IO), wr(sd+0x8f,0,!IO)
      else wr(sd+0x8f,Pitch1,!IO) ),
    dsp_interp(B,Out0,!IO), rd(sd+0x88,Non,!IO),
    (if (Non /\ Bit)\=0 then rd(sd+0x82,Nz,!IO), Out=dsp_i16(Nz*2) else Out=Out0),
    rd(B+16,Env,!IO), T0=(Out*Env)>>11, wr(sd+0x92,T0-(T0 /\ 1),!IO), wr(B+20,(Env>>4) /\ 0xff,!IO),
    rd(sd+0x6c,Fl,!IO), rd(sd+0x91,Hdr,!IO),
    (if ((Fl /\ 0x80)\=0 ; (Hdr /\ 3)=1) then wr(B+18,0,!IO), wr(B+16,0,!IO) else true),
    rd(sd+0x83,Eo,!IO),
    ( if Eo\=0 then
        rd(sd+0x86,Koff,!IO), (if (Koff /\ Bit)\=0 then wr(B+18,0,!IO) else true),
        rd(sd+0x84,Kon,!IO), (if (Kon /\ Bit)\=0 then wr(B+19,5,!IO), wr(B+18,1,!IO) else true)
      else true ),
    rd(B+19,Kd2,!IO), (if Kd2=0 then dsp_env(V,!IO) else true).
% Four points of the voice's sample weighed by the Gaussian table at the place between them.
:- pred dsp_interp(int::in,int::out,io::di,io::uo) is det.
dsp_interp(B,Out,!IO) :-
    rd(B+13,Ip,!IO), rd(B+12,Bp,!IO), Off=(Ip>>4) /\ 0xff, I0=(Ip>>12)+Bp,
    dsp_s(B+(I0 rem 12),S0,!IO), dsp_s(B+((I0+1) rem 12),S1,!IO), dsp_s(B+((I0+2) rem 12),S2,!IO), dsp_s(B+((I0+3) rem 12),S3,!IO),
    O1=dsp_i16(((sn_gauss(255-Off)*S0)>>11)+((sn_gauss(511-Off)*S1)>>11)+((sn_gauss(256+Off)*S2)>>11)),
    O2=dsp_c16(O1+((sn_gauss(Off)*S3)>>11)), Out=O2-(O2 /\ 1).
% The envelope's next value. Release falls by 8 a sample. Otherwise by the registers: attack rises by 32
% (1024 at the fastest rate), decay and sustain fall by a 256th of what is left, the gain forms set a
% level or move linearly, exponentially or in two slopes; the step is taken when the rate's turn comes.
:- pred dsp_env(int::in,io::di,io::uo) is det.
dsp_env(V,!IO) :-
    B=dv(V), rd(B+16,Env0,!IO), rd(B+18,Mode,!IO),
    ( if Mode=0 then wr(B+16,int.max(0,Env0-8),!IO)
      else
        rd(sd+0x8e,Ad0,!IO), rd(sd+V*16+6,Ad1,!IO), rd(sd+V*16+7,Gain,!IO), dsp_s(B+17,Hid,!IO),
        ( if (Ad0 /\ 0x80)\=0 then
            Data=Ad1,
            ( if Mode>=2 then E1=Env0-1-((Env0-1)>>8), Rate=(if Mode=2 then ((Ad0>>3) /\ 0x0e)+0x10 else Ad1 /\ 0x1f)
              else Rate=(Ad0 /\ 0x0f)*2+1, E1=Env0+(if Rate<31 then 0x20 else 0x400) )
          else
            Data=Gain, GM=Gain>>5,
            ( if GM<4 then E1=Gain*0x10, Rate=31
              else
                Rate=Gain /\ 0x1f,
                ( if GM=4 then E1=Env0-0x20
                  else if GM<6 then E1=Env0-1-((Env0-1)>>8)
                  else E1=Env0+(if GM>6,(Hid<0 ; Hid>=0x600) then 0x8 else 0x20) ) ) ),
        (if (E1>>8)=(Data>>5),Mode=2 then wr(B+18,3,!IO) else true),
        wr(B+17,E1,!IO),
        ( if (E1<0 ; E1>0x7ff) then E2=(if E1<0 then 0 else 0x7ff), (if Mode=1 then wr(B+18,2,!IO) else true) else E2=E1 ),
        dsp_rate(Rate,Fire,!IO), (if Fire=0 then wr(B+16,E2,!IO) else true) ).
% Decode four more points when the place has moved past four, step to the next block (or the loop) at a
% block's end, move the place on by the pitch, and add the voice to the left of the mix.
:- pred dsp_v4(int::in,io::di,io::uo) is det.
dsp_v4(V,!IO) :-
    B=dv(V), wr(sd+0x93,0,!IO), rd(B+13,Ip,!IO),
    ( if Ip>=0x4000 then
        dsp_brr(B,!IO), rd(B+15,Bo,!IO), rd(B+14,Ba,!IO),
        ( if Bo+2>=9 then
            rd(sd+0x91,Hdr,!IO),
            ( if (Hdr /\ 1)\=0 then rd(sd+0x8d,Next,!IO), wr(B+14,Next,!IO), wr(sd+0x93,1<<V,!IO) else wr(B+14,(Ba+9) /\ 0xffff,!IO) ),
            wr(B+15,1,!IO)
          else wr(B+15,Bo+2,!IO) )
      else true ),
    rd(sd+0x8f,Pitch,!IO), wr(B+13,int.min((Ip /\ 0x3fff)+Pitch,0x7fff),!IO),
    dsp_vout(V,0,!IO).
:- pred dsp_brr(int::in,io::di,io::uo) is det.
dsp_brr(B,!IO) :-
    rd(sd+0x90,B0,!IO), rd(B+14,Ba,!IO), rd(B+15,Bo,!IO), dsp_ram(Ba+Bo+1,B1,!IO), rd(sd+0x91,Hdr,!IO), rd(B+12,Pos,!IO),
    wr(B+12,(if Pos+4>=12 then 0 else Pos+4),!IO),
    dsp_brr1(B,Pos,0,(B0<<8) \/ B1,Hdr,!IO).
:- pred dsp_brr1(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dsp_brr1(B,Pos,K,Nyb,Hdr,!IO) :-
    ( if K<4 then
        N4=(Nyb>>(12-4*K)) /\ 15, Sh=Hdr>>4, S0=(if N4>=8 then N4-16 else N4),
        S1=(if Sh>=0xd then (if S0<0 then -0x800 else 0) else (S0*(1<<Sh))>>1),
        dsp_s(B+((Pos+K+11) rem 12),P1,!IO), dsp_s(B+((Pos+K+10) rem 12),P2a,!IO), P2=P2a>>1, F=Hdr /\ 0x0c,
        ( if F=8 then S2=S1+P1-P2+(P2>>4)+((P1*(-3))>>6)
          else if F=0x0c then S2=S1+P1-P2+((P1*(-13))>>7)+((P2*3)>>4)
          else if F=4 then S2=S1+(P1>>1)+((0-P1)>>5)
          else S2=S1 ),
        wr(B+((Pos+K) rem 12),dsp_i16(dsp_c16(S2)*2),!IO),
        dsp_brr1(B,Pos,K+1,Nyb,Hdr,!IO)
      else true ).
:- pred dsp_vout(int::in,int::in,io::di,io::uo) is det.
dsp_vout(V,Ch,!IO) :-
    dsp_s(sd+0x92,T,!IO), rd(sd+V*16+Ch,Vol,!IO), Amp=(T*signed(Vol,1))>>7,
    dsp_s(sd+0x97+Ch,M,!IO), wr(sd+0x97+Ch,dsp_c16(M+Amp),!IO),
    rd(sd+0x89,Eon,!IO), (if ((Eon>>V) /\ 1)=1 then dsp_s(sd+0x99+Ch,E,!IO), wr(sd+0x99+Ch,dsp_c16(E+Amp),!IO) else true).
:- pred dsp_v5(int::in,io::di,io::uo) is det.
dsp_v5(V,!IO) :-
    dsp_vout(V,1,!IO), rd(sd+0x7c,Endx,!IO), rd(sd+0x93,Lp,!IO), rd(dv(V)+19,Kd,!IO),
    wr(sd+0x94,((Endx \/ Lp) /\ (if Kd=5 then 0xff `xor` (1<<V) else 0xff)),!IO).
:- pred dsp_v6(io::di,io::uo) is det.
dsp_v6(!IO) :- dsp_s(sd+0x92,T,!IO), wr(sd+0x96,(T>>8) /\ 0xff,!IO).
:- pred dsp_v7(int::in,io::di,io::uo) is det.
dsp_v7(V,!IO) :- rd(sd+0x94,E,!IO), wr(sd+0x7c,E,!IO), rd(dv(V)+20,Ex,!IO), wr(sd+0x95,Ex,!IO).
:- pred dsp_v8(int::in,io::di,io::uo) is det.
dsp_v8(V,!IO) :- rd(sd+0x96,O,!IO), wr(sd+V*16+9,O,!IO).
:- pred dsp_v9(int::in,io::di,io::uo) is det.
dsp_v9(V,!IO) :- rd(sd+0x95,E,!IO), wr(sd+V*16+8,E,!IO).
% The echo. A stereo point is read from the delay line into the filter's history, the eight taps are
% summed over three clocks, the mix and the filtered echo go out through their volumes, and the voices
% marked for echo, with the filtered echo fed back, go into the delay line where the point came from.
:- pred dsp_eread(int::in,io::di,io::uo) is det.
dsp_eread(Ch,!IO) :-
    rd(sd+0x9d,Ptr,!IO), dsp_ram(Ptr+Ch*2,L,!IO), dsp_ram(Ptr+Ch*2+1,H,!IO), rd(sd+0xa2,Pos,!IO), wr(sd+0xc0+Pos*2+Ch,signed(L \/ (H<<8),2)>>1,!IO).
:- pred dsp_fir(int::in,int::in,int::out,io::di,io::uo) is det.
dsp_fir(I,Ch,V,!IO) :- rd(sd+0xa2,Pos,!IO), dsp_s(sd+0xc0+((Pos+I+1) /\ 7)*2+Ch,S,!IO), rd(sd+0x0f+I*16,C,!IO), V=(S*signed(C,1))>>6.
:- pred dsp_e22(io::di,io::uo) is det.
dsp_e22(!IO) :-
    rd(sd+0xa2,Pos,!IO), wr(sd+0xa2,(Pos+1) /\ 7,!IO), rd(sd+0x9e,Esa,!IO), rd(sd+0x9f,Eof,!IO), wr(sd+0x9d,(Esa*0x100+Eof) /\ 0xffff,!IO),
    dsp_eread(0,!IO), dsp_fir(0,0,L,!IO), dsp_fir(0,1,R,!IO), wr(sd+0x9b,L,!IO), wr(sd+0x9c,R,!IO).
:- pred dsp_e23(io::di,io::uo) is det.
dsp_e23(!IO) :-
    dsp_fir(1,0,L1,!IO), dsp_fir(2,0,L2,!IO), dsp_fir(1,1,R1,!IO), dsp_fir(2,1,R2,!IO),
    dsp_s(sd+0x9b,L,!IO), dsp_s(sd+0x9c,R,!IO), wr(sd+0x9b,L+L1+L2,!IO), wr(sd+0x9c,R+R1+R2,!IO), dsp_eread(1,!IO).
:- pred dsp_e24(io::di,io::uo) is det.
dsp_e24(!IO) :-
    dsp_fir(3,0,L1,!IO), dsp_fir(4,0,L2,!IO), dsp_fir(5,0,L3,!IO), dsp_fir(3,1,R1,!IO), dsp_fir(4,1,R2,!IO), dsp_fir(5,1,R3,!IO),
    dsp_s(sd+0x9b,L,!IO), dsp_s(sd+0x9c,R,!IO), wr(sd+0x9b,L+L1+L2+L3,!IO), wr(sd+0x9c,R+R1+R2+R3,!IO).
:- pred dsp_e25(io::di,io::uo) is det.
dsp_e25(!IO) :-
    dsp_fir(6,0,L6,!IO), dsp_fir(7,0,L7,!IO), dsp_fir(6,1,R6,!IO), dsp_fir(7,1,R7,!IO), dsp_s(sd+0x9b,L,!IO), dsp_s(sd+0x9c,R,!IO),
    L1=dsp_c16(dsp_i16(L+L6)+dsp_i16(L7)), R1=dsp_c16(dsp_i16(R+R6)+dsp_i16(R7)), wr(sd+0x9b,L1-(L1 /\ 1),!IO), wr(sd+0x9c,R1-(R1 /\ 1),!IO).
:- pred dsp_eout(int::in,int::out,io::di,io::uo) is det.
dsp_eout(Ch,Out,!IO) :-
    dsp_s(sd+0x97+Ch,M,!IO), rd(sd+0x0c+Ch*16,Mv,!IO), dsp_s(sd+0x9b+Ch,E,!IO), rd(sd+0x2c+Ch*16,Ev,!IO),
    Out=dsp_c16(dsp_i16((M*signed(Mv,1))>>7)+dsp_i16((E*signed(Ev,1))>>7)).
:- pred dsp_e26(io::di,io::uo) is det.
dsp_e26(!IO) :-
    dsp_eout(0,L,!IO), wr(sd+0x97,L,!IO), rd(sd+0x0d,Efb,!IO),
    dsp_s(sd+0x99,Eo0,!IO), dsp_s(sd+0x9b,Ei0,!IO), A0=dsp_c16(Eo0+dsp_i16((Ei0*signed(Efb,1))>>7)), wr(sd+0x99,A0-(A0 /\ 1),!IO),
    dsp_s(sd+0x9a,Eo1,!IO), dsp_s(sd+0x9c,Ei1,!IO), A1=dsp_c16(Eo1+dsp_i16((Ei1*signed(Efb,1))>>7)), wr(sd+0x9a,A1-(A1 /\ 1),!IO).
:- pred dsp_e27(io::di,io::uo) is det.
dsp_e27(!IO) :-
    dsp_s(sd+0x97,L0,!IO), dsp_eout(1,R0,!IO), wr(sd+0x97,0,!IO), wr(sd+0x98,0,!IO), rd(sd+0x6c,Fl,!IO),
    (if (Fl /\ 0x40)\=0 then L=0, R=0 else L=L0, R=R0),
    rd(sn_au,W,!IO), wr(sn_ring+2*(W /\ 1023),L,!IO), wr(sn_ring+2*(W /\ 1023)+1,R,!IO), wr(sn_au,W+1,!IO).
:- pred dsp_e29(io::di,io::uo) is det.
dsp_e29(!IO) :-
    rd(sd+0x6d,Esa,!IO), wr(sd+0x9e,Esa,!IO), rd(sd+0x9f,Eof,!IO),
    (if Eof=0 then rd(sd+0x7d,Edl,!IO), wr(sd+0xa0,(Edl /\ 0x0f)*0x800,!IO) else true),
    rd(sd+0xa0,Len,!IO), wr(sd+0x9f,(if Eof+4>=Len then 0 else Eof+4),!IO),
    dsp_ewrite(0,!IO), rd(sd+0x6c,Fl,!IO), wr(sd+0xa1,Fl,!IO).
:- pred dsp_ewrite(int::in,io::di,io::uo) is det.
dsp_ewrite(Ch,!IO) :-
    rd(sd+0xa1,En,!IO), rd(sd+0x9d,Ptr,!IO), rd(sd+0x99+Ch,E,!IO),
    ( if (En /\ 0x20)=0 then wr(sn_aram+((Ptr+Ch*2) /\ 0xffff),E /\ 0xff,!IO), wr(sn_aram+((Ptr+Ch*2+1) /\ 0xffff),(E>>8) /\ 0xff,!IO) else true ),
    wr(sd+0x99+Ch,0,!IO).
% The chip's samples for the host. The chip makes 32,040 a second (about 533 a frame), the host takes
% 800 a frame, a few after each line; so the host's samples are taken from between the chip's, in
% proportion, stepping two thirds of a chip sample at a time. The reader keeps a little behind the chip
% (it waits for 64 samples before it starts, and steps half a percent slower or faster when it has
% fewer than 48 or more than 128 in hand).
% At sn_au: +0 samples the chip has made, +1 and +2 where the reader is (whole and 65536ths), +3 the
% reader has started, +4 and +5 the last sample given. The chip's last 1024 samples are at sn_ring.
:- pred sn_audio(int::out,int::out,io::di,io::uo) is det.
sn_audio(L,R,!IO) :-
    rd(sn_au,W,!IO), rd(sn_au+1,Pi,!IO), rd(sn_au+2,Pf,!IO), rd(sn_au+3,On,!IO), Avail=(W-Pi) /\ 0xffffffff,
    ( if (On=0,Avail<64 ; Avail<2) then wr(sn_au+3,0,!IO), dsp_s(sn_au+4,L,!IO), dsp_s(sn_au+5,R,!IO)
      else
        % (left far behind, by a pause or a stopped page, it starts again close to the chip)
        Pj=(if Avail>900 then (W-64) /\ 0xffffffff else Pi), Av=(if Avail>900 then 64 else Avail),
        dsp_s(sn_ring+2*(Pj /\ 1023),L0,!IO), dsp_s(sn_ring+2*(Pj /\ 1023)+1,R0,!IO),
        dsp_s(sn_ring+2*((Pj+1) /\ 1023),L1,!IO), dsp_s(sn_ring+2*((Pj+1) /\ 1023)+1,R1,!IO),
        L=L0+(((L1-L0)*Pf)>>16), R=R0+(((R1-R0)*Pf)>>16),
        P1=Pf+43674+(if Av>128 then 218 else if Av<48 then -218 else 0),
        wr(sn_au+1,Pj+(P1>>16),!IO), wr(sn_au+2,P1 /\ 0xffff,!IO), wr(sn_au+3,1,!IO), wr(sn_au+4,L,!IO), wr(sn_au+5,R,!IO) ).
% ---- Super NES: the picture processor's registers, DMA, interrupts and controllers -----------------
% Cells at sv: +0 sprite-table address (in bytes, 0-$3FF), +1 the byte waiting for its pair, +2 the
% address to go back to at the vertical blank, +3 video RAM address (in words), +4 the word read
% ahead, +5 colour number, +6 which half of a colour comes next, +7 the half kept, +8 and +9 the bytes
% kept by the two write-twice mechanisms (scroll, mode 7), +10..17 the four layers' horizontal and
% vertical scroll, +18..23 mode 7's A B C D X Y, +24/+25 mode 7's scroll, +26/+27 the counters as
% last latched, +28/+29 which half of them is read next, +30 latched since asked, +31 sprite range and
% time flags, +32 the first controller's shift register, +33 its strobe, +34 field, +35 the first
% sprite of the line's search, +36 the fixed colour, +37 where in the line the processor's clock balance
% reaches zero (in master clocks), +38 a first frame has been run, +39 clocks HDMA has used; +57 where in the line the refresh pause comes, +58 the line's length, +59 and +60 what is due at the next place in the line and where that is; +40.. eight HDMA channels of two
% cells (still going, transfer this line).
% One line of each layer is at sl: tile layer N at +N*256, sprites at +4*256 (a colour number, 0 for
% nothing, with the priority above it), the six window results at +5*256.. (layers, sprites, colour).
:- func sv = int.   sv = sn+0xa00.
:- func sl = int.   sl = sn+0x1000.
:- pred sn_creg(int::in,int::out,io::di,io::uo) is det.
sn_creg(R,V,!IO) :- rd(sn+0x200+(R /\ 0x3ff),V,!IO).
% The video RAM address as the address-translation setting turns it.
:- func sn_vmap(int,int) = int.
sn_vmap(A,Vm) = R :-
    K=(Vm>>2) /\ 3,
    ( if K=0 then R=A /\ 0x7fff
      else if K=1 then R=(A /\ 0x7f00) \/ ((A /\ 0x1f)<<3) \/ ((A>>5) /\ 7)
      else if K=2 then R=(A /\ 0x7e00) \/ ((A /\ 0x3f)<<3) \/ ((A>>6) /\ 7)
      else R=(A /\ 0x7c00) \/ ((A /\ 0x7f)<<3) \/ ((A>>7) /\ 7) ).
:- func sn_vstep(int) = int.
sn_vstep(Vm) = (if (Vm /\ 3)=0 then 1 else if (Vm /\ 3)=1 then 32 else 128).
:- pred sn_ppu_w(int::in,int::in,io::di,io::uo) is det.
sn_ppu_w(R,V,!IO) :-
    wr(sn+0x100+R,V,!IO),
    ( if R=0x02 then rd(sn+0x103,Hi,!IO), Ad=(V \/ ((Hi /\ 1)<<8))<<1, wr(sv+2,Ad,!IO), wr(sv,Ad,!IO)
      else if R=0x03 then rd(sn+0x102,Lo,!IO), Ad=(Lo \/ ((V /\ 1)<<8))<<1, wr(sv+2,Ad,!IO), wr(sv,Ad,!IO)
      else if R=0x04 then
        rd(sv,A,!IO),
        ( if A>=0x200 then wr(sn_oam+0x200+(A /\ 0x1f),V,!IO)
          else if (A /\ 1)=0 then wr(sv+1,V,!IO)
          else rd(sv+1,L,!IO), wr(sn_oam+A-1,L,!IO), wr(sn_oam+A,V,!IO) ),
        wr(sv,(A+1) /\ 0x3ff,!IO)
      else if R>=0x0d,R=<0x14 then
        rd(sv+8,Old,!IO), K=R-0x0d,
        % (kept whole: the low three bits of a horizontal scroll come from the byte before the last)
        ( if (K /\ 1)=0 then rd(sv+10+K,Cur,!IO), wr(sv+10+K,(V<<8) \/ (Old /\ 0xf8) \/ ((Cur>>8) /\ 7),!IO)
          else wr(sv+10+K,(V<<8) \/ Old,!IO) ),
        wr(sv+8,V,!IO),
        ( if R<0x0f then rd(sv+9,M,!IO), wr(sv+24+(R-0x0d),((V<<8) \/ M) /\ 0x1fff,!IO), wr(sv+9,V,!IO) else true )
      else if R=0x16 then rd(sv+3,A,!IO), A1=(A /\ 0x7f00) \/ V, wr(sv+3,A1,!IO), sn_vlatch(!IO)
      else if R=0x17 then rd(sv+3,A,!IO), A1=(A /\ 0xff) \/ ((V /\ 0x7f)<<8), wr(sv+3,A1,!IO), sn_vlatch(!IO)
      else if R=0x18 then
        rd(sv+3,A,!IO), rd(sn+0x115,Vm,!IO), I=sn_vram+sn_vmap(A,Vm), rd(I,W,!IO), wr(I,(W /\ 0xff00) \/ V,!IO),
        (if (Vm /\ 0x80)=0 then wr(sv+3,(A+sn_vstep(Vm)) /\ 0x7fff,!IO) else true)
      else if R=0x19 then
        rd(sv+3,A,!IO), rd(sn+0x115,Vm,!IO), I=sn_vram+sn_vmap(A,Vm), rd(I,W,!IO), wr(I,(W /\ 0xff) \/ (V<<8),!IO),
        (if (Vm /\ 0x80)\=0 then wr(sv+3,(A+sn_vstep(Vm)) /\ 0x7fff,!IO) else true)
      else if R>=0x1b,R=<0x20 then rd(sv+9,M,!IO), wr(sv+18+(R-0x1b),((V<<8) \/ M) /\ 0xffff,!IO), wr(sv+9,V,!IO)
      else if R=0x21 then wr(sv+5,V,!IO), wr(sv+6,0,!IO)
      else if R=0x22 then
        rd(sv+6,F,!IO),
        ( if F=0 then wr(sv+7,V,!IO), wr(sv+6,1,!IO)
          else rd(sv+7,L,!IO), rd(sv+5,A,!IO), wr(sn_cg+A,(L \/ (V<<8)) /\ 0x7fff,!IO), wr(sv+5,(A+1) /\ 255,!IO), wr(sv+6,0,!IO) )
      else if R=0x32 then
        rd(sv+36,C,!IO), I5=V /\ 31,
        C1=(if (V /\ 0x20)\=0 then (C /\ 0x7fe0) \/ I5 else C), C2=(if (V /\ 0x40)\=0 then (C1 /\ 0x7c1f) \/ (I5<<5) else C1),
        wr(sv+36,(if (V /\ 0x80)\=0 then (C2 /\ 0x3ff) \/ (I5<<10) else C2),!IO)
      else true ).
% Where in the line the processor is, in master clocks from the line's start.
:- pred sn_hpos(int::out,io::di,io::uo) is det.
sn_hpos(H,!IO) :- rd(sv+37,Base,!IO), rd(sn+11,T,!IO), H=int.max(0,Base+signed(T,4)).
% The line and the clock within it, an instruction that has run past the end of its line being in the next.
:- pred sn_vh(int::out,int::out,io::di,io::uo) is det.
sn_vh(V,H,!IO) :- sn_hpos(P,!IO), rd(33,Y,!IO), rd(sv+58,End,!IO), (if End>0,P>=End then V=(Y+1) rem 262, H=P-End else V=Y, H=P).
:- pred sn_vlatch(io::di,io::uo) is det.
sn_vlatch(!IO) :- rd(sv+3,A,!IO), rd(sn+0x115,Vm,!IO), rd(sn_vram+sn_vmap(A,Vm),W,!IO), wr(sv+4,W,!IO).
:- pred sn_ppu_r(int::in,int::out,io::di,io::uo) is det.
sn_ppu_r(R,V,!IO) :-
    ( if R>=0x34,R=<0x36 then
        rd(sv+18,A,!IO), rd(sv+19,B,!IO), P=(signed(A,2)*signed(B>>8,1)) /\ 0xffffff, V=(P>>((R-0x34)*8)) /\ 0xff
      else if R=0x37 then
        % dots are 4 clocks, but for two of 6 late in the line
        sn_vh(Y,Hp,!IO), wr(sv+26,(Hp-(if Hp>=1292 then 2 else 0)-(if Hp>=1310 then 2 else 0))//4,!IO), wr(sv+27,Y,!IO), wr(sv+30,1,!IO), V=0
      else if R=0x38 then
        rd(sv,A,!IO), (if A>=0x200 then rd(sn_oam+0x200+(A /\ 0x1f),V,!IO) else rd(sn_oam+A,V,!IO)), wr(sv,(A+1) /\ 0x3ff,!IO)
      else if R=0x39 then
        rd(sv+4,W,!IO), rd(sn+0x115,Vm,!IO), V=W /\ 0xff,
        (if (Vm /\ 0x80)=0 then sn_vlatch(!IO), rd(sv+3,A,!IO), wr(sv+3,(A+sn_vstep(Vm)) /\ 0x7fff,!IO) else true)
      else if R=0x3a then
        rd(sv+4,W,!IO), rd(sn+0x115,Vm,!IO), V=W>>8,
        (if (Vm /\ 0x80)\=0 then sn_vlatch(!IO), rd(sv+3,A,!IO), wr(sv+3,(A+sn_vstep(Vm)) /\ 0x7fff,!IO) else true)
      else if R=0x3b then
        rd(sv+6,F,!IO), rd(sv+5,A,!IO), rd(sn_cg+A,C,!IO),
        ( if F=0 then V=C /\ 0xff, wr(sv+6,1,!IO) else V=C>>8, wr(sv+6,0,!IO), wr(sv+5,(A+1) /\ 255,!IO) )
      else if R=0x3c then rd(sv+28,F,!IO), rd(sv+26,H,!IO), wr(sv+28,1-F,!IO), V=(if F=0 then H /\ 0xff else H>>8)
      else if R=0x3d then rd(sv+29,F,!IO), rd(sv+27,Y,!IO), wr(sv+29,1-F,!IO), V=(if F=0 then Y /\ 0xff else Y>>8)
      else if R=0x3e then rd(sv+31,Fl,!IO), V=(Fl /\ 0xc0) \/ 1
      else if R=0x3f then rd(sv+30,L,!IO), rd(sv+34,Fd,!IO), wr(sv+30,0,!IO), wr(sv+28,0,!IO), wr(sv+29,0,!IO), V=(Fd<<7) \/ (L<<6) \/ 3
      else V=0 ).
% DMA: channels started together run one after another. A channel moves its count of bytes between
% an address in memory and one or more of the registers at $21xx, by one of eight patterns.
:- func sn_dma_off(int,int) = int.
sn_dma_off(Mode,I) =
    ( if Mode=0 then 0 else if Mode=1 then I /\ 1 else if (Mode=2 ; Mode=6) then 0 else if (Mode=3 ; Mode=7) then (I>>1) /\ 1
      else if Mode=4 then I /\ 3 else I /\ 1 ).
:- func sn_dma_len(int) = int.
sn_dma_len(Mode) = (if Mode=0 then 1 else if (Mode=1 ; Mode=2 ; Mode=6) then 2 else 4).
:- pred sn_dma(int::in,int::in,io::di,io::uo) is det.
sn_dma(Ch,Mask,!IO) :-
    ( if Ch<8 then
        % the processor waits while a transfer runs: 18 clocks to begin with, 8 for each channel and 8 for each byte
        (if Ch=0,Mask\=0 then rd(sn+11,Tb,!IO), wr(sn+11,Tb+18,!IO) else true),
        ( if ((Mask>>Ch) /\ 1)=1 then
            B=sn+0x200+0x300+Ch*16, rd(B,Ctl,!IO), rd(B+1,Port,!IO), rd(B+2,AL,!IO), rd(B+3,AH,!IO), rd(B+4,Bank,!IO), rd(B+5,NL,!IO), rd(B+6,NH,!IO),
            N0=NL \/ (NH<<8), N=(if N0=0 then 0x10000 else N0), rd(sn+11,Tc,!IO), wr(sn+11,Tc+8,!IO), sn_dma_go(0,N,Ctl,Port,AL \/ (AH<<8),Bank,A1,!IO),
            wr(B+2,A1 /\ 0xff,!IO), wr(B+3,A1>>8,!IO), wr(B+5,0,!IO), wr(B+6,0,!IO)
          else true ),
        sn_dma(Ch+1,Mask,!IO)
      else true ).
:- pred sn_dma_go(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sn_dma_go(I,N,Ctl,Port,A,Bank,A1,!IO) :-
    ( if I<N then
        Reg=0x2100+((Port+sn_dma_off(Ctl /\ 7,I)) /\ 0xff),
        ( if (Ctl /\ 0x80)=0 then sn_rb0((Bank<<16) \/ A,V,!IO), sn_io_w(Reg,V,!IO) else sn_io_r(Reg,V,!IO), sn_wb0((Bank<<16) \/ A,V,!IO) ),
        sn_tick(8,!IO),
        sn_dma_go(I+1,N,Ctl,Port,(if (Ctl /\ 8)\=0 then A else if (Ctl /\ 0x10)\=0 then (A-1) /\ 0xffff else (A+1) /\ 0xffff),Bank,A1,!IO)
      else A1=A ).
% What HDMA takes from the processor: 18 clocks on a line where any channel is still running, 8 for each
% byte written, 8 for a channel's count of lines (16 more when it fetches the address of its data; at
% the table's end 16 or 8 more for that, by whether a later channel is still running). The work is
% done first and the time set afterwards.
:- pred sn_hdma_timed(int::in,io::di,io::uo) is det.
sn_hdma_timed(Init,!IO) :-
    sn_creg(0x20c,En,!IO), rd(sn+11,T0,!IO), wr(sv+39,0,!IO),
    ( if Init=1 then (if En\=0 then wr(sv+39,18,!IO) else true), sn_hdma_init(0,!IO)
      else sn_hdma_any(0,En,Any,!IO), (if Any=1 then wr(sv+39,18,!IO), sn_hdma_line(0,!IO) else true) ),
    rd(sv+39,Co,!IO), (if Co>0 then wr(sn+11,(signed(T0,4)+Co) /\ 0xffffffff,!IO) else true).
:- pred sn_hdma_any(int::in,int::in,int::out,io::di,io::uo) is det.      % is a channel from Ch up still running
sn_hdma_any(Ch,En,Any,!IO) :-
    ( if Ch<8 then rd(sv+40+Ch*2,On,!IO), (if ((En>>Ch) /\ 1)=1,On=1 then Any=1 else sn_hdma_any(Ch+1,En,Any,!IO)) else Any=0 ).
:- pred sn_hdma_cost(int::in,io::di,io::uo) is det.
sn_hdma_cost(N,!IO) :- rd(sv+39,Co,!IO), wr(sv+39,Co+N,!IO).
% HDMA: a channel follows a table, an entry of which is a count of lines (bit 7: write on every one
% of them) and the bytes to write (or, in the indirect form, where they are); a count of 0 ends it.
:- pred sn_hdma_init(int::in,io::di,io::uo) is det.
sn_hdma_init(Ch,!IO) :-
    ( if Ch<8 then sn_creg(0x20c,En,!IO),
        % every channel starts the picture able to run; one switched on later carries on from whatever its
        % registers hold
        wr(sv+40+Ch*2,1,!IO), wr(sv+41+Ch*2,0,!IO),
        ( if ((En>>Ch) /\ 1)=1 then
            B=sn+0x200+0x300+Ch*16, rd(B+2,AL,!IO), rd(B+3,AH,!IO), wr(B+8,AL,!IO), wr(B+9,AH,!IO), sn_hdma_load(Ch,!IO)
          else true ),
        sn_hdma_init(Ch+1,!IO)
      else true ).
:- pred sn_hdma_byte(int::in,int::out,io::di,io::uo) is det.
sn_hdma_byte(Ch,V,!IO) :-
    B=sn+0x200+0x300+Ch*16, rd(B+8,AL,!IO), rd(B+9,AH,!IO), rd(B+4,Bank,!IO), A=AL \/ (AH<<8),
    sn_rb((Bank<<16) \/ A,V,!IO), wr(B+8,(A+1) /\ 0xff,!IO), wr(B+9,((A+1)>>8) /\ 0xff,!IO).
:- pred sn_hdma_load(int::in,io::di,io::uo) is det.
sn_hdma_load(Ch,!IO) :-
    B=sn+0x200+0x300+Ch*16, sn_hdma_byte(Ch,Cnt,!IO), wr(B+10,Cnt,!IO), rd(B,Ctl,!IO), sn_hdma_cost(8,!IO),
    wr(sv+40+Ch*2,(if Cnt=0 then 0 else 1),!IO), wr(sv+41+Ch*2,1,!IO),
    ( if (Ctl /\ 0x40)\=0 then
        ( if Cnt\=0 then sn_hdma_byte(Ch,L,!IO), sn_hdma_byte(Ch,H,!IO), wr(B+5,L,!IO), wr(B+6,H,!IO), sn_hdma_cost(16,!IO)
          else sn_creg(0x20c,En,!IO), sn_hdma_any(Ch+1,En,Any,!IO), sn_hdma_cost((if Any=1 then 16 else 8),!IO) )
      else true ).
:- pred sn_hdma_line(int::in,io::di,io::uo) is det.
sn_hdma_line(Ch,!IO) :-
    ( if Ch<8 then sn_creg(0x20c,En,!IO), rd(sv+40+Ch*2,On,!IO),
        ( if ((En>>Ch) /\ 1)=1,On=1 then
            B=sn+0x200+0x300+Ch*16, rd(B,Ctl,!IO), rd(B+1,Port,!IO), rd(sv+41+Ch*2,Do,!IO),
            (if Do=1 then sn_hdma_put(Ch,0,sn_dma_len(Ctl /\ 7),Ctl,Port,!IO) else true),
            rd(B+10,Cnt,!IO), C1=(Cnt-1) /\ 0xff, wr(B+10,C1,!IO), wr(sv+41+Ch*2,(C1>>7) /\ 1,!IO),
            (if (C1 /\ 0x7f)=0 then sn_hdma_load(Ch,!IO) else sn_hdma_cost(8,!IO))
          else true ),
        sn_hdma_line(Ch+1,!IO)
      else true ).
:- pred sn_hdma_put(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_hdma_put(Ch,I,N,Ctl,Port,!IO) :-
    ( if I<N then
        B=sn+0x200+0x300+Ch*16,
        ( if (Ctl /\ 0x40)\=0 then
            rd(B+5,L,!IO), rd(B+6,H,!IO), rd(B+7,Bank,!IO), A=L \/ (H<<8), sn_rb((Bank<<16) \/ A,V,!IO), wr(B+5,(A+1) /\ 0xff,!IO), wr(B+6,((A+1)>>8) /\ 0xff,!IO)
          else sn_hdma_byte(Ch,V,!IO) ),
        sn_hdma_cost(8,!IO),
        sn_io_w(0x2100+((Port+sn_dma_off(Ctl /\ 7,I)) /\ 0xff),V,!IO), sn_hdma_put(Ch,I+1,N,Ctl,Port,!IO)
      else true ).
% The first controller as the console reads it, first bit out at the top: B Y Select Start Up Down
% Left Right A X L R. The host's B is the pad's B (the bottom button), its C the pad's A, its A the
% pad's Y and its X the pad's X, so the keys Z X C in a row are Y B A as the pad has them.
:- func sn_pad(int) = int.
sn_pad(P) = (((P>>4) /\ 1)<<15) \/ (((P>>6) /\ 1)<<14) \/ (((P>>13) /\ 1)<<13) \/ (((P>>7) /\ 1)<<12) \/ ((P /\ 1)<<11) \/ (((P>>1) /\ 1)<<10) \/ (((P>>2) /\ 1)<<9) \/ (((P>>3) /\ 1)<<8)
            \/ (((P>>5) /\ 1)<<7) \/ (((P>>8) /\ 1)<<6) \/ (((P>>11) /\ 1)<<5) \/ (((P>>12) /\ 1)<<4).
% One line of the frame's 262. Line 0 is not shown; lines 1 to 224 are the picture; the vertical blank
% starts at 225. A line is 1364 master clocks (line 240 of every other frame is 1360). Within it: the
% vertical-blank interrupt is raised 12 clocks into line 225; HDMA's tables are begun 20 clocks into
% line 0; the picture line is made from the registers as they stand 512 clocks in; at 538 or 534 (in
% turn, line by line) the processor stops for 40 clocks while the work RAM is refreshed; at 1106 HDMA
% writes for the next line; and the timer's interrupt comes at the dot it names. The controllers are
% read into their registers at line 227.
:- pred sn_scanline(int::in,io::di,io::uo) is det.
sn_scanline(Y,!IO) :-
    sn_creg(0x200,En,!IO), wr(sv+37,0,!IO), rd(sv+34,Fd0,!IO), sn_blank_line(Vb,!IO),
    ( if Y=0 then Fd=1-Fd0, wr(sv+34,Fd,!IO), wr(sn+21,0,!IO), wr(sv+31,0,!IO)
      else if Y=Vb then
        Fd=Fd0, wr(sn+21,1,!IO), rd(sn+0x100,Ini,!IO), (if (Ini /\ 0x80)=0 then rd(sv+2,Oa,!IO), wr(sv,Oa,!IO) else true)
      else if Y=Vb+2 then
        Fd=Fd0,
        ( if (En /\ 1)\=0 then rd(30,Pad,!IO), J=sn_pad(Pad), wr(sn+0x200+0x218,J /\ 0xff,!IO), wr(sn+0x200+0x219,J>>8,!IO), clear(sn+0x200+0x21a,sn+0x200+0x220,!IO), wr(sv+32,0xffff,!IO) else true )
      else Fd=Fd0 ),
    End=(if Y=240,Fd=1 then 1360 else 1364), wr(sv+58,End,!IO),
    rd(sv+57,Rp0,!IO), Rp=(if Rp0=0 then 538 else if End=1360 then Rp0 else 1072-Rp0), wr(sv+57,Rp,!IO),
    sn_creg(0x207,HL,!IO), sn_creg(0x208,HH,!IO), sn_creg(0x209,VL,!IO), sn_creg(0x20a,VH,!IO), Ht=(HL \/ (HH<<8)) /\ 0x1ff, Vt=(VL \/ (VH<<8)) /\ 0x1ff,
    Hp=Ht*4+14-(if Ht=0 then 4 else 0)+(if Ht>322 then 2 else 0)+(if Ht>326 then 2 else 0),
    Irq=( if (En /\ 0x10)\=0,((En /\ 0x20)=0 ; Y=Vt),Ht<340 then int.min(End-4,Hp) else if (En /\ 0x30)=0x20,Y=Vt then 10 else 0 ),
    (if Y=Vb,(En /\ 0x80)\=0 then sn_to(12,Irq,!IO), wr(sn+12,1,!IO) else true),
    (if Y=0 then sn_at(20,4,Irq,!IO) else true),
    (if Y>=1,Y<Vb then sn_at(512,1,Irq,!IO) else true),
    sn_at(Rp,2,Irq,!IO),
    (if Y<Vb then sn_at(1106,3,Irq,!IO) else true),
    sn_at(End,5,Irq,!IO).
% Run up to a place in the line where something is due; it is done on the clock that reaches the place,
% or here if no clock did (the processor being stopped, or held by a transfer).
:- pred sn_at(int::in,int::in,int::in,io::di,io::uo) is det.
sn_at(P,Ev,Irq,!IO) :- wr(sv+59,Ev,!IO), wr(sv+60,P,!IO), sn_to(P,Irq,!IO), rd(sv+59,Left,!IO), (if Left\=0 then wr(sv+59,0,!IO), sn_event(Left,!IO) else true).
% Run the processor up to a place in the line, raising the timer's interrupt on the way if its place is passed.
:- pred sn_to(int::in,int::in,io::di,io::uo) is det.
sn_to(P,Irq,!IO) :- rd(sv+37,B,!IO), (if Irq>B,Irq=<P then sn_goto(Irq,!IO), wr(sn+13,1,!IO) else true), sn_goto(P,!IO).
:- pred sn_goto(int::in,io::di,io::uo) is det.
sn_goto(P,!IO) :-
    rd(sv+37,B,!IO), rd(sn+11,T,!IO), rd(sm+10,SmL,!IO), wr(sn+11,(signed(T,4)-(P-B)) /\ 0xffffffff,!IO), wr(sm+10,(signed(SmL,4)-(P-B)) /\ 0xffffffff,!IO),
    wr(sv+37,P,!IO), sn_run(!IO).

% ---- the DSP-1 ------------------------------------------------------------------------
% A mathematics chip on some Super NES cartridges (the header's kind of cartridge says so): a command
% byte, its parameters as words, then its results, all through one data register; a status register
% says it is ready. It works in 16-bit fractions, so every result is cut to 16 bits at the same places
% as in the chip. Its tables are the sine, a first guess at a reciprocal, square roots and powers of two,
% made here from what they are. State at dp1: +0 where the chip answers (0: there is none), +1 the command,
% +2 a command is awaited, +3 parameter bytes to come, +4 parameter bytes had, +5 result bytes to come,
% +6 result bytes read; +0x10 parameter bytes, +0x20 result bytes, +0x40 what the projection command set
% up, +0x60 the three matrices, +0x100 the sine table.
:- func dp1 = int.
dp1 = 0x49800.
:- func ds(int) = int.
ds(V) = ((V /\ 0xffff) `xor` 0x8000) - 0x8000.
:- func dm(int,int) = int.
dm(A,B) = (A*B)>>15.
:- func dms(int,int) = int.
dms(A,B) = ds((A*B)>>15).
% 32768 times the sine of I/256 of a turn (0 to 64), by its series in thirtieths.
:- func dp_series(int,int,int,int) = int.
dp_series(N,T,X2,Acc) = R :-
    ( if N>12 then R=Acc
      else
        T1=(if T>=0 then 0-(((T*X2)>>30)//(N*(N+1))) else ((((0-T)*X2)>>30)//(N*(N+1)))),
        R=dp_series(N+2,T1,X2,Acc+T1) ).
:- func dp_quarter(int) = int.
dp_quarter(I) = int.min(32767,(dp_series(2,X,(X*X)>>30,X)+8)>>15) :- X=(I*1727108826179)>>16.
:- func dp_sine(int) = int.
dp_sine(I) = (if I=<64 then dp_quarter(I) else if I<128 then dp_quarter(128-I) else 0-dp_sine(I-128)).
:- pred dp_tables(int::in,io::di,io::uo) is det.
dp_tables(I,!IO) :- ( if I<192 then wr(dp1+0x100+I,dp_sine(I) /\ 0xffff,!IO), dp_tables(I+1,!IO) else true ).
:- pred dp_st(int::in,int::out,io::di,io::uo) is det.
dp_st(I,V,!IO) :- rd(dp1+0x100+I,W,!IO), V=ds(W).
:- pred dp_sin(int::in,int::out,io::di,io::uo) is det.
dp_sin(A,S,!IO) :-
    ( if A<0 then (if A = -32768 then S=0 else dp_sin(0-A,S0,!IO), S=0-S0)
      else dp_st(A>>8,P,!IO), dp_st(0x40+(A>>8),Q,!IO), S=ds(int.min(32767,P+dm(((A /\ 255)*355)//113,Q))) ).
:- pred dp_cos(int::in,int::out,io::di,io::uo) is det.
dp_cos(A0,S,!IO) :-
    ( if A0 = -32768 then S = -32768
      else A=(if A0<0 then 0-A0 else A0), dp_st(0x40+(A>>8),P,!IO), dp_st(A>>8,Q,!IO), V=P-dm(((A /\ 255)*355)//113,Q), S=ds(if V < -32768 then -32767 else V) ).
% How many places a 15-bit number can be moved up.
:- func dp_room(int) = int.
dp_room(N) = (if N=0 then 15 else dp_room1(N,0)).
:- func dp_room1(int,int) = int.
dp_room1(N,E) = (if N>=0x4000 then E else dp_room1(N<<1,E+1)).
:- func dp_pow(int) = int.      % 32768 halved E times, as the chip's table has it
dp_pow(E) = (if E=0 then 32767 else if E<16 then 32768>>E else 0).
:- pred dp_norm(int::in,int::in,int::out,int::out) is det.
dp_norm(M0,E0,C,E) :- M=ds(M0), K=dp_room(if M<0 then -1-M else M), C=(if K>0 then ds(M<<K) else M), E=ds(E0-K).
:- pred dp_norm2(int::in,int::out,int::out) is det.
dp_norm2(P,C,E) :-
    N=P /\ 0x7fff, M=ds(P>>15), K=dp_room(if M<0 then -1-M else M),
    ( if K=0 then C=M, E=0
      else if K<15 then C=ds(ds(M<<K)+((N*(if K=4 then 1 else 1<<K))>>15)), E=K      % (the chip's table has a 1 for 2 to the fourth)
      else
        K2=K+dp_room(if M<0 then 0x7fff-N else N), C0=ds(M<<15),
        C=(if K2>15 then ds(N<<(K2-15)) else ds(C0+N)), E=K2 ).
:- func dp_trunc(int,int) = int.
dp_trunc(C,E) = (if E>0 then (if C>0 then 32767 else if C<0 then -32767 else C) else if E<0 then dms(C,dp_pow(0-E)) else C).
:- func dp_shift(int,int) = int.
dp_shift(C,E) = dms(C,(if E=11 then 1 else dp_pow(E))).      % (read from the same side of the table as the 1 for 2 to the fourth)
:- pred dp_inv(int::in,int::in,int::out,int::out) is det.
dp_inv(C0,E0,Ic,Ie) :-
    ( if C0=0 then Ic=0x7fff, Ie=0x2f
      else
        Sg=(if C0<0 then -1 else 1), C1=(if C0 < -32767 then 32767 else if C0<0 then 0-C0 else C0), K=dp_room(C1), C=C1<<K, E1=E0-K,
        ( if C=0x4000 then Ic=(if Sg=1 then 0x7fff else -0x4000), E=(if Sg=1 then E1 else E1-1)
          else
            I=(C-0x4000)>>7, D=0x4000+I*128, G0=int.min(32767,(0x20000000+D//2)//D), G1=dp_newton(G0,C), G2=dp_newton(G1,C), Ic=ds(G2*Sg), E=E1 ),
        Ie=ds(1-E) ).
:- func dp_newton(int,int) = int.
dp_newton(I,C) = ds((I+(((0-I)*((C*I)>>15))>>15))<<1).
:- pred dp_par(int::in,int::out,io::di,io::uo) is det.
dp_par(N,V,!IO) :- rd(dp1+0x10+N*2,L,!IO), rd(dp1+0x11+N*2,H,!IO), V=ds(L \/ (H<<8)).
:- pred dp_out(int::in,int::in,io::di,io::uo) is det.
dp_out(N,V,!IO) :- wr(dp1+0x20+N*2,V /\ 255,!IO), wr(dp1+0x21+N*2,(V>>8) /\ 255,!IO).
:- pred dp_v(int::in,int::out,io::di,io::uo) is det.
dp_v(N,V,!IO) :- rd(dp1+0x40+N,W,!IO), V=ds(W).
:- pred dp_vw(int::in,int::in,io::di,io::uo) is det.
dp_vw(N,V,!IO) :- wr(dp1+0x40+N,V /\ 0xffff,!IO).
:- pred dp_mat(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
dp_mat(M,R,C,V,!IO) :- rd(dp1+0x60+M*9+R*3+C,W,!IO), V=ds(W).
:- pred dp_mw(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dp_mw(M,R,C,V,!IO) :- wr(dp1+0x60+M*9+R*3+C,V /\ 0xffff,!IO).
% How many parameter words a command takes (-1: no such command), and the command it does the work of.
:- func dp_words(int) = int.
dp_words(C) = N :-
    L=C /\ 15, H=C>>4,
    ( if C>=0x40 then N = -1
      else if L=0 then N=2
      else if L=4 then (if H=0 then N=2 else if H=1 then N=6 else if H=2 then N=2 else N=6)
      else if L=8 then N=(if (H=0 ; H=2) then 3 else 4)
      else if L=0xc then N=(if (H=0 ; H=2) then 3 else 6)
      else if L=2 then N=7
      else if L=0xa then N=1
      else if (L=6 ; L=0xd ; L=3 ; L=0xb) then N=3
      else if L=0xe then N=2
      else if (L=1 ; L=5) then N=4
      else if L=9 then N=3
      else N=1 ).
:- pred dp_r(int::in,int::out,io::di,io::uo) is det.
dp_r(Status,V,!IO) :-
    rd(dp1+5,N,!IO),
    ( if (Status=1 ; N=0) then V=0x80
      else
        rd(dp1+6,I,!IO), rd(dp1+1,Cmd,!IO),
        (if I<16 then rd(dp1+0x20+I,V,!IO) else V=0),
        wr(dp1+6,I+1,!IO), wr(dp1+5,N-1,!IO), wr(dp1+2,1,!IO),
        ( if N=1,(Cmd /\ 15)=0xa then dp_raster(!IO) else true ) ).
:- pred dp_w(int::in,io::di,io::uo) is det.
dp_w(B,!IO) :-
    rd(dp1+1,Cmd,!IO), rd(dp1+2,Wait,!IO), rd(dp1+5,No,!IO),
    ( if (Cmd /\ 15)=0xa,No>0 then wr(dp1+5,No-1,!IO), rd(dp1+6,I,!IO), wr(dp1+6,I+1,!IO)
      else if Wait=1 then
        N=dp_words(B),
        ( if N<0 then true else wr(dp1+1,B,!IO), wr(dp1+2,0,!IO), wr(dp1+3,N*2,!IO), wr(dp1+4,0,!IO) )
      else
        rd(dp1+3,Left,!IO), rd(dp1+4,I,!IO), wr(dp1+0x10+I,B,!IO), wr(dp1+4,I+1,!IO), wr(dp1+3,Left-1,!IO),
        ( if Left=1 then wr(dp1+2,1,!IO), wr(dp1+6,0,!IO), dp_do(Cmd,No1,!IO), wr(dp1+5,No1,!IO) else true ) ).
% Carry a command out: its result bytes.
:- pred dp_do(int::in,int::out,io::di,io::uo) is det.
dp_do(Cmd,No,!IO) :-
    L=Cmd /\ 15, H=Cmd>>4, dp_par(0,A,!IO), dp_par(1,B,!IO), dp_par(2,C,!IO), dp_par(3,D,!IO),
    ( if (Cmd=0 ; Cmd=0x20) then dp_out(0,dm(A,B)+(if Cmd=0 then 0 else 1),!IO), No=2
      else if L=0 then dp_inv(A,B,Ic,Ie), dp_out(0,Ic,!IO), dp_out(1,Ie,!IO), No=4
      else if (Cmd=4 ; Cmd=0x24) then dp_sin(A,S,!IO), dp_cos(A,Co,!IO), dp_out(0,dm(S,B),!IO), dp_out(1,dm(Co,B),!IO), No=4
      else if L=4 then dp_gyrate(!IO), No=6
      else if Cmd=8 then V=(A*A+B*B+C*C)*2, dp_out(0,V,!IO), dp_out(1,V>>16,!IO), No=4
      else if (Cmd=0x18 ; Cmd=0x38) then dp_out(0,((A*A+B*B+C*C-D*D)>>15)+(if Cmd=0x18 then 0 else 1),!IO), No=2
      else if Cmd=0x28 then dp_length(A*A+B*B+C*C,V), dp_out(0,V,!IO), No=2
      else if (Cmd=0x0c ; Cmd=0x2c) then
        dp_sin(A,S,!IO), dp_cos(A,Co,!IO), dp_out(0,dm(C,S)+dm(B,Co),!IO), dp_out(1,dm(C,Co)-dm(B,S),!IO), No=4
      else if L=0xc then dp_polar(!IO), No=6
      else if L=2 then dp_parameter(!IO), No=8
      else if L=0xa then wr(dp1+0x50,A /\ 0xffff,!IO), dp_raster(!IO), rd(dp1+5,No,!IO)
      else if L=6 then dp_project(A,B,C,!IO), No=6
      else if L=0xe then dp_target(A,B,!IO), No=4
      else if (L=1 ; L=5) then dp_attitude((if (Cmd=0x11 ; Cmd=0x15) then 1 else if (Cmd=0x21 ; Cmd=0x25) then 2 else 0),A,B,C,D,!IO), No=0
      else if (L=0xd ; L=9) then
        M=(if H=1 then 1 else if H=2 then 2 else 0),
        dp_row(M,0,A,B,C,!IO), dp_row(M,1,A,B,C,!IO), dp_row(M,2,A,B,C,!IO), No=6
      else if L=3 then
        M=(if H=1 then 1 else if H=2 then 2 else 0),
        dp_column(M,0,A,B,C,!IO), dp_column(M,1,A,B,C,!IO), dp_column(M,2,A,B,C,!IO), No=6
      else if L=0xb then
        M=(if H=1 then 1 else if H=2 then 2 else 0),
        dp_mat(M,0,0,X,!IO), dp_mat(M,0,1,Y,!IO), dp_mat(M,0,2,Z,!IO), dp_out(0,(A*X+B*Y+C*Z)>>15,!IO), No=2
      else if (Cmd=0x0f ; Cmd=7) then dp_out(0,0,!IO), No=2
      else if (Cmd=0x2f ; Cmd=0x27) then dp_out(0,0x100,!IO), No=2
      else No=2048 ).      % (the chip's own tables read out: not kept here, so nothing)
:- pred dp_row(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dp_row(M,R,A,B,C,!IO) :- dp_mat(M,R,0,X,!IO), dp_mat(M,R,1,Y,!IO), dp_mat(M,R,2,Z,!IO), dp_out(R,dm(A,X)+dm(B,Y)+dm(C,Z),!IO).
:- pred dp_column(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dp_column(M,N,A,B,C,!IO) :- dp_mat(M,0,N,X,!IO), dp_mat(M,1,N,Y,!IO), dp_mat(M,2,N,Z,!IO), dp_out(N,dm(A,X)+dm(B,Y)+dm(C,Z),!IO).
% The length of a vector, from the sum of its squares: between neighbours in a table of roots.
:- pred dp_length(int::in,int::out) is det.
dp_length(Sum,V) :-
    ( if Sum=0 then V=0
      else
        dp_norm2(Sum,C0,E), C=(if (E /\ 1)=1 then dms(C0,0x4000) else C0), P=dm(C,0x40),
        N1=dp_root(P), N2=dp_root(P+1), V=ds(((N2-N1)*(C /\ 0x1ff))>>9+N1)>>(E>>1) ).
:- func dp_root(int) = int.
dp_root(I) = dp_isqrt(((32767*32767*I)>>6)+300,0,0x8000).      % (32767 times the root of I/64; within a two-hundredth of a whole number the table has it rounded up)
:- func dp_isqrt(int,int,int) = int.
dp_isqrt(N,R,Bit) = (if Bit=0 then R else if (R+Bit)*(R+Bit)=<N then dp_isqrt(N,R+Bit,Bit>>1) else dp_isqrt(N,R,Bit>>1)).
:- pred dp_polar(io::di,io::uo) is det.
dp_polar(!IO) :-
    dp_par(0,Az,!IO), dp_par(1,Ay,!IO), dp_par(2,Ax,!IO), dp_par(3,X0,!IO), dp_par(4,Y0,!IO), dp_par(5,Z0,!IO),
    dp_sin(Az,S1,!IO), dp_cos(Az,C1,!IO), X1=ds(dm(Y0,S1)+dm(X0,C1)), Y1=ds(dm(Y0,C1)-dm(X0,S1)),
    dp_sin(Ay,S2,!IO), dp_cos(Ay,C2,!IO), Z2=ds(dm(X1,S2)+dm(Z0,C2)), X2=ds(dm(X1,C2)-dm(Z0,S2)),
    dp_sin(Ax,S3,!IO), dp_cos(Ax,C3,!IO), Y3=dm(Z2,S3)+dm(Y1,C3), Z3=dm(Z2,C3)-dm(Y1,S3),
    dp_out(0,X2,!IO), dp_out(1,Y3,!IO), dp_out(2,Z3,!IO).
:- pred dp_attitude(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
dp_attitude(M,S0,Az,Ay,Ax,!IO) :-
    S=S0>>1, dp_sin(Az,Sz,!IO), dp_cos(Az,Cz,!IO), dp_sin(Ay,Sy,!IO), dp_cos(Ay,Cy,!IO), dp_sin(Ax,Sx,!IO), dp_cos(Ax,Cx,!IO),
    Mz=dm(S,Cz), Nz=dm(S,Sz),
    dp_mw(M,0,0,dm(Mz,Cy),!IO), dp_mw(M,0,1,0-dm(Nz,Cy),!IO), dp_mw(M,0,2,dm(S,Sy),!IO),
    dp_mw(M,1,0,dm(Nz,Cx)+dm(dm(Mz,Sx),Sy),!IO), dp_mw(M,1,1,dm(Mz,Cx)-dm(dm(Nz,Sx),Sy),!IO), dp_mw(M,1,2,0-dm(dm(S,Sx),Cy),!IO),
    dp_mw(M,2,0,dm(Nz,Sx)-dm(dm(Mz,Cx),Sy),!IO), dp_mw(M,2,1,dm(Mz,Sx)+dm(dm(Nz,Cx),Sy),!IO), dp_mw(M,2,2,dm(dm(S,Cx),Cy),!IO).
:- pred dp_gyrate(io::di,io::uo) is det.
dp_gyrate(!IO) :-
    dp_par(0,Zr,!IO), dp_par(1,Xr,!IO), dp_par(2,Yr,!IO), dp_par(3,U,!IO), dp_par(4,F,!IO), dp_par(5,L,!IO),
    dp_cos(Xr,Cx,!IO), dp_sin(Xr,Sx,!IO), dp_sin(Yr,Sy,!IO), dp_cos(Yr,Cy,!IO), dp_inv(Cx,0,Cs,Es),
    dp_norm2(U*Cy-F*Sy,C1,E1), dp_norm(dm(C1,Cs),Es-E1,C2,E2), dp_out(0,Zr+dp_trunc(C2,E2),!IO),
    dp_out(1,Xr+dm(U,Sy)+dm(F,Cy),!IO),
    dp_norm2(U*Cy+F*Sy,C3,E3), dp_norm(Sx,Es-E3,Cn,E4), T=dms(Cs,Cn), dp_norm(0-dm(C3,T),E4,C4,E5), dp_out(2,Yr+dp_trunc(C4,E5)+L,!IO).
% The projection: where the eye is, how far the screen, its two angles. What it leaves for the commands
% after it: +0 sine and +1 cosine of the azimuth, +2/+3 of the zenith; +4..6 the screen's normal; +7/+8
% the centre; +9..11 the screen's place; +12/+13 and +14 its distance; +15 and +17 the eye's height (+16
% is the raster's line number); +18..21 two secants; +23 the vertical offset.
:- pred dp_parameter(io::di,io::uo) is det.
dp_parameter(!IO) :-
    dp_par(0,Fx,!IO), dp_par(1,Fy,!IO), dp_par(2,Fz,!IO), dp_par(3,Lfe,!IO), dp_par(4,Les,!IO), dp_par(5,Aas,!IO), dp_par(6,Azs,!IO),
    dp_sin(Aas,Sa,!IO), dp_cos(Aas,Ca,!IO), dp_sin(Azs,Sz,!IO), dp_cos(Azs,Cz,!IO),
    Nx=dms(Sz,0-Sa), Ny=dms(Sz,Ca), Nz=dms(Cz,0x7fff),
    X0=ds(Fx+dms(Lfe,Nx)), Y0=ds(Fy+dms(Lfe,Ny)), Zc=ds(Fz+dms(Lfe,Nz)),
    Gx=ds(X0-dms(Les,Nx)), Gy=ds(Y0-dms(Les,Ny)), Gz=ds(Zc-dms(Les,Nz)),
    dp_norm(Les,0,Cl,El), dp_norm(Zc,0,C1,E1),
    Max0=dp_max_zenith(0-E1), 
    ( if Azs<0 then Max=0-Max0, Azc=int.max(Azs,Max+1) else Max=Max0, Azc=int.min(Azs,Max) ),
    dp_sin(Azc,Sc,!IO), dp_cos(Azc,Cc0,!IO),
    dp_inv(Cc0,0,S1c,S1e), dp_norm(dm(C1,S1c),E1,C2,E2), C3=dms(dp_trunc(C2,ds(E2+S1e)),Sc),
    Xc=ds(X0+dm(C3,Sa)), Yc=ds(Y0-dm(C3,Ca)),
    ( if (Azs\=Azc ; Azs=Max) then
        Az2=(if Azs = -32768 then -32767 else Azs), C4a=ds(Az2-Max), C4=(if C4a>=0 then C4a-1 else C4a),
        Aux=ds(-1-(C4<<2)), C5=dms(Aux,5292), C6=ds(dm(C5,Aux)+25736), Vof=ds(0-dm(dm(C6,Aux),Les)),
        C7=dms(Aux,Aux), Aux2=ds(dm(C7,2598)+10106), Cc=ds(Cc0+dm(dm(C7,Aux2),Cc0))
      else Vof=0, Cc=Cc0 ),
    Vo=dms(Les,Cc),
    dp_inv(Sc,0,Cs,Es), dp_norm(Vo,Es,C8,E8), dp_norm(dm(C8,Cs),E8,C9,E9),
    ( if C9 = -32768 then Ca9=C9>>1, Ea9=E9+1 else Ca9=C9, Ea9=E9 ),
    Vva=dp_trunc(ds(0-Ca9),Ea9), dp_inv(Cc,0,S2c,S2e),
    dp_vw(0,Sa,!IO), dp_vw(1,Ca,!IO), dp_vw(2,Sz,!IO), dp_vw(3,Cz,!IO), dp_vw(4,Nx,!IO), dp_vw(5,Ny,!IO), dp_vw(6,Nz,!IO),
    dp_vw(7,Xc,!IO), dp_vw(8,Yc,!IO), dp_vw(9,Gx,!IO), dp_vw(10,Gy,!IO), dp_vw(11,Gz,!IO), dp_vw(12,Cl,!IO), dp_vw(13,El,!IO), dp_vw(14,Les,!IO),
    dp_vw(15,C1,!IO), dp_vw(17,E1,!IO), dp_vw(18,S1c,!IO), dp_vw(19,S1e,!IO), dp_vw(20,S2c,!IO), dp_vw(21,S2e,!IO), dp_vw(23,Vo,!IO),
    dp_out(0,Vof,!IO), dp_out(1,Vva,!IO), dp_out(2,Xc,!IO), dp_out(3,Yc,!IO).
% The steepest zenith angle a height of so many leading zeroes allows.
:- func dp_max_zenith(int) = int.
dp_max_zenith(E) = 0x38b4+( if E=0 then 0 else if E=1 then 3 else if E=2 then 6 else if E=3 then 10 else if E=4 then 12 else if E=5 then 16 else if E=6 then 19
    else if E=7 then 22 else if E=8 then 26 else if E=9 then 28 else if E=10 then 32 else if E=11 then 35 else if E=12 then 38 else if E=13 then 41 else if E=14 then 44 else 48 ).
% A raster's line of the mode 7 matrix; the next line follows by itself when its four words have been read.
:- pred dp_raster(io::di,io::uo) is det.
dp_raster(!IO) :-
    rd(dp1+0x50,Vs0,!IO), Vs=ds(Vs0), wr(dp1+0x50,(Vs0+1) /\ 0xffff,!IO),
    dp_v(0,Sa,!IO), dp_v(1,Ca,!IO), dp_v(2,Sz,!IO), dp_v(15,Pc,!IO), dp_v(17,Pe,!IO), dp_v(20,S2c,!IO), dp_v(21,S2e,!IO), dp_v(23,Vo,!IO),
    dp_inv(ds(dm(Vs,Sz)+Vo),7,C,E0), E=ds(E0+Pe), C1=dms(C,Pc), E1=ds(E+S2e),
    dp_norm(C1,E,C2,E2), C3=dp_trunc(C2,E2), dp_out(0,dm(C3,Ca),!IO), dp_out(2,dm(C3,Sa),!IO),
    dp_norm(dm(C1,S2c),E1,C4,E4), C5=dp_trunc(C4,E4), dp_out(1,dm(C5,0-Sa),!IO), dp_out(3,dm(C5,Ca),!IO),
    wr(dp1+5,8,!IO), wr(dp1+6,0,!IO).
:- pred dp_target(int::in,int::in,io::di,io::uo) is det.
dp_target(H,V,!IO) :-
    dp_v(0,Sa,!IO), dp_v(1,Ca,!IO), dp_v(2,Sz,!IO), dp_v(7,Xc,!IO), dp_v(8,Yc,!IO), dp_v(15,Pc,!IO), dp_v(17,Pe,!IO), dp_v(18,S1c,!IO), dp_v(19,S1e,!IO), dp_v(23,Vo,!IO),
    dp_inv(ds(dm(V,Sz)+Vo),8,C,E0), E=ds(E0+Pe), C1=dms(C,Pc), E1=ds(E+S1e),
    dp_norm(C1,E,C2,E2), C3=dms(dp_trunc(C2,E2),ds(H<<8)), X1=ds(Xc+dm(C3,Ca)), Y1=ds(Yc-dm(C3,Sa)),
    dp_norm(dm(C1,S1c),E1,C4,E4), C5=dms(dp_trunc(C4,E4),ds(V<<8)), dp_out(0,X1+dm(C5,0-Sa),!IO), dp_out(1,Y1+dm(C5,Ca),!IO).
% An object's place on the screen and its size there.
:- pred dp_project(int::in,int::in,int::in,io::di,io::uo) is det.
dp_project(X,Y,Z,!IO) :-
    dp_v(0,Sa,!IO), dp_v(1,Ca,!IO), dp_v(2,Sz,!IO), dp_v(3,Cz,!IO), dp_v(4,Nx,!IO), dp_v(5,Ny,!IO), dp_v(6,Nz,!IO),
    dp_v(9,Gx,!IO), dp_v(10,Gy,!IO), dp_v(11,Gz,!IO), dp_v(12,Cl,!IO), dp_v(13,El,!IO), rd(dp1+0x40+14,Gl,!IO),
    dp_norm2(X-Gx,Px0,E40), dp_norm2(Y-Gy,Py0,E00), dp_norm2(Z-Gz,Pz0,E30),
    E4=E40-1, E0=E00-1, E3=E30-1, R0=int.min(int.min(E0,E3),E4),
    Px=dp_shift(Px0>>1,E4-R0), Py=dp_shift(Py0>>1,E0-R0), Pz=dp_shift(Pz0>>1,E3-R0),
    C12=ds(ds(0-dm(Px,Nx))+ds(0-dm(Py,Ny))+ds(0-dm(Pz,Nz))),
    Rf=16-R0, A4=(if Rf>=0 then signed((C12<<Rf) /\ 0xffffffff,4) else C12>>(0-Rf)), A5=(if A4 = -1 then 0 else A4)>>1, Aux=(Gl /\ 0xffff)+A5,
    dp_norm2(Aux,C10,E20), E2=15-E20, dp_inv(C10,0,C4,E4b), C2=dms(C4,Cl),
    C16=dms(Px,dm(Ca,0x7fff)), C20=dms(Py,dm(Sa,0x7fff)), C18=dms(ds(C16+C20),C2),
    dp_norm(C18,0,C19,E7), dp_out(0,dp_trunc(C19,El-E2+Rf+E7),!IO),
    C21=dms(Px,dm(Cz,0-Sa)), C22=dms(Py,dm(Cz,Ca)), C23=dms(Pz,dm(0-Sz,0x7fff)), C26=dms(ds(C21+C22+C23),C2),
    dp_norm(C26,0,C25,E6), dp_out(1,dp_trunc(C25,El-E2+Rf+E6),!IO),
    dp_norm(C2,E4b,C6,E8), dp_out(2,dp_trunc(C6,E8+El-E2-7),!IO).

% ---- Super NES: the picture ------------------------------------------------------------------------
% Colours each tile layer has in each mode, as bits a pixel (0: the layer is not there).
:- func sn_depth(int,int) = int.
sn_depth(Mode,N) =
    ( if Mode=0 then 2
      else if Mode=1 then (if N<2 then 4 else if N=2 then 2 else 0)
      else if Mode=2 then (if N<2 then 4 else 0)
      else if Mode=3 then (if N=0 then 8 else if N=1 then 4 else 0)
      else if Mode=4 then (if N=0 then 8 else if N=1 then 2 else 0)
      else if Mode=5 then (if N=0 then 4 else if N=1 then 2 else 0)
      else if Mode=6 then (if N=0 then 4 else 0)
      else (if N=0 then 8 else 0) ).
% The line the vertical blank starts at: 225, or 240 when the picture is the taller one.
:- pred sn_blank_line(int::out,io::di,io::uo) is det.
sn_blank_line(Vb,!IO) :- rd(sn+0x133,Set,!IO), Vb=(if (Set /\ 4)\=0 then 240 else 225).
:- pred sn_line(int::in,io::di,io::uo) is det.
sn_line(V,!IO) :-
    % (a picture of 239 lines shows its middle 224, as a television does)
    rd(sn+0x100,Ini,!IO), sn_blank_line(Vb,!IO), Yh=V-1-(if Vb=240 then 7 else 0), Row=fb+Yh*320,
    ( if (Yh<0 ; Yh>=224) then true
      else if (Ini /\ 0x80)\=0 then ga_fill(Row,Row+256,0xff000000,!IO)
      else
        rd(sn+0x105,Bm,!IO), Mode=Bm /\ 7, rd(sn+0x12c,Tm,!IO), rd(sn+0x12d,Ts,!IO), Use=Tm \/ Ts,
        ( if Mode=7 then (if (Use /\ 1)\=0 then sn_m7(V,!IO) else true)
          else sn_bg_if(0,V,Mode,Bm,Use,!IO), sn_bg_if(1,V,Mode,Bm,Use,!IO), sn_bg_if(2,V,Mode,Bm,Use,!IO), sn_bg_if(3,V,Mode,Bm,Use,!IO) ),
        clear(sl+4*256,sl+5*256,!IO), (if (Use /\ 0x10)\=0 then sn_objs(V,!IO) else true),
        sn_windows(!IO),
        rd(sn+0x130,Cw,!IO), rd(sn+0x131,Ca,!IO), rd(sn+0x12e,Tmw,!IO), rd(sn+0x12f,Tsw,!IO),
        sn_order_put(0,Mode,Bm,!IO),
        sn_compose(0,Row,Tm,Ts,Tmw,Tsw,Cw,Ca,Ini /\ 15,!IO) ).
:- pred sn_bg_if(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_bg_if(N,V,Mode,Bm,Use,!IO) :-
    D=sn_depth(Mode,N), ( if D\=0,((Use>>N) /\ 1)=1 then sn_bg(N,V,Mode,D,(if Mode=0 then N*32 else 0),(Bm>>(4+N)) /\ 1,!IO) else true ).
% A tile layer's line: a map of 32x32-tile screens (one, two across, two down or four) of 8x8 or 16x16
% tiles, scrolled. A map word is a tile number, a palette, a priority bit and two flips. A tile row is
% two, four or eight bit planes, two to a word, a word every eight for each further pair.
:- pred sn_bg(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_bg(N,V,Mode,D,PalBase,Big,!IO) :-
    rd(sn+0x107+N,Sc,!IO), rd(sn+0x10b+(N>>1),Nba,!IO), rd(sv+10+N*2,Hs,!IO), rd(sv+11+N*2,Vs,!IO),
    Map=(Sc>>2)<<10, Size=Sc /\ 3, Chr=((Nba>>((N /\ 1)*4)) /\ 15)<<12,
    ( if (Mode=2 ; Mode=4 ; Mode=6) then sn_bg_opt(N,0,Mode,V,Hs,Vs,D,PalBase,Big,Map,Size,Chr,!IO)
      else sn_bg_x(N,0,256,Hs,(V+Vs) /\ 0x3ff,D,PalBase,Big,Map,Size,Chr,!IO) ).
% Offset-per-tile (modes 2, 4 and 6): every column of eight pixels but the leftmost can have its own
% scroll, taken from the third layer's map. The word for a column is the one a tile to its left along
% the row the third layer's own vertical scroll names; it replaces the horizontal scroll (keeping the
% fine three bits) if it is marked for this layer, and the word in the row below does the same for the
% vertical scroll. In mode 4 there is one word, and its top bit says which of the two it replaces.
:- pred sn_bg_opt(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_bg_opt(N,X,Mode,V,Hs,Vs,D,PalBase,Big,Map,Size,Chr,!IO) :-
    ( if X<256 then
        Off=X+(Hs /\ 7), Xe=int.min(256,X+8-(Off /\ 7)), Valid=(if N=0 then 0x2000 else 0x4000),
        ( if Off>=8 then
            rd(sv+14,H3,!IO), rd(sv+15,V3,!IO), Px=(Off-8)+(H3 /\ 0xfff8),
            sn_map_word(2,Px,V3,Hv,!IO),
            ( if Mode=4 then
                ( if (Hv /\ Valid)\=0 then (if (Hv /\ 0x8000)=0 then Hs1=(Hs /\ 7)+(Hv /\ 0x3f8), Y1=V+Vs else Hs1=Hs, Y1=V+Hv) else Hs1=Hs, Y1=V+Vs )
              else
                sn_map_word(2,Px,V3+8,Vv,!IO),
                Hs1=(if (Hv /\ Valid)\=0 then (Hs /\ 7)+(Hv /\ 0x3f8) else Hs), Y1=(if (Vv /\ Valid)\=0 then V+Vv else V+Vs) )
          else Hs1=Hs, Y1=V+Vs ),
        sn_bg_x(N,X,Xe,Hs1,Y1 /\ 0x3ff,D,PalBase,Big,Map,Size,Chr,!IO),
        sn_bg_opt(N,Xe,Mode,V,Hs,Vs,D,PalBase,Big,Map,Size,Chr,!IO)
      else true ).
% The map word of a layer at a place in its own picture.
:- pred sn_map_word(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sn_map_word(N,Px,Py,W,!IO) :-
    rd(sn+0x107+N,Sc,!IO), rd(sn+0x105,Bm,!IO), Sh=3+((Bm>>(4+N)) /\ 1), Tx=(Px /\ 0x3ff)>>Sh, Ty=(Py /\ 0x3ff)>>Sh, Size=Sc /\ 3,
    Blk=(if Size=0 then 0 else if Size=1 then (Tx>>5) /\ 1 else if Size=2 then (Ty>>5) /\ 1 else (((Ty>>5) /\ 1)<<1) \/ ((Tx>>5) /\ 1)),
    rd(sn_vram+((((Sc>>2)<<10)+(Blk<<10)+((Ty /\ 31)<<5)+(Tx /\ 31)) /\ 0x7fff),W,!IO).
:- pred sn_bg_x(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_bg_x(N,X,Xe,Hs,Y,D,PalBase,Big,Map,Size,Chr,!IO) :-
    ( if X<Xe then
        Sx=(X+Hs) /\ 0x3ff, Sh=3+Big, Tx=Sx>>Sh, Ty=Y>>Sh,
        Blk=(if Size=0 then 0 else if Size=1 then (Tx>>5) /\ 1 else if Size=2 then (Ty>>5) /\ 1 else (((Ty>>5) /\ 1)<<1) \/ ((Tx>>5) /\ 1)),
        rd(sn_vram+((Map+(Blk<<10)+((Ty /\ 31)<<5)+(Tx /\ 31)) /\ 0x7fff),E,!IO),
        T8=8<<Big, Px0=Sx /\ (T8-1), Py0=Y /\ (T8-1), Py=(if (E /\ 0x8000)\=0 then T8-1-Py0 else Py0), Hf=(E>>14) /\ 1,
        Px=(if Hf=1 then T8-1-Px0 else Px0),
        Tile=((E /\ 0x3ff)+(if Big=1 then (Px>>3)+((Py>>3)<<4) else 0)) /\ 0x3ff,
        Ad=Chr+Tile*(D*4)+(Py /\ 7),
        rd(sn_vram+(Ad /\ 0x7fff),W0,!IO),
        (if D>=4 then rd(sn_vram+((Ad+8) /\ 0x7fff),W1,!IO) else W1=0),
        (if D=8 then rd(sn_vram+((Ad+16) /\ 0x7fff),W2,!IO), rd(sn_vram+((Ad+24) /\ 0x7fff),W3,!IO) else W2=0, W3=0),
        Cnt=int.min(8-(Px0 /\ 7),Xe-X),
        sn_bg_px(sl+N*256+X,Cnt,Px /\ 7,(if Hf=1 then -1 else 1),W0,W1,W2,W3,(if D=8 then 0 else PalBase+((E>>10) /\ 7)*(1<<D)),((E>>13) /\ 1)<<8,!IO),
        sn_bg_x(N,X+Cnt,Xe,Hs,Y,D,PalBase,Big,Map,Size,Chr,!IO)
      else true ).
:- pred sn_bg_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_bg_px(Dst,Cnt,Px,Step,W0,W1,W2,W3,Pal,Pri,!IO) :-
    ( if Cnt>0 then
        B=7-Px,
        C=((W0>>B) /\ 1) \/ (((W0>>(B+8)) /\ 1)<<1) \/ (((W1>>B) /\ 1)<<2) \/ (((W1>>(B+8)) /\ 1)<<3)
          \/ (((W2>>B) /\ 1)<<4) \/ (((W2>>(B+8)) /\ 1)<<5) \/ (((W3>>B) /\ 1)<<6) \/ (((W3>>(B+8)) /\ 1)<<7),
        wr(Dst,(if C=0 then 0 else 0x10000 \/ Pri \/ (Pal+C)),!IO),
        sn_bg_px(Dst+1,Cnt-1,Px+Step,Step,W0,W1,W2,W3,Pal,Pri,!IO)
      else true ).
% Mode 7: one 128x128-tile map of 256-colour tiles, seen through a 2x2 matrix about a centre. Outside
% the map it repeats, shows nothing, or shows tile 0, as its register says; it can be flipped whole.
:- func sn_clip13(int) = int.
sn_clip13(A) = (if (A /\ 0x2000)\=0 then (A /\ 0x3ff)-0x400 else A /\ 0x3ff).
:- func sn_s13(int) = int.
sn_s13(A) = (if (A /\ 0x1000)\=0 then (A /\ 0x1fff)-0x2000 else A /\ 0x1fff).
:- pred sn_m7(int::in,io::di,io::uo) is det.
sn_m7(V,!IO) :-
    rd(sv+18,A0,!IO), rd(sv+19,B0,!IO), rd(sv+20,C0,!IO), rd(sv+21,D0,!IO), rd(sv+22,X0,!IO), rd(sv+23,Y0,!IO), rd(sv+24,H0,!IO), rd(sv+25,V0,!IO), rd(sn+0x11a,Sel,!IO),
    A=signed(A0,2), B=signed(B0,2), C=signed(C0,2), D=signed(D0,2), Cx=sn_s13(X0), Cy=sn_s13(Y0),
    Yy=(if (Sel /\ 2)\=0 then 255-V else V), Oy=sn_clip13(sn_s13(V0)-Cy), Ox=sn_clip13(sn_s13(H0)-Cx),
    BB=sn_and63(B*Yy)+sn_and63(B*Oy)+Cx*256, DD=sn_and63(D*Yy)+sn_and63(D*Oy)+Cy*256,
    Flip=(Sel>>0) /\ 1, X1=(if Flip=1 then 255 else 0),
    sn_m7_x(0,A*X1+sn_and63(A*Ox)+BB,C*X1+sn_and63(C*Ox)+DD,(if Flip=1 then 0-A else A),(if Flip=1 then 0-C else C),(Sel>>6) /\ 3,!IO).
:- func sn_and63(int) = int.
sn_and63(V) = V-(V /\ 63).
:- pred sn_m7_x(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_m7_x(X,AA,CC,Da,Dc,Over,!IO) :-
    ( if X<256 then
        Px=AA>>8, Py=CC>>8, In=(if ((Px \/ Py) /\ (-1024))=0 then 1 else 0),
        ( if (In=1 ; Over<2) then
            Qx=Px /\ 0x3ff, Qy=Py /\ 0x3ff, rd(sn_vram+(((Qy>>3)<<7)+(Qx>>3)),Mw,!IO), rd(sn_vram+(((Mw /\ 0xff)<<6)+((Qy /\ 7)<<3)+(Qx /\ 7)),Tw,!IO), Col=Tw>>8
          else if Over=3 then rd(sn_vram+(((Py /\ 7)<<3)+(Px /\ 7)),Tw,!IO), Col=Tw>>8
          else Col=0 ),
        wr(sl+X,(if Col=0 then 0 else 0x10000 \/ Col),!IO),
        sn_m7_x(X+1,AA+Da,CC+Dc,Da,Dc,Over,!IO)
      else true ).
% Sprites: 128, each small or large by a bit, the two sizes chosen by a register; 16 colours from the
% second half of the colours. A lower number is in front (counting from the first of the search).
:- func sn_obj_size(int,int,int) = int.
sn_obj_size(Sel,Large,Tall) =
    ( if Sel=0 then (if Large=0 then 8 else 16) else if Sel=1 then (if Large=0 then 8 else 32) else if Sel=2 then (if Large=0 then 8 else 64)
      else if Sel=3 then (if Large=0 then 16 else 32) else if Sel=4 then (if Large=0 then 16 else 64) else if Sel=5 then (if Large=0 then 32 else 64)
      else if Sel=6 then (if Large=0 then (if Tall=1 then 32 else 16) else (if Tall=1 then 64 else 32))
      else (if Large=0 then (if Tall=1 then 32 else 16) else 32) ).
% The sprites of a line are the first 32 found on it, searching from the first one; they may show 34
% tiles between them, and what is over that is lost from the front of the search (so from the sprites
% that would have been on top). A sprite at -256 is counted though none of it shows. A sprite twice
% as tall as wide turns upside down as two squares.
:- pred sn_objs(int::in,io::di,io::uo) is det.
sn_objs(V,!IO) :-
    rd(sn+0x101,Ob,!IO), rd(sn+0x103,Pr,!IO), rd(sv+2,Oa,!IO), First=(if (Pr /\ 0x80)\=0 then (Oa>>2) /\ 127 else 0),
    sn_obj_sum(0,First,V-1,Ob,0,0,Sum,!IO),
    (if Sum>34 then rd(sv+31,Fl,!IO), wr(sv+31,Fl \/ 0x80,!IO) else true),
    sn_obj_n(0,First,V-1,Ob,0,34-Sum,!IO).
% A sprite's place on a line: whether it is on it, its row, its left edge and its size.
:- pred sn_obj_at(int::in,int::in,int::in,int::out,int::out,int::out,int::out,io::di,io::uo) is det.
sn_obj_at(S,Line,Ob,On,Ly,X,W,!IO) :-
    rd(sn_oam+S*4,Xl,!IO), rd(sn_oam+S*4+1,Yv,!IO), rd(sn_oam+0x200+(S>>2),Hb,!IO), Bits=(Hb>>((S /\ 3)*2)) /\ 3,
    Large=(Bits>>1) /\ 1, Sel=(Ob>>5) /\ 7, W=sn_obj_size(Sel,Large,0), H=sn_obj_size(Sel,Large,1), Ly=(Line-Yv) /\ 0xff,
    X=(if (Bits /\ 1)\=0 then Xl-256 else Xl),
    On=(if Ly<H,(X>(0-W) ; X=(-256)) then 1 else 0).
:- func sn_obj_tiles(int,int) = int.
sn_obj_tiles(X,W) = (if X=(-256) then W>>3 else if X<0 then (W+X+7)>>3 else if X+W>255 then (256-X+7)>>3 else W>>3).
:- pred sn_obj_sum(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sn_obj_sum(K,First,Line,Ob,Found,Sum0,Sum,!IO) :-
    ( if K<128 then
        sn_obj_at((First+K) /\ 127,Line,Ob,On,_,X,W,!IO),
        ( if On=1 then
            ( if Found>=32 then rd(sv+31,Fl,!IO), wr(sv+31,Fl \/ 0x40,!IO), Sum=Sum0
              else sn_obj_sum(K+1,First,Line,Ob,Found+1,Sum0+sn_obj_tiles(X,W),Sum,!IO) )
          else sn_obj_sum(K+1,First,Line,Ob,Found,Sum0,Sum,!IO) )
      else Sum=Sum0 ).
:- pred sn_obj_n(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_obj_n(K,First,Line,Ob,Found,Tiles0,!IO) :-
    ( if K<128,Found<32 then
        S=(First+K) /\ 127, sn_obj_at(S,Line,Ob,On,Ly,X,W,!IO),
        ( if On=1 then
            Tiles=Tiles0+sn_obj_tiles(X,W),
            ( if Tiles>0,X\=(-256) then
                rd(sn_oam+S*4+2,Tl,!IO), rd(sn_oam+S*4+3,At,!IO), Ty=(if (At /\ 0x80)\=0 then Ly `xor` (W-1) else Ly),
                sn_obj_row(0,W,X,(At>>6) /\ 1,Ty,Tl \/ ((At /\ 1)<<8),Ob,128+((At>>1) /\ 7)*16,((At>>4) /\ 3)<<8,Tiles,!IO)
              else true ),
            sn_obj_n(K+1,First,Line,Ob,Found+1,Tiles,!IO)
          else sn_obj_n(K+1,First,Line,Ob,Found,Tiles0,!IO) )
      else true ).
% One sprite's tiles on the line, left to right, while it has tiles left to show.
:- pred sn_obj_row(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_obj_row(I,W,X0,Hf,Ty,Tile,Ob,Pal,Pri,Left,!IO) :-
    ( if I<W,X0+I=<256 then
        ( if X0+I<(-7) then sn_obj_row(I+8,W,X0,Hf,Ty,Tile,Ob,Pal,Pri,Left,!IO)
          else if Left=<0 then true
          else
            Sx=(if Hf=1 then W-1-I else I), Idx=(Tile /\ 0x100) \/ ((((Tile>>4)+(Ty>>3)) /\ 15)<<4) \/ ((Tile+(Sx>>3)) /\ 15),
            Ad=((Ob /\ 7)<<13)+((Idx /\ 0xff)<<4)+(if (Idx /\ 0x100)\=0 then (((Ob>>3) /\ 3)+1)<<12 else 0)+(Ty /\ 7),
            rd(sn_vram+(Ad /\ 0x7fff),W0,!IO), rd(sn_vram+((Ad+8) /\ 0x7fff),W1,!IO),
            ( if (W0 \/ W1)\=0,X0+I<256 then sn_obj_px(X0+I,(if Hf=1 then 7 else 0),(if Hf=1 then -1 else 1),W0,W1,Pal,Pri,!IO) else true ),
            sn_obj_row(I+8,W,X0,Hf,Ty,Tile,Ob,Pal,Pri,Left-1,!IO) )
      else true ).
% The eight pixels of one tile row of a sprite, from column X of the screen.
:- pred sn_obj_px(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_obj_px(X,Px,Step,W0,W1,Pal,Pri,!IO) :-
    ( if Px>=0,Px<8 then
        B=7-Px, C=((W0>>B) /\ 1) \/ (((W0>>(B+8)) /\ 1)<<1) \/ (((W1>>B) /\ 1)<<2) \/ (((W1>>(B+8)) /\ 1)<<3),
        ( if X>=0,X<256,C\=0 then rd(sl+4*256+X,Have,!IO), (if Have=0 then wr(sl+4*256+X,0x10000 \/ Pri \/ (Pal+C),!IO) else true) else true ),
        sn_obj_px(X+1,Px+Step,Step,W0,W1,Pal,Pri,!IO)
      else true ).
% The two windows are ranges of columns. For each of the six things they can mask (four layers, the
% sprites, colour) a register says which windows count and whether inside out, and another how the
% two combine. The result for every column is kept as a bit in the cells at sl+5*256.
:- pred sn_windows(io::di,io::uo) is det.
sn_windows(!IO) :-
    rd(sn+0x123,S12,!IO), rd(sn+0x124,S34,!IO), rd(sn+0x125,So,!IO), rd(sn+0x12a,Lb,!IO), rd(sn+0x12b,Lo,!IO),
    rd(sn+0x126,L1,!IO), rd(sn+0x127,R1,!IO), rd(sn+0x128,L2,!IO), rd(sn+0x129,R2,!IO),
    ( if (S12 \/ S34 \/ So)=0 then clear(sl+5*256,sl+6*256,!IO)
      else sn_win_x(0,S12 \/ (S34<<8) \/ (So<<16),Lb \/ (Lo<<8),L1,R1,L2,R2,!IO) ).
:- pred sn_win_x(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_win_x(X,Sel,Log,L1,R1,L2,R2,!IO) :-
    ( if X<256 then
        In1=(if X>=L1,X=<R1 then 1 else 0), In2=(if X>=L2,X=<R2 then 1 else 0),
        wr(sl+5*256+X,sn_win1(0,Sel,Log,In1,In2) \/ (sn_win1(1,Sel,Log,In1,In2)<<1) \/ (sn_win1(2,Sel,Log,In1,In2)<<2) \/ (sn_win1(3,Sel,Log,In1,In2)<<3)
                      \/ (sn_win1(4,Sel,Log,In1,In2)<<4) \/ (sn_win1(5,Sel,Log,In1,In2)<<5),!IO),
        sn_win_x(X+1,Sel,Log,L1,R1,L2,R2,!IO)
      else true ).
:- func sn_win1(int,int,int,int,int) = int.
sn_win1(K,Sel,Log,In1,In2) = R :-
    S=(Sel>>(K*4)) /\ 15, E1=(S>>1) /\ 1, E2=(S>>3) /\ 1, A=In1 `xor` (S /\ 1), B=In2 `xor` ((S>>2) /\ 1), Op=(Log>>(K*2)) /\ 3,
    ( if E1=0,E2=0 then R=0
      else if E2=0 then R=A
      else if E1=0 then R=B
      else if Op=0 then R=A \/ B else if Op=1 then R=A /\ B else if Op=2 then R=A `xor` B else R=1-(A `xor` B) ).
% The front-to-back order of the layers in a mode, as a list of entries: 16+priority for sprites of
% that priority, else layer*2+priority bit. -1 ends it.
:- func sn_order(int,int,int) = int.
sn_order(Mode,Bm,I) =
    ( if Mode=0 then sn_pick(I,12,0x312072c44090c33)
      else if Mode=1 then (if (Bm /\ 8)\=0 then sn_pick(I,10,0x908881218665) else sn_pick(I,10,0x902c44090c33))
      else if Mode=7 then sn_pick(I,6,0x2000c653)
      else if Mode=6 then sn_pick(I,6,0x2008c833)
      else sn_pick(I,8,0x140111c833) ).
% Entry I of a list of N five-bit entries packed into a number.
:- func sn_pick(int,int,int) = int.
sn_pick(I,N,L) = (if I<N then (L>>(I*5)) /\ 31 else -1).
:- pred sn_order_put(int::in,int::in,int::in,io::di,io::uo) is det.
sn_order_put(I,Mode,Bm,!IO) :- E=sn_order(Mode,Bm,I), wr(sl+0x700+I,E /\ 0xff,!IO), (if E<0 then true else sn_order_put(I+1,Mode,Bm,!IO)).
% The frontmost thing showing at a column among the layers switched on for a screen (and not masked by
% the windows): its colour number, and which layer it is (0-3, 4 sprites, 5 the backdrop).
:- pred sn_top(int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
sn_top(I,X,On,Mask,Col,Layer,!IO) :-
    rd(sl+0x700+I,E,!IO),
    ( if E=0xff then Col=0, Layer=5
      else if E>=16 then
        rd(sl+4*256+X,P,!IO),
        ( if (On /\ 0x10)\=0,(Mask /\ 0x10)=0,P\=0,((P>>8) /\ 3)=E-16 then Col=P /\ 0xff, Layer=4 else sn_top(I+1,X,On,Mask,Col,Layer,!IO) )
      else
        N=E>>1, rd(sl+N*256+X,P,!IO),
        ( if ((On>>N) /\ 1)=1,((Mask>>N) /\ 1)=0,P\=0,((P>>8) /\ 1)=(E /\ 1) then Col=P /\ 0xff, Layer=N else sn_top(I+1,X,On,Mask,Col,Layer,!IO) ) ).
% A pixel: the main screen's front layer, black where the colour window says so; then, where colour
% maths is on for that layer and the window allows, the sub screen's pixel (or the fixed colour) is
% added or taken away, halved if asked (not when the sub screen showed nothing, nor on forced black);
% then the brightness.
:- pred sn_compose(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
sn_compose(X,Row,Tm,Ts,Tmw,Tsw,Cw,Ca,Br,!IO) :-
    ( if X<256 then
        rd(sl+5*256+X,Wn,!IO),
        sn_top(0,X,Tm,Wn /\ Tmw,MI,ML,!IO), rd(sn_cg+MI,M0,!IO),
        InW=(Wn>>5) /\ 1, Blk=(Cw>>6) /\ 3, Black=(if Blk=3 then 1 else if Blk=2 then InW else if Blk=1 then 1-InW else 0),
        Reg=(Cw>>4) /\ 3, Allow=(if Reg=0 then 1 else if Reg=1 then InW else if Reg=2 then 1-InW else 0),
        MathOn=(if Allow=1,((Ca>>ML) /\ 1)=1,(ML\=4 ; MI>=192) then 1 else 0),
        M=(if Black=1 then 0 else M0),
        ( if MathOn=1 then
            ( if (Cw /\ 2)\=0 then sn_top(0,X,Ts,Wn /\ Tsw,SI,SL,!IO) else SI=0, SL=5 ),
            ( if (Cw /\ 2)\=0,SL\=5 then rd(sn_cg+SI,S,!IO), Half=(if Black=0 then (Ca>>6) /\ 1 else 0)
              else rd(sv+36,S,!IO), Half=(if (Cw /\ 2)=0,Black=0 then (Ca>>6) /\ 1 else 0) ),
            Out=sn_math(M,S,(Ca>>7) /\ 1,Half)
          else Out=M ),
        wr(Row+X,sn_rgb(Out,Br),!IO),
        sn_compose(X+1,Row,Tm,Ts,Tmw,Tsw,Cw,Ca,Br,!IO)
      else true ).
:- func sn_math(int,int,int,int) = int.
sn_math(A,B,Sub,Half) = sn_math1(A /\ 31,B /\ 31,Sub,Half) \/ (sn_math1((A>>5) /\ 31,(B>>5) /\ 31,Sub,Half)<<5) \/ (sn_math1((A>>10) /\ 31,(B>>10) /\ 31,Sub,Half)<<10).
:- func sn_math1(int,int,int,int) = int.
sn_math1(A,B,Sub,Half) = (if Sub=0 then (if Half=1 then (A+B)>>1 else int.min(31,A+B)) else (if Half=1 then int.max(0,A-B)>>1 else int.max(0,A-B))).
% A 15-bit colour at one of sixteen brightnesses, as the host's colour.
:- func sn_rgb(int,int) = int.
sn_rgb(C,Br) = 0xff000000 \/ (sn_c8((C>>10) /\ 31,Br)<<16) \/ (sn_c8((C>>5) /\ 31,Br)<<8) \/ sn_c8(C /\ 31,Br).
:- func sn_c8(int,int) = int.
sn_c8(C,Br) = (S<<3) \/ (S>>2) :- S=(2*C*Br+15)//30.
