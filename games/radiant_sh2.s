! Radiant Wing (Sega Saturn): Dual SH-2 + 68EC000/SCSP + VDP2 RBG0 + VDP1 Gouraud/Mesh/HalfTrans
! Linked at 0x06004000; loaded from ISO9660 Root Directory file #0 by IP.BIN boot.
.equ WRAM_SCRATCH, 0x06040000
.equ ST_BASE,      0x06030000
.equ VBR_BASE,     0x06000000
.equ SLAVE_VEC,    0x06000250

.equ SMPC_IREG0,   0x20100001
.equ SMPC_COMREG,  0x2010001f
.equ SMPC_OREG2,   0x20100025

.equ BACKUP_TELEM, 0x20180000

.equ CDB_SEL,      0x25890004
.equ CDB_LEN,      0x2589000c
.equ CDB_DST,      0x25890010
.equ CDB_TRG,      0x25890014

.equ SND_RAM,      0x25a00000
.equ SND_MBOX,     0x25a00ff0

.equ VDP1_VRAM,    0x25c00000
.equ VDP1_GRD,     0x25c02000
.equ VDP1_TEX,     0x25c04000
.equ VDP1_TVMR,    0x25d00000
.equ VDP1_FBCR,    0x25d00002
.equ VDP1_PTMR,    0x25d00004
.equ VDP1_EWDR,    0x25d00006
.equ VDP1_EWLR,    0x25d00008
.equ VDP1_EWRR,    0x25d0000a

.equ VDP2_VRAM,    0x25e00000
.equ VDP2_CRAM,    0x25f00000
.equ VDP2_REG,     0x25f80000
.equ SCU_IST,      0x25fe00a4

.equ DIV_SR,       0xffffff00
.equ DIV_NT,       0xffffff04
.equ DIV_NTH,      0xffffff10

.section .text
.balign 4
_start:
 bsr load_cd_and_init
 nop
 ! Install Slave SH-2 entry at 0x06000250 and boot both coprocessors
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
 ! Wait for VBlank-IN on SCU_IST bit 0
 mov.l L_scu_ist, r1
 mov.l L_clr_vbl, r2
 mov.l r2, @r1
wait_vbl:
 mov.l @r1, r0
 tst #1, r0
 bt wait_vbl

 ! Read controller via SMPC INTBACK (0x10 -> active low OREG2)
 mov.l L_smpc_com, r1
 mov #0x10, r0
 mov.b r0, @r1
 mov.l L_smpc_o2, r1
 mov.b @r1, r0
 extu.b r0, r0
 not r0, r0
 extu.b r0, r10

 ! Tick CLOCK and check Start replay if RESULT != 0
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

 ! Trigger VDP1 hardware quad rasterizer + update NBG0 HUD + mirror state + Sound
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
L_vdp1_ptmr:  .long VDP1_PTMR

! ================= CD-BLOCK ASSET LOADER & VDP1/VDP2 INIT ==================
.balign 4
load_cd_and_init:
 sts.l pr, @-r15
 ! File #1: SND68K.BIN -> 0x25A00000
 mov.l D_sel, r1
 mov #1, r0
 mov.l r0, @r1
 mov.l D_dst, r2
 mov.l D_sndram, r0
 mov.l r0, @r2
 mov.l D_trg, r3
 mov #1, r0
 mov.l r0, @r3
 ! File #2: PCM16.BIN -> 0x25A01000
 mov #2, r0
 mov.l r0, @r1
 mov.l D_pcm16, r0
 mov.l r0, @r2
 mov #1, r0
 mov.l r0, @r3
 ! File #3: ASSETS.BIN -> 0x06040000
 mov #3, r0
 mov.l r0, @r1
 mov.l D_scratch, r0
 mov.l r0, @r2
 mov #1, r0
 mov.l r0, @r3

 ! Copy CRAM (512B = 256 words) -> VDP2_CRAM
 mov.l D_scratch, r1
 mov.l D_cram, r2
 mov.w D_256, r3
 bsr copy_w16
 nop
 ! Copy BKTA (512B = 256w) -> VDP2+0x0000
 mov.l D_vdp2, r2
 mov.w D_256, r3
 bsr copy_w16
 nop
 ! Copy NBG0 tiles (8KB) -> VDP2+0x0400
 mov.l D_n0t, r2
 mov.w D_4096, r3
 bsr copy_w16
 nop
 ! Copy NBG0 map (4KB) -> VDP2+0x2800
 mov.l D_n0m, r2
 mov.w D_2048, r3
 bsr copy_w16
 nop
 ! Copy NBG1 tiles (8KB) -> VDP2+0x3800
 mov.l D_n1t, r2
 mov.w D_4096, r3
 bsr copy_w16
 nop
 ! Copy NBG1 map (4KB) -> VDP2+0x5800
 mov.l D_n1m, r2
 mov.w D_2048, r3
 bsr copy_w16
 nop
 ! Copy RBG0 256x256 8bpp map (64KB) -> VDP2+0x8000
 mov.l D_rbg, r2
 mov.l D_32768, r3
 bsr copy_w16
 nop
 ! Copy VDP1 textures (8KB) -> VDP1+0x4000
 mov.l D_v1t, r2
 mov.w D_4096, r3
 bsr copy_w16
 nop

 ! Init VDP2 registers
 mov.l D_v2r, r1
 mov.w D_disp, r0
 mov.w r0, @r1          ! TVMD = 0x8000 (320px, display ON)
 add #0x20, r1
 mov #0x13, r0
 mov.w r0, @r1          ! BGON = NBG0 | NBG1 | RBG0 (+0x20)
 mov #0, r0
 mov.w r0, @(8, r1)     ! CHCTLA = 4bpp (+0x28)
 mov #1, r0
 mov.w r0, @(16, r1)    ! PNCN0 = 0x0200w (+0x30)
 mov #0x0e, r0
 mov.w r0, @(18, r1)    ! PNCN1 = 0x1C00w (+0x32)
 add #0x20, r1
 mov #0x05, r0
 mov.w r0, @r1          ! MPABN0 = 0x1400w (+0x40)
 mov #0x0b, r0
 mov.w r0, @(4, r1)     ! MPABN1 = 0x2C00w (+0x44)
 mov.w D_bktau, r0
 mov.l D_v2bkt, r2
 mov.w r0, @r2
 mov #0, r0
 mov.w r0, @(2, r2)
 mov.l D_v2rpt, r2
 mov.w r0, @r2
 mov.w D_7000, r0
 mov.w r0, @(2, r2)

 ! Init VDP1 Erase & Clip
 mov.l D_v1r, r1
 mov #0, r0
 mov.w r0, @r1          ! TVMR=0
 mov.w r0, @(2, r1)     ! FBCR=0
 mov.w r0, @(4, r1)     ! PTMR=0 (manual trigger)
 mov.w r0, @(6, r1)     ! EWDR=0 (transparent erase)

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
D_v1r:      .long VDP1_TVMR
D_32768:    .long 32768
.balign 2
D_256:      .word 256
D_2048:     .word 2048
D_4096:     .word 4096
D_disp:     .word 0x8000
D_bktau:    .word 0x8000
D_7000:     .word 0x7000

! ============================= GAME LOGIC ==================================
! ST_BASE offsets (longs):
! +0=slave_go, +4=clock, +8=px, +12=py, +16=points, +20=health, +24=result,
! +28=flash, +32=enemy_x, +36=enemy_y, +40=enemy_vx, +44=orb_x, +48=orb_y,
! +52=shot_x, +56=shot_y, +60=shot_on, +64=sfx_bits, +68=bank_vx
.balign 4
reset_game:
 mov.l G_st, r8
 mov r8, r11
 add #64, r11
 mov #0, r0
 mov.l r0, @r8
 mov #1, r0
 mov.l r0, @(4, r8)
 mov.w G_144, r0
 mov.l r0, @(8, r8)
 mov.w G_168, r0
 mov.l r0, @(12, r8)
 mov #0, r0
 mov.l r0, @(16, r8)
 mov #3, r0
 mov.l r0, @(20, r8)
 mov #0, r0
 mov.l r0, @(24, r8)
 mov.l r0, @(28, r8)
 mov #84, r0
 mov.l r0, @(32, r8)
 mov #66, r0
 mov.l r0, @(36, r8)
 mov #2, r0
 mov.l r0, @(40, r8)
 mov.w G_160, r0
 mov.l r0, @(44, r8)
 mov #90, r0
 mov.l r0, @(48, r8)
 mov #0, r0
 mov.l r0, @(60, r8)
 mov.l r0, @(0, r11)
 mov.l r0, @(4, r11)
 rts
 nop

update_game:
 mov.l G_st, r8
 mov r8, r11
 add #64, r11
 mov.l @(8, r8), r4
 mov.l @(12, r8), r5
 mov #0, r6
 mov.w G_bitL, r0
 tst r0, r10
 bt 1f
 add #-4, r4
 mov #-1, r6
1:
 mov.w G_bitR, r0
 tst r0, r10
 bt 2f
 add #4, r4
 mov #1, r6
2:
 mov #0x10, r0
 tst r0, r10
 bt 3f
 add #-3, r5
3:
 mov #0x20, r0
 tst r0, r10
 bt 4f
 add #3, r5
4:
 mov #16, r0
 cmp/ge r0, r4
 bt 5f
 mov #16, r4
5:
 mov.w G_272, r0
 cmp/gt r0, r4
 bf 6f
 mov r0, r4
6:
 mov #88, r0
 cmp/ge r0, r5
 bt 7f
 mov #88, r5
7:
 mov.w G_184, r0
 cmp/gt r0, r5
 bf 8f
 mov r0, r5
8:
 mov.l r4, @(8, r8)
 mov.l r5, @(12, r8)
 mov.l r6, @(4, r11)

 mov.l @(28, r8), r0
 tst r0, r0
 bt no_flash
 add #-1, r0
 mov.l r0, @(28, r8)
no_flash:
 ! Fire (B/C/A bits 0..2 = 0x07)
 mov #0x07, r0
 tst r0, r10
 bt upd_shot
 mov.l @(60, r8), r0
 tst r0, r0
 bf upd_shot
 mov #1, r0
 mov.l r0, @(60, r8)
 mov r4, r0
 add #14, r0
 mov.l r0, @(52, r8)
 mov r5, r0
 add #-4, r0
 mov.l r0, @(56, r8)
 mov.l @(0, r11), r0
 or #1, r0
 mov.l r0, @(0, r11)

upd_shot:
 mov.l @(60, r8), r0
 tst r0, r0
 bt upd_enemy
 mov.l @(56, r8), r0
 add #-8, r0
 mov.l r0, @(56, r8)
 mov #30, r1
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
 mov #-10, r2
 cmp/ge r2, r1
 bf upd_enemy
 mov #32, r2
 cmp/gt r2, r1
 bt upd_enemy
 mov.l @(56, r8), r1
 mov.l @(36, r8), r2
 sub r2, r1
 mov #-10, r2
 cmp/ge r2, r1
 bf upd_enemy
 mov #28, r2
 cmp/gt r2, r1
 bt upd_enemy

 ! Score core hit!
 mov #0, r0
 mov.l r0, @(60, r8)
 mov.l @(0, r11), r0
 or #2, r0
 mov.l r0, @(0, r11)
 mov.l @(16, r8), r0
 add #1, r0
 mov.l r0, @(16, r8)
 mov.l @(32, r8), r1
 add #97, r1
 mov.w G_264, r2
 cmp/gt r2, r1
 bf 1f
 add #-120, r1
 add #-100, r1
1:
 mov.l r1, @(32, r8)
 mov #12, r2
 cmp/gt r0, r2
 bt upd_enemy
 mov #1, r0
 mov.l r0, @(24, r8)

upd_enemy:
 mov.l @(32, r8), r1
 mov.l @(40, r8), r2
 add r2, r1
 mov #24, r0
 cmp/ge r0, r1
 bt 1f
 mov #2, r2
 bra 2f
 nop
1:
 mov.w G_264, r0
 cmp/gt r0, r1
 bf 2f
 mov #-2, r2
2:
 mov.l r1, @(32, r8)
 mov.l r2, @(40, r8)

 ! Enemy plasma orb falls toward player
 mov.l @(48, r8), r1
 add #3, r1
 mov.w G_218, r0
 cmp/gt r0, r1
 bf save_orb
 mov.l @(36, r8), r1
 add #14, r1
 mov.l @(32, r8), r0
 add #8, r0
 mov.l r0, @(44, r8)
save_orb:
 mov.l r1, @(48, r8)

 ! Collision check
 mov.l @(28, r8), r0
 tst r0, r0
 bf done_u
 mov.l @(44, r8), r1
 mov.l @(8, r8), r2
 add #4, r2
 sub r2, r1
 mov #-10, r0
 cmp/ge r0, r1
 bf done_u
 mov #22, r0
 cmp/gt r0, r1
 bt done_u
 mov.l @(48, r8), r1
 mov.l @(12, r8), r2
 sub r2, r1
 mov #-10, r0
 cmp/ge r0, r1
 bf done_u
 mov #24, r0
 cmp/gt r0, r1
 bt done_u
 mov #45, r0
 mov.l r0, @(28, r8)
 mov.l @(0, r11), r0
 or #2, r0
 mov.l r0, @(0, r11)
 mov.l @(20, r8), r0
 add #-1, r0
 mov.l r0, @(20, r8)
 tst r0, r0
 bf done_u
 mov #2, r0
 mov.l r0, @(24, r8)
done_u:
 rts
 nop

.balign 4
G_st:       .long ST_BASE
.balign 2
G_bitL:     .word 0x0040
G_bitR:     .word 0x0080
G_144:      .word 144
G_160:      .word 160
G_168:      .word 168
G_184:      .word 184
G_218:      .word 218
G_264:      .word 264
G_272:      .word 272

! ======================= HUD, TELEMETRY & SOUND SYNC =======================
.balign 4
update_hud:
 mov.l H_st, r8
 ! Life pips at NBG0 map (row 1 col 19..21 -> 0x25E028A6)
 mov.l H_pips, r1
 mov.l @(20, r8), r2
 mov #0, r3
 mov.w H_life, r4
 mov.w H_empty, r5
pip_lp:
 cmp/gt r3, r2
 bf 1f
 mov.w r4, @r1
 bra 2f
 nop
1:
 mov.w r5, @r1
2:
 add #2, r1
 add #1, r3
 mov #3, r0
 cmp/eq r0, r3
 bf pip_lp

 ! Score digits via SH-2 Hardware Divider (POINTS / 10)
 mov.l H_div_sr, r1
 mov #10, r0
 mov.l r0, @r1
 mov.l @(16, r8), r0
 mov.l H_div_nt, r1
 mov.l r0, @r1
 mov.l @r1, r2
 mov.l H_div_nth, r1
 mov.l @r1, r3
 mov.w H_dig0, r4
 add r4, r2
 add r4, r3
 mov.l H_score, r1
 mov.w r2, @r1
 mov r3, r0
 mov.w r0, @(2, r1)

 ! CLEAR / OVER center banner (row 12 cols 18..21 -> 0x25E02E24)
 mov.l @(24, r8), r2
 tst r2, r2
 bf show_res
 mov #0, r4
 bra write_res
 nop
show_res:
 mov #1, r0
 cmp/eq r0, r2
 bf is_loss
 mov.w H_win, r4
 bra write_res
 nop
is_loss:
 mov.w H_end, r4
write_res:
 mov.l H_ban, r1
 mov #4, r3
res_lp:
 tst r4, r4
 bf 3f
 mov #0, r0
 bra 4f
 nop
3:
 mov r4, r0
 add #1, r4
4:
 mov.w r0, @r1
 add #2, r1
 dt r3
 bf res_lp

 ! Gently pan NBG1 background nebula
 mov.l @(4, r8), r0
 shlr2 r0
 mov.l H_n1sx, r1
 mov.w r0, @r1
 rts
 nop

push_telem_and_sound:
 mov.l H_st, r8
 mov r8, r11
 add #64, r11
 mov.l H_telem, r1
 mov.l @(4, r8), r0
 mov.w r0, @r1             ! CLOCK (0)
 mov.l @(16, r8), r0
 mov.w r0, @(6, r1)        ! POINTS (6)
 mov.l @(24, r8), r0
 mov.w r0, @(8, r1)        ! RESULT (8)
 mov.l @(8, r8), r0
 mov.w r0, @(16, r1)       ! PX (16)
 mov.l @(12, r8), r0
 mov.w r0, @(18, r1)       ! PY (18)
 mov.l @(20, r8), r0
 mov.w r0, @(26, r1)       ! HEALTH (26)
 add #64, r1
 mov.l @(32, r8), r0
 mov.w r0, @r1             ! OBJ X (0x40)
 mov.l @(44, r8), r0
 mov.w r0, @(8, r1)        ! OBJ+8 X (0x48)

 mov.l H_snd_mb, r1
 mov.l @(0, r11), r0
 mov.w r0, @(2, r1)
 mov #0, r0
 mov.l r0, @(0, r11)
 mov.l @(4, r8), r0
 mov.w r0, @r1
 rts
 nop

.balign 4
H_st:       .long ST_BASE
H_pips:     .long VDP2_VRAM + 0x28a6
H_score:    .long VDP2_VRAM + 0x28be
H_ban:      .long VDP2_VRAM + 0x2e24
H_n1sx:     .long VDP2_REG + 0x80
H_div_sr:   .long DIV_SR
H_div_nt:   .long DIV_NT
H_div_nth:  .long DIV_NTH
H_telem:    .long BACKUP_TELEM
H_snd_mb:   .long SND_MBOX
.balign 2
H_life:     .word T_LIFE
H_empty:    .word T_EMPTY
H_dig0:     .word T_DIGIT0
H_win:      .word T_WIN
H_end:      .word T_END

! ========== SLAVE SH-2: VDP2 RBG0 AFFINE MATRIX & VDP1 COMMAND LIST =========
.balign 4
slave_entry:
 mov.l S_st, r8
 mov r8, r11
 add #64, r11
slv_wait:
 mov.l @r8, r0
 tst r0, r0
 bt slv_wait

 ! Update VDP2 RBG0 affine rotation + zoom at 0x25E07000
 mov.l @(4, r8), r6        ! r6 = clock
 mov.l S_sintab, r7
 mov r6, r0
 and #63, r0
 shll r0
 mov.w @(r0, r7), r1       ! r1 = sin * 256
 mov r6, r0
 add #16, r0
 and #63, r0
 shll r0
 mov.w @(r0, r7), r2       ! r2 = cos * 256
 ! zoom = 224..352
 mov r6, r0
 and #31, r0
 mov #16, r3
 cmp/gt r3, r0
 bf 1f
 neg r0, r0
 add #32, r0
1:
 shll2 r0
 add #96, r0
 add #96, r0
 dmuls.l r2, r0
 sts macl, r3              ! A = cos * zoom (16.16)
 dmuls.l r1, r0
 sts macl, r4              ! B = sin * zoom (16.16)

 mov.l S_rpt, r9
 mov r6, r0
 shll16 r0
 mov.l r0, @(0, r9)        ! Mx scrolling smoothly
 mov r6, r0
 shll8 r0
 shll8 r0
 mov.l r0, @(4, r9)        ! My
 mov.l r3, @(8, r9)        ! A
 mov.l r4, @(12, r9)       ! B
 neg r4, r4
 mov.l r4, @(16, r9)       ! D = -B
 mov.l r3, @(20, r9)       ! E = A
 mov.w S_160, r0
 mov.w r0, @(24, r9)       ! Cx = 160
 mov.w S_128, r0
 mov.w r0, @(26, r9)       ! Cy = 128
 mov.w S_0800, r0
 mov.w r0, @(28, r9)       ! RMap = 0x0800 << 3 = 0x4000w (byte 0x8000)
 mov #0, r0
 mov.w r0, @(30, r9)       ! KAst = 0 (uniform full-screen affine RBG0)

 ! Build Gouraud color ramp for dreadnought crystal facets (GRD word offset 0x0400 -> 0x25C02000)
 mov r6, r0
 and #15, r0
 add #10, r0               ! pulsing brightness delta 10..25 (signed -6..+9 relative to 16)
 mov r0, r5
 shll8 r0
 add #20, r5
 or r5, r0
 mov.l S_grd, r1
 mov.w r0, @r1
 mov.w S_gr1, r0
 mov.w r0, @(2, r1)
 mov.w S_gr2, r0
 mov.w r0, @(4, r1)
 mov.w S_gr3, r0
 mov.w r0, @(6, r1)

 ! Build VDP1 Command Table at 0x25C00000 (stride 32 bytes / cmd)
 mov.l S_v1, r1

 ! Cmd 0: System Clipping (0..319, 0..223)
 mov #9, r0
 mov.w r0, @(0, r1)
 mov.w S_319, r0
 mov.w r0, @(20, r1)
 mov.w S_223, r0
 mov.w r0, @(22, r1)
 add #32, r1

 ! Cmd 1: Local Coords (0, 0)
 mov #10, r0
 mov.w r0, @(0, r1)
 mov #0, r0
 mov.w r0, @(12, r1)
 mov.w r0, @(14, r1)
 add #32, r1

 ! Cmd 2: Dreadnought Gouraud Wing Polygon (4-vertex spinning diamond behind core)
 mov.l @(32, r8), r4       ! enemy_x
 mov.l @(36, r8), r5       ! enemy_y
 mov #4, r0
 mov.w r0, @(0, r1)        ! Comm=4 Polygon
 mov #0x44, r0             ! CMDPMOD bit2=Gouraud, color mode=0
 mov.w r0, @(4, r1)
 mov.w S_wingcol, r0       ! 16bpp teal wing BGR555
 mov.w r0, @(6, r1)
 mov.w S_grda0, r0
 mov.w r0, @(28, r1)       ! GRDA = 0x0400
 mov r4, r0; add #12, r0; mov.w r0, @(12, r1)  ! XA = ex+12
 mov r5, r0; add #-8, r0; mov.w r0, @(14, r1)  ! YA = ey-8
 mov r4, r0; add #34, r0; mov.w r0, @(16, r1)  ! XB = ex+34
 mov r5, r0; add #12, r0; mov.w r0, @(18, r1)  ! YB = ey+12
 mov r4, r0; add #12, r0; mov.w r0, @(20, r1)  ! XC = ex+12
 mov r5, r0; add #30, r0; mov.w r0, @(22, r1)  ! YC = ey+30
 mov r4, r0; add #-10, r0; mov.w r0, @(24, r1) ! XD = ex-10
 mov r5, r0; add #12, r0; mov.w r0, @(26, r1)  ! YD = ey+12
 add #32, r1

 ! Cmd 3: MESH Energy Shield Aura across Dreadnought (PMOD=0x0100 MESH + 16bpp gold)
 mov #4, r0
 mov.w r0, @(0, r1)
 mov.w S_mesh, r0
 mov.w r0, @(4, r1)
 mov.w S_shld, r0
 mov.w r0, @(6, r1)
 mov r4, r0; add #-4, r0; mov.w r0, @(12, r1)
 mov r5, r0; add #4, r0;  mov.w r0, @(14, r1)
 mov r4, r0; add #28, r0; mov.w r0, @(16, r1)
 mov r5, r0; add #4, r0;  mov.w r0, @(18, r1)
 mov r4, r0; add #28, r0; mov.w r0, @(20, r1)
 mov r5, r0; add #20, r0; mov.w r0, @(22, r1)
 mov r4, r0; add #-4, r0; mov.w r0, @(24, r1)
 mov r5, r0; add #20, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 4: Dreadnought 16bpp Crystal Core (Distorted Sprite 24x24, gentle tilt)
 mov #2, r0
 mov.w r0, @(0, r1)        ! Comm=2 Distorted Textured Quad
 mov #0x2c, r0             ! CMDPMOD: 16bpp(0x28) + Gouraud(0x04)
 mov.w r0, @(4, r1)
 mov.w S_src_enm, r0
 mov.w r0, @(8, r1)
 mov.w S_sz_enm, r0
 mov.w r0, @(10, r1)
 mov.w S_grda0, r0
 mov.w r0, @(28, r1)
 mov r6, r0
 and #7, r0
 add #-4, r0
 mov r0, r2
 mov r4, r0; add r2, r0; mov.w r0, @(12, r1)
 mov r5, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #24, r0; sub r2, r0; mov.w r0, @(16, r1)
 mov r5, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #24, r0; add r2, r0; mov.w r0, @(20, r1)
 mov r5, r0; add #24, r0; mov.w r0, @(22, r1)
 mov r4, r0; sub r2, r0; mov.w r0, @(24, r1)
 mov r5, r0; add #24, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 5: Plasma Orb (16bpp Normal Sprite 16x16)
 mov #0, r0
 mov.w r0, @(0, r1)
 mov #0x28, r0
 mov.w r0, @(4, r1)
 mov.w S_src_orb, r0
 mov.w r0, @(8, r1)
 mov.w S_sz_orb, r0
 mov.w r0, @(10, r1)
 mov.l @(44, r8), r0
 mov.w r0, @(12, r1)
 mov.l @(48, r8), r0
 mov.w r0, @(14, r1)
 add #32, r1

 ! Cmd 6: Half-Transparent Twin Laser Shot (if shot_on != 0)
 mov.l @(60, r8), r0
 tst r0, r0
 bt no_shot_cmd
 mov #4, r0
 mov.w r0, @(0, r1)
 mov #3, r0                ! CC=3 Half-Transparency
 mov.w r0, @(4, r1)
 mov.w S_laser, r0
 mov.w r0, @(6, r1)
 mov.l @(52, r8), r2
 mov.l @(56, r8), r3
 mov r2, r0; mov.w r0, @(12, r1)
 mov r3, r0; mov.w r0, @(14, r1)
 mov r2, r0; add #4, r0; mov.w r0, @(16, r1)
 mov r3, r0; mov.w r0, @(18, r1)
 mov r2, r0; add #4, r0; mov.w r0, @(20, r1)
 mov r3, r0; add #14, r0; mov.w r0, @(22, r1)
 mov r2, r0; mov.w r0, @(24, r1)
 mov r3, r0; add #14, r0; mov.w r0, @(26, r1)
 add #32, r1

no_shot_cmd:
 ! Cmd 7: Player Strike Craft (16bpp Distorted Quad 32x32, blinks if flashed)
 mov.l @(28, r8), r0
 tst #2, r0
 bf end_cmds
 mov #2, r0
 mov.w r0, @(0, r1)
 mov #0x28, r0
 mov.w r0, @(4, r1)
 mov.w S_src_shp, r0
 mov.w r0, @(8, r1)
 mov.w S_sz_shp, r0
 mov.w r0, @(10, r1)
 mov.l @(8, r8), r4        ! px
 mov.l @(12, r8), r5       ! py
 mov.l @(4, r11), r2       ! bank_vx (-1..+1) -> perspective skew!
 shll r2
 mov r4, r0; add #4, r0; add r2, r0; mov.w r0, @(12, r1)
 mov r5, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #28, r0; add r2, r0; mov.w r0, @(16, r1)
 mov r5, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #32, r0; mov.w r0, @(20, r1)
 mov r5, r0; add #32, r0; mov.w r0, @(22, r1)
 mov r4, r0; mov.w r0, @(24, r1)
 mov r5, r0; add #32, r0; mov.w r0, @(26, r1)
 add #32, r1

end_cmds:
 mov.w S_endr, r0
 mov.w r0, @r1

 mov #0, r0
 mov.l r0, @r8
 bra slv_wait
 nop

.balign 4
S_st:       .long ST_BASE
S_sintab:   .long sin_tab
S_rpt:      .long VDP2_VRAM + 0x7000
S_grd:      .long VDP1_GRD
S_v1:       .long VDP1_VRAM
.balign 2
S_160:      .word 160
S_128:      .word 128
S_0800:     .word 0x0800
S_319:      .word 319
S_223:      .word 223
S_gr1:      .word 0x521f
S_gr2:      .word 0x3190
S_gr3:      .word 0x6b58
S_wingcol:  .word 0xf644
S_grda0:    .word 0x0400
S_mesh:     .word 0x0100
S_shld:     .word 0x833f
S_src_shp:  .word 0x0800
S_sz_shp:   .word 0x0420
S_src_enm:  .word 0x0900
S_sz_enm:   .word 0x0318
S_src_orb:  .word 0x0a90
S_sz_orb:   .word 0x0210
S_laser:    .word 0xffe8
S_endr:     .word 0x8000

.balign 2
sin_tab:
 .word 0,25,50,74,98,121,142,162,181,198,213,226,237,245,251,255
 .word 256,255,251,245,237,226,213,198,181,162,142,121,98,74,50,25
 .word 0,-25,-50,-74,-98,-121,-142,-162,-181,-198,-213,-226,-237,-245,-251,-255
 .word -256,-255,-251,-245,-237,-226,-213,-198,-181,-162,-142,-121,-98,-74,-50,-25
