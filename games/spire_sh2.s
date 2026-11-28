! Virtua Spire (Sega 32X): Dual Hitachi SH-2 3D canyon gate flight.
! - Mode 1: 256-color Packed Pixel + Overwrite Image ($24020000)
! - Slave SH-2: Hardware Auto-Fill horizon/ground + 3D canyon spires & polygon gate
! - Master SH-2: 3D game physics, hardware divider (0xFFFFFF00), 3D delta-wing craft,
!   laser bolts, and stereo PWM audio ($20004030..$20004038).
! Twelve 3D gates win. Three collisions end the run.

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
.equ VDP_CRAM,  0x20004200

.equ FB_DRAW,   0x24000000
.equ FB_OVER,   0x24020000

.equ DIV_SR,    0xffffff00
.equ DIV_NT,    0xffffff04
.equ DIV_NTL,   0xffffff14

! Shared SDRAM state: ST_BASE (0x06030000), ST_PROJ (0x06030040)
.equ ST_BASE,   0x06030000
.equ ST_PROJ,   0x06030040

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

 mov.l M_cram_src, r1
 mov.l M_cram_dst, r2
 mov.w M_256, r3
copy_cram:
 mov.w @r1+, r0
 mov.w r0, @r2
 add #2, r2
 dt r3
 bf copy_cram

 mov.l M_vdp_fb, r1
 mov #0, r0
 mov.w r0, @r1
 bsr fill_linetable
 nop
 mov.l M_vdp_fb, r1
 mov #1, r0
 mov.w r0, @r1
 bsr fill_linetable
 nop

 mov.l M_vdp_mode, r2
 mov #1, r0
 mov.w r0, @r2

 mov.l M_pwm_ctl, r1
 mov #5, r0
 mov.w r0, @r1
 mov.l M_pwm_cyc, r1
 mov.w M_1024, r0
 mov.w r0, @r1

 bsr reset_game
 nop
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
 mov.l M_comm2, r1
 mov.w @r1, r11
 extu.w r11, r11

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
 mov.l M_st, r8
 mov.l M_proj, r9
 mov.l @(32, r8), r1
 mov.l @(36, r8), r2
 bsr project_x
 nop
 mov.l r0, @(0, r9)
 mov.l r3, @(4, r9)

 mov.l @(40, r8), r1
 mov.l @(44, r8), r2
 bsr project_x
 nop
 mov.l r0, @(8, r9)
 mov.l r3, @(12, r9)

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

 bsr draw_craft_and_shots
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
 mov.l M_proj, r9
 mov.l @(0, r9), r0
 mov.l M_comm2, r1
 mov.w r0, @r1
 mov.l @(8, r9), r0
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
M_cram_src: .long cram32_data
M_cram_dst: .long VDP_CRAM
M_st:       .long ST_BASE
M_proj:     .long ST_PROJ
.balign 2
M_fm_on:    .word 0x8000
M_bit15:    .word 0x8000
M_256:      .word 256
M_1024:     .word 1024

.balign 4
project_x:
 mov.l P_div_sr, r4
 mov.l r2, @r4
 mov r1, r0
 shll2 r0
 shll2 r0
 shll2 r0
 shll r0
 mov.l P_div_nt, r4
 mov.l r0, @r4
 mov.l P_div_ntl, r4
 mov.l @r4, r0
 mov.w P_160, r5
 add r5, r0

 mov.l P_div_sr, r4
 mov.l r2, @r4
 mov.w P_960, r5
 mov.l P_div_nt, r4
 mov.l r5, @r4
 mov.l P_div_ntl, r4
 mov.l @r4, r3
 rts
 nop

fill_linetable:
 mov.l P_fb_draw, r2
 mov #0, r3
 mov.w P_224, r4
flt_loop:
 mov r3, r0
 add #1, r0
 shll8 r0
 mov.w r0, @r2
 add #2, r2
 add #1, r3
 cmp/eq r4, r3
 bf flt_loop
 rts
 nop

.balign 4
P_div_sr:   .long DIV_SR
P_div_nt:   .long DIV_NT
P_div_ntl:  .long DIV_NTL
P_fb_draw:  .long FB_DRAW
.balign 2
P_160:      .word 160
P_960:      .word 960
P_224:      .word 224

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
 mov #40, r0
 mov.l r0, @(32, r8)
 mov.w U_160, r0
 mov.l r0, @(36, r8)
 mov #-50, r0
 mov.l r0, @(40, r8)
 mov.w U_200, r0
 mov.l r0, @(44, r8)
 mov #0, r0
 mov.l r0, @(56, r8)
 rts
 nop

update_game:
 sts.l pr, @-r15
 mov.l U_st, r8
 mov.l U_proj, r9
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
 mov #20, r0
 cmp/ge r0, r4
 bt 5f
 mov #20, r4
5:
 mov.w U_276, r0
 cmp/gt r0, r4
 bf 6f
 mov r0, r4
6:
 mov.w U_120, r0
 cmp/ge r0, r5
 bt 7f
 mov r0, r5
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
 mov #96, r0
 tst r0, r10
 bt upd_shot
 mov.l @(56, r8), r0
 tst r0, r0
 bf upd_shot
 mov #1, r0
 mov.l r0, @(56, r8)
 mov r4, r0
 add #10, r0
 mov.l r0, @(48, r8)
 mov r5, r0
 add #-4, r0
 mov.l r0, @(52, r8)

upd_shot:
 mov.l @(56, r8), r0
 tst r0, r0
 bt adv_world
 mov.l @(52, r8), r0
 add #-6, r0
 mov.l r0, @(52, r8)
 mov #88, r1
 cmp/ge r1, r0
 bt check_shot_gate
 mov #0, r0
 mov.l r0, @(56, r8)
 bra adv_world
 nop
check_shot_gate:
 mov.l @(48, r8), r1
 mov.l @(0, r9), r2
 sub r2, r1
 cmp/pl r1
 bt 1f
 neg r1, r1
1:
 mov.l @(4, r9), r2
 add #10, r2
 cmp/gt r2, r1
 bt adv_world
 mov #0, r0
 mov.l r0, @(56, r8)
 bsr score_gate
 nop

adv_world:
 mov #3, r6
 mov #16, r0
 tst r0, r10
 bt 1f
 mov #5, r6
1:
 mov.l @(36, r8), r2
 sub r6, r2
 mov #28, r0
 cmp/gt r0, r2
 bt save_gz
 mov.l @(8, r8), r4
 add #12, r4
 mov.l @(0, r9), r1
 sub r1, r4
 cmp/pl r4
 bt 2f
 neg r4, r4
2:
 mov.l @(4, r9), r3
 add #12, r3
 cmp/gt r3, r4
 bt reset_gate_only
 bsr score_gate
 nop
 bra adv_mono
 nop
reset_gate_only:
 bsr respawn_gate
 nop
 bra adv_mono
 nop
save_gz:
 mov.l r2, @(36, r8)

adv_mono:
 mov.l @(44, r8), r2
 sub r6, r2
 mov #28, r0
 cmp/gt r0, r2
 bt save_mz
 mov.l @(28, r8), r0
 tst r0, r0
 bf respawn_mono
 mov.l @(8, r8), r4
 add #12, r4
 mov.l @(8, r9), r1
 sub r1, r4
 cmp/pl r4
 bt 1f
 neg r4, r4
1:
 mov.l @(12, r9), r3
 add #10, r3
 cmp/gt r3, r4
 bt respawn_mono
 mov #40, r0
 mov.l r0, @(28, r8)
 mov.l @(20, r8), r0
 add #-1, r0
 mov.l r0, @(20, r8)
 tst r0, r0
 bf respawn_mono
 mov #2, r0
 mov.l r0, @(24, r8)
respawn_mono:
 mov.l @(40, r8), r0
 add #67, r0
 mov #70, r1
 cmp/gt r1, r0
 bf 2f
 add #-120, r0
2:
 mov.l r0, @(40, r8)
 mov.w U_200, r0
 mov.l r0, @(44, r8)
 lds.l @r15+, pr
 rts
 nop
save_mz:
 mov.l r2, @(44, r8)
 lds.l @r15+, pr
 rts
 nop

score_gate:
 mov.l @(16, r8), r0
 add #1, r0
 mov.l r0, @(16, r8)
 mov #12, r1
 cmp/ge r1, r0
 bf respawn_gate
 mov #1, r0
 mov.l r0, @(24, r8)
respawn_gate:
 mov.l @(32, r8), r0
 add #53, r0
 mov #72, r1
 cmp/gt r1, r0
 bf 1f
 mov #-120, r1
 add r1, r0
1:
 mov.l r0, @(32, r8)
 mov.w U_180, r0
 mov.l r0, @(36, r8)
 rts
 nop

.balign 4
U_st:       .long ST_BASE
U_proj:     .long ST_PROJ
.balign 2
U_148:      .word 148
U_172:      .word 172
U_160:      .word 160
U_200:      .word 200
U_276:      .word 276
U_120:      .word 120
U_192:      .word 192
U_180:      .word 180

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
 and #15, r0
 shll2 r0
 shll2 r0
 shll r0
 mov.w C_280, r3
 add r3, r0
 mov.w r0, @r1
 mov r5, r0
 shll2 r0
 xor r6, r0
 and #31, r0
 shll2 r0
 shll2 r0
 add r3, r0
 mov.w r0, @r2
 dt r6
 bf pwm_lp
 rts
 nop

draw_craft_and_shots:
 sts.l pr, @-r15
 mov.l C_st, r8
 mov.l @(56, r8), r0
 tst r0, r0
 bt draw_ship
 mov.l @(48, r8), r1
 mov.l @(52, r8), r2
 mov #4, r3
 mov #10, r4
 mov.w C_180, r5
 bsr fill_over_rect
 nop
 add #-1, r2
 add #1, r1
 mov #2, r3
 mov #8, r4
 mov.w C_210, r5
 bsr fill_over_rect
 nop

draw_ship:
 mov.l @(28, r8), r0
 and #2, r0
 bf done_craft
 mov.l @(8, r8), r6
 mov.l @(12, r8), r7
 ! Tapered nose cone & dorsal spine
 mov r6, r1
 add #10, r1
 mov r7, r2
 mov #4, r3
 mov #18, r4
 mov #115, r5
 bsr fill_over_rect
 nop
 ! Outer swept dark delta wings
 mov r6, r1
 mov r7, r2
 add #12, r2
 mov #24, r3
 mov #4, r4
 mov.w C_150, r5
 bsr fill_over_rect
 nop
 ! Mid-wing armored plates
 mov r6, r1
 add #4, r1
 mov r7, r2
 add #8, r2
 mov #16, r3
 mov #8, r4
 mov #96, r5
 bsr fill_over_rect
 nop
 ! Cockpit canopy highlight
 mov r6, r1
 add #10, r1
 mov r7, r2
 add #5, r2
 mov #4, r3
 mov #6, r4
 mov.w C_210, r5
 bsr fill_over_rect
 nop
 ! Twin glowing thruster exhausts
 mov r6, r1
 add #7, r1
 mov r7, r2
 add #17, r2
 mov #3, r3
 mov #3, r4
 mov.w C_180, r5
 bsr fill_over_rect
 nop
 mov r6, r1
 add #14, r1
 mov r7, r2
 add #17, r2
 mov #3, r3
 mov #3, r4
 mov.w C_180, r5
 bsr fill_over_rect
 nop
done_craft:
 lds.l @r15+, pr
 rts
 nop

fill_over_rect:
 mov.l C_fb_over, r0
 add #1, r2
 shll8 r2
 shll r2
 add r2, r0
 add r1, r0
for_row:
 mov r0, r9
 mov r3, r10
for_col:
 mov.b r5, @r9
 add #1, r9
 dt r10
 bf for_col
 mov.w C_512, r9
 add r9, r0
 dt r4
 bf for_row
 rts
 nop

.balign 4
C_st:       .long ST_BASE
C_pwm_l:    .long PWM_L
C_pwm_r:    .long PWM_R
C_fb_over:  .long FB_OVER
.balign 2
C_280:      .word 280
C_180:      .word 180
C_150:      .word 150
C_210:      .word 210
C_512:      .word 512

! ============================= SLAVE SH-2 =============================
.balign 4
slave_real:
 mov.l S_st, r8
 mov.l S_proj, r11
s_loop:
 mov.l @r8, r0
 tst r0, r0
 bt s_loop

 mov.l S_vdp_len, r1
 mov.w S_159, r0
 mov.w r0, @r1
 mov.l S_vdp_adr, r2
 mov.l S_vdp_dat, r3
 mov #0, r4
 mov.w S_224, r5
 mov.l @(4, r8), r9
s_bg_loop:
 mov r4, r0
 add #1, r0
 shll8 r0
 mov.w r0, @r2
 mov #24, r0
 cmp/ge r0, r4
 bt s_not_hud
 mov #0, r0
 bra s_do_fill
 nop
s_not_hud:
 mov #104, r0
 cmp/ge r0, r4
 bt s_ground
 mov r4, r0
 add #-24, r0
 shlr2 r0
 add #2, r0
 mov r0, r6
 shll8 r6
 or r6, r0
 bra s_do_fill
 nop
s_ground:
 mov r4, r0
 add #-100, r0
 add r9, r0
 and #8, r0
 tst r0, r0
 bt s_g1
 mov #38, r0
 bra s_gpair
 nop
s_g1:
 mov #44, r0
s_gpair:
 mov r0, r6
 shll8 r6
 or r6, r0
s_do_fill:
 mov.w r0, @r3
 add #1, r4
 cmp/eq r5, r4
 bf s_bg_loop

 ! Twin 3D shaded horizon pyramids (prio=1 above sky stars)
 mov #28, r1
 mov #82, r2
 mov #18, r3
 mov #22, r4
 mov #68, r5
 bsr fill_draw_rect
 nop
 mov #20, r1
 mov #92, r2
 mov #14, r3
 mov #12, r4
 mov #76, r5
 bsr fill_draw_rect
 nop
 mov.w S_260, r1
 mov #76, r2
 mov #22, r3
 mov #28, r4
 mov #72, r5
 bsr fill_draw_rect
 nop
 mov.w S_280, r1
 mov #88, r2
 mov #14, r3
 mov #16, r4
 mov #64, r5
 bsr fill_draw_rect
 nop

 ! Perspective canyon road & dashed median down center x=160
 mov.w S_144, r1
 mov #104, r2
 mov #32, r3
 mov #120, r4
 mov #52, r5
 bsr fill_draw_rect
 nop
 mov #120, r1
 mov.w S_136, r2
 mov #80, r3
 mov #88, r4
 mov #52, r5
 bsr fill_draw_rect
 nop
 mov #92, r1
 mov.w S_176, r2
 mov.w S_136, r3
 mov #48, r4
 mov #52, r5
 bsr fill_draw_rect
 nop

 ! 3D Shaded Stone Monolith (base body, bright left bevel, glowing core)
 mov.l @(8, r11), r1
 mov.l @(12, r11), r3
 sub r3, r1
 mov #16, r0
 cmp/ge r0, r1
 bt 1f
 mov #16, r1
1:
 add r3, r3
 mov #8, r0
 cmp/ge r0, r3
 bt 2f
 mov #8, r3
2:
 mov.w S_280, r0
 cmp/gt r0, r3
 bf 3f
 mov r0, r3
3:
 mov #104, r2
 mov #88, r4
 mov #92, r5
 bsr fill_draw_rect
 nop
 mov #104, r2
 shlr r3
 mov #1, r0
 cmp/ge r0, r3
 bt 31f
 mov #1, r3
31:
 mov #88, r4
 mov #116, r5
 bsr fill_draw_rect
 nop

 ! 3D Polygonal Arch Gate with outer shadow pillars & inner golden bevel
 mov.l @(0, r11), r6
 mov.l @(4, r11), r7
 mov #12, r0
 cmp/ge r0, r7
 bt 4f
 mov #12, r7
4:
 mov #56, r0
 cmp/gt r0, r7
 bf 5f
 mov #56, r7
5:
 mov r6, r1
 sub r7, r1
 mov #104, r2
 sub r7, r2
 mov r7, r3
 add r3, r3
 mov #6, r4
 mov.w S_160, r5
 bsr fill_draw_rect
 nop

 mov r6, r1
 sub r7, r1
 mov #104, r2
 add r7, r2
 mov r7, r3
 add r3, r3
 mov #6, r4
 mov.w S_144, r5
 bsr fill_draw_rect
 nop

 mov r6, r1
 sub r7, r1
 mov #104, r2
 sub r7, r2
 mov #6, r3
 mov r7, r4
 add r4, r4
 mov.w S_180, r5
 bsr fill_draw_rect
 nop

 mov r6, r1
 add r7, r1
 add #-6, r1
 mov #104, r2
 sub r7, r2
 mov #6, r3
 mov r7, r4
 add r4, r4
 mov.w S_144, r5
 bsr fill_draw_rect
 nop

 mov #0, r0
 mov.l r0, @r8
 bra s_loop
 nop

fill_draw_rect:
 cmp/pz r1
 bt 1f
 mov #0, r1
1:
 mov.w S_300, r0
 cmp/gt r0, r1
 bf 2f
 rts
 nop
2:
 mov #24, r0
 cmp/ge r0, r2
 bt 3f
 mov #24, r2
3:
 mov.l S_fb_draw, r0
 add #1, r2
 shll8 r2
 shll r2
 add r2, r0
 add r1, r0
fdr_row:
 mov r0, r9
 mov r3, r10
fdr_col:
 mov.b r5, @r9
 add #1, r9
 dt r10
 bf fdr_col
 mov.w S_512, r9
 add r9, r0
 dt r4
 bf fdr_row
 rts
 nop

master_rte:
 rte
 nop

.balign 4
S_st:       .long ST_BASE
S_proj:     .long ST_PROJ
S_vdp_len:  .long VDP_LEN
S_vdp_adr:  .long VDP_ADR
S_vdp_dat:  .long VDP_DAT
S_fb_draw:  .long FB_DRAW
.balign 2
S_136:      .word 136
S_144:      .word 144
S_159:      .word 159
S_176:      .word 176
S_224:      .word 224
S_260:      .word 260
S_280:      .word 280
S_160:      .word 160
S_180:      .word 180
S_300:      .word 300
S_512:      .word 512

.balign 4
cram32_data:
 .incbin "cram32.bin"
.balign 4
