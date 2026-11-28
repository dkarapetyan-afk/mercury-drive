! Knockout Circuit (Sega Saturn): Super Punch-Out!! style boxing
! Features VDP2 CCCTL 50% translucent player over VDP1 scaled opponents + RBG0 ring canvas
! Linked at 0x06004000; loaded from ISO9660 Root Directory file #0 by IP.BIN boot.
.equ WRAM_SCRATCH, 0x06040000
.equ V1_DMA_BUF,   0x06032000
.equ ST_BASE,      0x06030000
.equ SLAVE_VEC,    0x06000250

.equ SMPC_COMREG,  0x2010001f
.equ SMPC_OREG2,   0x20100025
.equ BACKUP_TELEM, 0x20180000

.equ CDB_SEL,      0x25890004
.equ CDB_DST,      0x25890010
.equ CDB_TRG,      0x25890014

.equ SND_RAM,      0x25a00000
.equ SND_MBOX,     0x25a00ff0

.equ VDP1_VRAM,    0x25c00000
.equ VDP1_GRD,     0x25c02000
.equ VDP1_TEX,     0x25c04000
.equ VDP1_TVMR,    0x25d00000
.equ VDP1_PTMR,    0x25d00004

.equ VDP2_VRAM,    0x25e00000
.equ VDP2_KAST,    0x25e1a000
.equ VDP2_CRAM,    0x25f00000
.equ VDP2_REG,     0x25f80000
.equ VDP2_CCCTL,   0x25f80100

.equ SCU_D0R,      0x25fe0000
.equ SCU_D0W,      0x25fe0004
.equ SCU_D0C,      0x25fe0008
.equ SCU_D0EN,     0x25fe0010
.equ SCU_IST,      0x25fe00a4

.equ DIV_SR,       0xffffff00
.equ DIV_NT,       0xffffff04
.equ DIV_NTH,      0xffffff10

.section .text
.balign 4
_start:
 bsr load_cd_and_init
 nop
 mov.l L_slave_ptr, r1
 mov.l L_slave_fn, r0
 mov.l r0, @r1
 mov.l L_smpc_com, r1
 mov #0x02, r0
 mov.b r0, @r1
 mov #0x06, r0
 mov.b r0, @r1

 bsr reset_game
 nop

main_loop:
 mov.l L_scu_ist, r1
 mov.l L_clr_vbl, r2
 mov.l r2, @r1
wait_vbl:
 mov.l @r1, r0
 tst #1, r0
 bt wait_vbl

 mov.l L_smpc_com, r1
 mov #0x10, r0
 mov.b r0, @r1
 mov.l L_smpc_o2, r1
 mov.b @r1, r0
 extu.b r0, r0
 not r0, r0
 extu.b r0, r10

 mov.l L_st, r8
 mov.l @(4, r8), r0
 add #1, r0
 mov.l r0, @(4, r8)
 mov.l @(24, r8), r0
 tst r0, r0
 bt do_tick
 mov #0x08, r0
 tst r0, r10
 bt sync_slave
 bsr reset_game
 nop
 bra sync_slave
 nop
do_tick:
 bsr update_game
 nop

sync_slave:
 mov #1, r0
 mov.l r0, @r8
wait_slave:
 mov.l @r8, r0
 tst r0, r0
 bf wait_slave

 ! SCU DMA Ch0 transfer VDP1 command list (512 bytes) from V1_DMA_BUF -> VDP1_VRAM
 mov.l L_d0r, r1
 mov.l L_dmabuf, r0
 mov.l r0, @r1
 mov.l L_vdp1, r0
 mov.l r0, @(4, r1)
 mov.w L_512, r0
 extu.w r0, r0
 mov.l r0, @(8, r1)
 mov.w L_d0en, r0
 extu.w r0, r0
 mov.l r0, @(16, r1)

 mov.l L_vdp1_ptmr, r1
 mov #1, r0
 mov.w r0, @r1
 bsr update_hud
 nop
 bsr push_telem_and_sound
 nop
 bra main_loop
 nop

.balign 4
L_slave_ptr:  .long SLAVE_VEC
L_slave_fn:   .long slave_entry
L_smpc_com:   .long SMPC_COMREG
L_smpc_o2:    .long SMPC_OREG2
L_scu_ist:    .long SCU_IST
L_clr_vbl:    .long 0xfffffffe
L_st:         .long ST_BASE
L_d0r:        .long SCU_D0R
L_dmabuf:     .long V1_DMA_BUF
L_vdp1:       .long VDP1_VRAM
L_vdp1_ptmr:  .long VDP1_PTMR
.balign 2
L_512:        .word 512
L_d0en:       .word 0x0101

! ================= CD-BLOCK LOADER & VDP1/VDP2 CCCTL INIT ==================
.balign 4
load_cd_and_init:
 sts.l pr, @-r15
 mov.l D_sel, r1
 mov #1, r0; mov.l r0, @r1
 mov.l D_dst, r2; mov.l D_sndram, r0; mov.l r0, @r2
 mov.l D_trg, r3; mov #1, r0; mov.l r0, @r3

 mov #2, r0; mov.l r0, @r1
 mov.l D_pcm16, r0; mov.l r0, @r2
 mov #1, r0; mov.l r0, @r3

 mov #3, r0; mov.l r0, @r1
 mov.l D_scratch, r0; mov.l r0, @r2
 mov #1, r0; mov.l r0, @r3

 mov.l D_scratch, r1
 mov.l D_cram, r2; mov.w D_256, r3; bsr copy_w16; nop
 mov.l D_vdp2, r2; mov.w D_256, r3; bsr copy_w16; nop
 mov.l D_n0t, r2;  mov.w D_4096, r3; bsr copy_w16; nop
 mov.l D_n0m, r2;  mov.w D_2048, r3; bsr copy_w16; nop
 mov.l D_n1t, r2;  mov.w D_4096, r3; bsr copy_w16; nop
 mov.l D_n1m, r2;  mov.w D_2048, r3; bsr copy_w16; nop
 mov.l D_rbg, r2;  mov.l D_32768, r3; bsr copy_w16; nop
 mov.l D_v1t, r2;  mov.l D_32768, r3; bsr copy_w16; nop

 mov.l D_v2r, r1
 mov.w D_disp, r0; mov.w r0, @r1
 add #0x20, r1
 mov #0x13, r0; mov.w r0, @r1
 mov #0, r0; mov.w r0, @(8, r1)
 mov #1, r0; mov.w r0, @(16, r1)
 mov #0x0e, r0; mov.w r0, @(18, r1)
 add #0x20, r1
 mov #0x05, r0; mov.w r0, @r1
 mov #0x0b, r0; mov.w r0, @(4, r1)
 mov.w D_bktau, r0; mov.l D_v2bkt, r2; mov.w r0, @r2
 mov #0, r0; mov.w r0, @(2, r2)
 mov.l D_v2rpt, r2; mov.w r0, @r2
 mov.w D_7000, r0; mov.w r0, @(2, r2)
 ! Enable VDP2 Sprite Color Calculation (CCCTL = 0x0040) for 50% translucent player!
 mov.l D_ccctl, r2; mov #0x40, r0; mov.w r0, @r2

 mov.l D_v1r, r1
 mov #0, r0
 mov.w r0, @r1; mov.w r0, @(2, r1); mov.w r0, @(4, r1); mov.w r0, @(6, r1)
 lds.l @r15+, pr
 rts
 nop

copy_w16:
 mov.w @r1+, r0
 mov.w r0, @r2
 add #2, r2
 dt r3
 bf copy_w16
 rts
 nop

.balign 4
D_sel:      .long CDB_SEL
D_dst:      .long CDB_DST
D_trg:      .long CDB_TRG
D_sndram:   .long SND_RAM
D_pcm16:    .long SND_RAM + 0x1000
D_scratch:  .long WRAM_SCRATCH
D_cram:     .long VDP2_CRAM
D_vdp2:     .long VDP2_VRAM
D_n0t:      .long VDP2_VRAM + 0x0400
D_n0m:      .long VDP2_VRAM + 0x2800
D_n1t:      .long VDP2_VRAM + 0x3800
D_n1m:      .long VDP2_VRAM + 0x5800
D_rbg:      .long VDP2_VRAM + 0x8000
D_v1t:      .long VDP1_TEX
D_v2r:      .long VDP2_REG
D_v2bkt:    .long VDP2_REG + 0xac
D_v2rpt:    .long VDP2_REG + 0xb4
D_ccctl:    .long VDP2_CCCTL
D_v1r:      .long VDP1_TVMR
D_32768:    .long 32768
.balign 2
D_256:      .word 256
D_2048:     .word 2048
D_4096:     .word 4096
D_disp:     .word 0x8000
D_bktau:    .word 0x8000
D_7000:     .word 0x7000

! ============================== GAME LOGIC ==================================
! r8 (ST_BASE): +0=slave_go, +4=clock, +8=px, +12=py, +16=points, +20=health,
!   +24=result, +28=flash, +32=guard_hi, +36=p_timer, +40=p_type, +44=p_hand,
!   +48=super_pts, +52=opp_x, +56=opp_hp, +60=opp_phase
! r11 (ST_BASE+64): +0=opp_timer, +4=opp_guard, +8=opp_hand, +12=hit_spark, +16=sfx_bits
.balign 4
reset_game:
 mov.l G_st, r8
 mov r8, r11; add #64, r11
 mov #0, r0; mov.l r0, @r8
 mov #1, r0; mov.l r0, @(4, r8)
 mov.w G1_136, r0; mov.l r0, @(8, r8)
 mov.w G1_148, r0; mov.l r0, @(12, r8)
 mov #0, r0; mov.l r0, @(16, r8)
 mov #3, r0; mov.l r0, @(20, r8)
 mov #0, r0; mov.l r0, @(24, r8); mov.l r0, @(28, r8)
 mov.l r0, @(32, r8); mov.l r0, @(36, r8); mov.l r0, @(40, r8)
 mov.l r0, @(44, r8); mov.l r0, @(48, r8)
 mov.w G1_136, r0; mov.l r0, @(52, r8)
 mov #96, r0; mov.l r0, @(56, r8)
 mov #0, r0; mov.l r0, @(60, r8)
 mov #24, r0; mov.l r0, @(0, r11)
 mov #0, r0; mov.l r0, @(4, r11); mov.l r0, @(8, r11)
 mov.l r0, @(12, r11); mov.l r0, @(16, r11)
 rts
 nop

update_game:
 mov.l G_st, r8
 mov r8, r11; add #64, r11

 mov.l @(28, r8), r0; tst r0, r0; bt no_fl
 add #-1, r0; mov.l r0, @(28, r8)
no_fl:
 mov.l @(12, r11), r0; tst r0, r0; bt no_spk
 add #-1, r0; mov.l r0, @(12, r11)
no_spk:

 ! Sidestep & Duck / High Guard
 mov.l @(8, r8), r4
 mov.w G1_bitL, r0; tst r0, r10; bt 1f
 add #-4, r4
1:
 mov.w G1_bitR, r0; tst r0, r10; bt 2f
 add #4, r4
2:
 mov #88, r0; cmp/ge r0, r4; bt 3f; mov #88, r4
3:
 mov.w G1_184, r0; cmp/gt r0, r4; bf 4f; mov r0, r4
4:
 mov.l r4, @(8, r8)

 mov.w G1_148, r5
 mov #0, r6
 mov #0x20, r0; tst r0, r10; bt no_duck
 mov.w G1_164, r5
 bra save_pose
 nop
no_duck:
 mov #0x10, r0; tst r0, r10; bt save_pose
 mov #1, r6
save_pose:
 mov.l r5, @(12, r8)
 mov.l r6, @(32, r8)
 bra chk_punches
 nop

.balign 2
G1_bitL:    .word 0x0040
G1_bitR:    .word 0x0080
G1_136:     .word 136
G1_148:     .word 148
G1_164:     .word 164
G1_184:     .word 184

.balign 4
chk_punches:
 ! Player punch triggers (if p_timer == 0)
 mov.l @(36, r8), r0; tst r0, r0; bf tick_punch
 mov #0x02, r0; tst r0, r10; bt chk_jab
 ! C button: Super Uppercut if super_pts >= 4, else Heavy Head Hook
 mov.l @(48, r8), r2
 mov #4, r0; cmp/ge r0, r2; bf heavy_c
 mov #0, r0; mov.l r0, @(48, r8)
 mov #16, r0; mov.l r0, @(36, r8)
 mov #3, r0; mov.l r0, @(40, r8)
 bra flip_hand
 nop
heavy_c:
 mov #12, r0; mov.l r0, @(36, r8)
 mov #2, r0; mov.l r0, @(40, r8)
 bra flip_hand
 nop
chk_jab:
 mov #0x01, r0; tst r0, r10; bt chk_body
 mov #12, r0; mov.l r0, @(36, r8)
 mov #2, r0; mov.l r0, @(40, r8)
 bra flip_hand
 nop
chk_body:
 mov #0x04, r0; tst r0, r10; bt to_ai_step
 mov #12, r0; mov.l r0, @(36, r8)
 mov #1, r0; mov.l r0, @(40, r8)
flip_hand:
 mov.l @(44, r8), r0; xor #1, r0; mov.l r0, @(44, r8)
 mov.l @(16, r11), r0; or #1, r0; mov.l r0, @(16, r11)
 mov #0, r0; mov.l r0, @(32, r8)
 bra ai_step
 nop

tick_punch:
 add #-1, r0; mov.l r0, @(36, r8)
 mov.l @(40, r8), r2
 mov #3, r1; cmp/eq r1, r2; bf norm_win
 mov #11, r1; cmp/eq r1, r0; bt chk_punch_hit
 bra ai_step
 nop
norm_win:
 mov #8, r1; cmp/eq r1, r0; bf to_ai_step

chk_punch_hit:
 mov.l @(60, r8), r3
 mov #4, r0; cmp/eq r0, r3; bt to_ai_step   ! cannot hit while already knocked down
 mov.l @(52, r8), r1
 mov.l @(8, r8), r2; sub r2, r1
 mov #-34, r0; cmp/ge r0, r1; bf to_ai_step
 mov #34, r0; cmp/gt r0, r1; bt to_ai_step
 bra hit_eval
 nop
to_ai_step:
 bra ai_step
 nop
hit_eval:

 ! Within reach! Determine Counter/Stun vs Guarded vs Clean Hit
 mov.l @(40, r8), r2
 mov #3, r0; cmp/eq r0, r2; bt super_dmg
 mov #1, r0; cmp/eq r0, r3; bt counter_hit
 mov #3, r0; cmp/eq r0, r3; bt counter_hit

 ! Phase 0 or 2: check high/low guard
 mov.l @(4, r11), r5
 mov #2, r0; cmp/eq r0, r2; bf is_body_blk
 mov #1, r0; cmp/eq r0, r5; bt blocked_hit
 bra clean_hit
 nop
is_body_blk:
 tst r5, r5; bt blocked_hit

clean_hit:
 mov #24, r4
 mov #6, r0; mov.l r0, @(12, r11)
 mov.l @(16, r11), r0; or #2, r0; mov.l r0, @(16, r11)
 mov.l @(48, r8), r0; mov #4, r1; cmp/ge r1, r0; bt apply_dmg
 add #1, r0; mov.l r0, @(48, r8)
 bra apply_dmg
 nop

counter_hit:
 mov #36, r4
 mov #8, r0; mov.l r0, @(12, r11)
 mov.l @(16, r11), r0; or #2, r0; mov.l r0, @(16, r11)
 mov #3, r0; mov.l r0, @(60, r8)
 mov #26, r0; mov.l r0, @(0, r11)
 mov.l @(48, r8), r0; add #2, r0; mov #4, r1; cmp/gt r1, r0; bf 1f; mov #4, r0
1:
 mov.l r0, @(48, r8)
 bra apply_dmg
 nop

blocked_hit:
 mov #8, r4
 mov.l @(16, r11), r0; or #1, r0; mov.l r0, @(16, r11)
 bra apply_dmg
 nop

super_dmg:
 mov #64, r4
 mov #10, r0; mov.l r0, @(12, r11)
 mov.l @(16, r11), r0; or #2, r0; mov.l r0, @(16, r11)
 mov #3, r0; mov.l r0, @(60, r8)
 mov #28, r0; mov.l r0, @(0, r11)

apply_dmg:
 mov.l @(56, r8), r0; sub r4, r0
 cmp/pl r0; bt save_hp
 ! Knockdown!
 mov #0, r0; mov.l r0, @(56, r8)
 mov #4, r0; mov.l r0, @(60, r8)
 mov #24, r0; mov.l r0, @(0, r11)
 mov.l @(16, r11), r0; or #2, r0; mov.l r0, @(16, r11)
 mov.l @(16, r8), r0; add #1, r0; mov.l r0, @(16, r8)
 mov #12, r1; cmp/gt r0, r1; bt ai_step
 mov #1, r0; mov.l r0, @(24, r8)
 rts
 nop
save_hp:
 mov.l r0, @(56, r8)

! --------------- Opponent AI & Frame State ---------------
ai_step:
 mov.l @(16, r8), r7; shlr2 r7       ! r7 = bout (0..2)
 mov.l @(60, r8), r3                 ! r3 = opp_phase
 mov.l @(0, r11), r6; add #-1, r6    ! r6 = opp_timer - 1
 mov #4, r0; cmp/eq r0, r3; bt phase_kd
 tst r3, r3; bt phase_stalk
 mov #1, r0; cmp/eq r0, r3; bt phase_windup
 mov #2, r0; cmp/eq r0, r3; bt phase_strike
 ! Phase 3 (Stun)
 cmp/pl r6; bt save_otimer
 mov #0, r0; mov.l r0, @(60, r8)
 mov #24, r0; mov.l r0, @(0, r11)
 rts
 nop

phase_kd:
 cmp/pl r6; bt save_otimer
 mov #96, r0; mov.l r0, @(56, r8)
 mov #0, r0; mov.l r0, @(60, r8)
 mov #24, r0; mov.l r0, @(0, r11)
 rts
 nop

phase_stalk:
 ! Gently track opp_x toward PX and alternate guard every 16 frames
 mov.l @(4, r8), r0; shlr2 r0; shlr2 r0; and #1, r0; mov.l r0, @(4, r11)
 mov.l @(52, r8), r1; mov.l @(8, r8), r2
 cmp/eq r1, r2; bt 2f
 cmp/gt r1, r2; bt 1f
 add #-1, r1; bra 2f; nop
1:
 add #1, r1
2:
 mov #104, r0; cmp/ge r0, r1; bt 3f; mov #104, r1
3:
 mov.w G_168, r0; cmp/gt r0, r1; bf 4f; mov r0, r1
4:
 mov.l r1, @(52, r8)
 cmp/pl r6; bt save_otimer
 ! Transition Stalk -> Windup!
 mov #1, r0; mov.l r0, @(60, r8)
 mov r7, r0; shll r0; neg r0, r0; add #18, r0
 mov.l r0, @(0, r11)
 mov.l @(8, r11), r0; xor #1, r0; mov.l r0, @(8, r11)
 rts
 nop

phase_windup:
 cmp/pl r6; bt save_otimer
 mov #2, r0; mov.l r0, @(60, r8)
 mov #8, r0; mov.l r0, @(0, r11)
 rts
 nop

phase_strike:
 mov #6, r0; cmp/eq r0, r6; bf chk_strike_end
 ! Active strike impact frame: check proximity, flash, duck & bout 0 jab block
 mov.l @(28, r8), r0; tst r0, r0; bf chk_strike_end
 mov.l @(52, r8), r1; mov.l @(8, r8), r2; sub r2, r1
 mov #-28, r0; cmp/ge r0, r1; bf chk_strike_end
 mov #28, r0; cmp/gt r0, r1; bt chk_strike_end
 ! Check Duck (py > 156 dodges Viktor & Jin!)
 mov #2, r0; cmp/eq r0, r7; bt chk_pguard
 mov.l @(12, r8), r0; mov.w G_156, r1; cmp/gt r1, r0; bt chk_strike_end
chk_pguard:
 ! High Guard blocks left-hand jabs
 mov.l @(32, r8), r0; tst r0, r0; bt hit_player
 mov.l @(8, r11), r0; tst r0, r0; bt chk_strike_end
hit_player:
 mov #40, r0; mov.l r0, @(28, r8)
 mov.l @(16, r11), r0; or #2, r0; mov.l r0, @(16, r11)
 mov.l @(20, r8), r0; add #-1, r0; mov.l r0, @(20, r8)
 tst r0, r0; bf chk_strike_end
 mov #2, r0; mov.l r0, @(24, r8)
chk_strike_end:
 cmp/pl r6; bt save_otimer
 mov #3, r0; mov.l r0, @(60, r8)
 mov #24, r0; mov.l r0, @(0, r11)
 rts
 nop

save_otimer:
 mov.l r6, @(0, r11)
 rts
 nop

.balign 4
G_st:       .long ST_BASE
.balign 2
G_bitL:     .word 0x0040
G_bitR:     .word 0x0080
G_136:      .word 136
G_148:      .word 148
G_156:      .word 156
G_164:      .word 164
G_168:      .word 168
G_184:      .word 184

! ======================= HUD, TELEMETRY & SOUND SYNC =======================
.balign 4
update_hud:
 mov.l H_st, r8
 mov r8, r11; add #64, r11

 ! 1) Opponent 6-tile Stamina Bar (cols 10..15 -> 0x25E02894)
 mov.l @(56, r8), r4       ! opp_hp 0..96 (each tile = 16 HP, 0..4 segs)
 mov.l H_opphp, r1
 mov #0, r3
 mov.w H_hp0, r5
hp_lp:
 cmp/pl r4; bt hp_pos
 mov r5, r0; bra hp_put; nop
hp_pos:
 mov #16, r0; cmp/ge r0, r4; bf hp_part
 mov #4, r0; add r5, r0; bra hp_put; nop
hp_part:
 mov r4, r0; shlr2 r0; add r5, r0
hp_put:
 mov.w r0, @r1
 add #-16, r4
 add #2, r1
 add #1, r3
 mov #6, r0; cmp/eq r0, r3; bf hp_lp

 ! 2) Player 3 Standing Pips (cols 17..19 -> 0x25E028A2)
 mov.l H_pips, r1
 mov.l @(20, r8), r2
 mov #0, r3
 mov.w H_life, r4
 mov.w H_empty, r5
pip_lp:
 cmp/gt r3, r2; bf 1f
 mov.w r4, @r1; bra 2f; nop
1:
 mov.w r5, @r1
2:
 add #2, r1; add #1, r3; mov #3, r0; cmp/eq r0, r3; bf pip_lp

 ! 3) KO Score Digits (cols 24..25 -> 0x25E028B0)
 mov.l H_div_sr, r1; mov #10, r0; mov.l r0, @r1
 mov.l @(16, r8), r0; mov.l H_div_nt, r1; mov.l r0, @r1
 mov.l @r1, r2; mov.l H_div_nth, r1; mov.l @r1, r3
 mov.w H_dig0, r4; add r4, r2; add r4, r3
 mov.l H_score, r1; mov.w r2, @r1; mov r3, r0; mov.w r0, @(2, r1)

 ! 4) SUPER Star (col 31 -> 0x25E028BE) & Bout Digit 1..3 (col 38 -> 0x25E028CC)
 mov.l @(48, r8), r0; mov #4, r1; cmp/ge r1, r0; bf sup_dim
 mov.w H_supon, r0; bra sup_wr; nop
sup_dim:
 mov.w H_supoff, r0
sup_wr:
 mov.l H_sup, r1; mov.w r0, @r1
 mov.l @(16, r8), r0; shlr2 r0; mov #2, r1; cmp/gt r1, r0; bf 3f; mov #2, r0
3:
 add #1, r0; add r4, r0
 mov.l H_bout, r1; mov.w r0, @r1

 ! 5) CLEAR / OVER Banner (row 12 cols 18..21 -> 0x25E02E24)
 mov.l @(24, r8), r2; tst r2, r2; bf show_res
 mov #0, r4; bra write_res; nop
show_res:
 mov #1, r0; cmp/eq r0, r2; bf is_loss
 mov.w H_win, r4; bra write_res; nop
is_loss:
 mov.w H_end, r4
write_res:
 mov.l H_ban, r1; mov #4, r3
res_lp:
 tst r4, r4; bf 4f
 mov #0, r0; bra 5f; nop
4:
 mov r4, r0; add #1, r4
5:
 mov.w r0, @r1; add #2, r1; dt r3; bf res_lp

 ! Gently scroll NBG1 stadium crowd opposite player footwork (parallax)
 mov.l @(8, r8), r0; neg r0, r0; add #64, r0; add #64, r0
 mov.l H_n1sx, r1; mov.w r0, @r1
 rts
 nop

push_telem_and_sound:
 mov.l H_st, r8
 mov r8, r11; add #64, r11
 mov.l H_telem, r1
 mov.l @(4, r8), r0; mov.w r0, @r1
 mov.l @(16, r8), r0; mov.w r0, @(6, r1)
 mov.l @(24, r8), r0; mov.w r0, @(8, r1)
 mov.l @(8, r8), r0; mov.w r0, @(16, r1)
 mov.l @(12, r8), r0; mov.w r0, @(18, r1)
 mov.l @(20, r8), r0; mov.w r0, @(26, r1)
 add #64, r1
 mov.l @(52, r8), r0; mov.w r0, @r1        ! opp_x at 0x40
 mov.l @(60, r8), r0; mov.w r0, @(8, r1)    ! opp_phase at 0x48

 mov.l H_snd_mb, r1
 mov.l @(16, r11), r0; mov.w r0, @(2, r1)
 mov #0, r0; mov.l r0, @(16, r11)
 mov.l @(4, r8), r0; mov.w r0, @r1
 rts
 nop

.balign 4
H_st:       .long ST_BASE
H_opphp:    .long VDP2_VRAM + 0x2894
H_pips:     .long VDP2_VRAM + 0x28a2
H_score:    .long VDP2_VRAM + 0x28b0
H_sup:      .long VDP2_VRAM + 0x28be
H_bout:     .long VDP2_VRAM + 0x28cc
H_ban:      .long VDP2_VRAM + 0x2e24
H_n1sx:     .long VDP2_REG + 0x80
H_div_sr:   .long DIV_SR
H_div_nt:   .long DIV_NT
H_div_nth:  .long DIV_NTH
H_telem:    .long BACKUP_TELEM
H_snd_mb:   .long SND_MBOX
.balign 2
H_hp0:      .word T_HP0
H_life:     .word T_LIFE
H_empty:    .word T_EMPTY
H_dig0:     .word T_DIGIT0
H_supoff:   .word T_SUP_OFF
H_supon:    .word T_SUP_ON
H_win:      .word T_WIN
H_end:      .word T_END

! =========== SLAVE SH-2: VDP2 RBG0 RING MAT + VDP1 FIGHTER LIST =============
.balign 4
slave_entry:
 mov.l S_st, r8
 mov r8, r11; add #64, r11
slv_wait:
 mov.l @r8, r0
 tst r0, r0
 bt slv_wait

 ! 1) Update VDP2 RBG0 perspective parameters & KAst (rows 0..117 transparent, 118..223 = 16000 / (Y - 102))
 mov.l @(8, r8), r0; mov.w S_136, r1; sub r1, r0; neg r0, r0; add r1, r0
 add #-8, r0                              ! Mx = 128 - (px - 136)
 extu.w r0, r0; shll16 r0
 mov.l S_rpt, r9
 mov.l r0, @(0, r9)
 mov.w S_220, r0; extu.w r0, r0; shll16 r0
 mov.l r0, @(4, r9)                       ! My = 220<<16 with Cy=224 -> true depth V=120..220!
 mov.l S_65536, r0; mov.l r0, @(8, r9); mov.l r0, @(20, r9)
 mov #0, r0; mov.l r0, @(12, r9); mov.l r0, @(16, r9)
 mov.w S_160, r0; mov.w r0, @(24, r9)
 mov.w S_224, r0; mov.w r0, @(26, r9)
 mov.w S_0800, r0; mov.w r0, @(28, r9)
 mov.w S_3400, r0; mov.w r0, @(30, r9)

 mov.l S_kast, r1
 mov.l S_div_sr, r2; mov.l S_div_nt, r3
 mov #0, r4; mov.w S_224, r5; mov.w S_sky, r7
kast_lp:
 mov #118, r0; cmp/ge r0, r4; bt k_ring
 mov.w r7, @r1; bra k_next; nop
k_ring:
 mov r4, r0; add #-102, r0; mov.l r0, @r2
 mov.w S_knum, r0; extu.w r0, r0; mov.l r0, @r3
 mov.l @r3, r0; mov.w r0, @r1
k_next:
 add #2, r1; add #1, r4
 cmp/eq r5, r4; bf kast_lp
 bra build_v1_list
 nop

.balign 4
S_st:       .long ST_BASE
S_rpt:      .long VDP2_VRAM + 0x7000
S_kast:     .long VDP2_KAST
S_div_sr:   .long DIV_SR
S_div_nt:   .long DIV_NT
S_65536:    .long 65536
.balign 2
S_136:      .word 136
S_160:      .word 160
S_220:      .word 220
S_0800:     .word 0x0800
S_3400:     .word 0x3400
S_224:      .word 224
S_sky:      .word 0x8000
S_knum:     .word 16000

! ----------------- VDP1 Command List Builder into V1_DMA_BUF -----------------
.balign 4
build_v1_list:
 ! Compute Bout SRCA base in r13 = bout * 0x0710
 mov.l @(16, r8), r0; shlr2 r0; mov #2, r1; cmp/gt r1, r0; bf 1f; mov #2, r0
1:
 mov.w V_fstride, r2; mulu.w r0, r2; sts macl, r13

 ! Player lateral camera parallax shift in r12 = (136 - px) >> 2
 mov.w V_136, r12; mov.l @(8, r8), r0; sub r0, r12; shar r12; shar r12

 mov.l V_dmabuf, r1

 ! Cmd 0: System Clip (319, 223)
 mov #9, r0; mov.w r0, @r1
 mov.w V_319, r0; mov.w r0, @(20, r1)
 mov.w V_223, r0; mov.w r0, @(22, r1)
 add #32, r1

 ! Cmd 1: Local Coords (0, 0)
 mov #10, r0; mov.w r0, @r1
 mov #0, r0; mov.w r0, @(12, r1); mov.w r0, @(14, r1)
 add #32, r1

 ! Cmd 2 & 3: Left & Right Ring Turnbuckle Posts at ring horizon corners
 mov #0, r0; mov.w r0, @r1
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w V_src_post, r0; mov.w r0, @(8, r1)
 mov.w V_sz_post, r0; mov.w r0, @(10, r1)
 mov #43, r0; add r12, r0; mov.w r0, @(12, r1)
 mov #54, r0; mov.w r0, @(14, r1)
 add #32, r1

 mov #0, r0; mov.w r0, @r1
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w V_src_post, r0; mov.w r0, @(8, r1)
 mov.w V_sz_post, r0; mov.w r0, @(10, r1)
 mov.w V_260, r0; add r12, r0; mov.w r0, @(12, r1)
 mov #54, r0; mov.w r0, @(14, r1)
 add #32, r1

 ! Compute Opponent display coordinates: r4 = opp_x + 24 + r12 (center X), r5 = baseline Y
 mov.l @(52, r8), r4; add #24, r4; add r12, r4
 mov #60, r5
 mov #0, r6                 ! r6 = lunge zoom px
 mov.l @(60, r8), r2
 mov #2, r0; cmp/eq r0, r2; bf not_strk_pos
 add #10, r5; mov #10, r6   ! lunge forward toward camera!
 bra pos_ok; nop
not_strk_pos:
 mov #4, r0; cmp/eq r0, r2; bf not_kd_pos
 mov.l @(0, r11), r0; neg r0, r0; add #24, r0; shll r0; shll r0; add r0, r5
not_kd_pos:
 mov.l @(12, r11), r0; tst r0, r0; bt pos_ok
 add #-4, r5
pos_ok:
 ! Dynamic Gouraud ramp at VDP1_GRD: normal (0x4210), windup tint, or white-gold hit flash!
 ! Note: r2 currently holds opp_phase.
 mov #1, r3; cmp/eq r3, r2; bt use_gwarn
 mov.l @(12, r11), r3; tst r3, r3; bf use_ghit
 mov.w V_gnorm, r0; bra write_grd; nop
use_gwarn:
 mov.w V_gwarn, r0; bra write_grd; nop
use_ghit:
 mov.w V_ghit, r0
write_grd:
 mov.l V_grd, r2
 mov.w r0, @r2; mov.w r0, @(2, r2); mov.w r0, @(4, r2); mov.w r0, @(6, r2)

 ! Cmd 4: Opponent MESH Shadow on Ring Canvas (PMod = 0x0100, Colr = 0x9084)
 mov #4, r0; mov.w r0, @r1
 mov.w V_mshad, r0; mov.w r0, @(4, r1)
 mov.w V_shcol, r0; mov.w r0, @(6, r1)
 mov r4, r0; add #-22, r0; mov.w r0, @(12, r1); mov r5, r0; add #88, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #22, r0;  mov.w r0, @(16, r1); mov r5, r0; add #88, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #26, r0;  mov.w r0, @(20, r1); mov r5, r0; add #98, r0; mov.w r0, @(22, r1)
 mov r4, r0; add #-26, r0; mov.w r0, @(24, r1); mov r5, r0; add #98, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 5: Opponent Legs & Trunks (Scaled 16bpp quad: 56x48 base + lunge)
 mov #1, r0; mov.w r0, @r1
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w V_off_leg, r0; add r13, r0; mov.w r0, @(8, r1)
 mov.w V_sz_leg, r0; mov.w r0, @(10, r1)
 mov r4, r0; add #-28, r0; sub r6, r0; mov.w r0, @(12, r1)
 mov r5, r0; add #54, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #28, r0; add r6, r0; mov.w r0, @(20, r1)
 mov r5, r0; add #100, r0; add r6, r0; mov.w r0, @(22, r1)
 add #32, r1

 ! Cmd 6: Opponent Muscular Torso (Distorted 16bpp + Gouraud quad: 66x52 base + lunge)
 mov #2, r0; mov.w r0, @r1
 mov #0x2c, r0; mov.w r0, @(4, r1)
 mov.w V_off_tor, r0; add r13, r0; mov.w r0, @(8, r1)
 mov.w V_sz_tor, r0; mov.w r0, @(10, r1)
 mov.w V_grda0, r0; mov.w r0, @(28, r1)
 mov r4, r0; add #-33, r0; sub r6, r0; mov.w r0, @(12, r1); mov r5, r0; add #12, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #33, r0; add r6, r0;  mov.w r0, @(16, r1); mov r5, r0; add #12, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #33, r0; add r6, r0;  mov.w r0, @(20, r1); mov r5, r0; add #62, r0; add r6, r0; mov.w r0, @(22, r1)
 mov r4, r0; add #-33, r0; sub r6, r0; mov.w r0, @(24, r1); mov r5, r0; add #62, r0; add r6, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 7: Opponent Head (Idle or Reeling Hit Face, 36x36 base + lunge)
 mov #1, r0; mov.w r0, @r1
 mov #0x2c, r0; mov.w r0, @(4, r1)
 mov.l @(12, r11), r0; tst r0, r0; bf use_hit_hd
 mov.l @(60, r8), r0; mov #3, r2; cmp/ge r2, r0; bt use_hit_hd
 mov.w V_off_h0, r0; bra hd_src_ok; nop
use_hit_hd:
 mov.w V_off_h1, r0
hd_src_ok:
 add r13, r0; mov.w r0, @(8, r1)
 mov.w V_sz_hd, r0; mov.w r0, @(10, r1)
 mov.w V_grda0, r0; mov.w r0, @(28, r1)
 mov r4, r0; add #-18, r0; sub r6, r0; mov.w r0, @(12, r1)
 mov r5, r0; add #-18, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #18, r0; add r6, r0; mov.w r0, @(20, r1)
 mov r5, r0; add #18, r0; add r6, r0; mov.w r0, @(22, r1)
 add #32, r1
 bra build_gloves_and_player
 nop

.balign 4
V_dmabuf:   .long V1_DMA_BUF
V_grd:      .long VDP1_GRD
.balign 2
V_fstride:  .word 0x0710
V_136:      .word 136
V_319:      .word 319
V_223:      .word 223
V_260:      .word 260
V_src_post: .word 0x0bc0
V_sz_post:  .word 0x0240
V_gnorm:    .word 0x4210
V_gwarn:    .word 0x52b8
V_ghit:     .word 0x7fff
V_mshad:    .word 0x0100
V_shcol:    .word 0x9084
V_grda0:    .word 0x0400
V_off_leg:  .word 0x0d90
V_sz_leg:   .word 0x0628
V_off_tor:  .word 0x0f70
V_sz_tor:   .word 0x0730
V_off_h0:   .word 0x1210
V_off_h1:   .word 0x1310
V_sz_hd:    .word 0x0420

! ------------- Opponent Gloves, Impact/Dizzy FX, 50% Translucent Player -------------
.balign 4
build_gloves_and_player:
 mov.w P_off_glv, r0; add r13, r0; mov r0, r7   ! r7 = opp glove SRCA
 mov.l @(4, r11), r9                            ! r9 = opp_guard (0=low, 1=hi)
 mov #20, r3
 tst r9, r9; bf opp_g_pos; add #14, r3          ! r3 = Y offset (20 high, 34 low)
opp_g_pos:
 mov #0, r14                                    ! arm idx: 0=left, 1=right
opp_glv_lp:
 mov #1, r0; mov.w r0, @r1                      ! Scaled 16bpp quad (top-left .. bottom-right)
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov r7, r0; mov.w r0, @(8, r1)
 mov.w P_sz_glv, r0; mov.w r0, @(10, r1)

 mov #-34, r0; tst r14, r14; bt 1f; mov #10, r0
1:
 add r4, r0; mov r0, r10                        ! r10 = base X
 mov r5, r0; add r3, r0; mov r0, r13            ! r13 = base Y
 mov #24, r2                                    ! r2 = size (24x24 default)

 ! Animate striking arm on Wind-Up (phase=1) and Active Strike (phase=2)
 mov.l @(8, r11), r0; cmp/eq r14, r0; bf og_emit
 mov.l @(60, r8), r0
 mov #1, r6; cmp/eq r6, r0; bt og_windup
 mov #2, r6; cmp/eq r6, r0; bf og_emit
 ! Strike zoom toward player center!
 mov r4, r10; add #-20, r10
 mov r5, r13; add #24, r13
 mov #40, r2
 bra og_emit; nop
og_windup:
 mov #-14, r0; tst r14, r14; bt 2f; mov #14, r0
2:
 add r0, r10
 add #-8, r13
 mov #28, r2
og_emit:
 mov r10, r0; mov.w r0, @(12, r1)
 mov r13, r0; mov.w r0, @(14, r1)
 mov r10, r0; add r2, r0; mov.w r0, @(20, r1)
 mov r13, r0; add r2, r0; mov.w r0, @(22, r1)
 add #32, r1
 add #1, r14; mov #2, r0; cmp/eq r0, r14; bf opp_glv_lp

 ! Cmd 10: Impact Starburst (hit_spark > 0) OR Orbiting Dizzy Star (opp_phase == 3)
 mov.l @(12, r11), r0; tst r0, r0; bt chk_dizzy
 mov #0, r0; mov.w r0, @r1
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w P_src_spk, r0; mov.w r0, @(8, r1)
 mov.w P_sz_glv, r0; mov.w r0, @(10, r1)
 mov r4, r0; add #-12, r0; mov.w r0, @(12, r1)
 mov #4, r6
 mov.l @(40, r8), r0; mov #1, r2; cmp/eq r2, r0; bf spk_y; mov #32, r6
spk_y:
 mov r5, r0; add r6, r0; mov.w r0, @(14, r1)
 add #32, r1
 bra do_player; nop

chk_dizzy:
 mov.l @(60, r8), r0; mov #3, r2; cmp/eq r2, r0; bf do_player
 mov #0, r0; mov.w r0, @r1
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w P_src_diz, r0; mov.w r0, @(8, r1)
 mov.w P_sz_16, r0; mov.w r0, @(10, r1)
 mov.l @(4, r8), r0; and #15, r0; mov #8, r2; cmp/gt r2, r0; bf 3f; neg r0, r0; add #15, r0
3:
 shll r0; add #-8, r0; add r4, r0; add #-8, r0; mov.w r0, @(12, r1)
 mov r5, r0; add #-28, r0; mov.w r0, @(14, r1)
 add #32, r1

do_player:
 ! Cmd 11: 50% Translucent Player Rear-View Boxer (48x56, PMod=0x002B = 16bpp | Half-Trans CC=3)
 mov.l @(8, r8), r4; add r12, r4                ! player screen X
 mov.l @(12, r8), r5                            ! player screen Y (148 stand / 164 duck)
 mov.l @(4, r8), r0; shlr2 r0; shlr r0; and #1, r0; shll r0; add r0, r5  ! subtle ring bob
 mov.l @(28, r8), r0; tst #2, r0; bf end_cmds   ! flash blink on player hit

 mov #1, r0; mov.w r0, @r1
 mov #0x2b, r0; mov.w r0, @(4, r1)              ! 16bpp + CC=3 (50% Half-Transparency!)
 mov.w P_src_plr, r0; mov.w r0, @(8, r1)
 mov.w P_sz_plr, r0; mov.w r0, @(10, r1)
 mov r4, r0; mov.w r0, @(12, r1); mov r5, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #48, r0; mov.w r0, @(20, r1)
 mov r5, r0; add #56, r0; mov.w r0, @(22, r1)
 add #32, r1

 ! Cmd 12 & 13: 50% Translucent Player Left (0) & Right (1) Gloves
 mov #0, r14
pl_glv_lp:
 mov #1, r0; mov.w r0, @r1
 mov #0x2b, r0; mov.w r0, @(4, r1)
 mov.w P_src_plg, r0; tst r14, r14; bt 4f; mov.w P_src_prg, r0
4:
 mov.w r0, @(8, r1)
 mov.w P_sz_glv, r0; mov.w r0, @(10, r1)
 mov #-8, r0; tst r14, r14; bt 5f; mov #32, r0
5:
 add r4, r0; mov r0, r10                        ! r10 = X
 mov r5, r0; add #6, r0; mov r0, r13            ! r13 = Y
 mov #24, r2                                    ! r2 = size
 ! High Guard pulls both gloves up in front of face
 mov.l @(32, r8), r0; tst r0, r0; bt chk_pl_punch
 mov #2, r0; tst r14, r14; bt 6f; mov #22, r0
6:
 add r4, r0; mov r0, r10
 mov r5, r0; add #-12, r0; mov r0, r13
 bra pg_emit; nop

chk_pl_punch:
 mov.l @(36, r8), r6; tst r6, r6; bt pg_emit
 mov.l @(44, r8), r0; cmp/eq r14, r0; bf pg_emit
 ! Active throwing glove snaps inward and upward toward opponent!
 mov #12, r0; add r4, r0; mov r0, r10
 mov.l @(40, r8), r3
 mov #3, r0; cmp/eq r0, r3; bt pg_super
 mov #1, r0; cmp/eq r0, r3; bt pg_body
 ! Head hook target Y = 72
 mov #74, r13; mov #22, r2; bra pg_emit; nop
pg_body:
 mov #104, r13; mov #22, r2; bra pg_emit; nop
pg_super:
 ! Golden Super Uppercut: larger glove + Gouraud gold glow (PMod = 0x2f, GRDA = 0x0400)
 mov #0x2f, r0; mov.w r0, @(4, r1)
 mov.w P_grda0, r0; mov.w r0, @(28, r1)
 mov #66, r13; mov #30, r2

pg_emit:
 mov r10, r0; mov.w r0, @(12, r1)
 mov r13, r0; mov.w r0, @(14, r1)
 mov r10, r0; add r2, r0; mov.w r0, @(20, r1)
 mov r13, r0; add r2, r0; mov.w r0, @(22, r1)
 add #32, r1
 add #1, r14; mov #2, r0; cmp/eq r0, r14; bf pl_glv_lp

end_cmds:
 mov.w P_endr, r0; mov.w r0, @r1
 mov #0, r0; mov.l r0, @r8
 bra slv_wait
 nop

.balign 2
P_off_glv:  .word 0x1410
P_sz_glv:   .word 0x0318
P_src_spk:  .word 0x0cc0
P_src_diz:  .word 0x0d50
P_sz_16:    .word 0x0210
P_src_plr:  .word 0x0800
P_sz_plr:   .word 0x0638
P_src_plg:  .word 0x0aa0
P_src_prg:  .word 0x0b30
P_grda0:    .word 0x0400
P_endr:     .word 0x8000
