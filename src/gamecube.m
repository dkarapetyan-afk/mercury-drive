% The devices of a GameCube, for running one translated program (see tools/gc_translate.py).
% The processor side is C written by the translator and src/gc_host.c; everything the program talks to is here.
% Cells are 32-bit registers (gc_cells), reals are doubles, timers are due times in processor cycles.
:- module gamecube.
:- interface.
:- import_module io.
:- pred reset(io::di,io::uo) is det.
:- pred run_field(io::di,io::uo) is det.
:- pred events(int::in,io::di,io::uo) is det.
:- pred io_read(int::in,int::in,int::out,io::di,io::uo) is det.
:- pred io_write(int::in,int::in,int::in,io::di,io::uo) is det.
:- pred efb_read(int::in,int::out,io::di,io::uo) is det.
:- pred efb_write(int::in,int::in,io::di,io::uo) is det.
:- pred gather(int::in,io::di,io::uo) is det.
:- implementation.
:- import_module int,float.
:- pragma foreign_decl("C", "#include \"gc_host.h\"").
:- pragma foreign_export("C", reset(di,uo), "gc_reset").
:- pragma foreign_export("C", run_field(di,uo), "gc_run_field").
:- pragma foreign_export("C", events(in,di,uo), "gc_events").
:- pragma foreign_export("C", io_read(in,in,out,di,uo), "gc_io_read_x").
:- pragma foreign_export("C", io_write(in,in,in,di,uo), "gc_io_write").
:- pragma foreign_export("C", efb_read(in,out,di,uo), "gc_efb_read_x").
:- pragma foreign_export("C", efb_write(in,in,di,uo), "gc_efb_write").
:- pragma foreign_export("C", gather(in,di,uo), "gc_gather").

% ---------------------------------------------------------------- storage
:- pred rd(int::in,int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", rd(I::in,V::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "V = gc_cells[(unsigned) I]; IO = IO0;").
:- pred wr(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", wr(I::in,V::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_cells[(unsigned) I] = (uint32_t) V; IO = IO0;").
:- pred rf(int::in,float::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", rf(I::in,V::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "V = gc_reals[(unsigned) I]; IO = IO0;").
:- pred wf(int::in,float::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", wf(I::in,V::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_reals[(unsigned) I] = V; IO = IO0;").
% Main memory (and what follows it in the module's own address space): big-endian bytes, kept as words.
:- pred m32(int::in,int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", m32(P::in,V::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "V = gc_mem[((uint32_t) P & 0x3ffffffu) >> 2]; IO = IO0;").
:- pred w32(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", w32(P::in,V::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_mem[((uint32_t) P & 0x3ffffffu) >> 2] = (uint32_t) V; IO = IO0;").
:- pred m16(int::in,int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", m16(P::in,V::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "V = ((uint16_t *) gc_mem)[(((uint32_t) P & 0x3ffffffu) >> 1) ^ 1u]; IO = IO0;").
:- pred w16(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", w16(P::in,V::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "((uint16_t *) gc_mem)[(((uint32_t) P & 0x3ffffffu) >> 1) ^ 1u] = (uint16_t) V; IO = IO0;").
:- pred m8(int::in,int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", m8(P::in,V::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "V = ((uint8_t *) gc_mem)[((uint32_t) P & 0x3ffffffu) ^ 3u]; IO = IO0;").
:- pred w8(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", w8(P::in,V::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "((uint8_t *) gc_mem)[((uint32_t) P & 0x3ffffffu) ^ 3u] = (uint8_t) V; IO = IO0;").
:- func of_bits(int) = float.
:- pragma foreign_proc("C", of_bits(V::in) = (F::out), [will_not_call_mercury,promise_pure,thread_safe], "{ union { uint32_t u; float f; } x; x.u = (uint32_t) V; F = (MR_Float) x.f; }").
:- func to_bits(float) = int.
:- pragma foreign_proc("C", to_bits(F::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "{ union { uint32_t u; float f; } x; x.f = (float) F; V = (MR_Integer) x.u; }").
% ---------------------------------------------------------------- time and the host
:- pred now(int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", now(T::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "T = gc_time(); IO = IO0;").
:- pred at(int::in,int::in,io::di,io::uo) is det.          % timer Id falls due at time T
:- pragma foreign_proc("C", at(Id::in,T::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_schedule((uint32_t) Id, T); IO = IO0;").
:- pred due(int::in,int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", due(Id::in,T::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "T = gc_times[(unsigned) Id]; IO = IO0;").
:- pred irq(int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", irq(B::in,On::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_irq((uint32_t) B, (uint32_t) On); IO = IO0;").
:- pred dec_due(io::di,io::uo) is det.
:- pragma foreign_proc("C", dec_due(IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_dec_due(); IO = IO0;").
:- pred stop(int::in,int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", stop(C::in,A::in,B::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_stop((uint32_t) C, (uint32_t) A, (uint32_t) B); IO = IO0;").
:- pred run_until(int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", run_until(T::in,IO0::di,IO::uo), [may_call_mercury,promise_pure,thread_safe], "gc_run_until(T); IO = IO0;").
:- pred guest_call(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", guest_call(P::in,A::in,B::in,C::in,R::out,IO0::di,IO::uo), [may_call_mercury,promise_pure,thread_safe], "R = gc_guest_call((uint32_t) P, (uint32_t) A, (uint32_t) B, (uint32_t) C); IO = IO0;").
:- pred disc(int::in,int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", disc(Off::in,Len::in,Dst::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_disc_to_mem((uint32_t) Off, (uint32_t) Len, (uint32_t) Dst); IO = IO0;").
:- pred disc_read(int::in,int::in,int::in,int::out,io::di,io::uo) is det.     % (0: the host has not got it yet)
:- pragma foreign_proc("C", disc_read(Off::in,Len::in,Dst::in,R::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "R = gc_disc_to_mem((uint32_t) Off, (uint32_t) Len, (uint32_t) Dst); IO = IO0;").
:- pred set_clock(int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", set_clock(T::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_set_clock(T); IO = IO0;").
:- pred start_cpu(int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", start_cpu(P::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_start_cpu((uint32_t) P); IO = IO0;").

% The page may draw instead: it is handed batches of triangles with one state, and frame buffer copies.
:- pred host_draw(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", host_draw(M::in,V::in,VN::in,I::in,N::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_host_draw((uint32_t) M, (uint32_t) V, (uint32_t) VN, (uint32_t) I, (uint32_t) N); IO = IO0;").
:- pred host_copy(int::in,io::di,io::uo) is det.
:- pragma foreign_proc("C", host_copy(R::in,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "gc_host_copy((uint32_t) R); IO = IO0;").
% ---------------------------------------------------------------- where things are in the cells
:- func pi = int.   pi = 0x000.        % processor interface: +0 causes, +1 mask, +2 FIFO base, +3 end, +4 write pointer, +5 reset code
:- func vi = int.   vi = 0x080.        % video: 64 halfword registers; +64 fields shown, +65..66 the field's start time
:- func cp = int.   cp = 0x100.        % command processor: 64 halfword registers; +64 staged bytes not read yet
:- func pe = int.   pe = 0x160.        % pixel engine registers
:- func dsp = int.  dsp = 0x1a0.       % sound processor interface: 64 halfwords
:- func dsh = int.  dsh = 0x1e0.       % what stands for the sound processor itself
:- func di = int.   di = 0x220.        % disc drive
:- func si = int.   si = 0x240.        % serial interface: 64 words, the transfer buffer at +32
:- func exi = int.  exi = 0x2a0.       % expansion interface: 16 cells a channel
:- func ai = int.   ai = 0x2e0.        % audio interface
:- func pad = int.  pad = 0x300.       % the host's controllers, 8 cells each: there, buttons, stick x y, C stick x y, triggers
:- func sram = int. sram = 0x340.      % the clock chip's 64 bytes of settings, a byte a cell
:- func mi = int.   mi = 0x380.
:- func host = int. host = 0x3c0.      % for the host: +0 picture width, +1 height, +2 sample pairs made this field, +3 their rate, +4 pictures copied out, +5 what the display shows (1 a frame buffer copy the page has, 2 a picture in memory, worked out here; 3 nothing), +7 and +8..19 the last four copies to the display: address, bytes, number
:- func audio = int. audio = 0x170000. % sample pairs of this field
:- func field_cycles = int. field_cycles = 8108100.
:- func never = int. never = 0x7fffffffffffffff.
% Timers: 0 the decrementer, 1 video, 2 disc, 3 sound DMA, 4 sound RAM DMA, 5 serial, 6 expansion, 7 pixel engine, 8 sound processor
:- func s16v(int) = int.  s16v(V) = ((V /\ 0xffff) `xor` 0x8000) - 0x8000.
:- func s8v(int) = int.   s8v(V) = ((V /\ 0xff) `xor` 0x80) - 0x80.
:- func u32v(int) = int.  u32v(V) = V /\ 0xffffffff.

% ---------------------------------------------------------------- start
reset(!IO) :-
    wr(pad,1,!IO), wr(pad+2,128,!IO), wr(pad+3,128,!IO), wr(pad+4,128,!IO), wr(pad+5,128,!IO),
    wr(host,640,!IO), wr(host+1,480,!IO), wr(host+3,32000,!IO),
    sram_reset(!IO), mc_reset(!IO),
    set_clock(850000000*40500000,!IO),
    disc(0,32,0,!IO),
    w32(0x20,0x0d15ea5e,!IO), w32(0x24,1,!IO), w32(0x28,0x01800000,!IO), w32(0x2c,0x10000006,!IO),
    w32(0xcc,0,!IO), w32(0xd0,0x01000000,!IO), w32(0xf0,0x01800000,!IO), w32(0xf8,162000000,!IO), w32(0xfc,486000000,!IO),
    w32(0x300,0x4c000064,!IO), w32(0x800,0x4c000064,!IO), w32(0xc00,0x4c000064,!IO),
    % the picture as the console's start-up program leaves it: 525 lines interlaced, an interrupt at each field's end
    wr(vi,6,!IO), wr(vi+1,1,!IO), wr(vi+2,0x4769,!IO), wr(vi+3,0x01ad,!IO), wr(vi+4,0x02ea,!IO), wr(vi+5,0x5140,!IO),
    wr(vi+6,5,!IO), wr(vi+7,0x01f6,!IO), wr(vi+8,4,!IO), wr(vi+9,0x01f7,!IO), wr(vi+10,0x410c,!IO), wr(vi+11,0x410c,!IO), wr(vi+12,0x40ed,!IO), wr(vi+13,0x40ed,!IO),
    wr(vi+0x18,0x1107,!IO), wr(vi+0x19,430,!IO), wr(vi+0x1a,0x1001,!IO), wr(vi+0x1b,1,!IO), wr(vi+0x24,0x2828,!IO), wr(vi+0x36,1,!IO),
    wr(dsp+5,0x0800,!IO), wr(dsp+11,1,!IO),
    start_cpu(0x81200000,!IO),
    % the disc's own loader, run as the console's start-up program runs it
    disc(0x2440,32,0x01200000,!IO), m32(0x01200010,Entry,!IO), m32(0x01200014,Size,!IO), m32(0x01200018,Trail,!IO),
    disc(0x2460,Size+Trail,0x01200000,!IO),
    guest_call(Entry,0x81300010,0x81300014,0x81300018,_,!IO),
    m32(0x01300010,Init,!IO), m32(0x01300014,Main,!IO), m32(0x01300018,Close,!IO),
    w32(0x01300000,0x4e800020,!IO),
    guest_call(Init,0x81300000,0,0,_,!IO),
    load_parts(Main,64,!IO),
    guest_call(Close,0,0,0,Start,!IO),
    start_cpu(Start,!IO),
    now(T,!IO), vi_plan(T,!IO).
:- pred load_parts(int::in,int::in,io::di,io::uo) is det.
load_parts(Main,N,!IO) :-
    guest_call(Main,0x81300004,0x81300008,0x8130000c,More,!IO),
    ( if More=0 ; N=0 then true
      else m32(0x01300004,To,!IO), m32(0x01300008,Len,!IO), m32(0x0130000c,Off,!IO), disc(Off,Len,To /\ 0x3ffffff,!IO), load_parts(Main,N-1,!IO) ).
:- pred sram_reset(io::di,io::uo) is det.
sram_reset(!IO) :-
    wr(sram+19,0x2c,!IO),                                   % flags: stereo, and settings have been made
    sram_sum(0xc,0,A,0,B,!IO),
    wr(sram,(A>>8) /\ 255,!IO), wr(sram+1,A /\ 255,!IO), wr(sram+2,(B>>8) /\ 255,!IO), wr(sram+3,B /\ 255,!IO).
:- pred sram_sum(int::in,int::in,int::out,int::in,int::out,io::di,io::uo) is det.
sram_sum(I,!A,!B,!IO) :-
    ( if I>=0x14 then true
      else rd(sram+I,H,!IO), rd(sram+I+1,L,!IO), W=(H<<8) \/ L, !:A = !.A+W, !:B = !.B+(W `xor` 0xffff), sram_sum(I+2,!A,!B,!IO) ).

% One video field.
run_field(!IO) :-
    wr(host+2,0,!IO), rd(vi+64,F0,!IO), run_fields(F0,200,!IO).
:- pred run_fields(int::in,int::in,io::di,io::uo) is det.
run_fields(F0,N,!IO) :-
    now(T,!IO), due(1,V,!IO), (if V=never then E=T+field_cycles else E=int.max(V,T)+1),     % (one that has fallen due already is carried out at once)
    run_until(E,!IO), rd(vi+64,F,!IO), stopped(S,!IO),
    ( if F \= F0 ; S \= 0 ; N=0 then true else run_fields(F0,N-1,!IO) ).
:- pred stopped(int::out,io::di,io::uo) is det.
:- pragma foreign_proc("C", stopped(S::out,IO0::di,IO::uo), [will_not_call_mercury,promise_pure,thread_safe], "S = gc_stop_info(0); IO = IO0;").

% ---------------------------------------------------------------- what falls due
events(Now,!IO) :-
    due(0,T0,!IO), (if Now>=T0 then dec_due(!IO) else true),
    due(1,T1,!IO), (if Now>=T1 then vi_event(T1,!IO) else true),
    due(2,T2,!IO), (if Now>=T2 then at(2,never,!IO), di_done(!IO) else true),
    due(3,T3,!IO), (if Now>=T3 then aid_event(T3,!IO) else true),
    due(4,T4,!IO), (if Now>=T4 then at(4,never,!IO), ar_done(!IO) else true),
    due(5,T5,!IO), (if Now>=T5 then at(5,never,!IO), si_done(!IO) else true),
    due(6,T6,!IO), (if Now>=T6 then at(6,never,!IO), mc_done(!IO) else true),
    due(7,T7,!IO), (if Now>=T7 then at(7,never,!IO), pe_due(!IO) else true),
    due(8,T8,!IO), (if Now>=T8 then at(8,never,!IO), dsp_due(!IO) else true).

% ---------------------------------------------------------------- processor interface
:- pred pi_update(io::di,io::uo) is det.
pi_update(!IO) :- rd(pi,C,!IO), rd(pi+1,M,!IO), irq(1,(if C /\ M \= 0 then 1 else 0),!IO).
:- pred pi_cause(int::in,int::in,io::di,io::uo) is det.     % device Bit asks for an interrupt (1) or not (0)
pi_cause(Bit,On,!IO) :- rd(pi,C,!IO), B=1<<Bit, wr(pi,(if On=0 then C /\ \B else C \/ B),!IO), pi_update(!IO).

io_read(Off,Size,V,!IO) :-
    ( if Size=4 then io_read32(Off,V,!IO)
      else if Size=2 then
        ( if half_device(Off) then io_read16(Off,V,!IO)
          else io_read32(Off /\ \3,W,!IO), V=(if Off /\ 2=0 then (W>>16) /\ 0xffff else W /\ 0xffff) )
      else
        ( if half_device(Off) then io_read16(Off /\ \1,W,!IO), V=(if Off /\ 1=0 then (W>>8) /\ 255 else W /\ 255)
          else io_read32(Off /\ \3,W,!IO), V=(W>>(8*(3-(Off /\ 3)))) /\ 255 ) ).
io_write(Off,Size,V,!IO) :-
    ( if Size=4 then io_write32(Off,V,!IO)
      else if Size=2 then
        ( if half_device(Off) then io_write16(Off,V,!IO)
          else io_read32(Off /\ \3,W,!IO), io_write32(Off /\ \3,(if Off /\ 2=0 then (W /\ 0xffff) \/ (V<<16) else (W /\ 0xffff0000) \/ V),!IO) )
      else io_read32(Off /\ \3,W,!IO), S=8*(3-(Off /\ 3)), io_write32(Off /\ \3,(W /\ \(255<<S)) \/ (V<<S),!IO) ).
:- pred half_device(int::in) is semidet.                     % devices with 16-bit registers: graphics, video, sound
half_device(Off) :- ( Off<0x3000 ; Off>=0x4000, Off<0x6000 ).
:- pred io_read32(int::in,int::out,io::di,io::uo) is det.
io_read32(Off,V,!IO) :-
    ( if half_device(Off) then io_read16(Off,H,!IO), io_read16(Off+2,L,!IO), V=(H<<16) \/ L
      else if Off<0x4000 then pi_read(Off-0x3000,V,!IO)
      else if Off>=0x6000,Off<0x6400 then di_read(Off-0x6000,V,!IO)
      else if Off>=0x6400,Off<0x6800 then si_read(Off-0x6400,V,!IO)
      else if Off>=0x6800,Off<0x6c00 then exi_read(Off-0x6800,V,!IO)
      else if Off>=0x6c00,Off<0x6c40 then ai_read(Off-0x6c00,V,!IO)
      else V=0 ).
:- pred io_write32(int::in,int::in,io::di,io::uo) is det.
io_write32(Off,V,!IO) :-
    ( if half_device(Off) then io_write16(Off,(V>>16) /\ 0xffff,!IO), io_write16(Off+2,V /\ 0xffff,!IO)
      else if Off<0x4000 then pi_write(Off-0x3000,V,!IO)
      else if Off>=0x6000,Off<0x6400 then di_write(Off-0x6000,V,!IO)
      else if Off>=0x6400,Off<0x6800 then si_write(Off-0x6400,V,!IO)
      else if Off>=0x6800,Off<0x6c00 then exi_write(Off-0x6800,V,!IO)
      else if Off>=0x6c00,Off<0x6c40 then ai_write(Off-0x6c00,V,!IO)
      else true ).
:- pred io_read16(int::in,int::out,io::di,io::uo) is det.
io_read16(Off,V,!IO) :-
    ( if Off<0x1000 then cp_read(Off,V,!IO)
      else if Off<0x2000 then pe_read(Off-0x1000,V,!IO)
      else if Off<0x3000 then vi_read(Off-0x2000,V,!IO)
      else if Off<0x5000 then rd(mi+((Off>>1) /\ 63),V,!IO)
      else dsp_read(Off-0x5000,V,!IO) ).
:- pred io_write16(int::in,int::in,io::di,io::uo) is det.
io_write16(Off,V,!IO) :-
    ( if Off<0x1000 then cp_write(Off,V,!IO)
      else if Off<0x2000 then pe_write(Off-0x1000,V,!IO)
      else if Off<0x3000 then vi_write(Off-0x2000,V,!IO)
      else if Off<0x5000 then wr(mi+((Off>>1) /\ 63),V,!IO)
      else dsp_write(Off-0x5000,V,!IO) ).
:- pred pi_read(int::in,int::out,io::di,io::uo) is det.
pi_read(Off,V,!IO) :-
    ( if Off=0 then rd(pi,C,!IO), V=C \/ 0x10000
      else if Off=4 then rd(pi+1,V,!IO)
      else if Off=0xc then rd(pi+2,V,!IO)
      else if Off=0x10 then rd(pi+3,V,!IO)
      else if Off=0x14 then rd(pi+4,V,!IO)
      else if Off=0x24 then rd(pi+5,V,!IO)
      else if Off=0x2c then V=0x246500b1
      else V=0 ).
:- pred pi_write(int::in,int::in,io::di,io::uo) is det.
pi_write(Off,V,!IO) :-
    ( if Off=0 then rd(pi,C,!IO), wr(pi,C /\ \(V /\ 3),!IO), pi_update(!IO)
      else if Off=4 then wr(pi+1,V,!IO), pi_update(!IO)
      else if Off=0xc then wr(pi+2,V /\ 0x3ffffe0,!IO)
      else if Off=0x10 then wr(pi+3,V /\ 0x3ffffe0,!IO)
      else if Off=0x14 then wr(pi+4,V /\ 0x3ffffe0,!IO)
      else if Off=0x24 then wr(pi+5,V,!IO)
      else true ).

% ---------------------------------------------------------------- video interface
:- pred vi_pair(int::in,int::out,io::di,io::uo) is det.
vi_pair(Off,V,!IO) :- rd(vi+(Off>>1),H,!IO), rd(vi+(Off>>1)+1,L,!IO), V=(H<<16) \/ L.
% A frame is two fields of 262.5 lines; positions are counted in half-lines from the frame's start.
:- func halfline = int.  halfline = 15444.
:- pred vi_now(int::out,io::di,io::uo) is det.               % half-lines into the two-field frame
vi_now(H,!IO) :- now(T,!IO), H=(T // halfline) rem 1050.
:- pred vi_read(int::in,int::out,io::di,io::uo) is det.
vi_read(Off,V,!IO) :-
    ( if Off=0x2c then vi_now(H,!IO), V=(H>>1)+1
      else if Off=0x2e then now(T,!IO), V=((T rem (2*halfline))*858)//(2*halfline)+1
      else if Off<0x80 then rd(vi+(Off>>1),V,!IO)
      else V=0 ).
:- pred vi_write(int::in,int::in,io::di,io::uo) is det.
vi_write(Off,V,!IO) :-
    ( if Off=0x2c ; Off=0x2e ; Off>=0x80 then true
      else wr(vi+(Off>>1),V,!IO), (if Off>=0x30,Off<0x40 then vi_level(!IO), vi_replan(!IO) else true) ).
:- pred vi_replan(io::di,io::uo) is det.                     % (an event that is due and not yet carried out stays; it plans what follows)
vi_replan(!IO) :- now(T,!IO), due(1,D,!IO), (if D=<T then true else vi_plan(T,!IO)).
:- pred vi_level(io::di,io::uo) is det.
vi_level(!IO) :- rd(vi+0x18,A,!IO), rd(vi+0x1a,B,!IO), rd(vi+0x1c,C,!IO), rd(vi+0x1e,D,!IO),
    pi_cause(8,(if (vi_on(A) ; vi_on(B) ; vi_on(C) ; vi_on(D)) then 1 else 0),!IO).
:- pred vi_on(int::in) is semidet.
vi_on(R) :- R /\ 0x9000=0x9000.
% When display interrupt K fires next after time T.
:- pred vi_next(int::in,int::in,int::out,io::di,io::uo) is det.
vi_next(K,T,Next,!IO) :-
    vi_pair(0x30+4*K,R,!IO),
    ( if R /\ 0x10000000=0 then Next=never
      else
        Line=(R>>16) /\ 0x7ff, Hct=R /\ 0x3ff, Frame=1050*halfline,
        Pos=((int.max(Line,1)-1)*2*halfline+(Hct*2*halfline)//858) rem Frame,
        N0=(T // Frame)*Frame+Pos, Next=(if N0>T then N0 else N0+Frame) ).
% The next thing to happen on the screen after time T: a display interrupt or a field's end. What follows an event is planned from the time the event was due,
% not from when it was carried out: the next one may have fallen due in between (the game asks for an interrupt 36 cycles after a field's end).
:- pred vi_plan(int::in,io::di,io::uo) is det.
vi_plan(T,!IO) :-
    vi_next(0,T,A,!IO), vi_next(1,T,B,!IO), vi_next(2,T,C,!IO), vi_next(3,T,D,!IO),
    F=(T // field_cycles+1)*field_cycles,
    at(1,int.min(F,int.min(int.min(A,B),int.min(C,D))),!IO).
:- pred vi_event(int::in,io::di,io::uo) is det.
vi_event(T,!IO) :-
    vi_hit(0,T,!IO), vi_hit(1,T,!IO), vi_hit(2,T,!IO), vi_hit(3,T,!IO), vi_level(!IO),
    ( if T rem field_cycles=0 then rd(vi+64,F,!IO), wr(vi+64,F+1,!IO), rd(gs+63,Page,!IO), (if Page=1 then gv_flush(!IO), page_out(!IO) else scan_out(!IO)), si_poll(!IO) else true ),
    vi_plan(T,!IO).
:- pred vi_hit(int::in,int::in,io::di,io::uo) is det.
vi_hit(K,T,!IO) :- vi_next(K,T-1,N,!IO),
    (if N=T then rd(vi+0x18+2*K,R,!IO), wr(vi+0x18+2*K,R \/ 0x8000,!IO) else true).

% ---------------------------------------------------------------- serial interface: the controllers
:- pred si_read(int::in,int::out,io::di,io::uo) is det.
si_read(Off,V,!IO) :-
    ( if Off<0x30, Off rem 12=8 then rd(si+(Off>>2),V,!IO), Ch=Off//12,            % reading the second word takes the report
        rd(si+14,S,!IO), wr(si+14,S /\ \(0x20000000>>(8*Ch)),!IO), si_level(!IO)
      else if Off=0x34 then si_level(!IO), rd(si+13,V,!IO)
      else if Off>=0x80,Off<0x100 then rd(si+32+((Off-0x80)>>2),V,!IO)
      else if Off<0x40 then rd(si+(Off>>2),V,!IO)
      else V=0 ).
:- pred si_write(int::in,int::in,io::di,io::uo) is det.
si_write(Off,V,!IO) :-
    ( if Off=0x34 then
        rd(si+13,Old,!IO),
        TC=(if V /\ 0x80000000 \= 0 then 0 else Old /\ 0x80000000),                 % writing the flag clears it
        New=(V /\ 0x48ffffff) \/ TC \/ (Old /\ 0x30000000),
        wr(si+13,New,!IO),
        (if V /\ 1=1 then now(T,!IO), at(5,T+30000,!IO) else true),
        si_level(!IO)
      else if Off=0x38 then
        rd(si+14,S,!IO), Clear=V /\ 0x0f0f0f0f, wr(si+14,(S /\ \Clear) /\ 0x7fffffff,!IO)
      else if Off>=0x80,Off<0x100 then wr(si+32+((Off-0x80)>>2),V,!IO)
      else if Off<0x40 then wr(si+(Off>>2),V,!IO)
      else true ).
:- pred si_level(io::di,io::uo) is det.
si_level(!IO) :-
    rd(si+13,C,!IO), rd(si+14,S,!IO),
    C1=(if S /\ 0x20202020 \= 0 then C \/ 0x10000000 else C /\ \0x10000000), wr(si+13,C1,!IO),
    pi_cause(3,(if C1 /\ 0xc0000000=0xc0000000 then 1 else if C1 /\ 0x18000000=0x18000000 then 1 else 0),!IO).
:- pred si_report(int::in,int::out,int::out,io::di,io::uo) is det.
si_report(Ch,H,L,!IO) :-
    P=pad+8*Ch, rd(P,On,!IO),
    ( if On=0 then H=0x80000000, L=0
      else rd(P+1,B,!IO), rd(P+2,X,!IO), rd(P+3,Y,!IO), rd(P+4,CX,!IO), rd(P+5,CY,!IO), rd(P+6,TL,!IO), rd(P+7,TR,!IO),
        H=((B \/ 0x80)<<16) \/ (X<<8) \/ Y, L=(CX<<24) \/ (CY<<16) \/ (TL<<8) \/ TR ).
:- pred si_poll(io::di,io::uo) is det.
si_poll(!IO) :- rd(si+12,P,!IO), si_poll_ch(0,P,!IO), si_poll_ch(1,P,!IO), si_poll_ch(2,P,!IO), si_poll_ch(3,P,!IO), si_level(!IO).
:- pred si_poll_ch(int::in,int::in,io::di,io::uo) is det.
si_poll_ch(Ch,P,!IO) :-
    ( if P /\ (0x80>>Ch)=0 then true
      else
        si_report(Ch,H,L,!IO), wr(si+3*Ch+1,H,!IO), wr(si+3*Ch+2,L,!IO), rd(si+14,S,!IO),
        ( if H=0x80000000 then wr(si+14,S \/ (0x08000000>>(8*Ch)),!IO) else wr(si+14,S \/ (0x20000000>>(8*Ch)),!IO) ) ).
:- pred si_done(io::di,io::uo) is det.
si_done(!IO) :-
    rd(si+13,C,!IO), Ch=(C>>1) /\ 3, rd(si+32,W,!IO), Cmd=(W>>24) /\ 255, rd(pad+8*Ch,On,!IO),
    ( if On=0 then rd(si+14,S,!IO), wr(si+14,S \/ (0x08000000>>(8*Ch)),!IO), Err=0x20000000
      else
        Err=0,
        ( if Cmd=0 ; Cmd=0xff then wr(si+32,0x09000000,!IO)
          else if Cmd=0x41 ; Cmd=0x42 then si_report(Ch,H,L,!IO), wr(si+32,H,!IO), wr(si+33,L,!IO), wr(si+34,0,!IO)
          else if Cmd=0x40 then si_report(Ch,H,L,!IO), wr(si+32,H,!IO), wr(si+33,L,!IO)
          else true ) ),
    wr(si+13,(C /\ \0x20000001) \/ 0x80000000 \/ Err,!IO), si_level(!IO).

% ---------------------------------------------------------------- expansion interface: clock, settings, serial output
% A memory card of 16 Mbit sits in slot A (channel 0, select 0). Its 2 MB are at card in the module's memory, where the host can keep them.
% Channel cells: +0 status, +1 address, +2 length, +3 control, +4 data, +5 the device's command word, +6 bytes since selected
:- pred exi_read(int::in,int::out,io::di,io::uo) is det.
exi_read(Off,V,!IO) :-
    Ch=Off//20, R=(Off rem 20)>>2,
    ( if Ch>=3 then V=0
      else rd(exi+16*Ch+R,V0,!IO), V=V0 ).
:- pred exi_write(int::in,int::in,io::di,io::uo) is det.
exi_write(Off,V,!IO) :-
    Ch=Off//20, R=(Off rem 20)>>2, E=exi+16*Ch,
    ( if Ch>=3 then true
      else if R=0 then
        rd(E,Old,!IO), Flags=(Old /\ 0x80a) /\ \(V /\ 0x80a),
        wr(E,(V /\ 0x27f5) \/ Flags \/ (Old /\ 0x1000),!IO),
        (if (V /\ 0x380) \= (Old /\ 0x380) then wr(E+6,0,!IO), (if Ch=0, Old /\ 0x80 \= 0, V /\ 0x80=0 then mc_end(!IO) else if Ch=0, V /\ 0x80 \= 0, Old /\ 0x80=0 then wr(mc+2,0,!IO) else true) else true),
        exi_level(!IO)
      else if R=3 then
        wr(E+3,V,!IO), (if V /\ 1=1 then exi_transfer(Ch,V,!IO) else true)
      else wr(E+R,V,!IO) ).
:- pred exi_level(io::di,io::uo) is det.
exi_level(!IO) :- rd(exi,A0,!IO), rd(mc+5,Sw,!IO), rd(mc+6,Set,!IO), A=(if Sw \= 0,Set \= 0 then A0 \/ 2 else A0 /\ \2), wr(exi,A,!IO), rd(exi+16,B,!IO), rd(exi+32,C,!IO),
    pi_cause(4,(if (exi_on(A) ; exi_on(B) ; exi_on(C)) then 1 else 0),!IO).
:- pred exi_on(int::in) is semidet.
exi_on(S) :- ( S /\ 3=3 ; S /\ 0xc=0xc ; S /\ 0xc00=0xc00 ).
:- pred exi_transfer(int::in,int::in,io::di,io::uo) is det.
exi_transfer(Ch,V,!IO) :-
    E=exi+16*Ch, RW=(V>>2) /\ 3, rd(E,Stat,!IO), CS=(Stat>>7) /\ 7, Dev=Ch*8+CS,
    ( if V /\ 2=0 then
        N=((V>>4) /\ 3)+1, rd(E+4,D,!IO),
        ( if RW=1 then exi_out(Dev,E,D,N,!IO)
          else if RW=0 then exi_in(Dev,E,N,R,!IO), wr(E+4,u32v(R<<(8*(4-N))),!IO)
          else exi_in(Dev,E,N,R,!IO), exi_out(Dev,E,D,N,!IO), wr(E+4,u32v(R<<(8*(4-N))),!IO) )
      else
        rd(E+1,A,!IO), rd(E+2,L,!IO),
        ( if Dev=1 then rd(mc+3,CA,!IO), (if RW=1 then mc_program_dma(A /\ 0x1ffffff,CA,L,!IO) else mc_copy_out(A /\ 0x1ffffff,CA,L,!IO))
          else if RW=1 then exi_dma_out(Dev,E,A,L,!IO) else exi_dma_in(Dev,E,A,L,!IO) ) ),
    wr(E+3,V /\ \1,!IO), rd(E,S,!IO), wr(E,S \/ 8,!IO), exi_level(!IO).
:- pred exi_dma_in(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
exi_dma_in(Dev,E,A,L,!IO) :- (if L<4 then true else exi_in(Dev,E,4,V,!IO), w32(A /\ 0x3ffffff,V,!IO), exi_dma_in(Dev,E,A+4,L-4,!IO)).
:- pred exi_dma_out(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
exi_dma_out(Dev,E,A,L,!IO) :- (if L<4 then true else m32(A /\ 0x3ffffff,V,!IO), exi_out(Dev,E,V,4,!IO), exi_dma_out(Dev,E,A+4,L-4,!IO)).
% The device on channel 0, select 1: the first four bytes are an address (top bit: write), then data.
:- pred exi_out(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
exi_out(Dev,E,D,N,!IO) :-
    rd(E+6,K,!IO), wr(E+6,K+N,!IO),
    ( if Dev=1 then mc_out(D,N,!IO)
      else if K<4 then
        rd(E+5,C,!IO), wr(E+5,(if K=0 then D else u32v(C<<(8*N)) \/ (D>>(32-8*N))),!IO)
      else if Dev=2 then
        rd(E+5,C,!IO), A=(C>>6) /\ 0x1ffffff, Base=A-0x800000,
        ( if A>=0x800004,A<0x800014 then exi_sram_put((A-0x800004)*4+K-4,D,N,!IO)
          else if A=0x800400 then uart(D,N,!IO)
          else if Base=0 then true
          else true )
      else true ).
:- pred exi_in(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
exi_in(Dev,E,N,V,!IO) :-
    rd(E+6,K,!IO), wr(E+6,K+N,!IO),
    ( if Dev=1 then mc_in(N,0,V,!IO)
      else if Dev=2 then
        rd(E+5,C,!IO), A=(C>>6) /\ 0x1ffffff,
        ( if A=0x800000 then V=850000000>>(8*(4-N))
          else if A>=0x800004,A<0x800014 then exi_sram_get((A-0x800004)*4+K-4,N,0,V,!IO)
          else V=0 )
      else V=(1<<(8*N))-1 ).
:- pred exi_sram_get(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
exi_sram_get(I,N,V0,V,!IO) :- (if N=0 then V=V0 else rd(sram+(I /\ 63),B,!IO), exi_sram_get(I+1,N-1,(V0<<8) \/ B,V,!IO)).
:- pred exi_sram_put(int::in,int::in,int::in,io::di,io::uo) is det.
exi_sram_put(I,D,N,!IO) :- (if N=0 then true else wr(sram+(I /\ 63),(D>>24) /\ 255,!IO), exi_sram_put(I+1,u32v(D<<8),N-1,!IO)).
% Text the program prints goes to a ring the host can read.
:- func log = int.  log = 0x4000.                             % 0x3fff characters, their count at log+0x3fff
:- pred uart(int::in,int::in,io::di,io::uo) is det.
uart(D,N,!IO) :- (if N=0 then true else rd(log+0x3fff,K,!IO), wr(log+(K rem 0x3fff),(D>>24) /\ 255,!IO), wr(log+0x3fff,K+1,!IO), uart(u32v(D<<8),N-1,!IO)).

% ---------------------------------------------------------------- memory card
% mc: +1 command, +2 bytes of it seen, +3 address, +4 status, +5 interrupts wanted, +6 interrupt, +7 times written (for the host); the page being written at mcb
:- func mc = int.    mc = 0x3d0.
:- func mcb = int.   mcb = 0x16b200.
:- func card = int.  card = 0x2800000.
:- func card_size = int.  card_size = 0x200000.
:- pred mc_reset(io::di,io::uo) is det.
mc_reset(!IO) :-
    wr(mc+4,0xc1,!IO), rd(exi,S,!IO), wr(exi,S \/ 0x1000,!IO), wr(sram+0x3a,255,!IO), wr(sram+0x3b,255,!IO),
    mc_fill(card,0xffffffff,card_size>>2,!IO),
    % a formatted card: header, two directories, two block maps. The serial number is the card's own (zero, as the settings memory has it) scrambled by the time of formatting.
    mc_serial(0,0x1234567,!IO), w32(card+12,0,!IO), w32(card+16,0x1234567,!IO), w32(card+20,0,!IO), w32(card+24,0,!IO), w32(card+28,0,!IO), w32(card+32,16,!IO), w16(card+36,0,!IO),
    mc_sum(card,0x1fc,card+0x1fc,!IO),
    mc_dir(card+0x2000,!IO), mc_dir(card+0x4000,!IO), mc_map(card+0x6000,!IO), mc_map(card+0x8000,!IO).
:- pred mc_fill(int::in,int::in,int::in,io::di,io::uo) is det.
mc_fill(P,V,N,!IO) :- (if N=0 then true else w32(P,V,!IO), mc_fill(P+4,V,N-1,!IO)).
:- pred mc_serial(int::in,int::in,io::di,io::uo) is det.
mc_serial(I,R,!IO) :-
    ( if I=12 then true
      else R1=((R*0x41c64e6d+0x3039) /\ 0x7fffffffffffffff)>>16, w8(card+I,R1 /\ 255,!IO), R2=((R1*0x41c64e6d+0x3039)>>16) /\ 0x7fff, mc_serial(I+1,R2,!IO) ).
:- pred mc_sum(int::in,int::in,int::in,io::di,io::uo) is det.
mc_sum(P,N,D,!IO) :- mc_sums(P,N,0,A,0,B,!IO), w16(D,(if A=0xffff then 0 else A),!IO), w16(D+2,(if B=0xffff then 0 else B),!IO).
:- pred mc_sums(int::in,int::in,int::in,int::out,int::in,int::out,io::di,io::uo) is det.
mc_sums(P,N,!A,!B,!IO) :- (if N=<0 then true else m16(P,V,!IO), !:A=(!.A+V) /\ 0xffff, !:B=(!.B+(V `xor` 0xffff)) /\ 0xffff, mc_sums(P+2,N-2,!A,!B,!IO)).
:- pred mc_dir(int::in,io::di,io::uo) is det.
mc_dir(P,!IO) :- w16(P+0x1ffa,0,!IO), mc_sum(P,0x1ffc,P+0x1ffc,!IO).
:- pred mc_map(int::in,io::di,io::uo) is det.
mc_map(P,!IO) :- mc_fill(P,0,0x800,!IO), w16(P+6,251,!IO), w16(P+8,4,!IO), mc_sum(P+4,0x1ffc,P,!IO).
:- pred mc_out(int::in,int::in,io::di,io::uo) is det.
mc_out(D,N,!IO) :- (if N=0 then true else mc_byte((D>>24) /\ 255,_,!IO), mc_out(u32v(D<<8),N-1,!IO)).
:- pred mc_in(int::in,int::in,int::out,io::di,io::uo) is det.
mc_in(N,V0,V,!IO) :- (if N=0 then V=V0 else mc_byte(0,B,!IO), mc_in(N-1,(V0<<8) \/ B,V,!IO)).
% One byte each way. Commands: 0 identity, 0x52 read, 0x81 interrupts, 0x83 status, 0x85 maker, 0x89 clear status, 0xf1 erase a sector, 0xf2 write a page.
:- pred mc_byte(int::in,int::out,io::di,io::uo) is det.
mc_byte(B,R,!IO) :-
    rd(mc+2,K,!IO), rd(mc+1,C,!IO), rd(mc+3,A,!IO), wr(mc+2,K+1,!IO),
    ( if K=0 then
        wr(mc+1,B,!IO), R=255,
        ( if B=0x89 then rd(mc+4,S,!IO), wr(mc+4,(S /\ 0xe7) \/ 1,!IO), wr(mc+6,0,!IO), wr(mc+2,0,!IO), exi_level(!IO) else true )
      else if C=0 then R=(if K=1 then 0x80 else (16>>(24-((K-2) /\ 3)*8)) /\ 255)
      else if C=0x52 then
        wr(mc+3,mc_address(K,B,A),!IO),
        ( if K>=9 then m8(card+(A /\ (card_size-1)),R,!IO), wr(mc+3,(A /\ \0x1ff) \/ ((A+1) /\ 0x1ff),!IO) else R=255 )
      else if C=0x83 then rd(mc+4,R,!IO)
      else if C=0x85 then R=(if K /\ 1=1 then 0xc2 else 0x21)
      else if C=0x81 then R=255, (if K=1 then wr(mc+5,B,!IO), exi_level(!IO) else true)
      else if C=0xf1 then R=255, wr(mc+3,(if K<3 then mc_address(K,B,A) else A),!IO)
      else if C=0xf2 then R=255, wr(mc+3,mc_address(K,B,A),!IO), (if K>=5 then wr(mcb+((K-5) /\ 127),B,!IO) else true)
      else R=255 ).
:- func mc_address(int,int,int) = int.
mc_address(K,B,A) = (if K=1 then B<<17 else if K=2 then A \/ (B<<9) else if K=3 then A \/ ((B /\ 3)<<7) else if K=4 then A \/ (B /\ 127) else A).
:- pred mc_end(io::di,io::uo) is det.                        % deselected: erases and writes happen now and report a little later
mc_end(!IO) :-
    rd(mc+1,C,!IO), rd(mc+2,K,!IO), rd(mc+3,A,!IO),
    ( if C=0xf1, K>2 then mc_fill(card+(A /\ (card_size-1) /\ \0x1fff),0xffffffff,0x800,!IO), mc_busy(!IO)
      else if C=0xf2, K>=5 then mc_page(0,K-5,A,!IO), mc_busy(!IO)
      else true ).
:- pred mc_busy(io::di,io::uo) is det.
mc_busy(!IO) :- rd(mc+4,S,!IO), wr(mc+4,(S \/ 0x80) /\ 0xfe,!IO), rd(mc+7,N,!IO), wr(mc+7,N+1,!IO), now(T,!IO), at(6,T+5000,!IO).
:- pred mc_done(io::di,io::uo) is det.
mc_done(!IO) :- rd(mc+4,S,!IO), wr(mc+4,(S \/ 1) /\ 0x7f,!IO), wr(mc+6,1,!IO), exi_level(!IO).
:- pred mc_page(int::in,int::in,int::in,io::di,io::uo) is det.
mc_page(I,N,A,!IO) :- (if I>=N then wr(mc+3,A,!IO) else rd(mcb+(I /\ 127),B,!IO), w8(card+(A /\ (card_size-1)),B,!IO), mc_page(I+1,N,(A /\ \0x1ff) \/ ((A+1) /\ 0x1ff),!IO)).
:- pred mc_copy_out(int::in,int::in,int::in,io::di,io::uo) is det.
mc_copy_out(D,A,N,!IO) :- (if N=<0 then true else m8(card+(A /\ (card_size-1)),B,!IO), w8(D,B,!IO), mc_copy_out(D+1,A+1,N-1,!IO)).
:- pred mc_program_dma(int::in,int::in,int::in,io::di,io::uo) is det.
mc_program_dma(P,A,N,!IO) :- (if N=<0 then true else m8(P,B,!IO), w8(card+(A /\ (card_size-1)),B,!IO), mc_program_dma(P+1,A+1,N-1,!IO)).

% ---------------------------------------------------------------- disc drive
% cells: +0 status, +1 cover, +2..4 command, +5 address, +6 length, +7 control, +8 immediate, +9 configuration
:- pred di_read(int::in,int::out,io::di,io::uo) is det.
di_read(Off,V,!IO) :- (if Off<0x28 then rd(di+(Off>>2),V,!IO) else V=0).
:- pred di_write(int::in,int::in,io::di,io::uo) is det.
di_write(Off,V,!IO) :-
    ( if Off=0 then rd(di,O,!IO), Fl=(O /\ 0x54) /\ \(V /\ 0x54), wr(di,(V /\ 0x2a) \/ Fl,!IO), di_level(!IO)
      else if Off=4 then rd(di+1,O,!IO), wr(di+1,(V /\ 2) \/ ((O /\ 4) /\ \(V /\ 4)),!IO), di_level(!IO)
      else if Off=0x1c then wr(di+7,V /\ 7,!IO), (if V /\ 1=1 then di_start(!IO) else true)
      else if Off<0x28 then wr(di+(Off>>2),V,!IO)
      else true ).
:- pred di_level(io::di,io::uo) is det.
di_level(!IO) :- rd(di,S,!IO), rd(di+1,C,!IO),
    pi_cause(2,(if S /\ 6=6 then 1 else if S /\ 0x18=0x18 then 1 else if S /\ 0x60=0x60 then 1 else if C /\ 6=6 then 1 else 0),!IO).
:- pred di_start(io::di,io::uo) is det.
di_start(!IO) :-
    rd(di+2,C0,!IO), rd(di+6,Len,!IO), now(T,!IO), Cmd=(C0>>24) /\ 255,
    Wait=(if Cmd=0xa8 then 8200000+Len*20 else 100000),       % (a field at least, so that a page has the time between two fields to fetch what is asked for)
    at(2,T+Wait,!IO).
:- pred di_done(io::di,io::uo) is det.
di_done(!IO) :-
    rd(di+2,C0,!IO), rd(di+3,C1,!IO), rd(di+5,A,!IO), rd(di+6,Len,!IO), Cmd=(C0>>24) /\ 255,
    ( if Cmd=0xa8 then disc_read((if C0 /\ 0xff=0x40 then 0 else u32v(C1<<2)),Len,A /\ 0x1ffffff,Got,!IO), (if Got=1 then wr(di+5,A+Len,!IO), wr(di+6,0,!IO) else true)
      else Got=1, ( if Cmd=0x12 then w32(A /\ 0x1ffffff,0,!IO), w32((A+4) /\ 0x1ffffff,0x20010608,!IO), w32((A+8) /\ 0x1ffffff,0x61000000,!IO), wr(di+6,0,!IO)
      else wr(di+8,0,!IO) ) ),
    % the drive takes as long as the host needs: the program runs on meanwhile, as it does on the console
    ( if Got=0 then now(T,!IO), at(2,T+500000,!IO)
      else rd(di+7,R,!IO), wr(di+7,R /\ \1,!IO), rd(di,S,!IO), wr(di,S \/ 0x10,!IO), di_level(!IO) ).

% ---------------------------------------------------------------- audio interface
% cells: +0 control, +1 volume, +2 samples counted, +3 interrupt at, +4..5 the time counting started (low, high)
:- func ai_rate(int) = int.  ai_rate(C) = (if C /\ 2=0 then 30375 else 20250).      % cycles for two samples, by the control register's stream rate: 32 or 48 kHz
:- pred ai_count(int::out,io::di,io::uo) is det.
ai_count(N,!IO) :- rd(ai,C,!IO), rd(ai+2,N0,!IO),
    ( if C /\ 1=0 then N=N0 else now(T,!IO), rd(ai+4,L,!IO), rd(ai+5,H,!IO), N=u32v(N0+2*(T-((H<<32) \/ L))//ai_rate(C)) ).
:- pred ai_read(int::in,int::out,io::di,io::uo) is det.
ai_read(Off,V,!IO) :- (if Off=8 then ai_count(V,!IO) else if Off<0x10 then rd(ai+(Off>>2),V,!IO) else V=0).
:- pred ai_write(int::in,int::in,io::di,io::uo) is det.
ai_write(Off,V,!IO) :-
    ( if Off=0 then
        ai_count(N,!IO), rd(ai,O,!IO), wr(ai,(V /\ 0x57) \/ ((O /\ 8) /\ \(V /\ 8)),!IO),
        wr(ai+2,(if V /\ 0x20 \= 0 then 0 else N),!IO), now(T,!IO), wr(ai+4,u32v(T),!IO), wr(ai+5,u32v(T>>32),!IO)
      else if Off=8 then wr(ai+2,V,!IO), now(T,!IO), wr(ai+4,u32v(T),!IO), wr(ai+5,u32v(T>>32),!IO)
      else if Off<0x10 then wr(ai+(Off>>2),V,!IO)
      else true ).

% ---------------------------------------------------------------- sound processor interface
% halfwords by address: 0..1 mail to the processor, 2..3 mail from it, 5 control, 9 sound RAM size, 11 mode, 16..21 sound RAM DMA, 24..25 and 27 sound DMA, 29 blocks left
:- pred dsp_read(int::in,int::out,io::di,io::uo) is det.
dsp_read(Off,V,!IO) :-
    ( if Off=4 then mail_out(M,!IO), V=(M>>16) /\ 0xffff
      else if Off=6 then mail_out(M,!IO), V=M /\ 0xffff, mail_taken(!IO)
      else if Off=0 then V=0
      else if Off=0x0a then rd(dsp+5,V0,!IO), V=V0 /\ \0x600
      else if Off=0x16 then rd(dsp+11,V0,!IO), V=V0 \/ 1
      else if Off=0x3a then aid_left(V,!IO)
      else if Off<0x80 then rd(dsp+(Off>>1),V,!IO)
      else V=0 ).
:- pred dsp_write(int::in,int::in,io::di,io::uo) is det.
dsp_write(Off,V,!IO) :-
    ( if Off=0 then wr(dsp,V,!IO)
      else if Off=2 then wr(dsp+1,V,!IO), rd(dsp,H,!IO), mail_in((H<<16) \/ V,!IO)
      else if Off=0x0a then
        rd(dsp+5,O,!IO),
        ( if V /\ 1=1 then dsp_restart(!IO) else true ),
        Fl=(O /\ 0xa8) /\ \(V /\ 0xa8),
        wr(dsp+5,(V /\ 0x156) \/ Fl \/ (V /\ 4) \/ (V /\ 0x800),!IO),
        ( if O /\ 4 \= 0, V /\ 4=0 then dsp_running(!IO) else true ),
        dsp_level(!IO)
      else if Off=0x2a then wr(dsp+21,V,!IO), ar_start(!IO)
      else if Off=0x36 then
        rd(dsp+27,O,!IO), wr(dsp+27,V,!IO),
        ( if O /\ 0x8000=0, V /\ 0x8000 \= 0 then aid_load(!IO), now(T,!IO), wr(dsh+6,1,!IO), at(3,T+1000,!IO)
          else if V /\ 0x8000=0 then at(3,never,!IO), wr(dsh+4,0,!IO)
          else true )
      else if Off<0x80 then wr(dsp+(Off>>1),V,!IO)
      else true ).
:- pred dsp_level(io::di,io::uo) is det.
dsp_level(!IO) :- rd(dsp+5,C,!IO),
    pi_cause(6,(if C /\ 0x18=0x18 then 1 else if C /\ 0x60=0x60 then 1 else if C /\ 0x180=0x180 then 1 else 0),!IO).
:- pred dsp_flag(int::in,io::di,io::uo) is det.
dsp_flag(B,!IO) :- rd(dsp+5,C,!IO), wr(dsp+5,C \/ B,!IO), dsp_level(!IO).
% Sound RAM transfers.
:- pred ar_start(io::di,io::uo) is det.
ar_start(!IO) :-
    rd(dsp+16,MH,!IO), rd(dsp+17,ML,!IO), rd(dsp+18,AH,!IO), rd(dsp+19,AL,!IO), rd(dsp+20,CH,!IO), rd(dsp+21,CL,!IO),
    M=((MH<<16) \/ ML) /\ 0x1ffffe0, A=((AH<<16) \/ AL) /\ 0x3ffffe0, N=(((CH /\ 0x3ff)<<16) \/ CL) /\ \31,
    ( if CH /\ 0x8000=0 then ar_out(M,A,N,!IO) else ar_in(M,A,N,!IO) ),
    wr(dsp+20,CH /\ 0x8000,!IO), wr(dsp+21,0,!IO), rd(dsp+5,C,!IO), wr(dsp+5,C \/ 0x200,!IO),
    now(T,!IO), at(4,T+N*6+500,!IO).
:- pred ar_out(int::in,int::in,int::in,io::di,io::uo) is det.   % main memory to sound RAM
ar_out(M,A,N,!IO) :- (if N=<0 then true else (if A<0x1000000 then m32(M,V,!IO), w32(0x3000000+A,V,!IO) else true), ar_out(M+4,A+4,N-4,!IO)).
:- pred ar_in(int::in,int::in,int::in,io::di,io::uo) is det.
ar_in(M,A,N,!IO) :- (if N=<0 then true else (if A<0x1000000 then m32(0x3000000+A,V,!IO) else V=0), w32(M,V,!IO), ar_in(M+4,A+4,N-4,!IO)).
:- pred ar_done(io::di,io::uo) is det.
ar_done(!IO) :- rd(dsp+5,C,!IO), wr(dsp+5,C /\ \0x200,!IO), dsp_flag(0x20,!IO).
% Sound DMA: blocks of eight sample pairs go to the speakers; a buffer's end loads the next one and interrupts.
% dsh: +4 blocks left, +5 address, +6 the first interrupt is owed
:- pred aid_load(io::di,io::uo) is det.
aid_load(!IO) :- rd(dsp+24,H,!IO), rd(dsp+25,L,!IO), rd(dsp+27,N,!IO), wr(dsh+5,((H<<16) \/ L) /\ 0x1ffffe0,!IO), wr(dsh+4,N /\ 0x7fff,!IO).
:- pred aid_left(int::out,io::di,io::uo) is det.
aid_left(N,!IO) :- rd(dsh+4,N0,!IO), N=(if N0>0 then N0-1 else 0).
:- pred aid_event(int::in,io::di,io::uo) is det.
aid_event(T,!IO) :-
    rd(dsh+6,First,!IO), rd(dsp+27,Ctl,!IO), rd(ai,A,!IO), Cyc=(if A /\ 0x40=0 then 81000 else 121500),
    wr(host+3,(if A /\ 0x40=0 then 48000 else 32000),!IO),
    ( if First=1 then wr(dsh+6,0,!IO), dsp_flag(8,!IO), at(3,T+Cyc,!IO)
      else
        rd(dsh+4,N,!IO), rd(dsh+5,P,!IO), aid_block(P,8,!IO), wr(dsh+5,P+32,!IO),
        ( if N>1 then wr(dsh+4,N-1,!IO), at(3,T+Cyc,!IO)
          else if Ctl /\ 0x8000 \= 0 then aid_load(!IO), dsp_flag(8,!IO), at(3,T+Cyc,!IO)
          else at(3,never,!IO) ) ).
:- pred aid_block(int::in,int::in,io::di,io::uo) is det.
aid_block(P,N,!IO) :-
    ( if N=0 then true
      else rd(host+2,K,!IO), m32(P,V,!IO), (if K<0x2000 then wr(audio+K,V,!IO), wr(host+2,K+1,!IO) else true), aid_block(P+4,N-1,!IO) ).

% ---------------------------------------------------------------- the sound processor, done at command level
% dsh: +0 mails waiting, +1 the stage of a program start, +2 program running (0 the chip's own, 1 start-up, 2 mixer), +3 last mail's parameter, +10..11 where the program to be loaded is and its length, +12 a checksum of it, +13 the limiter's place, +16.. the mails
:- pred dsp_restart(io::di,io::uo) is det.
dsp_restart(!IO) :- wr(dsh,0,!IO), wr(dsh+1,0,!IO), wr(dsh+2,0,!IO), wr(dsh+3,0,!IO).
:- pred dsp_running(io::di,io::uo) is det.
dsp_running(!IO) :- rd(dsh+2,P,!IO), (if P=0 then
        % started after a reset: a start-up program placed in its memory by DMA answers once; the chip's own program greets
        rd(dsp+5,C,!IO), (if C /\ 0x800 \= 0 then mail_put(0x8071feed,0,!IO) else wr(dsh+2,1,!IO), mail_put(0x80544348,0,!IO))
      else true).
:- pred mail_put(int::in,int::in,io::di,io::uo) is det.
mail_put(M,Int,!IO) :- rd(dsh,N,!IO), (if N<8 then wr(dsh+16+N,M,!IO), wr(dsh,N+1,!IO) else true), (if Int=1 then dsp_flag(0x80,!IO) else true).
:- pred mail_out(int::out,io::di,io::uo) is det.
mail_out(M,!IO) :- rd(dsh,N,!IO), (if N=0 then M=0 else rd(dsh+16,M,!IO)).
:- pred mail_taken(io::di,io::uo) is det.
mail_taken(!IO) :- rd(dsh,N,!IO), (if N=0 then true else mail_shift(1,N,!IO), wr(dsh,N-1,!IO)).
:- pred mail_shift(int::in,int::in,io::di,io::uo) is det.
mail_shift(K,N,!IO) :- (if K>=N then true else rd(dsh+16+K,V,!IO), wr(dsh+15+K,V,!IO), mail_shift(K+1,N,!IO)).
:- pred mail_in(int::in,io::di,io::uo) is det.
mail_in(M,!IO) :-
    rd(dsh+2,P,!IO), rd(dsh+3,Par,!IO),
    ( if P=2 then mixer_mail(M,!IO)
      else if Par=0 then (if (M>>16)=0x80f3 then wr(dsh+3,M,!IO) else mail_put(0xfeee0000 \/ (M /\ 0xffff),0,!IO))
      else wr(dsh+3,0,!IO),
        ( if Par=0x80f3a001 then wr(dsh+10,M /\ 0x1ffffff,!IO)
          else if Par=0x80f3a002 then wr(dsh+11,M /\ 0xffff,!IO)
          else if Par=0x80f3d001 then rd(dsh+10,A,!IO), rd(dsh+11,N,!IO), program_sum(A,N,0,Sum,!IO), wr(dsh+12,Sum,!IO), wr(dsh+2,2,!IO), wr(dsh+7,0,!IO), mail_put(0xdcd10000,1,!IO)
          else true ) ).
:- pred program_sum(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
program_sum(A,N,S0,S,!IO) :- (if N=<0 then S=S0 else m8(A,B,!IO), X=S0 `xor` B, program_sum(A+1,N-1,((X<<3) \/ (X>>29)) /\ 0xffffffff,S,!IO)).
:- pred mixer_mail(int::in,io::di,io::uo) is det.
mixer_mail(M,!IO) :-
    rd(dsh+7,Want,!IO),
    ( if Want=1 then wr(dsh+7,0,!IO), wr(dsh+8,M,!IO), ax_run(M /\ 0x1ffffff,0,!IO), now(T,!IO), at(8,T+100000,!IO)
      else if (M>>16)=0xbabe then wr(dsh+7,1,!IO), wr(dsh+9,M /\ 0xffff,!IO)
      else if M=0xcdd10000 then mail_put(0xdcd10001,1,!IO)
      else if M=0xcdd10001 ; M=0xcdd10002 then wr(dsh+2,0,!IO), wr(dsh+3,0,!IO), mail_put(0x8071feed,0,!IO)
      else true ).
:- pred dsp_due(io::di,io::uo) is det.
dsp_due(!IO) :- mail_put(0xdcd10002,1,!IO).

% ---------------------------------------------------------------- the mixer program, at the level of its command list
% Nine buffers of 160 samples (5 ms at 32 kHz): main left, right, surround, then the same for the two auxiliary buses.
:- func axb = int.  axb = 0x16a000.
:- func axp = int.  axp = 0x16b000.        % the voice being worked on, its halfwords as in memory
:- func axs = int.  axs = 0x16b100.        % its decoder: +0 address, +1 and +2 the last two samples, +3 predictor and scale, +4 no more to read
:- func axv = int.  axv = 0x16b140.        % 32 samples of the voice
:- pred hw(int::in,int::out,io::di,io::uo) is det.
hw(P,V,!IO) :- m16(P /\ 0x1ffffff,V,!IO).
:- pred addr_at(int::in,int::out,io::di,io::uo) is det.
addr_at(P,A,!IO) :- hw(P,H,!IO), hw(P+2,L,!IO), A=((H<<16) \/ L) /\ 0x1ffffff.
:- pred ax_run(int::in,int::in,io::di,io::uo) is det.
ax_run(P,N,!IO) :-
    hw(P,C,!IO), addr_at(P+2,A,!IO), addr_at(P+6,B,!IO),
    ( if N>400 ; C=0x0f then true
      else if C=0 then ax_setup(0,A,!IO), ax_run(P+6,N+1,!IO)
      else if C=1 then
        hw(P+6,V0,!IO), hw(P+8,V1,!IO), hw(P+10,V2,!IO), ax_mix_in(0,480,A,V0,!IO), ax_mix_in(480,480,A,V1,!IO), ax_mix_in(960,480,A,V2,!IO), ax_run(P+12,N+1,!IO)
      else if C=2 then wr(axs+8,A,!IO), ax_run(P+6,N+1,!IO)
      else if C=3 then rd(axs+8,V,!IO), ax_voices(V,0,!IO), ax_run(P+2,N+1,!IO)
      else if C=4 then ax_out(480,480,A,!IO), ax_mix_in(0,480,B,0x8000,!IO), ax_run(P+10,N+1,!IO)
      else if C=5 then ax_out(960,480,A,!IO), ax_mix_in(0,480,B,0x8000,!IO), ax_run(P+10,N+1,!IO)
      else if C=6 then ax_out(0,480,A,!IO), ax_run(P+6,N+1,!IO)
      else if C=7 then ax_in(0,160,A,1,!IO), ax_in(160,160,A,1,!IO), clear(axb+320,axb+480,!IO), ax_run(P+6,N+1,!IO)
      else if C=8 then ax_run(P+22,N+1,!IO)
      else if C=9 then ax_mix_in(0,480,A,0x8000,!IO), ax_run(P+6,N+1,!IO)
      else if C=0x0a ; C=0x0b ; C=0x0c then ax_run(P+2,N+1,!IO)
      else if C=0x0d then ax_run(A,N+1,!IO)
      else if C=0x0e then ax_out(320,160,A,!IO), ax_speakers(0,B,!IO), ax_run(P+10,N+1,!IO)
      else if C=0x10 then ax_out(960,320,A,!IO), ax_mix_lr(0,B,!IO), ax_run(P+10,N+1,!IO)
      else if C=0x11 then ax_in(0,160,A,-1,!IO), ax_in(160,160,A,1,!IO), clear(axb+320,axb+480,!IO), ax_run(P+6,N+1,!IO)
      else if C=0x12 then hw(P+2,Th,!IO), hw(P+4,Rel,!IO), addr_at(P+6,Tab,!IO), ax_limit(Th,Rel,Tab,!IO), ax_run(P+10,N+1,!IO)
      else if C=0x13 then
        addr_at(P+10,D0,!IO), addr_at(P+14,D1,!IO), addr_at(P+18,D2,!IO), addr_at(P+22,D3,!IO),
        ax_out(480,480,A,!IO), ax_out(1280,160,B,!IO), ax_mix_in(0,160,D0,0x8000,!IO), ax_mix_in(160,160,D1,0x8000,!IO), ax_mix_in(960,160,D2,0x8000,!IO), ax_mix_in(1120,160,D3,0x8000,!IO), ax_run(P+26,N+1,!IO)
      else wr(axs+9,C,!IO) ).
% The limiter: when a sample of the two main buses is above the threshold, the next of eleven falling ramps is laid over them, and then the rising ones, last first.
:- pred ax_limit(int::in,int::in,int::in,io::di,io::uo) is det.
ax_limit(Th,Rel,Tab,!IO) :-
    rd(dsh+13,Pos,!IO), ax_above(0,Th,Hot,!IO),
    ( if Hot=1 then ax_ramp_on(0,Tab+Pos*320,!IO), wr(dsh+13,Rel,!IO)
      else if Pos>0 then ax_ramp_on(0,Tab+(11+Pos-1)*320,!IO), wr(dsh+13,Pos-1,!IO)
      else true ).
:- pred ax_above(int::in,int::in,int::out,io::di,io::uo) is det.
ax_above(I,Th,R,!IO) :- (if I=320 then R=0 else rd(axb+I,V,!IO), X=s32w(V), (if ( X>Th ; X < -Th ) then R=1 else ax_above(I+1,Th,R,!IO))).
:- pred ax_ramp_on(int::in,int::in,io::di,io::uo) is det.
ax_ramp_on(I,T,!IO) :-
    ( if I=160 then true
      else hw(T+2*I,K,!IO), rd(axb+I,L,!IO), rd(axb+160+I,R,!IO), wr(axb+I,u32v((s32w(L)*K)>>15),!IO), wr(axb+160+I,u32v((s32w(R)*K)>>15),!IO), ax_ramp_on(I+1,T,!IO) ).
:- pred ax_setup(int::in,int::in,io::di,io::uo) is det.
ax_setup(K,A,!IO) :-
    ( if K=9 then true
      else hw(A+6*K,H,!IO), hw(A+6*K+2,L,!IO), hw(A+6*K+4,D,!IO), ax_ramp(0,axb+160*K,s32w((H<<16) \/ L),s16v(D),!IO), ax_setup(K+1,A,!IO) ).
:- func s32w(int) = int.  s32w(V) = ((V /\ 0xffffffff) `xor` 0x80000000) - 0x80000000.
:- pred ax_ramp(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ax_ramp(I,P,V,D,!IO) :- (if I=160 then true else wr(P+I,u32v(if V=0 then 0 else V+I*D),!IO), ax_ramp(I+1,P,V,D,!IO)).
:- pred ax_mix_in(int::in,int::in,int::in,int::in,io::di,io::uo) is det.          % add N samples from memory, at a volume
ax_mix_in(K,N,A,Vol,!IO) :- (if N=0 then true else m32(A,V,!IO), rd(axb+K,O,!IO), wr(axb+K,u32v(O+((s32w(V)*Vol)>>15)),!IO), ax_mix_in(K+1,N-1,A+4,Vol,!IO)).
:- pred ax_in(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ax_in(K,N,A,Sign,!IO) :- (if N=0 then true else m32(A,V,!IO), wr(axb+K,u32v(Sign*s32w(V)),!IO), ax_in(K+1,N-1,A+4,Sign,!IO)).
:- pred ax_out(int::in,int::in,int::in,io::di,io::uo) is det.
ax_out(K,N,A,!IO) :- (if N=0 ; A=0 then true else rd(axb+K,V,!IO), w32(A,V,!IO), ax_out(K+1,N-1,A+4,!IO)).
:- pred ax_mix_lr(int::in,int::in,io::di,io::uo) is det.
ax_mix_lr(I,A,!IO) :-
    ( if I=160 then true
      else m32(A+4*I,L,!IO), m32(A+640+4*I,R,!IO), rd(axb+I,OL,!IO), rd(axb+160+I,OR,!IO),
        wr(axb+960+I,L,!IO), wr(axb+I,u32v(OL+L),!IO), wr(axb+1120+I,R,!IO), wr(axb+160+I,u32v(OR-R),!IO), ax_mix_lr(I+1,A,!IO) ).
:- func c16(int) = int.  c16(V) = int.max(-32768,int.min(32767,V)).
:- pred ax_speakers(int::in,int::in,io::di,io::uo) is det.
ax_speakers(I,A,!IO) :-
    ( if I=160 then true
      else rd(axb+I,L,!IO), rd(axb+160+I,R,!IO), w16(A+4*I,c16(s32w(R)) /\ 0xffff,!IO), w16(A+4*I+2,c16(s32w(L)) /\ 0xffff,!IO), ax_speakers(I+1,A,!IO) ).
% Voices: a list in memory. Each is taken in, played for five milliseconds and written back.
:- pred ax_voices(int::in,int::in,io::di,io::uo) is det.
ax_voices(P,N,!IO) :-
    ( if P=0 ; N>=128 then true
      else
        ax_get(0,94,P,!IO), rd(axp+39,UH,!IO), rd(axp+40,UL,!IO),
        ax_ms(0,((UH<<16) \/ UL) /\ 0x1ffffff,0,!IO),
        ax_put(0,94,P,!IO), rd(axp,H,!IO), rd(axp+1,L,!IO), ax_voices(((H<<16) \/ L) /\ 0x1ffffff,N+1,!IO) ).
:- pred ax_get(int::in,int::in,int::in,io::di,io::uo) is det.
ax_get(I,N,P,!IO) :- (if I=N then true else hw(P+2*I,V,!IO), wr(axp+I,V,!IO), ax_get(I+1,N,P,!IO)).
:- pred ax_put(int::in,int::in,int::in,io::di,io::uo) is det.
ax_put(I,N,P,!IO) :- (if I=N then true else rd(axp+I,V,!IO), w16((P+2*I) /\ 0x1ffffff,V,!IO), ax_put(I+1,N,P,!IO)).
:- pred ax_ms(int::in,int::in,int::in,io::di,io::uo) is det.
ax_ms(Ms,Up,Done,!IO) :-
    ( if Ms=5 then true
      else
        rd(axp+34+Ms,K,!IO), ax_updates(int.min(K,64-Done),Up+4*Done,!IO),
        rd(axp+7,Run,!IO), (if Run=1 then ax_voice(Ms*32,!IO) else true),
        ax_ms(Ms+1,Up,Done+int.min(K,64-Done),!IO) ).
:- pred ax_updates(int::in,int::in,io::di,io::uo) is det.
ax_updates(N,P,!IO) :- (if N=<0 then true else hw(P,O,!IO), hw(P+2,V,!IO), (if O<94 then wr(axp+O,V,!IO) else true), ax_updates(N-1,P+4,!IO)).
:- pred ax_voice(int::in,io::di,io::uo) is det.
ax_voice(At,!IO) :-
    rd(axp+61,CH,!IO), rd(axp+62,CL,!IO), wr(axs,(CH<<16) \/ CL,!IO), rd(axp+81,Y1,!IO), wr(axs+1,Y1,!IO), rd(axp+82,Y2,!IO), wr(axs+2,Y2,!IO), rd(axp+80,PS,!IO), wr(axs+3,PS,!IO), wr(axs+4,0,!IO),
    rd(axp+85,Frac,!IO), rd(axp+83,RH,!IO), rd(axp+84,RL,!IO), rd(axp+4,Type,!IO), ax_resample(0,Type,Frac,(RH<<16) \/ RL,Frac2,!IO), wr(axp+85,Frac2 /\ 0xffff,!IO),
    rd(axs,A,!IO), wr(axp+61,(A>>16) /\ 0xffff,!IO), wr(axp+62,A /\ 0xffff,!IO), rd(axs+1,Z1,!IO), wr(axp+81,Z1,!IO), rd(axs+2,Z2,!IO), wr(axp+82,Z2,!IO), rd(axs+3,Z3,!IO), wr(axp+80,Z3,!IO),
    rd(axp+50,Env,!IO), rd(axp+51,EnvD,!IO), ax_envelope(0,s16v(Env),s16v(EnvD),!IO),
    rd(axp+6,M,!IO), rd(dsh+12,Prog,!IO),
    ( if Prog=0x4e8a8b21 then ax_buses_first(M,At,!IO) else ax_buses(M,At,!IO) ).
% Which buses a voice goes to. Later sound libraries have a bit for each bus and side, and for the ramps of each pair ...
:- pred ax_buses(int::in,int::in,io::di,io::uo) is det.
ax_buses(M,At,!IO) :-
    MR=(M>>3) /\ 1, AR=(M>>6) /\ 1, BR=(M>>11) /\ 1,
    ax_add(M /\ 1,At,9,41,MR,!IO), ax_add((M>>1) /\ 1,160+At,11,44,MR,!IO), ax_add((M>>2) /\ 1,320+At,23,47,MR,!IO),
    ax_add((M>>4) /\ 1,480+At,13,42,AR,!IO), ax_add((M>>5) /\ 1,640+At,15,45,AR,!IO), ax_add((M>>7) /\ 1,800+At,25,48,(M>>8) /\ 1,!IO),
    ax_add((M>>9) /\ 1,960+At,17,43,BR,!IO), ax_add((M>>10) /\ 1,1120+At,19,46,BR,!IO), ax_add((M>>12) /\ 1,1280+At,21,49,(M>>13) /\ 1,!IO).
% ... the first ones a bit for each bus, whose two sides go together.
:- pred ax_buses_first(int::in,int::in,io::di,io::uo) is det.
ax_buses_first(M,At,!IO) :-
    ( if M /\ 0x10=0 then Main=1, AuxA=M /\ 1, AuxB=(M>>1) /\ 1, Sur=(M>>2) /\ 1
      else Main=1, AuxA=(if M /\ 7=1 then 1 else 0), AuxB=(if M /\ 6=0 then 1 else 0), Sur=AuxA ),
    Ramp=(M>>3) /\ 1, SurB=(if M /\ 0x10=0 then Sur else 0), SurM=(if M /\ 0x10=0 then Sur else 0),
    ax_add(Main,0+At,9,41,Ramp,!IO), ax_add(Main,160+At,11,44,Ramp,!IO), ax_add(SurM,320+At,23,47,Ramp,!IO),
    ax_add(AuxA,480+At,13,42,Ramp,!IO), ax_add(AuxA,640+At,15,45,Ramp,!IO), ax_add(AuxA /\ Sur,800+At,25,48,Ramp,!IO),
    ax_add(AuxB,960+At,17,43,Ramp,!IO), ax_add(AuxB,1120+At,19,46,Ramp,!IO), ax_add(AuxB /\ SurB,1280+At,21,49,Ramp,!IO).
:- pred ax_envelope(int::in,int::in,int::in,io::di,io::uo) is det.
ax_envelope(I,V,D,!IO) :-
    ( if I=32 then wr(axp+50,V /\ 0xffff,!IO)
      else rd(axv+I,S,!IO), wr(axv+I,u32v(c16((s32w(S)*V)>>15)),!IO), ax_envelope(I+1,s16v(V+D),D,!IO) ).
:- pred ax_add(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
ax_add(On,B,VolAt,Pop,Ramp,!IO) :-
    ( if On=0 then true
      else rd(axp+VolAt,V,!IO), rd(axp+VolAt+1,D,!IO), ax_add_loop(0,axb+B,V,(if Ramp=1 then D else 0),0,Last,V2,!IO), wr(axp+VolAt,V2,!IO), wr(axp+Pop,Last /\ 0xffff,!IO) ).
:- pred ax_add_loop(int::in,int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
ax_add_loop(I,B,V,D,L0,L,V2,!IO) :-
    ( if I=32 then L=L0, V2=V
      else rd(axv+I,S,!IO), X=c16((s32w(S)*V)>>15), rd(B+I,O,!IO), wr(B+I,u32v(O+X),!IO), ax_add_loop(I+1,B,(V+D) /\ 0xffff,D,X,L,V2,!IO) ).
% Samples at the voice's own rate: straight-line interpolation between the second and third oldest of the last four.
:- pred ax_resample(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
ax_resample(I,Type,Pos,Ratio,Pos2,!IO) :-
    ( if I=32 then Pos2=Pos
      else if Type=2 then ax_push(!IO), rd(axp+89,S,!IO), wr(axv+I,u32v(s16v(S)),!IO), ax_resample(I+1,Type,Pos,Ratio,Pos2,!IO)
      else
        P=Pos+Ratio, ax_pull(P>>16,!IO), F=P /\ 0xffff,
        rd(axp+86,A,!IO), rd(axp+87,B,!IO),
        wr(axv+I,u32v(if F=0 then s16v(A) else (s16v(A)*(0x10000-F)+s16v(B)*F)>>16),!IO),
        ax_resample(I+1,Type,F,Ratio,Pos2,!IO) ).
:- pred ax_pull(int::in,io::di,io::uo) is det.
ax_pull(N,!IO) :- (if N=<0 then true else ax_push(!IO), ax_pull(N-1,!IO)).
:- pred ax_push(io::di,io::uo) is det.
ax_push(!IO) :- ax_decode(V,!IO), rd(axp+87,B,!IO), rd(axp+88,C,!IO), rd(axp+89,D,!IO), wr(axp+86,B,!IO), wr(axp+87,C,!IO), wr(axp+88,D,!IO), wr(axp+89,V /\ 0xffff,!IO).
:- pred ar8(int::in,int::out,io::di,io::uo) is det.
ar8(A,V,!IO) :- (if A>=0,A<0x1000000 then m8(0x3000000+A,V,!IO) else V=0).
:- pred ax_decode(int::out,io::di,io::uo) is det.
ax_decode(V,!IO) :-
    rd(axs+4,Off,!IO),
    ( if Off=1 then V=0
      else
        rd(axs,A,!IO), rd(axp+56,Fmt,!IO), rd(axs+3,PS,!IO), rd(axs+1,Y1u,!IO), rd(axs+2,Y2u,!IO), Y1=s16v(Y1u), Y2=s16v(Y2u),
        rd(axp+57,LH,!IO), rd(axp+58,LL,!IO), Loop=(LH<<16) \/ LL, rd(axp+59,EH,!IO), rd(axp+60,EL,!IO), End=(EH<<16) \/ EL,
        K=(PS>>4) /\ 7, rd(axp+63+2*K,C1u,!IO), rd(axp+64+2*K,C2u,!IO), C1=s16v(C1u), C2=s16v(C2u),
        ( if Fmt /\ 0x3f=0 then
            ar8(A>>1,Byte,!IO), N0=(if A /\ 1=0 then Byte>>4 else Byte /\ 15), N=(N0 `xor` 8)-8,
            V=c16((N<<(PS /\ 15))+((0x400+C1*Y1+C2*Y2)>>11)), A1=A+1,
            ( if End /\ 15=0, A1=End then A2=Loop+1, Step=2
              else if End /\ 15=1, A1=End-1 then A2=Loop, Step=2
              else if A1 /\ 15=0 then ar8(A1>>1,NewPS,!IO), wr(axs+3,NewPS,!IO), A2=A1+2, Step=4
              else A2=A1, Step=2 )
          else
            ( if Fmt /\ 3=1 then ar8(A,Byte,!IO), Raw=Byte else ar8(2*A,Hi,!IO), ar8(2*A+1,Lo,!IO), Raw=s16v((Hi<<8) \/ Lo) ),
            rd(axp+79,G,!IO), Sh=(if (Fmt>>4) /\ 3=0 then 11 else if (Fmt>>4) /\ 3=1 then 0 else 16),
            V=s16v(((s16v(G)*Raw)>>Sh)+((C1*Y1)>>Sh)+((C2*Y2)>>Sh)), A2=A+1, Step=2 ),
        wr(axs+2,Y1u,!IO), wr(axs+1,V /\ 0xffff,!IO),
        ( if A2=End+Step-1 then
            wr(axs,Loop,!IO), rd(axp+55,Looping,!IO),
            ( if Looping=0 then wr(axs+4,1,!IO), wr(axp+7,0,!IO)
              else
                rd(axp+90,LP,!IO), wr(axs+3,LP,!IO), rd(axp+8,Stream,!IO),
                ( if Stream=1 then rd(axp+93,LC,!IO), wr(axp+93,(LC+1) /\ 0xffff,!IO)
                  else rd(axp+91,L1,!IO), wr(axs+1,L1,!IO), rd(axp+92,L2,!IO), wr(axs+2,L2,!IO) ) )
          else wr(axs,A2,!IO) ) ).

% ---------------------------------------------------------------- pixel engine
% +0..7 halfword registers; +5 control (token and finish enables and flags), +7 token; +10 finish owed, +11 token owed
:- pred pe_read(int::in,int::out,io::di,io::uo) is det.
pe_read(Off,V,!IO) :- (if Off<0x20 then rd(pe+(Off>>1),V,!IO) else V=0).
:- pred pe_write(int::in,int::in,io::di,io::uo) is det.
pe_write(Off,V,!IO) :-
    ( if Off=0x0a then rd(pe+5,O,!IO), wr(pe+5,(V /\ 3) \/ ((O /\ 12) /\ \(V /\ 12)),!IO), pe_level(!IO)
      else if Off<0x20 then wr(pe+(Off>>1),V,!IO)
      else true ).
:- pred pe_level(io::di,io::uo) is det.
pe_level(!IO) :- rd(pe+5,C,!IO), pi_cause(9,(if C /\ 5=5 then 1 else 0),!IO), pi_cause(10,(if C /\ 10=10 then 1 else 0),!IO).
:- pred pe_due(io::di,io::uo) is det.
pe_due(!IO) :-
    rd(pe+18,Fin,!IO), rd(pe+19,Tok,!IO), rd(pe+5,C,!IO),
    wr(pe+18,0,!IO), wr(pe+19,0,!IO),
    wr(pe+5,C \/ (if Fin=1 then 8 else 0) \/ (if Tok=1 then 4 else 0),!IO), pe_level(!IO).
:- pred pe_soon(int::in,io::di,io::uo) is det.               % cell 18: drawing finished; 19: a token with interrupt
pe_soon(K,!IO) :- wr(pe+K,1,!IO), now(T,!IO), due(7,D,!IO), at(7,int.min(D,T+2000),!IO).

% ---------------------------------------------------------------- command processor
:- pred cp_read(int::in,int::out,io::di,io::uo) is det.
cp_read(Off,V,!IO) :-
    ( if Off=0 then V=0x0c
      else if Off<0x80 then rd(cp+(Off>>1),V,!IO)
      else V=0 ).
:- pred cp_write(int::in,int::in,io::di,io::uo) is det.
cp_write(Off,V,!IO) :- (if Off<0x80 then wr(cp+(Off>>1),V,!IO) else true).
:- pred cp_pair(int::in,int::out,io::di,io::uo) is det.
cp_pair(Off,V,!IO) :- rd(cp+(Off>>1),L,!IO), rd(cp+(Off>>1)+1,H,!IO), V=(H<<16) \/ L.
:- pred cp_set(int::in,int::in,io::di,io::uo) is det.
cp_set(Off,V,!IO) :- wr(cp+(Off>>1),V /\ 0xffff,!IO), wr(cp+(Off>>1)+1,(V>>16) /\ 0xffff,!IO).
% N bytes have come from the processor (a multiple of 32): they go to memory at the write pointer, round the FIFO,
% and on to the graphics processor when the two are linked.
:- func stage = int.  stage = 0x02100000.                     % where gc_host.c leaves them
gather(N,!IO) :-
    rd(cp+64,Left,!IO), rd(pi+2,Base,!IO), rd(pi+3,End,!IO), rd(pi+4,W,!IO), rd(cp+1,Ctl,!IO),
    cp_pair(0x20,CB,!IO),
    ( if Ctl /\ 0x10 \= 0, CB=Base then
        gx_take(Left+N,!IO), W2=fifo_step(W,N,Base,End), wr(pi+4,W2,!IO), cp_set(0x34,W2,!IO), cp_set(0x38,W2,!IO), cp_set(0x30,0,!IO)
      else gather_copy(stage+Left,N,Base,End,W,!IO) ).
:- func fifo_step(int,int,int,int) = int.
fifo_step(W,N,Base,End) = (if W+N>End+31, End>Base then Base+(W+N-Base) rem (End+32-Base) else W+N).
:- pred gather_copy(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gather_copy(P,N,Base,End,W,!IO) :-
    ( if N=0 then wr(pi+4,W,!IO)
      else m32(P,V,!IO), w32(W /\ 0x1ffffff,V,!IO), W2=(if W+4>End+31 then Base else W+4), gather_copy(P+4,N-4,Base,End,W2,!IO) ).

% ================================================================ the graphics processor
:- func xfm = int.  xfm = 0x8000.       % transform memory as written (0x800 words); the same as numbers in reals 0..0x7ff
:- func xfr = int.  xfr = 0x8800.       % transform registers (0x1000.. on the chip)
:- func cpr = int.  cpr = 0x8900.       % command processor registers
:- func bpr = int.  bpr = 0x8a00.       % pixel pipeline registers; the write mask at +256
:- func tc = int.   tc = 0x8b10.        % the combiner's four colour registers, r g b a each; its four constants at +16
:- func tv = int.   tv = 0x8c00.        % 16 combiner stages decoded, 48 cells each
:- func tw = int.   tw = 0x8f00.        % the combiner's inputs at work: 16 each for r, g, b and 8 for alpha
:- func tx = int.   tx = 0x8f80.        % 8 texture units resolved, 16 cells each
:- func va = int.   va = 0x9080.        % vertex layout of this draw
:- func gs = int.   gs = 0x9180.        % drawing state worked out once a draw
:- func cv = int.   cv = 0x9280.        % raw colours and matrix numbers of the vertex being read
:- func tk = int.   tk = 0x9400.        % texture cache: 1024 entries of 8 cells
:- func efbc = int. efbc = 0x010000.    % frame buffer colours, 640x528, red in the top byte
:- func efbz = int. efbz = 0x070000.
:- func tlut = int. tlut = 0x0d0000.    % palettes: 0x40000 halfwords
:- func picture = int. picture = 0x110000.
:- func pool = int. pool = 0x180000.    % decoded textures
:- func pool_end = int. pool_end = 0x5f0000.
:- func rv = int.   rv = 0x900.         % reals: the vertex being read: position 0..2, normal 3..5, texture coordinates 6..21
:- func vs = int.   vs = 0xa00.         % reals: transformed vertices, 64 each: clip x y z w, colours 4..11, texture coordinates 12..35, eye 40..42, normal 43..45
:- func vk = int.   vk = 0x8f0.         % reals: the scale of each attribute of the layout
:- func pl = int.   pl = 0x3000.        % reals: plane equations of a triangle, 3 each: 0 depth, 1 one over w, 2..9 colours, 10.. texture coordinates
:- func fdiv(float,float) = float.
:- pragma foreign_proc("C", fdiv(A::in,B::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = A / B;").
:- func root(float) = float.
:- pragma foreign_proc("C", root(A::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = __builtin_sqrt(A);").
:- func i2f(int) = float.
:- pragma foreign_proc("C", i2f(A::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = (MR_Float) A;").
:- func trunc(float) = int.             % toward zero, held within 2^62
:- pragma foreign_proc("C", trunc(A::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = A >= 4e18 ? 4000000000000000000ll : A <= -4e18 ? -4000000000000000000ll : A == A ? (MR_Integer) A : 0;").
:- func down(float) = int.              % toward minus infinity
:- pragma foreign_proc("C", down(A::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "{ double f = __builtin_floor(A); V = f >= 4e18 ? 4000000000000000000ll : f <= -4e18 ? -4000000000000000000ll : f == f ? (MR_Integer) f : 0; }").
:- func sg(float) = float.              % as a single-precision number
:- pragma foreign_proc("C", sg(A::in) = (V::out), [will_not_call_mercury,promise_pure,thread_safe], "V = (MR_Float) (float) A;").
:- func exp2n(float) = float.           % 2 to the power of minus X, for 0..8
exp2n(X) = R :- N=trunc(X), F=(X-i2f(N))*0.6931471805599453, E=1.0-F*(1.0-F*0.5*(1.0-F*fdiv(1.0,3.0)*(1.0-F*0.25*(1.0-F*0.2)))), R=fdiv(E,i2f(1<<N)).

% ---------------------------------------------------------------- commands
:- pred gx_take(int::in,io::di,io::uo) is det.
gx_take(N,!IO) :-
    gx_run(stage,stage+N,P,!IO), Left=stage+N-P,
    ( if P=stage then true else gx_keep(0,Left,P,!IO) ),
    wr(cp+64,Left,!IO).
:- pred gx_keep(int::in,int::in,int::in,io::di,io::uo) is det.
gx_keep(I,N,P,!IO) :- (if I>=N then true else m8(P+I,V,!IO), w8(stage+I,V,!IO), gx_keep(I+1,N,P,!IO)).
:- pred b16(int::in,int::out,io::di,io::uo) is det.
b16(P,V,!IO) :- (if P /\ 1=0 then m16(P,V,!IO) else m8(P,A,!IO), m8(P+1,B,!IO), V=(A<<8) \/ B).
:- pred b32(int::in,int::out,io::di,io::uo) is det.
b32(P,V,!IO) :- (if P /\ 3=0 then m32(P,V,!IO) else b16(P,A,!IO), b16(P+2,B,!IO), V=(A<<16) \/ B).
:- pred gx_run(int::in,int::in,int::out,io::di,io::uo) is det.
gx_run(P,E,Q,!IO) :-
    ( if P>=E then Q=P
      else
        m8(P,Op,!IO),
        ( if Op=0x61 then
            ( if P+5>E then Q=P else b32(P+1,V,!IO), bp_write(V,!IO), gx_run(P+5,E,Q,!IO) )
          else if Op>=0x80 then
            ( if P+3>E then Q=P
              else b16(P+1,N,!IO), vtx_layout(Op /\ 7,Size,!IO), L=3+N*Size,
                ( if P+L>E then Q=P else gx_draw((Op>>3) /\ 7,N,P+3,!IO), gx_run(P+L,E,Q,!IO) ) )
          else if Op=0x10 then
            ( if P+5>E then Q=P
              else b16(P+1,N0,!IO), b16(P+3,A,!IO), N=(N0 /\ 15)+1,
                ( if P+5+4*N>E then Q=P else xf_load(A,N,P+5,!IO), gx_run(P+5+4*N,E,Q,!IO) ) )
          else if Op=0x08 then
            ( if P+6>E then Q=P else m8(P+1,A,!IO), b32(P+2,V,!IO), cp_put(A,V,!IO), gx_run(P+6,E,Q,!IO) )
          else if Op=0x20 ; Op=0x28 ; Op=0x30 ; Op=0x38 then
            ( if P+5>E then Q=P else b32(P+1,V,!IO), xf_indexed((Op>>3) /\ 3,V,!IO), gx_run(P+5,E,Q,!IO) )
          else if Op=0x40 then
            ( if P+9>E then Q=P else b32(P+1,A,!IO), b32(P+5,N,!IO), A1=A /\ 0x1ffffff, gx_run(A1,A1+(N /\ 0x1ffffff),_,!IO), gx_run(P+9,E,Q,!IO) )
          else if Op=0 ; Op=0x44 ; Op=0x48 then gx_run(P+1,E,Q,!IO)
          else stop(5,Op,P,!IO), Q=E ) ).
:- pred cp_put(int::in,int::in,io::di,io::uo) is det.
cp_put(A,V,!IO) :-
    rd(cpr+A,O,!IO),
    ( if O=V then true
      else
        ( if A=0x30 ; A=0x40 then gv_flush(!IO) else if A>=0x50,A<0xa0 then wr(va+5,0,!IO) else true ),
        wr(cpr+A,V,!IO) ).
:- pred xf_load(int::in,int::in,int::in,io::di,io::uo) is det.
xf_load(A,N,P,!IO) :- (if N=0 then true else b32(P,V,!IO), xf_put(A,V,!IO), xf_load(A+1,N-1,P+4,!IO)).
:- pred xf_put(int::in,int::in,io::di,io::uo) is det.
xf_put(A,V,!IO) :-
    ( if A<0x800 then
        rd(xfm+A,O,!IO),
        ( if O=V then true
          else gv_flush(!IO), bump((if A<0x500 then 16 else if A<0x600 then 17 else 20),!IO), wr(xfm+A,V,!IO), wf(A,of_bits(V),!IO) )
      else if A>=0x1000,A<0x1060 then
        rd(xfr+A-0x1000,O,!IO),
        ( if O=V then true else gv_flush(!IO), bump(18,!IO), wr(xfr+A-0x1000,V,!IO) ),
        (if A=0x1018 then cp_put(0x30,V,!IO) else if A=0x1019 then cp_put(0x40,V,!IO) else true)
      else true ).
:- pred xf_indexed(int::in,int::in,io::di,io::uo) is det.
xf_indexed(K,V,!IO) :-
    I=(V>>16) /\ 0xffff, N=((V>>12) /\ 15)+1, A=V /\ 0xfff, rd(cpr+0xac+K,Base,!IO), rd(cpr+0xbc+K,Stride,!IO),
    xf_load(A,N,(Base+I*(Stride /\ 0xff)) /\ 0x1ffffff,!IO).
:- pred bp_write(int::in,io::di,io::uo) is det.
bp_write(W,!IO) :-
    A=(W>>24) /\ 255, rd(bpr+256,M0,!IO), M=0xffffff /\ \M0, rd(bpr+A,O,!IO), V=(O /\ \M) \/ (W /\ M),
    ( if A=0xfe then wr(bpr+256,\(W /\ 0xffffff) /\ 0xffffff,!IO)
      else
        wr(bpr+256,0,!IO),
        ( if V=O, (A<0xe0 ; A>=0xe8) then true else gv_flush(!IO), bump(A>>4,!IO) ),
        wr(bpr+A,V,!IO),
        ( if A>=0xe0,A<0xe8 then bp_colour(A-0xe0,W /\ 0xffffff,!IO)
          else if A=0x45 then (if V /\ 2 \= 0 then pe_soon(18,!IO) else true)
          else if A=0x47 then wr(pe+7,V /\ 0xffff,!IO)
          else if A=0x48 then wr(pe+7,V /\ 0xffff,!IO), pe_soon(19,!IO)
          else if A=0x52 then efb_copy(V,!IO)
          else if A=0x65 then gv_flush(!IO), bump(19,!IO), rd(bpr+0x64,S,!IO), tlut_load((S /\ 0x1fffff)<<5,tlut+((V /\ 0x3ff)<<8),((V>>10) /\ 0x7ff)*16,!IO)
          else if A=0x66 then gv_flush(!IO), bump(19,!IO), rd(gs+60,G,!IO), wr(gs+60,G+1,!IO)
          else true ) ).
:- pred bp_colour(int::in,int::in,io::di,io::uo) is det.
bp_colour(R,V,!IO) :-
    K=R>>1, B=(if V /\ 0x800000=0 then tc+4*K else tc+16+4*K), X=V /\ 0x7ff, Y=(V>>12) /\ 0x7ff,
    S=(if V /\ 0x800000=0 then s11(X) else X /\ 255), T=(if V /\ 0x800000=0 then s11(Y) else Y /\ 255),
    ( if R /\ 1=0 then wr(B,u32v(S),!IO), wr(B+3,u32v(T),!IO) else wr(B+2,u32v(S),!IO), wr(B+1,u32v(T),!IO) ).
:- func s11(int) = int. s11(V) = ((V /\ 0x7ff) `xor` 0x400) - 0x400.
:- func s32v(int) = int. s32v(V) = ((V /\ 0xffffffff) `xor` 0x80000000) - 0x80000000.
:- pred tlut_load(int::in,int::in,int::in,io::di,io::uo) is det.
tlut_load(P,D,N,!IO) :- (if N=0 ; D>=tlut+0x40000 then true else m16(P /\ 0x1ffffff,V,!IO), wr(D,V,!IO), tlut_load(P+2,D+1,N-1,!IO)).

% ---------------------------------------------------------------- vertices
% va: +0 bytes a vertex, +1 number of attributes, +2 matrix-number bytes, +3 the two layout words it was worked out from (kept with the format);
% attributes from +16, 8 cells: +0 kind (0 position, 1 normal, 2..3 colours, 4..11 texture coordinates), +1 how (1 direct, 2 and 3 indexed), +2 format, +3 components and, from bit 8, the page's decoder, +4 which array, +5 where it is, +6 its stride, +7 bytes in the stream
:- pred vtx_layout(int::in,int::out,io::di,io::uo) is det.
vtx_layout(Vat,Size,!IO) :-
    rd(va+5,Have,!IO), (if Have=Vat+1 then rd(va,Size,!IO) else wr(va+5,Vat+1,!IO), vtx_layout_new(Vat,Size,!IO)).
% (worked out again only when the format registers change; where the arrays are is looked up for each draw)
:- pred vtx_layout_new(int::in,int::out,io::di,io::uo) is det.
vtx_layout_new(Vat,Size,!IO) :-
    rd(cpr+0x50,Lo,!IO), rd(cpr+0x60,Hi,!IO), rd(cpr+0x70+Vat,A,!IO), rd(cpr+0x80+Vat,B,!IO), rd(cpr+0x90+Vat,C,!IO),
    Mtx=bits_set(Lo /\ 0x1ff,0), wr(va+2,Mtx,!IO), wr(va+3,Lo,!IO),
    attr(0,(Lo>>9) /\ 3,(A>>1) /\ 7,(A /\ 1)+2,(A>>4) /\ 31,0,0,N1,Mtx,S1,!IO),
    NF=(A>>10) /\ 7, NC=(if (A>>9) /\ 1=0 then 3 else 9),
    attr(1,(Lo>>11) /\ 3,NF,NC,(if NF=1 then 6 else if NF=3 then 14 else if NF=0 then 7 else if NF=2 then 15 else 0),1,N1,N2,S1,S2,!IO),
    attr(2,(Lo>>13) /\ 3,(A>>14) /\ 7,4,0,2,N2,N3,S2,S3,!IO),
    attr(3,(Lo>>15) /\ 3,(A>>18) /\ 7,4,0,3,N3,N4,S3,S4,!IO),
    attr(4,Hi /\ 3,(A>>22) /\ 7,((A>>21) /\ 1)+1,(A>>25) /\ 31,4,N4,N5,S4,S5,!IO),
    attr(5,(Hi>>2) /\ 3,(B>>1) /\ 7,(B /\ 1)+1,(B>>4) /\ 31,5,N5,N6,S5,S6,!IO),
    attr(6,(Hi>>4) /\ 3,(B>>10) /\ 7,((B>>9) /\ 1)+1,(B>>13) /\ 31,6,N6,N7,S6,S7,!IO),
    attr(7,(Hi>>6) /\ 3,(B>>19) /\ 7,((B>>18) /\ 1)+1,(B>>22) /\ 31,7,N7,N8,S7,S8,!IO),
    attr(8,(Hi>>8) /\ 3,(B>>28) /\ 7,((B>>27) /\ 1)+1,C /\ 31,8,N8,N9,S8,S9,!IO),
    attr(9,(Hi>>10) /\ 3,(C>>6) /\ 7,((C>>5) /\ 1)+1,(C>>9) /\ 31,9,N9,N10,S9,S10,!IO),
    attr(10,(Hi>>12) /\ 3,(C>>15) /\ 7,((C>>14) /\ 1)+1,(C>>18) /\ 31,10,N10,N11,S10,S11,!IO),
    attr(11,(Hi>>14) /\ 3,(C>>24) /\ 7,((C>>23) /\ 1)+1,(C>>27) /\ 31,11,N11,N12,S11,Size,!IO),
    wr(va+4,(A>>31) /\ 1,!IO), wr(va,Size,!IO), wr(va+1,N12,!IO).
:- func bits_set(int,int) = int.
bits_set(V,N) = (if V=0 then N else bits_set(V>>1,N+(V /\ 1))).
:- func fmt_bytes(int) = int.
fmt_bytes(F) = (if F<2 then 1 else if F<4 then 2 else 4).
:- func colour_bytes(int) = int.
colour_bytes(F) = (if F=0 ; F=3 then 2 else if F=1 ; F=4 then 3 else 4).
:- pred attr(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::in,int::out,io::di,io::uo) is det.
attr(Kind,How,Fmt,Comps,Shift,Arr,!N,!Size,!IO) :-
    ( if How=0 then true
      else
        E=va+16+8* !.N,
        Data=(if Kind=2 ; Kind=3 then colour_bytes(Fmt) else Comps*fmt_bytes(Fmt)),
        Bytes=(if How=1 then Data else How-1),
        wr(E,Kind,!IO), wr(E+1,How,!IO), wr(E+2,Fmt,!IO), wr(E+3,Comps \/ (decoder(Kind,Fmt,Comps)<<8),!IO), wr(E+4,Arr,!IO), wr(E+5,0,!IO), wr(E+6,0,!IO), wr(E+7,Bytes,!IO), wf(vk+ !.N,scale_of(Shift),!IO),
        !:N = !.N+1, !:Size = !.Size+Bytes ).
:- func scale_of(int) = float.
scale_of(S) = fdiv(1.0,i2f(1<<S)).
:- pred number(int::in,int::in,float::in,float::out,io::di,io::uo) is det.
number(Fmt,P,K,F,!IO) :-
    ( if Fmt>=4 then b32(P,V,!IO), F=of_bits(V)
      else if Fmt=3 then b16(P,V,!IO), F=i2f(s16v(V))*K
      else if Fmt=2 then b16(P,V,!IO), F=i2f(V)*K
      else if Fmt=1 then m8(P,V,!IO), F=i2f(s8v(V))*K
      else m8(P,V,!IO), F=i2f(V)*K ).
:- pred numbers(int::in,int::in,int::in,int::in,float::in,io::di,io::uo) is det.
numbers(D,N,Fmt,P,K,!IO) :- (if N=0 then true else number(Fmt,P,K,F,!IO), wf(D,F,!IO), numbers(D+1,N-1,Fmt,P+fmt_bytes(Fmt),K,!IO)).
:- pred colour(int::in,int::in,int::out,io::di,io::uo) is det.
colour(Fmt,P,V,!IO) :-
    ( if Fmt=5 then b32(P,V,!IO)
      else if Fmt=1 then b16(P,A,!IO), m8(P+2,B,!IO), V=(A<<16) \/ (B<<8) \/ 255
      else if Fmt=2 then b32(P,A,!IO), V=A \/ 255
      else if Fmt=0 then b16(P,A,!IO), V=rgb565(A)
      else if Fmt=3 then b16(P,A,!IO), V=(((A>>12) /\ 15)*0x11000000) \/ (((A>>8) /\ 15)*0x110000) \/ (((A>>4) /\ 15)*0x1100) \/ ((A /\ 15)*0x11)
      else b16(P,A,!IO), m8(P+2,B,!IO), X=(A<<8) \/ B, V=(x6((X>>18) /\ 63)<<24) \/ (x6((X>>12) /\ 63)<<16) \/ (x6((X>>6) /\ 63)<<8) \/ x6(X /\ 63) ).
:- func x6(int) = int.  x6(V) = (V<<2) \/ (V>>4).
:- func x5(int) = int.  x5(V) = (V<<3) \/ (V>>2).
:- func x3(int) = int.  x3(V) = (V<<5) \/ (V<<2) \/ (V>>1).
:- func rgb565(int) = int.
rgb565(A) = (x5((A>>11) /\ 31)<<24) \/ (x6((A>>5) /\ 63)<<16) \/ (x5(A /\ 31)<<8) \/ 255.
:- pred vtx_read(int::in,io::di,io::uo) is det.
vtx_read(P,!IO) :-
    rd(cpr+0x30,MA,!IO), rd(cpr+0x40,MB,!IO), rd(va+3,Lo,!IO),
    wr(cv,0xffffffff,!IO), wr(cv+1,0xffffffff,!IO),
    wr(cv+8,MA /\ 63,!IO), wr(cv+9,(MA>>6) /\ 63,!IO), wr(cv+10,(MA>>12) /\ 63,!IO), wr(cv+11,(MA>>18) /\ 63,!IO), wr(cv+12,(MA>>24) /\ 63,!IO),
    wr(cv+13,MB /\ 63,!IO), wr(cv+14,(MB>>6) /\ 63,!IO), wr(cv+15,(MB>>12) /\ 63,!IO), wr(cv+16,(MB>>18) /\ 63,!IO),
    ( if Lo /\ 0x1ff=0 then P1=P else vtx_matrices(0,Lo,P,P1,!IO) ),
    rd(va+1,N,!IO), vtx_attrs(0,N,P1,!IO).
:- pred vtx_matrices(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
vtx_matrices(K,Lo,P,Q,!IO) :-
    ( if K=9 then Q=P
      else if (Lo>>K) /\ 1=1 then m8(P,V,!IO), wr(cv+8+K,V /\ 63,!IO), vtx_matrices(K+1,Lo,P+1,Q,!IO)
      else vtx_matrices(K+1,Lo,P,Q,!IO) ).
:- pred vtx_attrs(int::in,int::in,int::in,io::di,io::uo) is det.
vtx_attrs(K,N,P,!IO) :-
    ( if K=N then true
      else
        E=va+16+8*K, rd(E,Kind,!IO), rd(E+1,How,!IO), rd(E+2,Fmt,!IO), rd(E+3,Comps0,!IO), Comps=Comps0 /\ 15, rf(vk+K,Sc,!IO), rd(E+7,Bytes,!IO),
        ( if How=1 then A=P
          else rd(E+5,Base,!IO), rd(E+6,Stride,!IO), (if How=2 then m8(P,I,!IO) else b16(P,I,!IO)), A=(Base+I*Stride) /\ 0x1ffffff ),
        ( if Kind=2 ; Kind=3 then colour(Fmt,A,V,!IO), wr(cv+Kind-2,V,!IO)
          else if Kind=0 then (if Comps=2 then wf(rv+2,0.0,!IO) else true), numbers(rv,Comps,Fmt,A,Sc,!IO)
          else if Kind=1 then numbers(rv+3,3,Fmt,A,Sc,!IO)
          else D=rv+6+2*(Kind-4), (if Comps=1 then wf(D+1,0.0,!IO) else true), numbers(D,Comps,Fmt,A,Sc,!IO) ),
        vtx_attrs(K+1,N,P+Bytes,!IO) ).

% ---------------------------------------------------------------- vertices for the page's drawing
% The page draws when gs+63 is set. Vertices go to gvb in the order: the batch's number (the page keeps a batch's matrices and lights under it), matrix numbers (one word for the position's alone, three if the stream has others),
% position (three single-precision words), normal (two words), colours (one each), texture coordinates (two each); triangles as vertex numbers, counted in vertices of that size from the start of gvb, to gib. A batch lasts until the state changes; gv counts what has changed
% (+0..15 pipeline registers by sixteens, +16 matrices, +17 second matrices, +18 transform registers, +19 textures in memory, +20 lights).
:- func gvb = int.  gvb = 0x600000.
:- func gib = int.  gib = 0x800000.
:- func gv = int.   gv = 0x9200.
% gv: +49 the batch's number; +32 words used, +33 indices used, +34 the batch's first word, +35 its vertices, +36 its first index, +37 its mask, +38 words a vertex, +40.. versions the textures were resolved at
:- pred bump(int::in,io::di,io::uo) is det.
bump(K,!IO) :- rd(gv+K,V,!IO), wr(gv+K,V+1,!IO).
:- pred gv_flush(io::di,io::uo) is det.
gv_flush(!IO) :-
    rd(gv+35,N,!IO),
    ( if N=0 then true
      else
        rd(gv+37,M,!IO), rd(gv+34,V,!IO), rd(gv+36,I,!IO), rd(gv+33,IU,!IO), rd(gv+32,VU,!IO),
        (if IU>I then host_draw(M,V,N,I,IU-I,!IO), rd(gv+49,Id,!IO), wr(gv+49,Id+1,!IO) else true),
        wr(gv+35,0,!IO), wr(gv+34,VU,!IO), wr(gv+36,IU,!IO) ).
:- pred arrays(int::in,int::in,io::di,io::uo) is det.
arrays(K,N,!IO) :-
    ( if K=N then true
      else E=va+16+8*K, rd(E+4,A,!IO), rd(cpr+0xa0+A,B,!IO), rd(cpr+0xb0+A,S,!IO), wr(E+5,B /\ 0x1ffffff,!IO), wr(E+6,S /\ 255,!IO), arrays(K+1,N,!IO) ).
:- pred mask_of_layout(int::in,int::in,int::in,int::out,int::in,int::out,io::di,io::uo) is det.
mask_of_layout(K,N,!M,!W,!IO) :-
    ( if K=N then true
      else
        rd(va+16+8*K,Kind,!IO),
        ( if Kind=0 then !:W = !.W+3
          else if Kind=1 then !:M = !.M \/ 2, !:W = !.W+2
          else if Kind<4 then !:M = !.M \/ (1<<Kind), !:W = !.W+1
          else !:M = !.M \/ (1<<Kind), !:W = !.W+2 ),
        mask_of_layout(K+1,N,!M,!W,!IO) ).
:- pred gv_draw(int::in,int::in,int::in,io::di,io::uo) is det.
gv_draw(Prim,N,P,!IO) :-
    rd(va+1,NA,!IO), rd(va+3,Lo,!IO), rd(bpr,Gen,!IO), rd(va,Size,!IO),
    (if Lo /\ 0x1ff=0 then M0=0, W0=0 else if Lo /\ 0x1ff=1 then M0=0x1000, W0=1 else M0=1, W0=3), mask_of_layout(0,NA,M0,M,W0+1,W,!IO),
    ( if (Gen>>14) /\ 3=3 then true
      else
        rd(gv+35,Have,!IO), rd(gv+37,OldM,!IO), (if Have>0, OldM \= M then gv_flush(!IO) else true),
        rd(gv+35,First,!IO), rd(gv+32,VU0,!IO), rd(gv+33,IU,!IO),
        VU=(if First=0 then ((VU0+W-1)//W)*W else VU0),
        ( if VU+N*W>0x1fff00 ; IU+3*N>0x0fff00 then stop(6,VU,IU,!IO)
          else
            ( if First=0 then wr(gv+34,VU,!IO), wr(gv+37,M,!IO), wr(gv+38,W,!IO), textures(!IO) else true ),
            arrays(0,NA,!IO),
            rd(gv+49,Id,!IO), gv_number_of(N,gvb+VU,W,Id,!IO), gv_vertices(N,P,Size,Lo,NA,gvb+VU+1,W,!IO), wr(gv+32,VU+N*W,!IO), wr(gv+35,First+N,!IO),
            gv_indices(Prim,0,N,VU//W,gib+IU,IEnd,!IO), wr(gv+33,IEnd-gib,!IO) ) ).
:- pred gv_number_of(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_number_of(N,D,W,Id,!IO) :- (if N=0 then true else wr(D,Id,!IO), gv_number_of(N-1,D+W,W,Id,!IO)).
% Attribute by attribute over the whole draw. Off is where the attribute starts in the stream's vertex, D where it goes.
:- pred gv_vertices(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_vertices(N,P,Size,Lo,NA,D,W,!IO) :-
    ( if Lo /\ 0x1ff=0 then gv_columns(0,NA,N,P,Size,D,W,!IO)
      else if Lo /\ 0x1ff=1 then gv_index(N,P,Size,D,W,!IO), gv_columns(0,NA,N,P+1,Size,D+1,W,!IO)
      else rd(va+2,Mtx,!IO), gv_indices9(N,Lo,P,Size,D,W,!IO), gv_columns(0,NA,N,P+Mtx,Size,D+3,W,!IO) ).
:- pred gv_index(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_index(N,P,Size,D,W,!IO) :- (if N=0 then true else m8(P,V,!IO), wr(D,V /\ 63,!IO), gv_index(N-1,P+Size,Size,D+W,W,!IO)).
:- pred gv_indices9(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_indices9(N,Lo,P,Size,D,W,!IO) :- (if N=0 then true else gv_matrices(Lo,P,_,D,!IO), gv_indices9(N-1,Lo,P+Size,Size,D+W,W,!IO)).
:- pred gv_columns(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_columns(K,NA,N,P,Size,D,W,!IO) :-
    ( if K=NA then true
      else
        E=va+16+8*K, rd(E,Kind,!IO), rd(E+1,How,!IO), rd(E+2,Fmt,!IO), rd(E+3,Cd,!IO), rd(E+5,Base,!IO), rd(E+6,Stride,!IO), rd(E+7,Bytes,!IO), rf(vk+K,Sc,!IO), Code=Cd>>8,
        ( if Kind=1 then gv_normal(N,P,Size,D,W,How,Base,Stride,Fmt,Sc,!IO), D2=D+2
          else if Code=1 then gv_short3(N,P,Size,D,W,How,Base,Stride,Sc,!IO), D2=D+3
          else if Code=2 then gv_short2(N,P,Size,D,W,How,Base,Stride,Sc,!IO), D2=D+2
          else if Code=3 then gv_word(N,P,Size,D,W,How,Base,Stride,!IO), D2=D+1
          else if Code=5 then gv_word3(N,P,Size,D,W,How,Base,Stride,!IO), D2=D+3
          else if Code=6 then gv_word2(N,P,Size,D,W,How,Base,Stride,!IO), D2=D+2
          else gv_other(N,P,Size,D,W,How,Base,Stride,K,Kind,Fmt,Cd /\ 15,!IO), D2=D+(if Kind>=4 then 2 else if Kind=0 then 3 else 1) ),
        gv_columns(K+1,NA,N,P+Bytes,Size,D2,W,!IO) ).
:- pred fetch(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
:- pragma inline(fetch/7).
fetch(How,P,Base,Stride,A,!IO) :-
    ( if How=3 then b16(P,I,!IO), A=(Base+I*Stride) /\ 0x1ffffff
      else if How=2 then m8(P,I,!IO), A=(Base+I*Stride) /\ 0x1ffffff
      else A=P ).
:- pred gv_short3(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,float::in,io::di,io::uo) is det.
gv_short3(N,P,Size,D,W,How,Base,Stride,Sc,!IO) :-
    ( if N=0 then true
      else
        fetch(How,P,Base,Stride,A,!IO), b16(A,X,!IO), b16(A+2,Y,!IO), b16(A+4,Z,!IO),
        wr(D,to_bits(i2f(s16v(X))*Sc),!IO), wr(D+1,to_bits(i2f(s16v(Y))*Sc),!IO), wr(D+2,to_bits(i2f(s16v(Z))*Sc),!IO), gv_short3(N-1,P+Size,Size,D+W,W,How,Base,Stride,Sc,!IO) ).
:- pred gv_short2(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,float::in,io::di,io::uo) is det.
gv_short2(N,P,Size,D,W,How,Base,Stride,Sc,!IO) :-
    ( if N=0 then true
      else
        fetch(How,P,Base,Stride,A,!IO), b16(A,X,!IO), b16(A+2,Y,!IO),
        wr(D,to_bits(i2f(s16v(X))*Sc),!IO), wr(D+1,to_bits(i2f(s16v(Y))*Sc),!IO), gv_short2(N-1,P+Size,Size,D+W,W,How,Base,Stride,Sc,!IO) ).
:- pred gv_word(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_word(N,P,Size,D,W,How,Base,Stride,!IO) :- (if N=0 then true else fetch(How,P,Base,Stride,A,!IO), b32(A,V,!IO), wr(D,V,!IO), gv_word(N-1,P+Size,Size,D+W,W,How,Base,Stride,!IO)).
:- pred gv_word2(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_word2(N,P,Size,D,W,How,Base,Stride,!IO) :- (if N=0 then true else fetch(How,P,Base,Stride,A,!IO), b32(A,X,!IO), b32(A+4,Y,!IO), wr(D,X,!IO), wr(D+1,Y,!IO), gv_word2(N-1,P+Size,Size,D+W,W,How,Base,Stride,!IO)).
:- pred gv_word3(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_word3(N,P,Size,D,W,How,Base,Stride,!IO) :-
    ( if N=0 then true else fetch(How,P,Base,Stride,A,!IO), b32(A,X,!IO), b32(A+4,Y,!IO), b32(A+8,Z,!IO), wr(D,X,!IO), wr(D+1,Y,!IO), wr(D+2,Z,!IO), gv_word3(N-1,P+Size,Size,D+W,W,How,Base,Stride,!IO) ).
% A normal goes out as three signed halfwords standing for -1 to 1.
:- pred gv_normal(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,float::in,io::di,io::uo) is det.
gv_normal(N,P,Size,D,W,How,Base,Stride,Fmt,Sc,!IO) :-
    ( if N=0 then true
      else
        fetch(How,P,Base,Stride,A,!IO),
        ( if Fmt=1 then m8(A,X0,!IO), m8(A+1,Y0,!IO), m8(A+2,Z0,!IO), X=s8v(X0)*512, Y=s8v(Y0)*512, Z=s8v(Z0)*512
          else if Fmt=3 then b16(A,X0,!IO), b16(A+2,Y0,!IO), b16(A+4,Z0,!IO), X=s16v(X0)*2, Y=s16v(Y0)*2, Z=s16v(Z0)*2
          else number(Fmt,A,Sc,X0,!IO), number(Fmt,A+fmt_bytes(Fmt),Sc,Y0,!IO), number(Fmt,A+2*fmt_bytes(Fmt),Sc,Z0,!IO), X=trunc(X0*32767.0), Y=trunc(Y0*32767.0), Z=trunc(Z0*32767.0) ),
        wr(D,(n16(X) /\ 0xffff) \/ ((n16(Y) /\ 0xffff)<<16),!IO), wr(D+1,n16(Z) /\ 0xffff,!IO), gv_normal(N-1,P+Size,Size,D+W,W,How,Base,Stride,Fmt,Sc,!IO) ).
:- func n16(int) = int.  n16(V) = int.max(-32767,int.min(32767,V)).
:- pred gv_other(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_other(N,P,Size,D,W,How,Base,Stride,K,Kind,Fmt,Comps,!IO) :-
    ( if N=0 then true
      else
        fetch(How,P,Base,Stride,A,!IO),
        ( if Kind>=4 then gv_number(K,Fmt,A,D,!IO), (if Comps=1 then wr(D+1,0,!IO) else gv_number(K,Fmt,A+fmt_bytes(Fmt),D+1,!IO))
          else if Kind=0 then
            gv_number(K,Fmt,A,D,!IO), gv_number(K,Fmt,A+fmt_bytes(Fmt),D+1,!IO), (if Comps=2 then wr(D+2,0,!IO) else gv_number(K,Fmt,A+2*fmt_bytes(Fmt),D+2,!IO))
          else colour(Fmt,A,V,!IO), wr(D,V,!IO) ),
        gv_other(N-1,P+Size,Size,D+W,W,How,Base,Stride,K,Kind,Fmt,Comps,!IO) ).
:- pred gv_matrices(int::in,int::in,int::out,int::in,io::di,io::uo) is det.
gv_matrices(Lo,P,Q,D,!IO) :-
    rd(cpr+0x30,MA,!IO), rd(cpr+0x40,MB,!IO),
    wr(cv+8,MA /\ 63,!IO), wr(cv+9,(MA>>6) /\ 63,!IO), wr(cv+10,(MA>>12) /\ 63,!IO), wr(cv+11,(MA>>18) /\ 63,!IO), wr(cv+12,(MA>>24) /\ 63,!IO),
    wr(cv+13,MB /\ 63,!IO), wr(cv+14,(MB>>6) /\ 63,!IO), wr(cv+15,(MB>>12) /\ 63,!IO), wr(cv+16,(MB>>18) /\ 63,!IO),
    vtx_matrices(0,Lo,P,Q,!IO),
    rd(cv+8,A0,!IO), rd(cv+9,A1,!IO), rd(cv+10,A2,!IO), rd(cv+11,A3,!IO), rd(cv+12,A4,!IO), rd(cv+13,A5,!IO), rd(cv+14,A6,!IO), rd(cv+15,A7,!IO), rd(cv+16,A8,!IO),
    wr(D,A0 \/ (A1<<8) \/ (A2<<16) \/ (A3<<24),!IO), wr(D+1,A4 \/ (A5<<8) \/ (A6<<16) \/ (A7<<24),!IO), wr(D+2,A8,!IO).
% How an attribute is decoded is a number worked out with the layout (at +3's upper bits): 1 three halfwords, 2 two halfwords, 3 a colour of four
% bytes, 5 three words, 6 two words, 0 whatever else.
:- func decoder(int,int,int) = int.
decoder(Kind,Fmt,Comps) =
    (if Kind=2 ; Kind=3 then (if Fmt=5 then 3 else 0)
     else if Kind<2 then (if Comps=2 then 0 else if Fmt=3 then 1 else if Fmt>=4 then 5 else 0)
     else if Comps=2 then (if Fmt=3 then 2 else if Fmt>=4 then 6 else 0) else 0).
:- pred gv_number(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
gv_number(K,Fmt,P,D,!IO) :-
    ( if Fmt>=4 then b32(P,V,!IO), wr(D,V,!IO)
      else if Fmt=3 then b16(P,V,!IO), rf(vk+K,Sc,!IO), wr(D,to_bits(i2f(s16v(V))*Sc),!IO)
      else if Fmt=2 then b16(P,V,!IO), rf(vk+K,Sc,!IO), wr(D,to_bits(i2f(V)*Sc),!IO)
      else if Fmt=1 then m8(P,V,!IO), rf(vk+K,Sc,!IO), wr(D,to_bits(i2f(s8v(V))*Sc),!IO)
      else m8(P,V,!IO), rf(vk+K,Sc,!IO), wr(D,to_bits(i2f(V)*Sc),!IO) ).
:- pred put3(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
put3(D,A,B,C,!IO) :- wr(D,A,!IO), wr(D+1,B,!IO), wr(D+2,C,!IO).
:- pred gv_indices(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
gv_indices(Prim,I,N,F,D,E,!IO) :-
    ( if Prim=3 then
        ( if I+2>=N then E=D
          else (if I /\ 1=0 then put3(D,F+I,F+I+1,F+I+2,!IO) else put3(D,F+I,F+I+2,F+I+1,!IO)), gv_indices(Prim,I+1,N,F,D+3,E,!IO) )
      else if Prim=2 then
        ( if I+2>=N then E=D else put3(D,F+I,F+I+1,F+I+2,!IO), gv_indices(Prim,I+3,N,F,D+3,E,!IO) )
      else if Prim=4 then
        ( if I+2>=N then E=D else put3(D,F,F+I+1,F+I+2,!IO), gv_indices(Prim,I+1,N,F,D+3,E,!IO) )
      else if Prim<2 then
        ( if I+3>=N then E=D else put3(D,F+I,F+I+1,F+I+2,!IO), put3(D+3,F+I,F+I+2,F+I+3,!IO), gv_indices(Prim,I+4,N,F,D+6,E,!IO) )
      else E=D ).
% Lines and points go to the page as rectangles worked out here, under a layout of their own (0x2000): the batch's number, the position before the viewport (four words),
% both colours (four each) and eight texture coordinates (three each).
:- func lw = int.  lw = 37.
:- pred gv_lines(io::di,io::uo) is det.
gv_lines(!IO) :-
    rd(gv+35,Have,!IO), rd(gv+37,M,!IO), (if Have>0, M \= 0x2000 then gv_flush(!IO) else true),
    rd(gv+35,First,!IO), rd(gv+32,U,!IO),
    ( if First=0 then VU=((U+lw-1)//lw)*lw, wr(gv+32,VU,!IO), wr(gv+34,VU,!IO), wr(gv+37,0x2000,!IO), wr(gv+38,lw,!IO), textures(!IO) else true ).
:- pred gv_quad(io::di,io::uo) is det.
gv_quad(!IO) :-
    rd(gv+32,VU,!IO), rd(gv+33,IU,!IO), rd(gv+35,N,!IO), rd(gv+49,Id,!IO),
    ( if VU+4*lw>0x1fff00 ; IU+6>0x0fff00 then stop(6,VU,IU,!IO)
      else
        D=gvb+VU, gv_corner(4,Id,D,!IO), gv_corner(5,Id,D+lw,!IO), gv_corner(6,Id,D+2*lw,!IO), gv_corner(7,Id,D+3*lw,!IO), F=VU//lw, I=gib+IU,
        put3(I,F,F+1,F+2,!IO), put3(I+3,F+1,F+3,F+2,!IO), wr(gv+32,VU+4*lw,!IO), wr(gv+33,IU+6,!IO), wr(gv+35,N+4,!IO) ).
:- pred gv_corner(int::in,int::in,int::in,io::di,io::uo) is det.
gv_corner(S,Id,D,!IO) :- wr(D,Id,!IO), gv_reals(vs+64*S,D+1,lw-1,!IO).
:- pred gv_reals(int::in,int::in,int::in,io::di,io::uo) is det.
gv_reals(S,D,N,!IO) :- (if N=0 then true else rf(S,F,!IO), wr(D,to_bits(F),!IO), gv_reals(S+1,D+1,N-1,!IO)).
% The texture units the combiner's stages use are looked up again when their registers, the stages or memory have changed.
:- pred textures(io::di,io::uo) is det.
textures(!IO) :-
    rd(gv,A,!IO), rd(gv+2,B,!IO), rd(gv+8,C,!IO), rd(gv+9,D,!IO), rd(gv+10,E,!IO), rd(gv+11,F,!IO), rd(gv+19,G,!IO), S=A+B+C+D+E+F+G, rd(gv+40,Old,!IO),
    ( if S=Old then true
      else
        wr(gv+40,S,!IO), rd(bpr,Gen,!IO), tex_stages(0,((Gen>>10) /\ 15)+1,!IO),
        NI=(Gen>>16) /\ 7, rd(bpr+0x27,Ref,!IO), tex_indirect(0,NI,Ref,!IO) ).
:- pred tex_stages(int::in,int::in,io::di,io::uo) is det.
tex_stages(I,N,!IO) :-
    ( if I=N then true
      else
        rd(bpr+0x28+(I>>1),R0,!IO), R=(if I /\ 1=0 then R0 else R0>>12),
        (if (R>>6) /\ 1=1 then unit(R /\ 7,0,!IO) else true), tex_stages(I+1,N,!IO) ).
:- pred tex_indirect(int::in,int::in,int::in,io::di,io::uo) is det.
tex_indirect(I,N,Ref,!IO) :- (if I=N then true else unit((Ref>>(6*I)) /\ 7,0,!IO), tex_indirect(I+1,N,Ref,!IO)).

% ---------------------------------------------------------------- transform and lighting
:- pred xreg(int::in,float::out,io::di,io::uo) is det.
xreg(R,F,!IO) :- rd(xfr+R,V,!IO), F=of_bits(V).
:- pred row(int::in,float::in,float::in,float::in,float::out,io::di,io::uo) is det.      % one row of a 3x4 matrix in reals
row(M,X,Y,Z,R,!IO) :- rf(M,A,!IO), rf(M+1,B,!IO), rf(M+2,C,!IO), rf(M+3,D,!IO), R=sg(sg(sg(sg(A*X)+sg(B*Y))+sg(C*Z))+D).
:- pred row3(int::in,float::in,float::in,float::in,float::out,io::di,io::uo) is det.
row3(M,X,Y,Z,R,!IO) :- rf(M,A,!IO), rf(M+1,B,!IO), rf(M+2,C,!IO), R=A*X+B*Y+C*Z.
% The state a draw's vertices share, into gs: +0 channels, +1 texture coordinates generated, +2 projection kind, +3 two-step texture matrices
:- pred vtx_transform(int::in,io::di,io::uo) is det.
vtx_transform(D,!IO) :-
    rf(rv,X,!IO), rf(rv+1,Y,!IO), rf(rv+2,Z,!IO), rd(cv+8,M0,!IO), M=M0*4,
    row(M,X,Y,Z,EX,!IO), row(M+4,X,Y,Z,EY,!IO), row(M+8,X,Y,Z,EZ,!IO),
    wf(D+40,EX,!IO), wf(D+41,EY,!IO), wf(D+42,EZ,!IO),
    xreg(0x20,P0,!IO), xreg(0x21,P1,!IO), xreg(0x22,P2,!IO), xreg(0x23,P3,!IO), xreg(0x24,P4,!IO), xreg(0x25,P5,!IO), rd(gs+2,Ortho,!IO),
    ( if Ortho=0 then wf(D,sg(sg(P0*EX)+sg(P1*EZ)),!IO), wf(D+1,sg(sg(P2*EY)+sg(P3*EZ)),!IO), wf(D+2,sg(sg(P4*EZ)+P5),!IO), wf(D+3,-EZ,!IO)
      else wf(D,sg(sg(P0*EX)+P1),!IO), wf(D+1,sg(sg(P2*EY)+P3),!IO), wf(D+2,sg(sg(P4*EZ)+P5),!IO), wf(D+3,1.0,!IO) ),
    rf(rv+3,NX,!IO), rf(rv+4,NY,!IO), rf(rv+5,NZ,!IO), NM=0x400+3*(M0 /\ 31),
    rd(gs+6,WantN,!IO),
    ( if WantN=0 then wf(D+43,0.0,!IO), wf(D+44,0.0,!IO), wf(D+45,0.0,!IO)
      else
        row3(NM,NX,NY,NZ,A,!IO), row3(NM+3,NX,NY,NZ,B,!IO), row3(NM+6,NX,NY,NZ,C,!IO),
        L2=A*A+B*B+C*C, K=(if L2>0.0 then fdiv(1.0,root(L2)) else 0.0), wf(D+43,A*K,!IO), wf(D+44,B*K,!IO), wf(D+45,C*K,!IO) ),
    rd(gs,Chans,!IO),
    (if Chans>0 then channel(0,D,!IO) else wf(D+4,0.0,!IO), wf(D+5,0.0,!IO), wf(D+6,0.0,!IO), wf(D+7,0.0,!IO)),
    (if Chans>1 then channel(1,D,!IO) else true),
    rd(gs+1,Gens,!IO), texgens(0,Gens,D,!IO).
:- pred channel(int::in,int::in,io::di,io::uo) is det.
channel(I,D,!IO) :-
    rd(xfr+0xe+I,CC,!IO), rd(xfr+0x10+I,AC,!IO), rd(cv+I,Vtx,!IO), rd(xfr+0xc+I,MatR,!IO), rd(xfr+0xa+I,AmbR,!IO), O=D+4+4*I,
    Mat=(if CC /\ 1=0 then MatR else Vtx), MatA=(if AC /\ 1=0 then MatR else Vtx),
    ( if CC /\ 2=0 then
        wf(O,i2f((Mat>>24) /\ 255),!IO), wf(O+1,i2f((Mat>>16) /\ 255),!IO), wf(O+2,i2f((Mat>>8) /\ 255),!IO)
      else
        Amb=(if CC /\ 0x40=0 then AmbR else Vtx),
        lights(0,mask_of(CC),CC,D,i2f((Amb>>24) /\ 255),R,i2f((Amb>>16) /\ 255),G,i2f((Amb>>8) /\ 255),B,0.0,_,!IO),
        wf(O,lit(Mat>>24,R),!IO), wf(O+1,lit(Mat>>16,G),!IO), wf(O+2,lit(Mat>>8,B),!IO) ),
    ( if AC /\ 2=0 then wf(O+3,i2f(MatA /\ 255),!IO)
      else
        Amb2=(if AC /\ 0x40=0 then AmbR else Vtx),
        lights(0,mask_of(AC),AC,D,0.0,_,0.0,_,0.0,_,i2f(Amb2 /\ 255),A,!IO),
        wf(O+3,lit(MatA,A),!IO) ).
:- func mask_of(int) = int.  mask_of(C) = ((C>>2) /\ 15) \/ (((C>>11) /\ 15)<<4).
:- func lit(int,float) = float.
lit(Mat,L) = i2f(((Mat /\ 255)*(V+(V>>7)))>>8) :- V=int.max(0,int.min(255,trunc(L))).
:- pred lights(int::in,int::in,int::in,int::in,float::in,float::out,float::in,float::out,float::in,float::out,float::in,float::out,io::di,io::uo) is det.
lights(I,Mask,Ctl,D,!R,!G,!B,!A,!IO) :-
    ( if Mask=0 then true
      else
        ( if Mask /\ 1=1 then
            L=0x600+16*I, rd(xfm+L+3,Col,!IO),
            rf(L+10,PX,!IO), rf(L+11,PY,!IO), rf(L+12,PZ,!IO), rf(D+40,EX,!IO), rf(D+41,EY,!IO), rf(D+42,EZ,!IO),
            rf(D+43,NX,!IO), rf(D+44,NY,!IO), rf(D+45,NZ,!IO),
            DX=PX-EX, DY=PY-EY, DZ=PZ-EZ, D2=DX*DX+DY*DY+DZ*DZ, Len=root(D2), K=(if D2>0.0 then fdiv(1.0,Len) else 0.0),
            Fn=(Ctl>>9) /\ 3,
            ( if D2>0.0 then LX=DX*K, LY=DY*K, LZ=DZ*K else if Fn=1 then LX=0.0, LY=0.0, LZ=0.0 else if Fn=3 then LX=0.0, LY=0.0, LZ=0.0 else LX=NX, LY=NY, LZ=NZ ),
            ( if Fn=3 then
                rf(L+13,SX,!IO), rf(L+14,SY,!IO), rf(L+15,SZ,!IO), Cos=float.max(0.0,LX*SX+LY*SY+LZ*SZ),
                rf(L+4,C0,!IO), rf(L+5,C1,!IO), rf(L+6,C2,!IO), rf(L+7,K0,!IO), rf(L+8,K1,!IO), rf(L+9,K2,!IO),
                Att=safe(float.max(0.0,C0+C1*Cos+C2*Cos*Cos),K0+K1*Len+K2*D2)
              else if Fn=1 then
                rf(L+13,SX,!IO), rf(L+14,SY,!IO), rf(L+15,SZ,!IO),
                At0=(if LX*NX+LY*NY+LZ*NZ>=0.0 then float.max(0.0,SX*NX+SY*NY+SZ*NZ) else 0.0),
                rf(L+4,C0,!IO), rf(L+5,C1,!IO), rf(L+6,C2,!IO), rf(L+7,K0,!IO), rf(L+8,K1,!IO), rf(L+9,K2,!IO),
                KL=root(K0*K0+K1*K1+K2*K2), KN=(if (Ctl>>7) /\ 3=0 ; KL=0.0 then 1.0 else fdiv(1.0,KL)),
                Att=safe(float.max(0.0,C0+C1*At0+C2*At0*At0),(K0+K1*At0+K2*At0*At0)*KN)
              else Att=1.0 ),
            Dif0=LX*NX+LY*NY+LZ*NZ, Df=(Ctl>>7) /\ 3,
            S=(if Df=0 then Att else if Df=1 then Att*Dif0 else Att*float.max(0.0,Dif0)),
            !:R = !.R+S*i2f((Col>>24) /\ 255), !:G = !.G+S*i2f((Col>>16) /\ 255), !:B = !.B+S*i2f((Col>>8) /\ 255), !:A = !.A+S*i2f(Col /\ 255)
          else true ),
        lights(I+1,Mask>>1,Ctl,D,!R,!G,!B,!A,!IO) ).
:- func safe(float,float) = float.
safe(A,B) = (if B=0.0 then (if A>0.0 then 1.0 else 0.0) else fdiv(A,B)).
:- pred texgens(int::in,int::in,int::in,io::di,io::uo) is det.
texgens(I,N,D,!IO) :-
    ( if I>=N then true
      else
        rd(xfr+0x40+I,T,!IO), Kind=(T>>4) /\ 7, Src=(T>>7) /\ 31, O=D+12+3*I,
        ( if Kind=2 ; Kind=3 then
            C=D+4+4*(Kind-2), rf(C,R,!IO), rf(C+1,G,!IO), wf(O,R*0.00392156862745098,!IO), wf(O+1,G*0.00392156862745098,!IO), wf(O+2,1.0,!IO)
          else if Kind=1 then rf(D+12+3*((T>>12) /\ 7),S1,!IO), rf(D+13+3*((T>>12) /\ 7),T1,!IO), wf(O,S1,!IO), wf(O+1,T1,!IO), wf(O+2,1.0,!IO)
          else
            ( if Src=0 then rf(rv,X,!IO), rf(rv+1,Y,!IO), rf(rv+2,Z0,!IO)
              else if Src=1 then rf(rv+3,X,!IO), rf(rv+4,Y,!IO), rf(rv+5,Z0,!IO)
              else if Src>=5,Src<13 then rf(rv+6+2*(Src-5),X,!IO), rf(rv+7+2*(Src-5),Y,!IO), Z0=1.0
              else X=0.0, Y=0.0, Z0=1.0 ),
            Z=(if T /\ 4=0 then 1.0 else Z0),
            rd(cv+9+I,M0,!IO), M=M0*4, row(M,X,Y,Z,S1,!IO), row(M+4,X,Y,Z,T1,!IO), (if T /\ 2=0 then Q1=1.0 else row(M+8,X,Y,Z,Q1,!IO)),
            rd(gs+3,Dual,!IO),
            ( if Dual=0 then wf(O,S1,!IO), wf(O+1,T1,!IO), wf(O+2,Q1,!IO)
              else
                rd(xfr+0x50+I,PI,!IO), PM=0x500+4*(PI /\ 63),
                ( if PI /\ 0x100 \= 0 then Ln=root(S1*S1+T1*T1+Q1*Q1), K=(if Ln>0.0 then fdiv(1.0,Ln) else 0.0), S2=S1*K, T2=T1*K, Q2=Q1*K else S2=S1, T2=T1, Q2=Q1 ),
                row(PM,S2,T2,Q2,S3,!IO), row(PM+4,S2,T2,Q2,T3,!IO), row(PM+8,S2,T2,Q2,Q3,!IO), wf(O,S3,!IO), wf(O+1,T3,!IO), wf(O+2,Q3,!IO) ) ),
        texgens(I+1,N,D,!IO) ).

% ---------------------------------------------------------------- drawing
:- pred gx_draw(int::in,int::in,int::in,io::di,io::uo) is det.
gx_draw(Prim,N,P,!IO) :-
    rd(gs+62,Skip,!IO), rd(gs+61,Draws,!IO), wr(gs+61,Draws+1,!IO), rd(gs+63,Page,!IO),
    ( if N=0 ; Skip \= 0 then true
      else if Page=1, Prim<5 then gv_draw(Prim,N,P,!IO)
      else
        (if Page=1 then gv_lines(!IO) else true),
        rd(va+1,NA,!IO), arrays(0,NA,!IO),
        rd(va,Size,!IO), rd(bpr,Gen,!IO), rd(xfr+9,Ch,!IO), rd(xfr+0x3f,Tg,!IO), rd(xfr+0x26,Ortho,!IO), rd(xfr+0x12,Dual,!IO), rd(cpr+0x50,Lo,!IO),
        wr(gs,int.min(2,Ch),!IO), wr(gs+1,int.min(8,Tg),!IO), wr(gs+2,Ortho,!IO), wr(gs+3,Dual /\ 1,!IO), wr(gs+6,(if Lo /\ 0x1800=0 then 0 else 1),!IO),
        (if Lo /\ 0x1800=0 then wf(rv+3,0.0,!IO), wf(rv+4,0.0,!IO), wf(rv+5,0.0,!IO) else true),
        draw_state(Gen,!IO),
        ( if (Gen>>14) /\ 3=3, Prim<5 then true
          else prim(Prim,0,N,P,Size,!IO) ) ).
:- pred vtx(int::in,int::in,io::di,io::uo) is det.
vtx(Slot,P,!IO) :- vtx_read(P,!IO), vtx_transform(vs+64*Slot,!IO).
:- pred prim(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
prim(Prim,I,N,P,Size,!IO) :-
    ( if I>=N then true
      else if Prim=2 then
        ( if I+3>N then true else vtx(0,P,!IO), vtx(1,P+Size,!IO), vtx(2,P+2*Size,!IO), tri(0,1,2,!IO), prim(Prim,I+3,N,P+3*Size,Size,!IO) )
      else if Prim=0 ; Prim=1 then
        ( if I+4>N then
            ( if I+3>N then true else vtx(0,P,!IO), vtx(1,P+Size,!IO), vtx(2,P+2*Size,!IO), tri(0,1,2,!IO) )
          else vtx(0,P,!IO), vtx(1,P+Size,!IO), vtx(2,P+2*Size,!IO), vtx(3,P+3*Size,!IO), tri(0,1,2,!IO), tri(0,2,3,!IO), prim(Prim,I+4,N,P+4*Size,Size,!IO) )
      else if Prim=3 then
        vtx(I rem 3,P,!IO),
        ( if I<2 then true else if I /\ 1=0 then tri((I-2) rem 3,(I-1) rem 3,I rem 3,!IO) else tri((I-2) rem 3,I rem 3,(I-1) rem 3,!IO) ),
        prim(Prim,I+1,N,P+Size,Size,!IO)
      else if Prim=4 then
        S=(if I=0 then 0 else 1+(I /\ 1)), vtx(S,P,!IO), (if I<2 then true else tri(0,1+((I-1) /\ 1),S,!IO)),
        prim(Prim,I+1,N,P+Size,Size,!IO)
      else if Prim=5 then
        ( if I+2>N then true else vtx(0,P,!IO), vtx(1,P+Size,!IO), line(0,1,!IO), prim(Prim,I+2,N,P+2*Size,Size,!IO) )
      else if Prim=6 then
        S=I /\ 1, vtx(S,P,!IO), (if I=0 then true else line(1-S,S,!IO)), prim(Prim,I+1,N,P+Size,Size,!IO)
      else vtx(0,P,!IO), point(0,!IO), prim(Prim,I+1,N,P+Size,Size,!IO) ).
% Lines and points are drawn as quadrilaterals of their width, set up in clip space.
:- pred copy_vtx(int::in,int::in,io::di,io::uo) is det.
copy_vtx(A,B,!IO) :- copy_reals(vs+64*A,vs+64*B,36,!IO).
:- pred copy_reals(int::in,int::in,int::in,io::di,io::uo) is det.
copy_reals(A,B,N,!IO) :- (if N=0 then true else rf(A,V,!IO), wf(B,V,!IO), copy_reals(A+1,B+1,N-1,!IO)).
:- pred nudge(int::in,float::in,float::in,io::di,io::uo) is det.
nudge(S,DX,DY,!IO) :- D=vs+64*S, rf(D,X,!IO), rf(D+1,Y,!IO), rf(D+3,W,!IO), wf(D,X+DX*W,!IO), wf(D+1,Y+DY*W,!IO).
:- pred pixel_size(float::out,float::out,io::di,io::uo) is det.
pixel_size(PX,PY,!IO) :- xreg(0x1a,SX,!IO), xreg(0x1b,SY,!IO), PX=fdiv(1.0,SX), PY=fdiv(1.0,SY).
:- pred line(int::in,int::in,io::di,io::uo) is det.
line(A,B,!IO) :-
    rd(bpr+0x22,LP,!IO), W=fdiv(i2f(LP /\ 255),12.0), pixel_size(PX,PY,!IO),
    rf(vs+64*A,AX,!IO), rf(vs+64*A+1,AY,!IO), rf(vs+64*A+3,AW,!IO), rf(vs+64*B,BX,!IO), rf(vs+64*B+1,BY,!IO), rf(vs+64*B+3,BW,!IO),
    ( if AW=<0.0 ; BW=<0.0 then true
      else
        DX=fdiv(fdiv(BX,BW)-fdiv(AX,AW),PX), DY=fdiv(fdiv(BY,BW)-fdiv(AY,AW),PY),
        ( if float.abs(DX)>float.abs(DY) then OX=0.0, OY=W*PY else OX=W*PX, OY=0.0 ),
        copy_vtx(A,4,!IO), copy_vtx(A,5,!IO), copy_vtx(B,6,!IO), copy_vtx(B,7,!IO),
        nudge(4,-OX,-OY,!IO), nudge(5,OX,OY,!IO), nudge(6,-OX,-OY,!IO), nudge(7,OX,OY,!IO), quad(!IO) ).
:- pred quad(io::di,io::uo) is det.
quad(!IO) :- rd(gs+63,Page,!IO), (if Page=1 then gv_quad(!IO) else wr(gs+7,1,!IO), tri(4,5,6,!IO), tri(5,7,6,!IO), wr(gs+7,0,!IO)).
:- pred point(int::in,io::di,io::uo) is det.
point(A,!IO) :-
    rd(bpr+0x22,LP,!IO), W=fdiv(i2f((LP>>8) /\ 255),12.0), pixel_size(PX,PY,!IO),
    copy_vtx(A,4,!IO), copy_vtx(A,5,!IO), copy_vtx(A,6,!IO), copy_vtx(A,7,!IO),
    nudge(4,-(W*PX),-(W*PY),!IO), nudge(5,W*PX,-(W*PY),!IO), nudge(6,-(W*PX),W*PY,!IO), nudge(7,W*PX,W*PY,!IO), quad(!IO).

% What a draw needs from the registers. gs: +8 cull, +9 combiner stages, +10 texture coordinates, +11..14 scissor (x0 y0 x1 y1, end exclusive), +15 depth test on, +16 its
% function, +17 depth write, +18 test before texturing, +19 alpha test register, +20 blend register, +21 constant alpha register, +22 pixel format, +23 fog kind, +24 colour channels
:- pred draw_state(int::in,io::di,io::uo) is det.
draw_state(Gen,!IO) :-
    wr(gs+8,(Gen>>14) /\ 3,!IO), wr(gs+9,((Gen>>10) /\ 15)+1,!IO), wr(gs+10,Gen /\ 15,!IO), wr(gs+24,(Gen>>4) /\ 7,!IO), wr(gs+25,(Gen>>16) /\ 7,!IO),
    rd(bpr+0x20,TL,!IO), rd(bpr+0x21,BR,!IO), rd(bpr+0x59,SO,!IO), OX=((SO /\ 0x3ff)<<1)-342, OY=(((SO>>10) /\ 0x3ff)<<1)-342,
    wr(gs+11,int.max(0,((TL>>12) /\ 0x7ff)-342-OX),!IO), wr(gs+12,int.max(0,(TL /\ 0x7ff)-342-OY),!IO),
    wr(gs+13,int.max(0,int.min(640,((BR>>12) /\ 0x7ff)-341-OX)),!IO), wr(gs+14,int.max(0,int.min(528,(BR /\ 0x7ff)-341-OY)),!IO),
    wr(gs+26,u32v(OX),!IO), wr(gs+27,u32v(OY),!IO),
    rd(bpr+0x40,Z,!IO), wr(gs+15,Z /\ 1,!IO), wr(gs+16,(Z>>1) /\ 7,!IO), wr(gs+17,(if Z /\ 17=17 then 1 else 0),!IO),
    rd(bpr+0x43,PC,!IO), wr(gs+18,(PC>>6) /\ 1,!IO), wr(gs+22,PC /\ 7,!IO),
    rd(bpr+0xf3,AT,!IO), wr(gs+19,AT,!IO), rd(bpr+0x41,B,!IO), wr(gs+20,B,!IO), rd(bpr+0x42,DA,!IO), wr(gs+21,DA,!IO),
    rd(bpr+0xf1,F,!IO), wr(gs+23,(F>>21) /\ 7,!IO),
    N=((Gen>>10) /\ 15)+1, stages(0,N,!IO).
:- pred stages(int::in,int::in,io::di,io::uo) is det.
stages(I,N,!IO) :- (if I=N then true else stage_decode(I,!IO), stages(I+1,N,!IO)).
% A stage: +0 map, +1 coordinate, +2 textured, +3 colour channel, +4..7 colour a b c d, +8 bias, +9 subtract, +10 clamp, +11 shift, +12 destination, +13..16 alpha a b c d,
% +17 bias, +18 subtract, +19 clamp, +20 shift, +21 destination, +22..25 rasterised colour's components, +26..29 the texture's, +30..33 constant r g b a, +34 indirect register
:- pred stage_decode(int::in,io::di,io::uo) is det.
stage_decode(I,!IO) :-
    S=tv+48*I, rd(bpr+0x28+(I>>1),R0,!IO), R=(if I /\ 1=0 then R0 else R0>>12),
    rd(bpr,Gen,!IO), TCo=(R>>3) /\ 7, TCo1=(if TCo>=Gen /\ 15 then 0 else TCo),
    wr(S,R /\ 7,!IO), wr(S+1,TCo1,!IO), wr(S+2,(R>>6) /\ 1,!IO), wr(S+3,(R>>7) /\ 7,!IO),
    rd(bpr+0xc0+2*I,C,!IO), wr(S+7,C /\ 15,!IO), wr(S+6,(C>>4) /\ 15,!IO), wr(S+5,(C>>8) /\ 15,!IO), wr(S+4,(C>>12) /\ 15,!IO),
    wr(S+8,(C>>16) /\ 3,!IO), wr(S+9,(C>>18) /\ 1,!IO), wr(S+10,(C>>19) /\ 1,!IO), wr(S+11,(C>>20) /\ 3,!IO), wr(S+12,(C>>22) /\ 3,!IO),
    rd(bpr+0xc1+2*I,A,!IO), wr(S+16,(A>>4) /\ 7,!IO), wr(S+15,(A>>7) /\ 7,!IO), wr(S+14,(A>>10) /\ 7,!IO), wr(S+13,(A>>13) /\ 7,!IO),
    wr(S+17,(A>>16) /\ 3,!IO), wr(S+18,(A>>18) /\ 1,!IO), wr(S+19,(A>>19) /\ 1,!IO), wr(S+20,(A>>20) /\ 3,!IO), wr(S+21,(A>>22) /\ 3,!IO),
    swap(S+22,A /\ 3,!IO), swap(S+26,(A>>2) /\ 3,!IO),
    rd(bpr+0xf6+(I>>1),K0,!IO), K=(if I /\ 1=0 then K0>>4 else K0>>14), KC=K /\ 31, KA=(K>>5) /\ 31,
    konst(KC,0,KR,!IO), konst(KC,1,KG,!IO), konst(KC,2,KB,!IO), konst(KA,3,KAl,!IO), wr(S+30,KR,!IO), wr(S+31,KG,!IO), wr(S+32,KB,!IO), wr(S+33,KAl,!IO),
    rd(bpr+0x10+I,Ind,!IO), wr(S+34,Ind,!IO),
    ( if (R>>6) /\ 1=1 then unit(R /\ 7,TCo1,!IO) else true ).
:- pred swap(int::in,int::in,io::di,io::uo) is det.
swap(D,T,!IO) :- rd(bpr+0xf6+2*T,A,!IO), rd(bpr+0xf7+2*T,B,!IO), wr(D,A /\ 3,!IO), wr(D+1,(A>>2) /\ 3,!IO), wr(D+2,B /\ 3,!IO), wr(D+3,(B>>2) /\ 3,!IO).
:- pred konst(int::in,int::in,int::out,io::di,io::uo) is det.
konst(Sel,Comp,V,!IO) :-
    ( if Sel<8 then V=(if Sel=0 then 255 else ((8-Sel)*255+4)//8)
      else if Sel<12 then V=0
      else if Sel<16 then rd(tc+16+4*(Sel-12)+Comp,V,!IO)
      else rd(tc+16+4*((Sel-16) /\ 3)+((Sel-16)>>2),V,!IO) ).

% ---------------------------------------------------------------- clipping and the projection to the screen
:- pred tri(int::in,int::in,int::in,io::di,io::uo) is det.
tri(A,B,C,!IO) :-
    VA=vs+64*A, VB=vs+64*B, VC=vs+64*C,
    rf(VA,AX,!IO), rf(VA+1,AY,!IO), rf(VA+2,AZ,!IO), rf(VA+3,AW,!IO), rf(VB,BX,!IO), rf(VB+1,BY,!IO), rf(VB+2,BZ,!IO), rf(VB+3,BW,!IO), rf(VC,CX,!IO), rf(VC+1,CY,!IO), rf(VC+2,CZ,!IO), rf(VC+3,CW,!IO),
    ( if outside(AX,AW,BX,BW,CX,CW) ; outside(-AX,AW,-BX,BW,-CX,CW) ; outside(AY,AW,BY,BW,CY,CW) ; outside(-AY,AW,-BY,BW,-CY,CW) ; AZ+AW<0.0,BZ+BW<0.0,CZ+CW<0.0 ; AZ>0.0,BZ>0.0,CZ>0.0 then true
      else
        N=(AX*CW-CX*AW)*BY+(CX*AY-AX*CY)*BW+(CY*AW-AY*CW)*BX, rd(gs+8,Cull,!IO), rd(gs+7,Free,!IO), xreg(0x1b,HT,!IO),
        Back0=(if N=<0.0 then 1 else 0), Back=(if HT>0.0 then 1-Back0 else Back0),
        ( if Free=0, (Cull=1, Back=0 ; Cull=2, Back=1) then true
          else if AZ+AW>=0.0,BZ+BW>=0.0,CZ+CW>=0.0,AZ=<0.0,BZ=<0.0,CZ=<0.0,AW>0.0,BW>0.0,CW>0.0 then raster(VA,VB,VC,!IO)
          else
            % against the near plane (z = -w), then the far one (z = 0)
            copy_reals(VA,0x1000,36,!IO), copy_reals(VB,0x1040,36,!IO), copy_reals(VC,0x1080,36,!IO),
            clip(0,0,3,0x1000,0,K1,0x1800,!IO), clip(1,0,K1,0x1800,0,K2,0x1000,!IO), fan(1,K2,!IO) ) ).
:- pred outside(float::in,float::in,float::in,float::in,float::in,float::in) is semidet.
outside(A,AW,B,BW,C,CW) :- A>AW, B>BW, C>CW.
:- pred side(int::in,int::in,float::out,io::di,io::uo) is det.
side(Plane,V,D,!IO) :- rf(V+2,Z,!IO), rf(V+3,W,!IO), D=(if Plane=0 then Z+W else -Z).
:- pred clip(int::in,int::in,int::in,int::in,int::in,int::out,int::in,io::di,io::uo) is det.
clip(Plane,I,N,From,K0,K,To,!IO) :-
    ( if I>=N then K=K0
      else
        VI=From+64*I, VJ=From+64*(if I+1=N then 0 else I+1), side(Plane,VI,DI,!IO), side(Plane,VJ,DJ,!IO),
        ( if DI>=0.0 then copy_reals(VI,To+64*K0,36,!IO), K1=K0+1 else K1=K0 ),
        ( if DI>=0.0, DJ<0.0 ; DI<0.0, DJ>=0.0 then mix(VI,VJ,fdiv(DI,DI-DJ),To+64*K1,36,!IO), K2=K1+1 else K2=K1 ),
        clip(Plane,I+1,N,From,K2,K,To,!IO) ).
:- pred mix(int::in,int::in,float::in,int::in,int::in,io::di,io::uo) is det.
mix(A,B,T,D,N,!IO) :- (if N=0 then true else rf(A,X,!IO), rf(B,Y,!IO), wf(D,X+(Y-X)*T,!IO), mix(A+1,B+1,T,D+1,N-1,!IO)).
:- pred fan(int::in,int::in,io::di,io::uo) is det.
fan(I,N,!IO) :-
    ( if I+1>=N then true
      else
        rf(0x1003,W0,!IO), rf(0x1003+64*I,W1,!IO), rf(0x1003+64*(I+1),W2,!IO),
        (if W0>0.0,W1>0.0,W2>0.0 then raster(0x1000,0x1000+64*I,0x1000+64*(I+1),!IO) else true), fan(I+1,N,!IO) ).

% ---------------------------------------------------------------- rasterising
:- pred screen(int::in,float::out,float::out,float::out,float::out,io::di,io::uo) is det.
screen(V,X,Y,Z,IW,!IO) :-
    rf(V,CX,!IO), rf(V+1,CY,!IO), rf(V+2,CZ,!IO), rf(V+3,W,!IO), IW=fdiv(1.0,W),
    xreg(0x1a,SX,!IO), xreg(0x1b,SY,!IO), xreg(0x1c,SZ,!IO), xreg(0x1d,TX,!IO), xreg(0x1e,TY,!IO), xreg(0x1f,TZ,!IO),
    rd(gs+26,OX,!IO), rd(gs+27,OY,!IO),
    X=CX*IW*SX+TX-342.0-i2f(s32v(OX)), Y=CY*IW*SY+TY-342.0-i2f(s32v(OY)), Z=CZ*IW*SZ+TZ.
:- pred raster(int::in,int::in,int::in,io::di,io::uo) is det.
raster(A,B0,C0,!IO) :-
    screen(A,X0,Y0,Z0,W0,!IO), screen(B0,XB,YB,ZB,WB,!IO), screen(C0,XC,YC,ZC,WC,!IO),
    Area0=(XB-X0)*(YC-Y0)-(XC-X0)*(YB-Y0),
    ( if Area0<0.0 then raster2(A,C0,B0,X0,Y0,Z0,W0,XC,YC,ZC,WC,XB,YB,ZB,WB,-Area0,!IO)
      else if Area0>0.0 then raster2(A,B0,C0,X0,Y0,Z0,W0,XB,YB,ZB,WB,XC,YC,ZC,WC,Area0,!IO)
      else true ).
:- pred raster2(int::in,int::in,int::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,io::di,io::uo) is det.
raster2(A,B,C,X0,Y0,Z0,W0,X1,Y1,Z1,W1,X2,Y2,Z2,W2,Area,!IO) :-
    % corners in sixteenths of a pixel; a pixel's sample is at its centre
    IX0=down(X0*16.0+0.5), IY0=down(Y0*16.0+0.5), IX1=down(X1*16.0+0.5), IY1=down(Y1*16.0+0.5), IX2=down(X2*16.0+0.5), IY2=down(Y2*16.0+0.5),
    rd(gs+11,SX0,!IO), rd(gs+12,SY0,!IO), rd(gs+13,SX1,!IO), rd(gs+14,SY1,!IO),
    MinX=int.max(SX0,(int.min(IX0,int.min(IX1,IX2))-8+15)>>4), MaxX=int.min(SX1-1,(int.max(IX0,int.max(IX1,IX2))-8)>>4),
    MinY=int.max(SY0,(int.min(IY0,int.min(IY1,IY2))-8+15)>>4), MaxY=int.min(SY1-1,(int.max(IY0,int.max(IY1,IY2))-8)>>4),
    ( if MinX>MaxX ; MinY>MaxY then true
      else
        IA=fdiv(1.0,Area), PX=X0-0.5, PY=Y0-0.5,
        DX1=X1-X0, DY1=Y1-Y0, DX2=X2-X0, DY2=Y2-Y0,
        plane(pl,Z0,Z1,Z2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO),
        plane(pl+3,W0,W1,W2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO),
        rd(gs,Ch,!IO), planes_colour(0,4*Ch,A,B,C,DX1,DY1,DX2,DY2,IA,PX,PY,!IO),
        rd(gs+10,Gens,!IO), planes_tex(0,3*Gens,A,B,C,W0,W1,W2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO),
        E0=IX1-IX0, F0=IY1-IY0, E1=IX2-IX1, F1=IY2-IY1, E2=IX0-IX2, F2=IY0-IY2,
        CX=MinX*16+8, CY=MinY*16+8,
        G0=E0*(CY-IY0)-F0*(CX-IX0)+top_left(E0,F0), G1=E1*(CY-IY1)-F1*(CX-IX1)+top_left(E1,F1), G2=E2*(CY-IY2)-F2*(CX-IX2)+top_left(E2,F2),
        rows(MinY,MaxY,MinX,MaxX,G0,G1,G2,E0*16,E1*16,E2*16,F0*16,F1*16,F2*16,!IO) ).
:- func top_left(int,int) = int.
top_left(E,F) = (if F<0 then 0 else if F=0,E>0 then 0 else -1).
:- pred plane(int::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,io::di,io::uo) is det.
plane(D,V0,V1,V2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO) :-
    A=V1-V0, B=V2-V0, GX=(A*DY2-B*DY1)*IA, GY=(B*DX1-A*DX2)*IA,
    wf(D,V0-GX*PX-GY*PY,!IO), wf(D+1,GX,!IO), wf(D+2,GY,!IO).
:- pred planes_colour(int::in,int::in,int::in,int::in,int::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,io::di,io::uo) is det.
planes_colour(I,N,A,B,C,DX1,DY1,DX2,DY2,IA,PX,PY,!IO) :-
    ( if I=N then true
      else rf(A+4+I,V0,!IO), rf(B+4+I,V1,!IO), rf(C+4+I,V2,!IO), plane(pl+6+3*I,V0,V1,V2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO), planes_colour(I+1,N,A,B,C,DX1,DY1,DX2,DY2,IA,PX,PY,!IO) ).
:- pred planes_tex(int::in,int::in,int::in,int::in,int::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,float::in,io::di,io::uo) is det.
planes_tex(I,N,A,B,C,W0,W1,W2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO) :-
    ( if I=N then true
      else rf(A+12+I,V0,!IO), rf(B+12+I,V1,!IO), rf(C+12+I,V2,!IO), plane(pl+30+3*I,V0*W0,V1*W1,V2*W2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO), planes_tex(I+1,N,A,B,C,W0,W1,W2,DX1,DY1,DX2,DY2,IA,PX,PY,!IO) ).
:- pred rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
rows(Y,Y1,X0,X1,G0,G1,G2,E0,E1,E2,F0,F1,F2,!IO) :-
    ( if Y>Y1 then true
      else
        span(X0,X1,Y,G0,G1,G2,F0,F1,F2,!IO),
        rows(Y+1,Y1,X0,X1,G0+E0,G1+E1,G2+E2,E0,E1,E2,F0,F1,F2,!IO) ).
:- pred span(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
span(X,X1,Y,G0,G1,G2,F0,F1,F2,!IO) :-
    ( if X>X1 then true
      else
        ( if (G0 \/ G1 \/ G2)>=0 then pixel(X,Y,!IO) else true ),
        span(X+1,X1,Y,G0-F0,G1-F1,G2-F2,F0,F1,F2,!IO) ).
:- pred at_pixel(int::in,float::in,float::in,float::out,io::di,io::uo) is det.
at_pixel(P,X,Y,V,!IO) :- rf(P,C,!IO), rf(P+1,A,!IO), rf(P+2,B,!IO), V=C+A*X+B*Y.

% ---------------------------------------------------------------- one pixel
:- pred pixel(int::in,int::in,io::di,io::uo) is det.
pixel(X,Y,!IO) :-
    FX=i2f(X), FY=i2f(Y), I=Y*640+X, at_pixel(pl,FX,FY,ZF,!IO), Z=int.max(0,int.min(0xffffff,trunc(ZF))),
    rd(gs+18,Early,!IO), rd(gs+15,Test,!IO),
    ( if Early=1, Test=1 then z_test(I,Z,Ok,!IO) else Ok=1 ),
    ( if Ok=0 then true
      else
        at_pixel(pl+3,FX,FY,IW,!IO), W=fdiv(1.0,IW),
        rd(gs+10,Gens,!IO), coords(0,Gens,FX,FY,W,!IO),
        rd(gs,Ch,!IO), colours(0,4*Ch,FX,FY,!IO),
        ( if Ch<2 then clear(cv+36,cv+40,!IO) else true ), ( if Ch<1 then clear(cv+32,cv+36,!IO) else true ),
        tev_start(!IO), rd(gs+25,NI,!IO), (if NI=0 then true else indirect_fetch(0,NI,!IO)), rd(gs+9,N,!IO), tev(0,N,FX,FY,!IO),
        S=tv+48*(N-1), rd(S+12,CD,!IO), rd(S+21,AD,!IO),
        rd(tw+2*CD,R0,!IO), rd(tw+16+2*CD,G0,!IO), rd(tw+32+2*CD,B0,!IO), rd(tw+48+AD,A0,!IO),
        R=R0 /\ 255, G=G0 /\ 255, B=B0 /\ 255, A=A0 /\ 255,
        rd(gs+19,AT,!IO),
        ( if alpha_pass(AT,A) then
            z_texture(Z,Z1,!IO),
            ( if Early=0, Test=1 then z_test(I,Z1,Ok2,!IO) else Ok2=1 ),
            ( if Ok2=0 then true
              else
                rd(gs+23,Fog,!IO),
                ( if Fog=0 then blend(I,R,G,B,A,!IO) else fog(Fog,Z1,R,R1,G,G1,B,B1,!IO), blend(I,R1,G1,B1,A,!IO) ) )
          else true ) ).
:- pred clear(int::in,int::in,io::di,io::uo) is det.
clear(A,B,!IO) :- (if A>=B then true else wr(A,0,!IO), clear(A+1,B,!IO)).
:- pred z_test(int::in,int::in,int::out,io::di,io::uo) is det.
z_test(I,Z,Ok,!IO) :-
    rd(efbz+I,O,!IO), rd(gs+16,F,!IO),
    Ok=(if compare(F,Z,O) then 1 else 0),
    rd(gs+17,Wr,!IO), (if Ok=1,Wr=1 then wr(efbz+I,Z,!IO) else true).
:- pred compare(int::in,int::in,int::in) is semidet.
compare(F,A,B) :- ( if F>=4 then ( if F>=6 then (if F=7 then true else A>=B) else (if F=4 then A>B else A \= B) ) else ( if F>=2 then (if F=3 then A=<B else A=B) else F=1, A<B ) ).
:- pred alpha_pass(int::in,int::in) is semidet.
alpha_pass(R,A) :-
    P=(if compare((R>>16) /\ 7,A,R /\ 255) then 1 else 0), Q=(if compare((R>>19) /\ 7,A,(R>>8) /\ 255) then 1 else 0), L=(R>>22) /\ 3,
    ( if L=0 then P /\ Q=1 else if L=1 then P \/ Q=1 else if L=2 then P \= Q else P=Q ).
% Texture coordinates in 1/128 of a texel, at cv+48.. (s, t).
:- pred coords(int::in,int::in,float::in,float::in,float::in,io::di,io::uo) is det.
coords(I,N,FX,FY,W,!IO) :-
    ( if I=N then true
      else
        P=pl+30+9*I, at_pixel(P,FX,FY,S,!IO), at_pixel(P+3,FX,FY,T,!IO), at_pixel(P+6,FX,FY,Q0,!IO),
        Q=Q0*W, K=(if Q=0.0 then W else fdiv(W,Q)),
        rd(bpr+0x30+2*I,SS,!IO), rd(bpr+0x31+2*I,TS,!IO),
        wr(cv+48+2*I,trunc(S*K*i2f((SS /\ 0xffff)+1)*128.0),!IO), wr(cv+49+2*I,trunc(T*K*i2f((TS /\ 0xffff)+1)*128.0),!IO),
        coords(I+1,N,FX,FY,W,!IO) ).
:- pred colours(int::in,int::in,float::in,float::in,io::di,io::uo) is det.
colours(I,N,FX,FY,!IO) :-
    ( if I=N then true else at_pixel(pl+6+3*I,FX,FY,V,!IO), wr(cv+32+I,int.max(0,int.min(255,trunc(V+0.5))),!IO), colours(I+1,N,FX,FY,!IO) ).
% ---- the combiner. Inputs sit where their selectors point: for each of r g b 16 cells (previous, its alpha, c0, a0, c1, a1, c2, a2, texture, its alpha,
% rasterised, its alpha, one, a half, constant, zero), for alpha 8 (previous, a0, a1, a2, texture, rasterised, constant, zero).
:- pred tev_start(io::di,io::uo) is det.
tev_start(!IO) :- tev_reg(0,!IO), tev_reg(1,!IO), tev_reg(2,!IO), tev_reg(3,!IO),
    wr(tw+12,255,!IO), wr(tw+28,255,!IO), wr(tw+44,255,!IO), wr(tw+13,128,!IO), wr(tw+29,128,!IO), wr(tw+45,128,!IO), wr(tw+15,0,!IO), wr(tw+31,0,!IO), wr(tw+47,0,!IO), wr(tw+55,0,!IO),
    wr(cv+80,0,!IO), wr(cv+81,0,!IO), wr(cv+82,0,!IO).
:- pred tev_reg(int::in,io::di,io::uo) is det.
tev_reg(K,!IO) :-
    rd(tc+4*K,R,!IO), rd(tc+4*K+1,G,!IO), rd(tc+4*K+2,B,!IO), rd(tc+4*K+3,A,!IO),
    wr(tw+2*K,R,!IO), wr(tw+16+2*K,G,!IO), wr(tw+32+2*K,B,!IO), tev_alpha(K,A,!IO).
:- pred tev_alpha(int::in,int::in,io::di,io::uo) is det.
tev_alpha(K,A,!IO) :- wr(tw+2*K+1,A,!IO), wr(tw+17+2*K,A,!IO), wr(tw+33+2*K,A,!IO), wr(tw+48+K,A,!IO).
:- pred tev(int::in,int::in,float::in,float::in,io::di,io::uo) is det.
tev(I,N,FX,FY,!IO) :-
    ( if I=N then true
      else
        S=tv+48*I, rd(S+2,Tex,!IO), rd(S+34,Ind,!IO), rd(S+1,Co,!IO), rd(cv+48+2*Co,S0,!IO), rd(cv+49+2*Co,T0,!IO),
        ( if Ind=0 then wr(cv+80,S0,!IO), wr(cv+81,T0,!IO) else indirect(Ind,s32v(S0),s32v(T0),!IO) ),
        ( if Tex=1 then
            rd(S,Map,!IO), rd(cv+80,SS,!IO), rd(cv+81,TT,!IO), lod(Map,Co,FX,FY,Lod,!IO), sample(Map,s32v(SS),s32v(TT),Lod,V,!IO),
            rd(S+26,X0,!IO), rd(S+27,X1,!IO), rd(S+28,X2,!IO), rd(S+29,X3,!IO), wr(cv+83,V,!IO),
            A=comp(V,X3), wr(tw+8,comp(V,X0),!IO), wr(tw+24,comp(V,X1),!IO), wr(tw+40,comp(V,X2),!IO), wr(tw+9,A,!IO), wr(tw+25,A,!IO), wr(tw+41,A,!IO), wr(tw+52,A,!IO)
          else true ),
        rd(S+3,RC,!IO),
        ( if RC<2 then rd(cv+32+4*RC,R,!IO), rd(cv+33+4*RC,G,!IO), rd(cv+34+4*RC,B,!IO), rd(cv+35+4*RC,RA,!IO)
          else if RC=5 ; RC=6 then rd(cv+82,Bump,!IO), R=(if RC=6 then Bump \/ (Bump>>5) else Bump), G=R, B=R, RA=R
          else R=0, G=0, B=0, RA=0 ),
        rd(S+22,Y0,!IO), rd(S+23,Y1,!IO), rd(S+24,Y2,!IO), rd(S+25,Y3,!IO), RV=(R<<24) \/ (G<<16) \/ (B<<8) \/ RA,
        A3=comp(RV,Y3), wr(tw+10,comp(RV,Y0),!IO), wr(tw+26,comp(RV,Y1),!IO), wr(tw+42,comp(RV,Y2),!IO), wr(tw+11,A3,!IO), wr(tw+27,A3,!IO), wr(tw+43,A3,!IO), wr(tw+53,A3,!IO),
        rd(S+30,KR,!IO), rd(S+31,KG,!IO), rd(S+32,KB,!IO), rd(S+33,KA,!IO), wr(tw+14,KR,!IO), wr(tw+30,KG,!IO), wr(tw+46,KB,!IO), wr(tw+54,KA,!IO),
        rd(S+4,CA,!IO), rd(S+5,CB,!IO), rd(S+6,CC,!IO), rd(S+7,CD,!IO), rd(S+8,Bias,!IO), rd(S+9,Sub,!IO), rd(S+10,Clamp,!IO), rd(S+11,Sh,!IO), rd(S+12,Dst,!IO),
        rd(S+13,AA,!IO), rd(S+14,AB,!IO), rd(S+15,AC,!IO), rd(S+16,AD,!IO), rd(S+17,ABias,!IO), rd(S+18,ASub,!IO), rd(S+19,AClamp,!IO), rd(S+20,ASh,!IO), rd(S+21,ADst,!IO),
        ( if Bias=3 then tev_compare(tw,CA,CB,CC,CD,Sub,Sh,Clamp,OR,OG,OB,!IO)
          else tev_one(tw,CA,CB,CC,CD,Bias,Sub,Clamp,Sh,OR,!IO), tev_one(tw+16,CA,CB,CC,CD,Bias,Sub,Clamp,Sh,OG,!IO), tev_one(tw+32,CA,CB,CC,CD,Bias,Sub,Clamp,Sh,OB,!IO) ),
        ( if ABias=3 then tev_acompare(CA,CB,AA,AB,AC,AD,ASub,ASh,AClamp,OA,!IO) else tev_one(tw+48,AA,AB,AC,AD,ABias,ASub,AClamp,ASh,OA,!IO) ),
        wr(tw+2*Dst,u32v(OR),!IO), wr(tw+16+2*Dst,u32v(OG),!IO), wr(tw+32+2*Dst,u32v(OB),!IO), tev_alpha(ADst,u32v(OA),!IO),
        tev(I+1,N,FX,FY,!IO) ).
:- func comp(int,int) = int.
comp(V,K) = (V>>(24-8*K)) /\ 255.
:- pred tev_one(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
tev_one(T,A,B,C,D,Bias,Sub,Clamp,Sh,V,!IO) :-
    rd(T+A,VA0,!IO), rd(T+B,VB0,!IO), rd(T+C,VC0,!IO), rd(T+D,VD0,!IO),
    VA=VA0 /\ 255, VB=VB0 /\ 255, VC1=VC0 /\ 255, VC=VC1+(VC1>>7), VD=s32v(VD0),
    L=(if Sh=3 then 0 else Sh),
    T1=((VA*(256-VC)+VB*VC)<<L)+(if Sh=3 then 0 else if Sub=1 then 127 else 128), T2=T1>>8, T3=(if Sub=1 then -T2 else T2),
    R0=((VD+(if Bias=1 then 128 else if Bias=2 then -128 else 0))<<L)+T3, R=(if Sh=3 then R0>>1 else R0),
    V=(if Clamp=1 then int.max(0,int.min(255,R)) else int.max(-1024,int.min(1023,R))).
:- pred tev_compare(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,int::out,io::di,io::uo) is det.
tev_compare(T,A,B,C,D,Eq,Mode,Clamp,OR,OG,OB,!IO) :-
    rd(T+A,AR,!IO), rd(T+16+A,AG,!IO), rd(T+32+A,ABl,!IO), rd(T+B,BR,!IO), rd(T+16+B,BG,!IO), rd(T+32+B,BB,!IO),
    ( if Mode=3 then tev_cmp1(T,C,D,Eq,AR /\ 255,BR /\ 255,Clamp,OR,!IO), tev_cmp1(T+16,C,D,Eq,AG /\ 255,BG /\ 255,Clamp,OG,!IO), tev_cmp1(T+32,C,D,Eq,ABl /\ 255,BB /\ 255,Clamp,OB,!IO)
      else
        P=wide(Mode,AR,AG,ABl), Q=wide(Mode,BR,BG,BB),
        tev_cmp1(T,C,D,Eq,P,Q,Clamp,OR,!IO), tev_cmp1(T+16,C,D,Eq,P,Q,Clamp,OG,!IO), tev_cmp1(T+32,C,D,Eq,P,Q,Clamp,OB,!IO) ).
:- func wide(int,int,int,int) = int.
wide(Mode,R,G,B) = (if Mode=0 then R /\ 255 else if Mode=1 then ((G /\ 255)<<8) \/ (R /\ 255) else ((B /\ 255)<<16) \/ ((G /\ 255)<<8) \/ (R /\ 255)).
:- pred tev_cmp1(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
tev_cmp1(T,C,D,Eq,P,Q,Clamp,V,!IO) :-
    rd(T+C,VC,!IO), rd(T+D,VD,!IO), R=s32v(VD)+(if (if Eq=1 then P=Q else P>Q) then VC /\ 255 else 0),
    V=(if Clamp=1 then int.max(0,int.min(255,R)) else int.max(-1024,int.min(1023,R))).
:- pred tev_acompare(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
tev_acompare(CA,CB,A,B,C,D,Eq,Mode,Clamp,V,!IO) :-
    ( if Mode=3 then rd(tw+48+A,P0,!IO), rd(tw+48+B,Q0,!IO), P=P0 /\ 255, Q=Q0 /\ 255
      else rd(tw+CA,AR,!IO), rd(tw+16+CA,AG,!IO), rd(tw+32+CA,ABl,!IO), rd(tw+CB,BR,!IO), rd(tw+16+CB,BG,!IO), rd(tw+32+CB,BB,!IO), P=wide(Mode,AR,AG,ABl), Q=wide(Mode,BR,BG,BB) ),
    tev_cmp1(tw+48,C,D,Eq,P,Q,Clamp,V,!IO).
% ---- indirect textures
:- pred indirect_fetch(int::in,int::in,io::di,io::uo) is det.
indirect_fetch(I,N,!IO) :-
    ( if I=N then true
      else
        rd(bpr+0x27,Ref,!IO), Map=(Ref>>(6*I)) /\ 7, Co=(Ref>>(6*I+3)) /\ 7, rd(bpr+0x25+(I>>1),Sc0,!IO), Sc=(if I /\ 1=0 then Sc0 else Sc0>>8),
        unit(Map,Co,!IO), rd(cv+48+2*Co,S,!IO), rd(cv+49+2*Co,T,!IO), sample(Map,s32v(S)>>(Sc /\ 15),s32v(T)>>((Sc>>4) /\ 15),0,V,!IO), wr(cv+84+I,V,!IO),
        indirect_fetch(I+1,N,!IO) ).
:- pred indirect(int::in,int::in,int::in,io::di,io::uo) is det.
indirect(R,S,T,!IO) :-
    rd(cv+84+(R /\ 3),V,!IO), Fmt=(R>>2) /\ 3, Bias=(R>>4) /\ 7, Bs=(R>>7) /\ 3, MI=(R>>9) /\ 3, MId=(R>>11) /\ 3, SW=(R>>13) /\ 7, TW=(R>>16) /\ 7, Add=(R>>20) /\ 1,
    A=V /\ 255, B=(V>>8) /\ 255, G=(V>>16) /\ 255, Sh=(if Fmt=0 then 0 else Fmt+2), BV=(if Fmt=0 then -128 else 1),
    C0=(A>>Sh)+(if Bias /\ 1=0 then 0 else BV), C1=(B>>Sh)+(if Bias /\ 2=0 then 0 else BV), C2=(G>>Sh)+(if Bias /\ 4=0 then 0 else BV),
    Bump0=(if Bs=1 then A else if Bs=2 then B else if Bs=3 then G else 0),
    wr(cv+82,(if Fmt=0 then Bump0 /\ 0xf8 else if Fmt=1 then (Bump0<<5) /\ 255 else if Fmt=2 then (Bump0<<4) /\ 255 else (Bump0<<3) /\ 255),!IO),
    ( if MI=0 then DS=0, DT=0
      else
        MB=bpr+6+3*(MI-1), rd(MB,M0,!IO), rd(MB+1,M1,!IO), rd(MB+2,M2,!IO), Scale=((M0>>22) /\ 3) \/ (((M1>>22) /\ 3)<<2) \/ (((M2>>22) /\ 1)<<4), Q=17-Scale,
        ( if MId=0 then X=(s11(M0)*C0+s11(M1)*C1+s11(M2)*C2)>>3, Y=(s11(M0>>11)*C0+s11(M1>>11)*C1+s11(M2>>11)*C2)>>3
          else if MId=1 then X=(S*C0)//256, Y=(T*C0)//256
          else X=(S*C1)//256, Y=(T*C1)//256 ),
        DS=(if Q>=0 then X>>Q else X<<(-Q)), DT=(if Q>=0 then Y>>Q else Y<<(-Q)) ),
    S1=ind_wrap(S,SW)+DS, T1=ind_wrap(T,TW)+DT,
    ( if Add=1 then rd(cv+80,PS,!IO), rd(cv+81,PT,!IO), wr(cv+80,u32v(s32v(PS)+S1),!IO), wr(cv+81,u32v(s32v(PT)+T1),!IO)
      else wr(cv+80,u32v(S1),!IO), wr(cv+81,u32v(T1),!IO) ).
:- func ind_wrap(int,int) = int.
ind_wrap(S,W) = (if W=0 then S else if W>=6 then 0 else S /\ ((1<<(16-W))-1)).
% ---- depth from a texture, fog, blending
:- pred z_texture(int::in,int::out,io::di,io::uo) is det.
z_texture(Z,Z1,!IO) :-
    rd(bpr+0xf5,R,!IO), Op=(R>>2) /\ 3,
    ( if Op=0 then Z1=Z
      else
        rd(bpr+0xf4,Bias,!IO), rd(cv+83,V,!IO), Ty=R /\ 3,
        T=(if Ty=0 then V /\ 255 else if Ty=1 then ((V /\ 255)<<8) \/ ((V>>24) /\ 255) else (V>>8) /\ 0xffffff),
        Z1=(Bias+T+(if Op=1 then Z else 0)) /\ 0xffffff ).
:- pred fog(int::in,int::in,int::in,int::out,int::in,int::out,int::in,int::out,io::di,io::uo) is det.
fog(Kind,Z,!R,!G,!B,!IO) :-
    rd(bpr+0xee,RA,!IO), rd(bpr+0xef,BM,!IO), rd(bpr+0xf0,BS,!IO), rd(bpr+0xf1,RC,!IO), rd(bpr+0xf2,FC,!IO),
    A=of_bits(((RA /\ 0x80000)<<12) \/ ((RA /\ 0x7f800)<<12) \/ ((RA /\ 0x7ff)<<12)), C=of_bits(((RC /\ 0x80000)<<12) \/ ((RC /\ 0x7f800)<<12) \/ ((RC /\ 0x7ff)<<12)),
    ( if RC /\ 0x100000=0 then Den=BM-(Z>>(BS /\ 31)), Ze=(if Den=0 then 1.0e30 else fdiv(A*16777215.0,i2f(Den)))
      else Ze=A*fdiv(i2f(Z),16777215.0) ),
    F0=float.max(0.0,float.min(1.0,Ze-C)),
    F=(if Kind=4 then 1.0-exp2n(8.0*F0) else if Kind=5 then 1.0-exp2n(8.0*F0*F0) else if Kind=6 then exp2n(8.0*(1.0-F0)) else if Kind=7 then exp2n(8.0*(1.0-F0)*(1.0-F0)) else F0),
    K=trunc(F*256.0), V=256-K,
    !:R=(!.R*V+K*((FC>>16) /\ 255))>>8, !:G=(!.G*V+K*((FC>>8) /\ 255))>>8, !:B=(!.B*V+K*(FC /\ 255))>>8.
:- pred blend(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
blend(I,R,G,B,A,!IO) :-
    rd(gs+20,M,!IO), rd(gs+21,CA,!IO), rd(efbc+I,O,!IO), rd(gs+22,PF,!IO),
    OR=(O>>24) /\ 255, OG=(O>>16) /\ 255, OB=(O>>8) /\ 255, OA=(if PF=1 then O /\ 255 else 255),
    ( if M /\ 1=1 then
        ( if M /\ 0x800 \= 0 then NR=int.max(0,OR-R), NG=int.max(0,OG-G), NB=int.max(0,OB-B), NA=int.max(0,OA-A)
          else
            SF=(M>>8) /\ 7, DF=(M>>5) /\ 7,
            NR=int.min(255,(R*factor(SF,OR,A,OA)+OR*factor(DF,R,A,OA))>>8), NG=int.min(255,(G*factor(SF,OG,A,OA)+OG*factor(DF,G,A,OA))>>8),
            NB=int.min(255,(B*factor(SF,OB,A,OA)+OB*factor(DF,B,A,OA))>>8), NA=int.min(255,(A*factor(SF,OA,A,OA)+OA*factor(DF,A,A,OA))>>8) )
      else if M /\ 2=2 then Lo=(M>>12) /\ 15, NR=logic(Lo,R,OR) /\ 255, NG=logic(Lo,G,OG) /\ 255, NB=logic(Lo,B,OB) /\ 255, NA=logic(Lo,A,OA) /\ 255
      else NR=R, NG=G, NB=B, NA=A ),
    NA2=(if CA /\ 0x100 \= 0 then CA /\ 255 else NA),
    Rgb=(if M /\ 8 \= 0 then (NR<<24) \/ (NG<<16) \/ (NB<<8) else O /\ 0xffffff00), Al=(if M /\ 16 \= 0 then NA2 else O /\ 255),
    wr(efbc+I,(if PF=1 then (Rgb /\ 0xfcfcfc00) \/ ((Rgb>>6) /\ 0x03030300) \/ (Al /\ 0xfc) \/ (Al>>6) else Rgb \/ Al),!IO).
:- func factor(int,int,int,int) = int.     % Other is the other side's component
factor(F,Other,SA,DA) = V+(V>>7) :-
    V=(if F=0 then 0 else if F=1 then 255 else if F=2 then Other else if F=3 then 255-Other else if F=4 then SA else if F=5 then 255-SA else if F=6 then DA else 255-DA).
:- func logic(int,int,int) = int.
logic(L,S,D) =
    (if L=0 then 0 else if L=1 then S /\ D else if L=2 then S /\ \D else if L=3 then S else if L=4 then \S /\ D else if L=5 then D else if L=6 then S `xor` D else if L=7 then S \/ D
     else if L=8 then \(S \/ D) else if L=9 then \(S `xor` D) else if L=10 then \D else if L=11 then S \/ \D else if L=12 then \S else if L=13 then \S \/ D else if L=14 then \(S /\ D) else 255).

% ---------------------------------------------------------------- textures
% A unit: +0 first texel of level 0 in the pool, +1 width, +2 height, +3..4 wrap, +5 linear when magnified, +6 linear when reduced, +7 mip filter, +8 bias (1/32), +9..10 least and most level (1/16), +11 levels, +12 a number that changes when it is decoded again, +13 address, +14 format, +15 mode register
:- pred unit(int::in,int::in,io::di,io::uo) is det.
unit(M,_,!IO) :-
    Bk=(if M<4 then 0x80+M else 0x9c+M), rd(bpr+Bk,M0,!IO), rd(bpr+Bk+4,M1,!IO), rd(bpr+Bk+8,I0,!IO), rd(bpr+Bk+20,I3,!IO), rd(bpr+Bk+24,TL,!IO), U=tx+16*M,
    W=(I0 /\ 0x3ff)+1, H=((I0>>10) /\ 0x3ff)+1, F=(I0>>20) /\ 15, A=(I3 /\ 0xffffff)<<5, Mip=(M0>>5) /\ 3,
    Lv0=(if Mip=0 then 1 else ((M1>>8) /\ 255)//16+(if (M1>>8) /\ 15=0 then 1 else 2)), Lv=int.max(1,int.min(Lv0,levels(int.max(W,H),0))),
    A1=A /\ 0x1ffffff, rd(gs+63,Page,!IO), m32(A1,Mark,!IO),
    ( if Page=1, Mark=0x6d656c65 then Base=0xffffffff, m32(A1+4,Times,!IO)
      else tex_find(A1,F,W,H,TL,Lv,Base,E,!IO), rd(E+7,Times,!IO) ),
    wr(U+12,Times,!IO), wr(U+13,A /\ 0x1ffffff,!IO), wr(U+14,F,!IO), wr(U+15,M0,!IO),
    wr(U,Base,!IO), wr(U+1,W,!IO), wr(U+2,H,!IO), wr(U+3,M0 /\ 3,!IO), wr(U+4,(M0>>2) /\ 3,!IO), wr(U+5,(M0>>4) /\ 1,!IO), wr(U+6,(M0>>7) /\ 1,!IO), wr(U+7,Mip,!IO),
    wr(U+8,u32v(s8v(M0>>9)),!IO), wr(U+9,M1 /\ 255,!IO), wr(U+10,(M1>>8) /\ 255,!IO), wr(U+11,Lv,!IO).
:- func levels(int,int) = int.
levels(N,K) = (if N=<1 then K+1 else levels(N>>1,K+1)).
:- func block_w(int) = int.  block_w(F) = (if F=0 ; F=8 ; F=14 ; F=1 ; F=2 ; F=9 then 8 else 4).
:- func block_h(int) = int.  block_h(F) = (if F=0 ; F=8 ; F=14 then 8 else 4).
:- func level_bytes(int,int,int) = int.
level_bytes(F,W,H) = ((W+block_w(F)-1)//block_w(F))*((H+block_h(F)-1)//block_h(F))*(if F=6 then 64 else 32).
:- func all_bytes(int,int,int,int) = int.
all_bytes(F,W,H,L) = (if L=0 then 0 else level_bytes(F,W,H)+all_bytes(F,int.max(1,W>>1),int.max(1,H>>1),L-1)).
:- func all_texels(int,int,int) = int.
all_texels(W,H,L) = (if L=0 then 0 else W*H+all_texels(int.max(1,W>>1),int.max(1,H>>1),L-1)).
% Cache entries: +0 address, +1 shape, +2 palette register, +3 hash, +4 pool index, +5 generation last checked at, +6 levels, +7 times decoded
:- pred tex_find(int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
tex_find(A,F,W,H,TL0,Lv,Base,E,!IO) :-
    Shape=(W<<16) \/ (H<<4) \/ F, Pal=(if F>=8,F=<10 then TL0 /\ 0xfff else 0), rd(gs+60,Gen,!IO),
    K0=((A>>5) `xor` (A>>15) `xor` Shape `xor` (Pal*37)) /\ 1023, tex_slot(K0,0,A,Shape,Pal,Lv,E,Hit,!IO),
    rd(E+5,G,!IO),
    ( if Hit=1, G=Gen then rd(E+4,Base,!IO)
      else
        Bytes=all_bytes(F,W,H,Lv), Step=int.max(1,Bytes>>10)*4, hash_mem(A,Bytes,Step,0x1234567,H1,!IO),
        ( if Pal=0, (F<8 ; F>10) then Hash=H1 else N=(if F=8 then 16 else 256), hash_cells(tlut+((Pal /\ 0x3ff)<<8),N,H1,Hash,!IO) ),
        rd(E+3,Old,!IO),
        ( if Hit=1, Old=Hash then rd(E+4,Base,!IO), wr(E+5,Gen,!IO)
          else
            ( if Hit=1 then rd(E+4,Base0,!IO) else pool_take(all_texels(W,H,Lv),Base0,!IO) ),
            Base=Base0,
            wr(E,A,!IO), wr(E+1,Shape,!IO), wr(E+2,Pal,!IO), wr(E+3,Hash,!IO), wr(E+4,Base,!IO), wr(E+5,Gen,!IO), wr(E+6,Lv,!IO),
            rd(gs+59,Dec,!IO), wr(gs+59,Dec+1,!IO), wr(E+7,Dec+1,!IO),
            decode_levels(F,A,W,H,Lv,Base,Pal,!IO) ) ).
:- pred tex_slot(int::in,int::in,int::in,int::in,int::in,int::in,int::out,int::out,io::di,io::uo) is det.
tex_slot(K,N,A,Shape,Pal,Lv,E,Hit,!IO) :-
    E0=tk+8*((K+N) /\ 1023), rd(E0+4,B,!IO),
    ( if B=0 then E=E0, Hit=0
      else rd(E0,A0,!IO), rd(E0+1,S0,!IO), rd(E0+2,P0,!IO), rd(E0+6,L0,!IO),
        ( if A0=A,S0=Shape,P0=Pal,L0=Lv then E=E0, Hit=1
          else if N>=64 then tex_flush(!IO), E=tk+8*K, Hit=0
          else tex_slot(K,N+1,A,Shape,Pal,Lv,E,Hit,!IO) ) ).
:- pred tex_flush(io::di,io::uo) is det.
tex_flush(!IO) :- clear(tk,tk+8192,!IO), wr(gs+58,0,!IO).
:- pred pool_take(int::in,int::out,io::di,io::uo) is det.
pool_take(N,Base,!IO) :-
    rd(gs+58,U,!IO),
    ( if pool+U+N>pool_end then tex_flush(!IO), wr(gs+58,N,!IO), wr(gs+57,1,!IO), Base=pool
      else wr(gs+58,U+N,!IO), Base=pool+U ).
:- pred hash_mem(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.        % up to 256 words, evenly spread
hash_mem(P,N,S,H0,H,!IO) :- (if N=<0 then H=H0 else m32(P,V,!IO), hash_mem(P+S,N-S,S,((H0 `xor` V)*0x9e3779b1+(H0>>17)) /\ 0xffffffff,H,!IO)).
:- pred hash_cells(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
hash_cells(P,N,H0,H,!IO) :- (if N=0 then H=H0 else rd(P,V,!IO), hash_cells(P+1,N-1,((H0 `xor` V)*0x9e3779b1+(H0>>17)) /\ 0xffffffff,H,!IO)).
:- pred decode_levels(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
decode_levels(F,A,W,H,L,D,Pal,!IO) :-
    ( if L=0 then true
      else
        decode_rows(F,A,W,H,0,D,Pal,!IO),
        decode_levels(F,A+level_bytes(F,W,H),int.max(1,W>>1),int.max(1,H>>1),L-1,D+W*H,Pal,!IO) ).
:- pred decode_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
decode_rows(F,A,W,H,Y,D,Pal,!IO) :-
    ( if Y>=H then true else decode_row(F,A,W,0,Y,D+Y*W,Pal,!IO), decode_rows(F,A,W,H,Y+1,D,Pal,!IO) ).
:- pred decode_row(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
decode_row(F,A,W,X,Y,D,Pal,!IO) :- (if X>=W then true else texel(F,A,W,X,Y,Pal,V,!IO), wr(D+X,V,!IO), decode_row(F,A,W,X+1,Y,D,Pal,!IO)).
:- pred texel(int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
texel(F,A,W,X,Y,Pal,V,!IO) :-
    ( if F=0 then
        P=A+((Y>>3)*((W+7)>>3)+(X>>3))*32+(Y /\ 7)*4+((X /\ 7)>>1), m8(P,B,!IO), N=(if X /\ 1=0 then B>>4 else B /\ 15), V=N*0x11111111
      else if F=1 then P=A+((Y>>2)*((W+7)>>3)+(X>>3))*32+(Y /\ 3)*8+(X /\ 7), m8(P,B,!IO), V=B*0x01010101
      else if F=2 then P=A+((Y>>2)*((W+7)>>3)+(X>>3))*32+(Y /\ 3)*8+(X /\ 7), m8(P,B,!IO), N=(B /\ 15)*0x11, V=(N*0x01010100) \/ ((B>>4)*0x11)
      else if F=3 then P=A+((Y>>2)*((W+3)>>2)+(X>>2))*32+((Y /\ 3)*4+(X /\ 3))*2, m16(P,B,!IO), V=((B /\ 255)*0x01010100) \/ (B>>8)
      else if F=4 then P=A+((Y>>2)*((W+3)>>2)+(X>>2))*32+((Y /\ 3)*4+(X /\ 3))*2, m16(P,B,!IO), V=rgb565(B)
      else if F=5 then P=A+((Y>>2)*((W+3)>>2)+(X>>2))*32+((Y /\ 3)*4+(X /\ 3))*2, m16(P,B,!IO), V=rgb5a3(B)
      else if F=6 then P=A+((Y>>2)*((W+3)>>2)+(X>>2))*64+((Y /\ 3)*4+(X /\ 3))*2, m16(P,B,!IO), m16(P+32,C,!IO), V=((B /\ 255)<<24) \/ (C<<8) \/ (B>>8)
      else if F=8 then
        P=A+((Y>>3)*((W+7)>>3)+(X>>3))*32+(Y /\ 7)*4+((X /\ 7)>>1), m8(P,B,!IO), N=(if X /\ 1=0 then B>>4 else B /\ 15), palette(Pal,N,V,!IO)
      else if F=9 then P=A+((Y>>2)*((W+7)>>3)+(X>>3))*32+(Y /\ 3)*8+(X /\ 7), m8(P,B,!IO), palette(Pal,B,V,!IO)
      else if F=10 then P=A+((Y>>2)*((W+3)>>2)+(X>>2))*32+((Y /\ 3)*4+(X /\ 3))*2, m16(P,B,!IO), palette(Pal,B /\ 0x3fff,V,!IO)
      else if F=14 then cmpr(A+((Y>>3)*((W+7)>>3)+(X>>3))*32+(((Y>>2) /\ 1)*2+((X>>2) /\ 1))*8,X /\ 3,Y /\ 3,V,!IO)
      else V=0xff00ffff ).
:- func rgb5a3(int) = int.
rgb5a3(B) = (if B /\ 0x8000 \= 0 then (x5((B>>10) /\ 31)<<24) \/ (x5((B>>5) /\ 31)<<16) \/ (x5(B /\ 31)<<8) \/ 255
             else (((B>>8) /\ 15)*0x11000000) \/ (((B>>4) /\ 15)*0x110000) \/ ((B /\ 15)*0x1100) \/ x3((B>>12) /\ 7)).
:- pred palette(int::in,int::in,int::out,io::di,io::uo) is det.
palette(Pal,N,V,!IO) :-
    rd(tlut+((((Pal /\ 0x3ff)<<8)+N) /\ 0x3ffff),B,!IO), F=(Pal>>10) /\ 3,
    V=(if F=0 then ((B /\ 255)*0x01010100) \/ (B>>8) else if F=1 then rgb565(B) else rgb5a3(B)).
:- pred cmpr(int::in,int::in,int::in,int::out,io::di,io::uo) is det.
cmpr(P,X,Y,V,!IO) :-
    m16(P,C0,!IO), m16(P+2,C1,!IO), m8(P+4+Y,R,!IO), K=(R>>(6-2*X)) /\ 3, A=rgb565(C0), B=rgb565(C1),
    V=(if K=0 then A else if K=1 then B
       else if C0>C1 then (if K=2 then blend3(A,B) else blend3(B,A))
       else if K=2 then half(A,B) else half(A,B) /\ 0xffffff00).
:- func blend3(int,int) = int.             % five eighths of the first and three of the second, as the chip does
blend3(A,B) = (b38((A>>24) /\ 255,(B>>24) /\ 255)<<24) \/ (b38((A>>16) /\ 255,(B>>16) /\ 255)<<16) \/ (b38((A>>8) /\ 255,(B>>8) /\ 255)<<8) \/ 255.
:- func b38(int,int) = int.  b38(A,B) = (A*5+B*3)>>3.
:- func half(int,int) = int.
half(A,B) = (((((A>>24) /\ 255)+((B>>24) /\ 255))>>1)<<24) \/ (((((A>>16) /\ 255)+((B>>16) /\ 255))>>1)<<16) \/ (((((A>>8) /\ 255)+((B>>8) /\ 255))>>1)<<8) \/ 255.
:- func wrap(int,int,int) = int.
wrap(I,Mode,N) =
    (if Mode=1 then (if I>=0 then I rem N else N-1-((-I-1) rem N))
     else if Mode=2 then mirror((if I>=0 then I else -I-1) rem (2*N),N)
     else int.max(0,int.min(N-1,I))).
:- func mirror(int,int) = int.  mirror(I,N) = (if I<N then I else 2*N-1-I).
% The level to take (1/16), from how fast the coordinates change across the screen here.
:- pred lod(int::in,int::in,float::in,float::in,int::out,io::di,io::uo) is det.
lod(M,Co,FX,FY,L,!IO) :-
    U=tx+16*M, rd(U+7,Mip,!IO), rd(U+5,Mag,!IO), rd(U+6,Min,!IO),
    ( if Mip=0, Mag=Min then L=0
      else
        P=pl+30+9*Co, at_pixel(P,FX,FY,S,!IO), at_pixel(P+3,FX,FY,T,!IO), at_pixel(P+6,FX,FY,Q,!IO),
        rf(P+1,SX,!IO), rf(P+2,SY,!IO), rf(P+4,TX,!IO), rf(P+5,TY,!IO), rf(P+7,QX,!IO), rf(P+8,QY,!IO),
        rd(bpr+0x30+2*Co,SS,!IO), rd(bpr+0x31+2*Co,TS,!IO), KS=i2f((SS /\ 0xffff)+1), KT=i2f((TS /\ 0xffff)+1),
        I=(if Q=0.0 then 0.0 else fdiv(1.0,Q)), I2=I*I,
        DSX=float.abs((SX*Q-S*QX)*I2)*KS, DSY=float.abs((SY*Q-S*QY)*I2)*KS, DTX=float.abs((TX*Q-T*QX)*I2)*KT, DTY=float.abs((TY*Q-T*QY)*I2)*KT,
        D=float.max(float.max(DSX,DSY),float.max(DTX,DTY)),
        rd(U+8,Bias,!IO), rd(U+9,Lo,!IO), rd(U+10,Hi,!IO),
        L0=log2_16(D)+(s32v(Bias)>>1), L=int.max(Lo,int.min(Hi,L0)) ).
:- func log2_16(float) = int.              % 16 times the logarithm, by the exponent and a straight line
log2_16(D) = (if D=<0.0 then -1024 else down((i2f(E)+M)*16.0)) :- B=to_bits(D), E=((B>>23) /\ 255)-127, M=fdiv(i2f(B /\ 0x7fffff),8388608.0).
:- pred sample(int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sample(M,S,T,Lod,V,!IO) :-
    U=tx+16*M, rd(U,Base,!IO), rd(U+1,W,!IO), rd(U+2,H,!IO), rd(U+7,Mip,!IO),
    ( if Lod=<0 then rd(U+5,Lin,!IO) else rd(U+6,Lin,!IO) ),
    ( if Mip=0 ; Lod=<0 then sample1(U,Base,W,H,S,T,Lin,V,!IO)
      else
        rd(U+11,Lv,!IO), L0=(if Mip=1 then (Lod+8)>>4 else Lod>>4), L1=int.min(L0,Lv-1), Fr=(if Mip=1 then 0 else Lod /\ 15),
        level(U,Base,W,H,L1,S,T,Lin,A,!IO),
        ( if Fr=0 ; L1+1>=Lv then V=A else level(U,Base,W,H,L1+1,S,T,Lin,B,!IO), V=lerp16(A,B,Fr) ) ).
:- func lerp16(int,int,int) = int.
lerp16(A,B,F) = (l16((A>>24) /\ 255,(B>>24) /\ 255,F)<<24) \/ (l16((A>>16) /\ 255,(B>>16) /\ 255,F)<<16) \/ (l16((A>>8) /\ 255,(B>>8) /\ 255,F)<<8) \/ l16(A /\ 255,B /\ 255,F).
:- func l16(int,int,int) = int.  l16(A,B,F) = (A*(16-F)+B*F)>>4.
:- pred level(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
level(U,Base,W,H,L,S,T,Lin,V,!IO) :-
    ( if L=<0 then sample1(U,Base,W,H,S,T,Lin,V,!IO) else level(U,Base+W*H,int.max(1,W>>1),int.max(1,H>>1),L-1,S>>1,T>>1,Lin,V,!IO) ).
:- pred sample1(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
sample1(U,Base,W,H,S,T,Lin,V,!IO) :-
    rd(U+3,WS,!IO), rd(U+4,WT,!IO),
    ( if Lin=0 then rd(Base+wrap(T>>7,WT,H)*W+wrap(S>>7,WS,W),V,!IO)
      else
        S1=S-64, T1=T-64, X=S1>>7, Y=T1>>7, FS=S1 /\ 127, FT=T1 /\ 127,
        X0=wrap(X,WS,W), X1=wrap(X+1,WS,W), Y0=wrap(Y,WT,H)*W, Y1=wrap(Y+1,WT,H)*W,
        rd(Base+Y0+X0,A,!IO), rd(Base+Y0+X1,B,!IO), rd(Base+Y1+X0,C,!IO), rd(Base+Y1+X1,D,!IO),
        KA=(128-FS)*(128-FT), KB=FS*(128-FT), KC=(128-FS)*FT, KD=FS*FT,
        % two components at a time, each with room for its 22-bit sum
        Hi=two(A>>8)*KA+two(B>>8)*KB+two(C>>8)*KC+two(D>>8)*KD, Lo=two(A)*KA+two(B)*KB+two(C)*KC+two(D)*KD,
        V=(((Hi>>46) /\ 255)<<24) \/ (((Lo>>46) /\ 255)<<16) \/ (((Hi>>14) /\ 255)<<8) \/ ((Lo>>14) /\ 255) ).
:- func two(int) = int.  two(V) = ((V /\ 0xff0000)<<16) \/ (V /\ 255).

% ---------------------------------------------------------------- frame buffer copies
:- pred efb_copy(int::in,io::di,io::uo) is det.
efb_copy(R,!IO) :-
    rd(bpr+0x49,TL,!IO), rd(bpr+0x4a,WH,!IO), rd(bpr+0x4b,D,!IO), rd(bpr+0x4d,St,!IO),
    X=TL /\ 0x3ff, Y=(TL>>10) /\ 0x3ff, W=(WH /\ 0x3ff)+1, H=((WH>>10) /\ 0x3ff)+1, Dst=(D<<5) /\ 0x1ffffff, Stride=(St /\ 0x3ff)<<5,
    rd(gs+62,Skip,!IO), rd(gs+63,Page,!IO),
    ( if Page=1 then
        gv_flush(!IO), copy_mark(Dst,!IO), (if R /\ 0x4000 \= 0 then display_copy(Dst,H,Stride,!IO) else true), (if Skip /\ 2 \= 0 then true else host_copy(R,!IO)),
        ( if R /\ 0x4000 \= 0 then rd(host+4,N,!IO), wr(host+4,N+1,!IO) else bump(19,!IO) )
      else if R /\ 0x4000 \= 0 then
        rd(bpr+0x4e,YS,!IO), Scale=(if YS /\ 0x1ff=0 then 256 else YS /\ 0x1ff), Lines=((H-1)*256)//Scale+1,
        (if Skip /\ 2 \= 0 then true else xfb_rows(0,Lines,X,Y,W,H,Scale,Dst,Stride,!IO)), rd(host+4,N,!IO), wr(host+4,N+1,!IO)
      else (if Skip /\ 2 \= 0 then true else tex_copy(R,X,Y,W,H,Dst,Stride,!IO)) ),
    ( if R /\ 0x800 \= 0, Page=0 then efb_clear(X,Y,W,H,!IO) else true ).
:- pred copy_mark(int::in,io::di,io::uo) is det.
copy_mark(Dst,!IO) :- rd(gv+48,N,!IO), wr(gv+48,(N+1) /\ 0x7fffffff,!IO), w32(Dst,0x6d656c65,!IO), w32(Dst+4,(N+1) /\ 0x7fffffff,!IO).
:- pred efb_clear(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
efb_clear(X,Y,W,H,!IO) :-
    rd(bpr+0x4f,AR,!IO), rd(bpr+0x50,GB,!IO), rd(bpr+0x51,Z,!IO), rd(bpr+0x41,M,!IO), rd(bpr+0x40,ZM,!IO),
    Col=((AR /\ 255)<<24) \/ ((GB /\ 0xff00)<<8) \/ ((GB /\ 255)<<8) \/ ((AR>>8) /\ 255),
    Mask=(if M /\ 8 \= 0 then 0xffffff00 else 0) \/ (if M /\ 16 \= 0 then 255 else 0),
    clear_rows(Y,int.min(528,Y+H),X,int.min(640,X+W),Col,Mask,Z /\ 0xffffff,(if ZM /\ 16 \= 0 then 1 else 0),!IO).
:- pred clear_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
clear_rows(Y,Y1,X0,X1,C,M,Z,DoZ,!IO) :- (if Y>=Y1 then true else clear_row(Y*640+X0,Y*640+X1,C,M,Z,DoZ,!IO), clear_rows(Y+1,Y1,X0,X1,C,M,Z,DoZ,!IO)).
:- pred clear_row(int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
clear_row(I,E,C,M,Z,DoZ,!IO) :-
    ( if I>=E then true
      else
        (if M=0xffffffff then wr(efbc+I,C,!IO) else if M=0 then true else rd(efbc+I,O,!IO), wr(efbc+I,(O /\ \M) \/ (C /\ M),!IO)),
        (if DoZ=1 then wr(efbz+I,Z,!IO) else true), clear_row(I+1,E,C,M,Z,DoZ,!IO) ).
% To the display's buffer: luminance for each pixel, the two colour differences for each pair.
:- pred xfb_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
xfb_rows(L,N,X,Y,W,H,Scale,Dst,Stride,!IO) :-
    ( if L>=N then true
      else xfb_row(0,W,(Y+int.min(H-1,(L*Scale)>>8))*640+X,Dst+L*Stride,!IO), xfb_rows(L+1,N,X,Y,W,H,Scale,Dst,Stride,!IO) ).
:- pred xfb_row(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
xfb_row(K,W,I,D,!IO) :-
    ( if K>=W then true
      else
        rd(efbc+I+K,A,!IO), rd(efbc+I+K+1,B,!IO),
        R0=(A>>24) /\ 255, G0=(A>>16) /\ 255, B0=(A>>8) /\ 255, R1=(B>>24) /\ 255, G1=(B>>16) /\ 255, B1=(B>>8) /\ 255,
        Y0=(66*R0+129*G0+25*B0+4224)>>8, Y1=(66*R1+129*G1+25*B1+4224)>>8, R=R0+R1, G=G0+G1, Bl=B0+B1,
        U=(-38*R-74*G+112*Bl+65792)>>9, V=(112*R-94*G-18*Bl+65792)>>9,
        w32((D+2*K) /\ 0x1ffffff,(Y0<<24) \/ (U<<16) \/ (Y1<<8) \/ V,!IO), xfb_row(K+2,W,I,D,!IO) ).
% To a texture: one block at a time. The source may be taken at half size (each texel the mean of four).
:- pred tex_copy(int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
tex_copy(R,X,Y,W0,H0,Dst,Stride,!IO) :-
    Fm=(R>>3) /\ 15, Real=(Fm>>1)+((Fm /\ 1)*8), Half=(R>>9) /\ 1, W=(if Half=1 then W0>>1 else W0), H=(if Half=1 then H0>>1 else H0),
    rd(bpr+0x43,PC,!IO), IsZ=(if PC /\ 7=3 then 1 else 0), Int=(R>>15) /\ 1,
    F=copy_format(Real,IsZ,Int), wr(gs+40,F,!IO), wr(gs+41,IsZ,!IO), wr(gs+42,Int,!IO), wr(gs+43,Real,!IO),
    (if PC /\ 7=1 then wr(gs+44,0,!IO) else wr(gs+44,255,!IO)),
    copy_rows(0,(H+block_h(F)-1)//block_h(F),0,(W+block_w(F)-1)//block_w(F),F,X,Y,W,H,Half,Dst,Stride,!IO),
    bump(19,!IO).
% The texture format a copy comes out in.
:- func copy_format(int,int,int) = int.
copy_format(Real,IsZ,Int) =
    (if IsZ=1 then (if Real=0 then 0 else if Real=1 ; Real=8 ; Real=9 ; Real=10 then 1 else if Real=3 ; Real=11 ; Real=12 then 3 else if Real=6 then 6 else 1)
     else if Int=1 then (if Real=0 then 0 else if Real=1 then 1 else if Real=2 then 2 else if Real=3 then 3 else if Real=4 ; Real=5 ; Real=6 then Real else 1)
     else if Real=0 then 0 else if Real=2 then 2 else if Real=3 then 3 else if Real=4 ; Real=5 ; Real=6 then Real else if Real=7 ; Real=8 ; Real=9 ; Real=10 then 1 else if Real=11 ; Real=12 then 3 else 1).
:- pred copy_rows(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
copy_rows(BY,NY,BX,NX,F,X,Y,W,H,Half,Dst,Stride,!IO) :-
    ( if BY>=NY then true
      else if BX>=NX then copy_rows(BY+1,NY,0,NX,F,X,Y,W,H,Half,Dst,Stride,!IO)
      else
        copy_block(0,F,X,Y,BX*block_w(F),BY*block_h(F),W,H,Half,Dst+BY*Stride+BX*(if F=6 then 64 else 32),!IO),
        copy_rows(BY,NY,BX+1,NX,F,X,Y,W,H,Half,Dst,Stride,!IO) ).
:- pred copy_block(int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
copy_block(K,F,X,Y,TX,TY,W,H,Half,D,!IO) :-
    BW=block_w(F), BH=block_h(F),
    ( if K>=BW*BH then true
      else
        CX=int.min(W-1,TX+(K rem BW)), CY=int.min(H-1,TY+K//BW), efb_texel(X,Y,CX,CY,Half,V,!IO), put_texel(F,D,K,V,!IO),
        copy_block(K+1,F,X,Y,TX,TY,W,H,Half,D,!IO) ).
:- pred efb_texel(int::in,int::in,int::in,int::in,int::in,int::out,io::di,io::uo) is det.
efb_texel(X,Y,CX,CY,Half,V,!IO) :-
    rd(gs+41,IsZ,!IO), B=(if IsZ=1 then efbz else efbc),
    ( if Half=0 then rd(B+int.min(527,Y+CY)*640+int.min(639,X+CX),V0,!IO)
      else
        I=int.min(526,Y+2*CY)*640+int.min(638,X+2*CX), rd(B+I,P,!IO), rd(B+I+1,Q,!IO), rd(B+I+640,R,!IO), rd(B+I+641,S,!IO),
        V0=(mean(P>>24,Q>>24,R>>24,S>>24)<<24) \/ (mean(P>>16,Q>>16,R>>16,S>>16)<<16) \/ (mean(P>>8,Q>>8,R>>8,S>>8)<<8) \/ mean(P,Q,R,S) ),
    rd(gs+44,Force,!IO), V=(if IsZ=1 then u32v(V0<<8) \/ 255 else V0 \/ Force).
:- func mean(int,int,int,int) = int.
mean(A,B,C,D) = ((A /\ 255)+(B /\ 255)+(C /\ 255)+(D /\ 255))>>2.
:- pred put_texel(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
put_texel(F,D,K,V,!IO) :-
    rd(gs+41,IsZ,!IO), rd(gs+42,Int,!IO), rd(gs+43,Real,!IO), R=(V>>24) /\ 255, G=(V>>16) /\ 255, B=(V>>8) /\ 255, A=V /\ 255,
    Lum=(if Int=1 then (66*R+129*G+25*B+4224)>>8 else R),
    ( if F=0 then
        N=(if IsZ=1 then R else Lum)>>4, P=D+(K>>1), m8(P,O,!IO), w8(P,(if K /\ 1=0 then (O /\ 15) \/ (N<<4) else (O /\ 0xf0) \/ N),!IO)
      else if F=1 then
        E=(if IsZ=1 then (if Real=9 then G else if Real=10 then B else R) else if Int=1 then Lum else if Real=7 then A else if Real=9 then G else if Real=10 then B else R), w8(D+K,E,!IO)
      else if F=2 then w8(D+K,((A>>4)<<4) \/ (Lum>>4),!IO)
      else if F=3 then
        ( if IsZ=1 then w16(D+2*K,(if Real=12 then (B<<8) \/ G else (G<<8) \/ R),!IO)
          else if Real=11 then w16(D+2*K,(G<<8) \/ R,!IO) else if Real=12 then w16(D+2*K,(B<<8) \/ G,!IO) else w16(D+2*K,(A<<8) \/ Lum,!IO) )
      else if F=4 then w16(D+2*K,((R>>3)<<11) \/ ((G>>2)<<5) \/ (B>>3),!IO)
      else if F=5 then w16(D+2*K,(if A>=0xe0 then 0x8000 \/ ((R>>3)<<10) \/ ((G>>3)<<5) \/ (B>>3) else ((A>>5)<<12) \/ ((R>>4)<<8) \/ ((G>>4)<<4) \/ (B>>4)),!IO)
      else w16(D+2*K,(A<<8) \/ R,!IO), w16(D+32+2*K,(G<<8) \/ B,!IO) ).
efb_read(P,V,!IO) :-
    X=(P>>2) /\ 0x3ff, Y=(P>>12) /\ 0x3ff, I=int.min(527,Y)*640+int.min(639,X),
    ( if (P>>22) /\ 3=1 then rd(efbz+I,V,!IO) else rd(efbc+I,C,!IO), V=u32v((C>>8) \/ ((C /\ 255)<<24)) ).
efb_write(P,V,!IO) :-
    X=(P>>2) /\ 0x3ff, Y=(P>>12) /\ 0x3ff, I=int.min(527,Y)*640+int.min(639,X),
    ( if (P>>22) /\ 3=1 then wr(efbz+I,V /\ 0xffffff,!IO) else wr(efbc+I,u32v(V<<8) \/ ((V>>24) /\ 255),!IO) ).

% ---------------------------------------------------------------- the picture on the screen
:- pred scan_out(io::di,io::uo) is det.
scan_out(!IO) :-
    vi_pair(0x1c,T,!IO), rd(vi+0x24,Pc,!IO), rd(vi,VT,!IO),
    Base=(if T /\ 0x10000000 \= 0 then (T /\ 0xffffff)<<5 else T /\ 0xffffff), Std=Pc /\ 255, Wpl=(Pc>>8) /\ 127, Acv=(VT>>4) /\ 0x3ff,
    ( if Base=0 ; Wpl=0 ; Acv=0 then rd(host,W,!IO), rd(host+1,H,!IO), black_rows(0,H,W,!IO)
      else
        W=int.min(640,Wpl*16), Line=(if Std=2*Wpl then Wpl*32 else Std*32), H=int.min(528,(if Std=2*Wpl then 2*Acv else Acv)),
        wr(host,W,!IO), wr(host+1,H,!IO), scan_rows(0,H,W,Base /\ 0x1ffffff,Line,!IO) ).
:- pred black_rows(int::in,int::in,int::in,io::di,io::uo) is det.
black_rows(Y,H,W,!IO) :- (if Y>=H then true else black(picture+Y*640,picture+Y*640+W,!IO), black_rows(Y+1,H,W,!IO)).
:- pred black(int::in,int::in,io::di,io::uo) is det.
black(P,E,!IO) :- (if P>=E then true else wr(P,0xff000000,!IO), black(P+1,E,!IO)).
% The page draws frame buffer copies itself, and memory holds a mark where one would be. A picture the program has made in memory on its own (a film, decoded there) has
% no mark: it is worked out here for the page to show.
:- pred display_copy(int::in,int::in,int::in,io::di,io::uo) is det.
display_copy(Dst,H,Stride,!IO) :-
    rd(bpr+0x4e,YS,!IO), Scale=(if YS /\ 0x1ff=0 then 256 else YS /\ 0x1ff), Lines=((H-1)*256)//Scale+1, rd(gv+48,N,!IO),
    rd(host+7,K,!IO), wr(host+7,(K+1) /\ 3,!IO), wr(host+8+3*K,Dst,!IO), wr(host+9+3*K,Lines*Stride,!IO), wr(host+10+3*K,N,!IO).
:- pred page_out(io::di,io::uo) is det.
page_out(!IO) :-
    vi_pair(0x1c,T,!IO), rd(vi+0x24,Pc,!IO), rd(vi,VT,!IO), Base=(if T /\ 0x10000000 \= 0 then (T /\ 0xffffff)<<5 else T /\ 0xffffff) /\ 0x1ffffff,
    ( if ( Base=0 ; (Pc>>8) /\ 127=0 ; (VT>>4) /\ 0x3ff=0 ) then wr(host+5,3,!IO)
      else copied(0,Base,Had,!IO), (if Had=1 then wr(host+5,1,!IO) else wr(host+5,2,!IO), rd(gs+62,Skip,!IO), (if Skip /\ 2 \= 0 then true else scan_out(!IO))) ).
:- pred copied(int::in,int::in,int::out,io::di,io::uo) is det.
copied(K,Base,R,!IO) :-
    ( if K=4 then R=0
      else
        rd(host+8+3*K,D,!IO), rd(host+9+3*K,L,!IO), rd(host+10+3*K,N,!IO), m32(D,M,!IO), m32(D+4,Q,!IO),
        ( if Base>=D, Base<D+L, M=0x6d656c65, Q=N then R=1 else copied(K+1,Base,R,!IO) ) ).
:- pred scan_rows(int::in,int::in,int::in,int::in,int::in,io::di,io::uo) is det.
scan_rows(Y,H,W,P,Line,!IO) :- (if Y>=H then true else scan_row(0,W,P,picture+Y*640,!IO), scan_rows(Y+1,H,W,P+Line,Line,!IO)).
:- pred scan_row(int::in,int::in,int::in,int::in,io::di,io::uo) is det.
scan_row(X,W,P,D,!IO) :-
    ( if X>=W then true
      else
        m32(P+2*X,V,!IO), Y0=((V>>24) /\ 255)-16, U=((V>>16) /\ 255)-128, Y1=((V>>8) /\ 255)-16, VV=(V /\ 255)-128,
        wr(D+X,yuv(Y0,U,VV),!IO), wr(D+X+1,yuv(Y1,U,VV),!IO), scan_row(X+2,W,P,D,!IO) ).
:- func yuv(int,int,int) = int.            % as the page wants a pixel: red in the low byte
yuv(Y,U,V) = byte((298*Y+409*V+128)>>8) \/ (byte((298*Y-100*U-208*V+128)>>8)<<8) \/ (byte((298*Y+516*U+128)>>8)<<16) \/ 0xff000000.
:- func byte(int) = int.  byte(V) = int.max(0,int.min(255,V)).
