! Helios 32K (Sega 32X): 15-bit Direct Color RGB555 + Line Table + Bit-15 Priority Mixing.
! - Mode 2: 32,768-color BGR555 (320x200 active area below 24px Genesis HUD)
! - Slave SH-2: Hardware Auto-Fill RGB555 sky gradient + Gouraud-shaded ringed planet (>2000 colors)
! - Master SH-2: Line Table wave effect, physics, solar dreadnoughts, cruiser, photon beams, PWM audio
! Twelve solar dreadnoughts win. Three hits end the run.

.equ SH2_SYS,   0x20004000
.equ SH2_COMM0, 0x20004020
.equ SH2_COMM2, 0x20004022
.equ SH2_COMM4, 0x20004024
.equ SH2_COMM6, 0x20004026
.equ SH2_COMM8, 0x20004028
.equ SH2_COMMA, 0x2000402a
.equ SH2_COMMC, 0x2000402c
.equ SH2_COMME, 0x2000402e

.equ PWM_CTL,   0x20004030
.equ PWM_CYC,   0x20004032
.equ PWM_L,     0x20004034
.equ PWM_R,     0x20004036

.equ VDP_MODE,  0x20004100
.equ VDP_LEN,   0x20004104
.equ VDP_ADR,   0x20004106
.equ VDP_DAT,   0x20004108
.equ VDP_FB,    0x2000410a

.equ FB_DRAW,   0x24000000

! Shared SDRAM state at 0x06030000 (offsets 0..60)
.equ ST_BASE,   0x06030000

.section .text
.balign 4
vbr_master:
.rept 128
 .long master_rte
.endr

.org 0x200
master_start:
 bra master_real
 nop

.org 0x240
slave_entry:
 mov.l S_slave_tgt, r0
 jmp @r0
 nop
.balign 4
S_slave_tgt: .long slave_real

.org 0x280
master_real:
 mov.l M_sys, r1
 mov.w M_fm_on, r0
 mov.w r0, @r1
 bsr reset_game
 nop
 mov.l M_vdp_fb, r1
 mov #0, r0
 mov.w r0, @r1
 bsr write_linetable
 nop
 mov.l M_vdp_fb, r1
 mov #1, r0
 mov.w r0, @r1
 bsr write_linetable
 nop
 mov.l M_vdp_mode, r2
 mov #2, r0
 mov.w r0, @r2

 mov.l M_pwm_ctl, r1
 mov #5, r0
 mov.w r0, @r1
 mov.l M_pwm_cyc, r1
 mov.w M_1024, r0
 mov.w r0, @r1

 mov #0, r14

m_loop:
 mov.l M_comm4, r1
wait_68k:
 mov.w @r1, r0
 extu.w r0, r0
 cmp/eq r14, r0
 bt wait_68k
 mov r0, r14

 mov.l M_comm0, r1
 mov.w @r1, r10
 extu.w r10, r10

 mov.w M_bit15, r0
 tst r0, r10
 bt no_restart
 bsr reset_game
 nop
 bra do_frame
 nop
no_restart:
 mov.l M_st, r8
 mov.l @(24, r8), r0
 tst r0, r0
 bf do_frame
 bsr update_game
 nop

do_frame:
 bsr write_linetable
 nop

 mov.l M_st, r8
 mov.l @(4, r8), r0
 add #1, r0
 mov.l r0, @(4, r8)
 mov #1, r0
 mov.l r0, @r8

 bsr emit_pwm_audio
 nop

 mov.l M_st, r8
wait_slave:
 mov.l @r8, r0
 tst r0, r0
 bf wait_slave

 bsr draw_foreground
 nop

 mov.l M_vdp_fb, r1
 mov.w @r1, r0
 xor #1, r0
 mov.w r0, @r1

 mov.l M_st, r8
 mov.l @(8, r8), r0
 mov.l M_comm8, r1
 mov.w r0, @r1
 mov.l @(12, r8), r0
 mov.l M_comma, r1
 mov.w r0, @r1
 mov.l @(16, r8), r0
 mov.l M_commc, r1
 mov.w r0, @r1
 mov.l @(24, r8), r0
 shll8 r0
 mov.l @(20, r8), r2
 or r2, r0
 mov.l M_comme, r1
 mov.w r0, @r1
 mov.l @(32, r8), r0
 mov.l M_comm2, r1
 mov.w r0, @r1
 mov.l @(44, r8), r0
 mov.l M_comm0, r1
 mov.w r0, @r1
 mov.l M_comm6, r1
 mov r14, r0
 mov.w r0, @r1
 bra m_loop
 nop

.balign 4
M_sys:      .long SH2_SYS
M_comm0:    .long SH2_COMM0
M_comm2:    .long SH2_COMM2
M_comm4:    .long SH2_COMM4
M_comm6:    .long SH2_COMM6
M_comm8:    .long SH2_COMM8
M_comma:    .long SH2_COMMA
M_commc:    .long SH2_COMMC
M_comme:    .long SH2_COMME
M_pwm_ctl:  .long PWM_CTL
M_pwm_cyc:  .long PWM_CYC
M_vdp_mode: .long VDP_MODE
M_vdp_fb:   .long VDP_FB
M_st:       .long ST_BASE
.balign 2
M_fm_on:    .word 0x8000
M_bit15:    .word 0x8000
M_1024:     .word 1024

.balign 4
write_linetable:
 mov.l W_st, r8
 mov.l @(4, r8), r6
 mov.l W_fb_draw, r2
 mov #0, r3
 mov #24, r4
 mov.w W_0100, r5
wlt_hud:
 mov.w r5, @r2
 add #2, r2
 add #1, r3
 cmp/eq r4, r3
 bf wlt_hud

 mov.w W_0244, r5
 mov.w W_224, r4
 mov.w W_320, r7
 mov #7, r9
wlt_main:
 mov.w W_188, r0
 cmp/gt r0, r3
 bt 0f
 bra wlt_flat
 nop
0:
 mov r3, r0
 add r6, r0
 and #15, r0
 cmp/gt r9, r0
 bf 1f
 neg r0, r0
 add #15, r0
1:
 add #-4, r0
 add r5, r0
 bra wlt_put
 nop
wlt_flat:
 mov r5, r0
wlt_put:
 mov.w r0, @r2
 add #2, r2
 add r7, r5
 add #1, r3
 cmp/eq r4, r3
 bf wlt_main
 rts
 nop

.balign 4
W_st:       .long ST_BASE
W_fb_draw:  .long FB_DRAW
.balign 2
W_0100:     .word 0x0100
W_0244:     .word 0x0244
W_188:      .word 188
W_224:      .word 224
W_320:      .word 320

.balign 4
reset_game:
 mov.l U_st, r8
 mov #0, r0
 mov.l r0, @r8
 mov.l r0, @(4, r8)
 mov.w U_148, r0
 mov.l r0, @(8, r8)
 mov.w U_172, r0
 mov.l r0, @(12, r8)
 mov #0, r0
 mov.l r0, @(16, r8)
 mov #3, r0
 mov.l r0, @(20, r8)
 mov #0, r0
 mov.l r0, @(24, r8)
 mov.l r0, @(28, r8)
 mov #80, r0
 mov.l r0, @(32, r8)
 mov #58, r0
 mov.l r0, @(36, r8)
 mov #2, r0
 mov.l r0, @(40, r8)
 mov.w U_150, r0
 mov.l r0, @(44, r8)
 mov #80, r0
 mov.l r0, @(48, r8)
 mov #0, r0
 mov.l r0, @(60, r8)
 rts
 nop

update_game:
 mov.l U_st, r8
 mov.l @(8, r8), r4
 mov.l @(12, r8), r5
 mov #4, r0
 tst r0, r10
 bt 1f
 add #-4, r4
1:
 mov #8, r0
 tst r0, r10
 bt 2f
 add #4, r4
2:
 mov #1, r0
 tst r0, r10
 bt 3f
 add #-3, r5
3:
 mov #2, r0
 tst r0, r10
 bt 4f
 add #3, r5
4:
 mov #16, r0
 cmp/ge r0, r4
 bt 5f
 mov #16, r4
5:
 mov.w U_280, r0
 cmp/gt r0, r4
 bf 6f
 mov r0, r4
6:
 mov #88, r0
 cmp/ge r0, r5
 bt 7f
 mov #88, r5
7:
 mov.w U_192, r0
 cmp/gt r0, r5
 bf 8f
 mov r0, r5
8:
 mov.l r4, @(8, r8)
 mov.l r5, @(12, r8)

 mov.l @(28, r8), r0
 tst r0, r0
 bt no_flash
 add #-1, r0
 mov.l r0, @(28, r8)
no_flash:
 mov #112, r0
 tst r0, r10
 bt upd_shot
 mov.l @(60, r8), r0
 tst r0, r0
 bf upd_shot
 mov #1, r0
 mov.l r0, @(60, r8)
 mov r4, r0
 add #10, r0
 mov.l r0, @(52, r8)
 mov r5, r0
 add #-6, r0
 mov.l r0, @(56, r8)

upd_shot:
 mov.l @(60, r8), r0
 tst r0, r0
 bt upd_enemy
 mov.l @(56, r8), r0
 add #-7, r0
 mov.l r0, @(56, r8)
 mov #32, r1
 cmp/ge r1, r0
 bt check_hit
 mov #0, r0
 mov.l r0, @(60, r8)
 bra upd_enemy
 nop
check_hit:
 mov.l @(52, r8), r1
 mov.l @(32, r8), r2
 sub r2, r1
 mov #-6, r2
 cmp/ge r2, r1
 bf upd_enemy
 mov #28, r2
 cmp/gt r2, r1
 bt upd_enemy
 mov.l @(56, r8), r1
 mov.l @(36, r8), r2
 sub r2, r1
 mov #-6, r2
 cmp/ge r2, r1
 bf upd_enemy
 mov #20, r2
 cmp/gt r2, r1
 bt upd_enemy
 mov #0, r0
 mov.l r0, @(60, r8)
 mov.l @(16, r8), r0
 add #1, r0
 mov.l r0, @(16, r8)
 mov.l @(32, r8), r1
 add #79, r1
 mov.w U_268, r2
 cmp/gt r2, r1
 bf 1f
 add #-115, r1
 add #-115, r1
1:
 mov.l r1, @(32, r8)
 mov #12, r2
 cmp/ge r2, r0
 bf upd_enemy
 mov #1, r0
 mov.l r0, @(24, r8)

upd_enemy:
 mov.l @(32, r8), r1
 mov.l @(40, r8), r2
 add r2, r1
 mov #20, r0
 cmp/ge r0, r1
 bt 1f
 mov #2, r2
 mov.l r2, @(40, r8)
1:
 mov.w U_268, r0
 cmp/gt r0, r1
 bf 2f
 mov #-2, r2
 mov.l r2, @(40, r8)
2:
 mov.l r1, @(32, r8)

 mov.l @(48, r8), r1
 add #3, r1
 mov.w U_216, r0
 cmp/gt r0, r1
 bf check_orb_hit
 mov #72, r1
 mov.l @(32, r8), r0
 add #8, r0
 mov.l r0, @(44, r8)
check_orb_hit:
 mov.l r1, @(48, r8)
 mov.l @(28, r8), r0
 tst r0, r0
 bf done_upd
 mov.l @(44, r8), r1
 mov.l @(8, r8), r2
 sub r2, r1
 mov #-6, r0
 cmp/ge r0, r1
 bf done_upd
 mov #22, r0
 cmp/gt r0, r1
 bt done_upd
 mov.l @(48, r8), r1
 mov.l @(12, r8), r2
 sub r2, r1
 mov #-6, r0
 cmp/ge r0, r1
 bf done_upd
 mov #18, r0
 cmp/gt r0, r1
 bt done_upd
 mov #45, r0
 mov.l r0, @(28, r8)
 mov.l @(20, r8), r0
 add #-1, r0
 mov.l r0, @(20, r8)
 tst r0, r0
 bf done_upd
 mov #2, r0
 mov.l r0, @(24, r8)
done_upd:
 rts
 nop

.balign 4
U_st:       .long ST_BASE
.balign 2
U_148:      .word 148
U_172:      .word 172
U_150:      .word 150
U_280:      .word 280
U_192:      .word 192
U_268:      .word 268
U_216:      .word 216

.balign 4
emit_pwm_audio:
 mov.l C_st, r8
 mov.l @(4, r8), r5
 mov #16, r6
 mov.l C_pwm_l, r1
 mov.l C_pwm_r, r2
pwm_lp:
 mov r5, r0
 add r6, r0
 and #31, r0
 shll2 r0
 shll2 r0
 mov.w C_300, r3
 add r3, r0
 mov.w r0, @r1
 mov r5, r0
 add r6, r0
 and #15, r0
 mov r0, r4
 mov #31, r0
 sub r4, r0
 shll2 r0
 shll2 r0
 add r3, r0
 mov.w r0, @r2
 dt r6
 bf pwm_lp
 rts
 nop

draw_foreground:
 sts.l pr, @-r15
 mov.l C_st, r8
 mov.l @(60, r8), r0
 tst r0, r0
 bt draw_orb
 mov.l @(52, r8), r1
 mov.l @(56, r8), r2
 mov #4, r3
 mov #10, r4
 mov.w C_beam, r5
 bsr draw_dc_rect
 nop

draw_orb:
 mov.l @(44, r8), r6
 mov.l @(48, r8), r7
 mov r6, r1
 mov r7, r2
 mov #8, r3
 mov #8, r4
 mov.w C_orb, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #2, r1
 mov r7, r2
 add #2, r2
 mov #4, r3
 mov #4, r4
 mov.w C_beam, r5
 bsr draw_dc_rect
 nop

 ! Solar Dreadnought: dark outer wings, upper stabilizer fins, armored body, cyan core
 mov.l @(32, r8), r6
 mov.l @(36, r8), r7
 mov r6, r1
 mov r7, r2
 add #6, r2
 mov #24, r3
 mov #6, r4
 mov.w C_hull, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #4, r1
 mov r7, r2
 add #2, r2
 mov #16, r3
 mov #12, r4
 mov.w C_ship1, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #9, r1
 mov r7, r2
 add #5, r2
 mov #6, r3
 mov #6, r4
 mov.w C_core, r5
 bsr draw_dc_rect
 nop

 ! Starfighter: tapered cockpit, swept shaded wings, twin flame exhausts
 mov.l @(28, r8), r0
 and #2, r0
 bf done_fg
 mov.l @(8, r8), r6
 mov.l @(12, r8), r7
 mov r6, r1
 add #9, r1
 mov r7, r2
 mov #6, r3
 mov #17, r4
 mov.w C_ship2, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #4, r1
 mov r7, r2
 add #7, r2
 mov #16, r3
 mov #7, r4
 mov.w C_ship1, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 mov r7, r2
 add #11, r2
 mov #24, r3
 mov #4, r4
 mov.w C_core, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #10, r1
 mov r7, r2
 add #4, r2
 mov #4, r3
 mov #5, r4
 mov.w C_beam, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #8, r1
 mov r7, r2
 add #17, r2
 mov #3, r3
 mov #3, r4
 mov.w C_orb, r5
 bsr draw_dc_rect
 nop
 mov r6, r1
 add #13, r1
 mov r7, r2
 add #17, r2
 mov #3, r3
 mov #3, r4
 mov.w C_orb, r5
 bsr draw_dc_rect
 nop
done_fg:
 lds.l @r15+, pr
 rts
 nop

draw_dc_rect:
 add #-24, r2
 cmp/pz r2
 bt 1f
 mov #0, r2
1:
 mov.w C_320, r9
 dmulu.l r2, r9
 sts macl, r0
 mov.w C_0244, r9
 add r9, r0
 add r1, r0
 add r0, r0
 mov.l C_fb_draw, r9
 add r9, r0
ddc_row:
 mov r0, r9
 mov r3, r10
ddc_col:
 mov.w r5, @r9
 add #2, r9
 dt r10
 bf ddc_col
 mov.w C_640, r9
 add r9, r0
 dt r4
 bf ddc_row
 rts
 nop

.balign 4
C_st:       .long ST_BASE
C_pwm_l:    .long PWM_L
C_pwm_r:    .long PWM_R
C_fb_draw:  .long FB_DRAW
.balign 2
C_300:      .word 300
C_320:      .word 320
C_640:      .word 640
C_0244:     .word 0x0244
C_beam:     .word 0xffc8
C_orb:      .word 0x80ff
C_hull:     .word 0x94af
C_core:     .word 0x83ff
C_ship1:    .word 0xffd0
C_ship2:    .word 0xfec0

! ============================= SLAVE SH-2 =============================
.balign 4
slave_real:
 mov.l S0_st, r8
s_loop:
 mov.l @r8, r0
 tst r0, r0
 bt s_loop

 mov.l S0_vdp_len, r1
 mov #-1, r0
 extu.b r0, r0
 mov.w r0, @r1
 mov.l S0_vdp_adr, r2
 mov.l S0_vdp_dat, r3
 mov #1, r4
 mov.w S0_252, r5
s_sky_loop:
 mov r4, r0
 shll8 r0
 mov.w r0, @r2
 mov #1, r0
 cmp/eq r0, r4
 bt s_hud_black
 mov.w S0_149, r0
 cmp/ge r0, r4
 bt s_horizon_chromosphere
 ! Upper space indigo-to-violet gradient (prio=0 so Plane B stars twinkle through)
 mov r4, r0
 shlr2 r0
 shlr r0
 add #2, r0
 mov #31, r6
 cmp/gt r6, r0
 bf 1f
 mov #31, r0
1:
 mov r0, r7
 mov r4, r0
 shlr2 r0
 shlr2 r0
 cmp/gt r6, r0
 bf 2f
 mov #31, r0
2:
 shll2 r0
 shll2 r0
 shll r0
 or r0, r7
 mov r4, r0
 shlr2 r0
 add #4, r0
 cmp/gt r6, r0
 bf 3f
 mov #31, r0
3:
 shll8 r0
 shll2 r0
 or r0, r7
 mov r7, r0
 bra s_fill
 nop
s_horizon_chromosphere:
 ! Lower solar chromosphere horizon (prio=0x8000 so stars never bleed through)
 mov.w S0_149, r6
 mov r4, r0
 sub r6, r0
 shlr2 r0
 add #10, r0
 mov #31, r6
 cmp/gt r6, r0
 bf 4f
 mov #31, r0
4:
 mov r0, r7
 mov.w S0_149, r6
 mov r4, r0
 sub r6, r0
 shlr2 r0
 shlr r0
 add #2, r0
 mov #31, r6
 cmp/gt r6, r0
 bf 5f
 mov #31, r0
5:
 shll2 r0
 shll2 r0
 shll r0
 or r0, r7
 mov #4, r0
 shll8 r0
 shll2 r0
 or r0, r7
 mov.w S0_prio, r0
 or r0, r7
 mov r7, r0
 bra s_fill
 nop
s_hud_black:
 mov #0, r0
s_fill:
 mov.w r0, @r3
 add #1, r4
 cmp/gt r5, r4
 bf s_sky_loop
 bra after_sky_pool
 nop
.balign 4
S0_st:      .long ST_BASE
S0_vdp_len: .long VDP_LEN
S0_vdp_adr: .long VDP_ADR
S0_vdp_dat: .long VDP_DAT
.balign 2
S0_149:     .word 149
S0_252:     .word 252
S0_prio:    .word 0x8000
.balign 2
after_sky_pool:

 ! Tilted 3D planetary ring (back arc + front rim) around planet (78, 96)
 mov #-14, r4
ring_back_y:
 mov #104, r2
 add r4, r2
 add #-24, r2
 mov.w S_320, r9
 dmulu.l r2, r9
 sts macl, r2
 mov.w S_0244, r9
 add r9, r2
 add #76, r2
 add r2, r2
 mov.l S_fb_draw, r9
 add r9, r2
 mov #-38, r5
ring_back_x:
 ! tilt check: abs(dy*4 + dx/2) <= 10 and abs(dx) > 12
 mov r4, r0
 shll2 r0
 mov r5, r1
 shar r1
 add r1, r0
 cmp/pl r0
 bt 1f
 neg r0, r0
1:
 mov #10, r6
 cmp/gt r6, r0
 bt next_rb
 mov.w S_ring, r11
 mov r5, r0
 add r0, r0
 mov.w r11, @(r0, r2)
next_rb:
 add #1, r5
 mov #39, r0
 cmp/eq r0, r5
 bf ring_back_x
 add #1, r4
 mov #15, r0
 cmp/eq r0, r4
 bf ring_back_y

 mov #-30, r4
planet_y:
 mov r4, r0
 dmuls.l r0, r0
 sts macl, r6
 mov #104, r2
 add r4, r2
 add #-24, r2
 mov.w S_320, r9
 dmulu.l r2, r9
 sts macl, r2
 mov.w S_0244, r9
 add r9, r2
 add #76, r2
 add r2, r2
 mov.l S_fb_draw, r9
 add r9, r2

 mov #-30, r5
planet_x:
 mov r5, r1
 dmuls.l r1, r1
 sts macl, r1
 add r6, r1
 mov.w S_900, r7
 cmp/gt r7, r1
 bt next_px
 ! R = clamp((30 - dx) >> 1 + 10, 0..31)
 mov #30, r0
 sub r5, r0
 shlr r0
 add #10, r0
 mov #31, r10
 cmp/gt r10, r0
 bf 1f
 mov #31, r0
1:
 mov r0, r11
 ! G = clamp((30 - dy) >> 1 + 4, 0..31)
 mov #30, r0
 sub r4, r0
 shlr r0
 add #4, r0
 cmp/gt r10, r0
 bf 2f
 mov #31, r0
2:
 shll2 r0
 shll2 r0
 shll r0
 or r0, r11
 ! B = clamp(((60 - dx - dy) >> 2) + (r2 >> 7), 0..31)
 mov #60, r0
 sub r5, r0
 sub r4, r0
 shlr2 r0
 mov r1, r3
 shlr2 r3
 shlr2 r3
 shlr2 r3
 shlr r3
 add r3, r0
 cmp/gt r10, r0
 bf 3f
 mov #31, r0
3:
 shll8 r0
 shll2 r0
 or r0, r11
 mov.w S_prio, r0
 or r0, r11
 mov r5, r0
 add r0, r0
 mov.w r11, @(r0, r2)
next_px:
 add #1, r5
 mov #31, r0
 cmp/eq r0, r5
 bf planet_x

 add #1, r4
 mov #31, r0
 cmp/eq r0, r4
 bf planet_y

 ! Solar Corona at (248, 66), radius 24 -> adds >1000 warm RGB555 colors with prio=1
 mov #-24, r4
corona_y:
 mov r4, r0
 dmuls.l r0, r0
 sts macl, r6
 mov #66, r2
 add r4, r2
 add #-24, r2
 mov.w S_320, r9
 dmulu.l r2, r9
 sts macl, r2
 mov.w S_0244, r9
 add r9, r2
 mov.w S_248, r9
 add r9, r2
 add r2, r2
 mov.l S_fb_draw, r9
 add r9, r2

 mov #-24, r5
corona_x:
 mov r5, r1
 dmuls.l r1, r1
 sts macl, r1
 add r6, r1
 mov.w S_576, r7
 cmp/gt r7, r1
 bt next_cx
 ! R = 31 - ((dy + 24) >> 2)
 mov r4, r0
 add #24, r0
 shlr2 r0
 neg r0, r0
 add #31, r0
 mov r0, r11
 ! G = clamp(31 - (r^2 >> 5) - ((dx + 24) >> 4), 1..31)
 mov r1, r3
 shlr2 r3
 shlr2 r3
 shlr r3
 mov r5, r0
 add #24, r0
 shlr2 r0
 shlr2 r0
 add r3, r0
 neg r0, r0
 add #31, r0
 cmp/pl r0
 bt 4f
 mov #1, r0
4:
 shll2 r0
 shll2 r0
 shll r0
 or r0, r11
 ! B = clamp((dx + 24) >> 1 + (r^2 >> 6), 0..31)
 mov r5, r0
 add #24, r0
 shlr r0
 mov r1, r3
 shlr2 r3
 shlr2 r3
 shlr2 r3
 add r3, r0
 mov #31, r10
 cmp/gt r10, r0
 bf 5f
 mov #31, r0
5:
 shll8 r0
 shll2 r0
 or r0, r11
 mov.w S_prio, r0
 or r0, r11
 mov r5, r0
 add r0, r0
 mov.w r11, @(r0, r2)
next_cx:
 add #1, r5
 mov #25, r0
 cmp/eq r0, r5
 bf corona_x

 add #1, r4
 mov #25, r0
 cmp/eq r0, r4
 bf corona_y

 mov #0, r0
 mov.l r0, @r8
 bra s_loop
 nop

master_rte:
 rte
 nop

.balign 4
S_st:       .long ST_BASE
S_vdp_len:  .long VDP_LEN
S_vdp_adr:  .long VDP_ADR
S_vdp_dat:  .long VDP_DAT
S_fb_draw:  .long FB_DRAW
.balign 2
S_248:      .word 248
S_252:      .word 252
S_320:      .word 320
S_0244:     .word 0x0244
S_576:      .word 576
S_900:      .word 900
S_prio:     .word 0x8000
S_ring:     .word 0xd6b5
