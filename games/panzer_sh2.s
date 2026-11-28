! Panzer Orbit (Sega Saturn): VDP2 RBG0 Per-Scanline KAst Perspective + SCU DMA Ch0 + VDP1 Distorted 3D Quads + Mesh/HalfTrans + SCSP PCM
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

 ! SCU DMA Ch0 transfer VDP1 command list (512 bytes) from SDRAM V1_DMA_BUF -> VDP1_VRAM!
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
 mov.l D_v1t, r2;  mov.w D_4096, r3; bsr copy_w16; nop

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
! +32=cruiser_x, +36=cruiser_z (180..36), +40=gate_x, +44=gate_z (240..40)
! +48=orb_x, +52=orb_y, +56=shot_x, +60=shot_y, +64=shot_on, +68=sfx_bits, +72=bank_vx
.balign 4
reset_game:
 mov.l G_st, r8
 mov r8, r11; add #64, r11
 mov #0, r0; mov.l r0, @r8
 mov #1, r0; mov.l r0, @(4, r8)
 mov.w G_144, r0; mov.l r0, @(8, r8)
 mov.w G_158, r0; mov.l r0, @(12, r8)
 mov #0, r0; mov.l r0, @(16, r8)
 mov #3, r0; mov.l r0, @(20, r8)
 mov #0, r0; mov.l r0, @(24, r8); mov.l r0, @(28, r8)
 mov.w G_160, r0; mov.l r0, @(32, r8)
 mov.w G_180, r0; mov.l r0, @(36, r8)
 mov #110, r0; mov.l r0, @(40, r8)
 mov.w G_200, r0; mov.l r0, @(44, r8)
 mov.w G_220, r0; mov.l r0, @(48, r8)
 mov #112, r0; mov.l r0, @(52, r8)
 mov #0, r0; mov.l r0, @(0, r11); mov.l r0, @(4, r11); mov.l r0, @(8, r11)
 rts
 nop

update_game:
 mov.l G_st, r8
 mov r8, r11; add #64, r11
 mov.l @(8, r8), r4
 mov.l @(12, r8), r5
 mov #0, r6
 mov.w G_bitL, r0; tst r0, r10; bt 1f
 add #-4, r4; mov #-1, r6
1:
 mov.w G_bitR, r0; tst r0, r10; bt 2f
 add #4, r4; mov #1, r6
2:
 mov #0x10, r0; tst r0, r10; bt 3f
 add #-3, r5
3:
 mov #0x20, r0; tst r0, r10; bt 4f
 add #3, r5
4:
 mov #20, r0; cmp/ge r0, r4; bt 5f
 mov #20, r4
5:
 mov.w G_268, r0; cmp/gt r0, r4; bf 6f
 mov r0, r4
6:
 mov #96, r0; cmp/ge r0, r5; bt 7f
 mov #96, r5
7:
 mov.w G_178, r0; cmp/gt r0, r5; bf 8f
 mov r0, r5
8:
 mov.l r4, @(8, r8); mov.l r5, @(12, r8); mov.l r6, @(8, r11)

 mov.l @(28, r8), r0; tst r0, r0; bt no_fl
 add #-1, r0; mov.l r0, @(28, r8)
no_fl:
 ! Fire laser (0x07)
 mov #0x07, r0; tst r0, r10; bt upd_shot
 mov.l @(0, r11), r0; tst r0, r0; bf upd_shot
 mov #1, r0; mov.l r0, @(0, r11)
 mov r4, r0; add #14, r0; mov.l r0, @(56, r8)
 mov r5, r0; add #-4, r0; mov.l r0, @(60, r8)
 mov.l @(4, r11), r0; or #1, r0; mov.l r0, @(4, r11)

upd_shot:
 mov.l @(0, r11), r0; tst r0, r0; bt upd_gate
 mov.l @(60, r8), r0; add #-8, r0; mov.l r0, @(60, r8)
 mov #32, r1; cmp/ge r1, r0; bt check_cruiser
 mov #0, r0; mov.l r0, @(0, r11); bra upd_gate; nop
check_cruiser:
 mov #106, r1; cmp/gt r1, r0; bt upd_gate
 ! Projected screen X of cruiser (3D world offset stored at +76 from Slave)
 mov.l @(12, r11), r2
 mov.l @(56, r8), r1; sub r2, r1
 mov #-14, r0; cmp/ge r0, r1; bf upd_gate
 mov #32, r0; cmp/gt r0, r1; bt upd_gate
 mov #0, r0; mov.l r0, @(0, r11)
 mov.l @(4, r11), r0; or #2, r0; mov.l r0, @(4, r11)
 mov.l @(16, r8), r0; add #1, r0; mov.l r0, @(16, r8)
 mov.l @(32, r8), r1; add #73, r1
 mov.w G_250, r2; cmp/gt r2, r1; bf 1f
 add #-120, r1; add #-60, r1
1:
 mov.l r1, @(32, r8)
 mov.w G_180, r1; mov.l r1, @(36, r8)
 mov #12, r2; cmp/gt r0, r2; bt upd_gate
 mov #1, r0; mov.l r0, @(24, r8)

upd_gate:
 mov.l @(44, r8), r1; add #-3, r1
 mov #32, r0; cmp/gt r0, r1; bt 2f
 mov.w G_200, r1
 mov.l @(40, r8), r2; add #83, r2
 mov.w G_250, r0; cmp/gt r0, r2; bf 1f
 add #-120, r2; add #-60, r2
1:
 mov.l r2, @(40, r8)
2:
 mov.l r1, @(44, r8)

 ! Cruiser approaches slowly and weaves horizontally
 mov.l @(36, r8), r1; add #-1, r1
 mov #40, r0; cmp/gt r0, r1; bt 3f
 mov.w G_180, r1
3:
 mov.l r1, @(36, r8)
 mov.l @(4, r8), r0; and #31, r0; mov #16, r2; cmp/gt r2, r0; bt 4f
 mov.l @(32, r8), r1; add #1, r1; bra 5f; nop
4:
 mov.l @(32, r8), r1; add #-1, r1
5:
 mov #40, r0; cmp/ge r0, r1; bt 6f
 mov #40, r1
6:
 mov.w G_250, r0; cmp/gt r0, r1; bf 7f
 mov r0, r1
7:
 mov.l r1, @(32, r8)

 ! Falling orb
 mov.l @(52, r8), r1; add #3, r1
 mov.w G_218, r0; cmp/gt r0, r1; bf 8f
 mov #96, r1
 mov.l @(12, r11), r0; add #8, r0; mov.l r0, @(48, r8)
8:
 mov.l r1, @(52, r8)

 ! Collision check
 mov.l @(28, r8), r0; tst r0, r0; bf done_u
 mov.l @(48, r8), r1; mov.l @(8, r8), r2; add #4, r2; sub r2, r1
 mov #-10, r0; cmp/ge r0, r1; bf done_u
 mov #24, r0; cmp/gt r0, r1; bt done_u
 mov.l @(52, r8), r1; mov.l @(12, r8), r2; sub r2, r1
 mov #-10, r0; cmp/ge r0, r1; bf done_u
 mov #24, r0; cmp/gt r0, r1; bt done_u
 mov #45, r0; mov.l r0, @(28, r8)
 mov.l @(4, r11), r0; or #2, r0; mov.l r0, @(4, r11)
 mov.l @(20, r8), r0; add #-1, r0; mov.l r0, @(20, r8)
 tst r0, r0; bf done_u
 mov #2, r0; mov.l r0, @(24, r8)
done_u:
 rts
 nop

.balign 4
G_st:       .long ST_BASE
.balign 2
G_bitL:     .word 0x0040
G_bitR:     .word 0x0080
G_144:      .word 144
G_158:      .word 158
G_160:      .word 160
G_178:      .word 178
G_180:      .word 180
G_200:      .word 200
G_218:      .word 218
G_220:      .word 220
G_250:      .word 250
G_268:      .word 268

! ============================= HUD & SOUND ==================================
.balign 4
update_hud:
 mov.l H_st, r8
 mov.l H_pips, r1
 mov.l @(20, r8), r2
 mov #0, r3
 mov.w H_life, r4; mov.w H_empty, r5
pip_lp:
 cmp/gt r3, r2; bf 1f
 mov.w r4, @r1; bra 2f; nop
1:
 mov.w r5, @r1
2:
 add #2, r1; add #1, r3; mov #3, r0; cmp/eq r0, r3; bf pip_lp

 mov.l H_div_sr, r1; mov #10, r0; mov.l r0, @r1
 mov.l @(16, r8), r0; mov.l H_div_nt, r1; mov.l r0, @r1
 mov.l @r1, r2; mov.l H_div_nth, r1; mov.l @r1, r3
 mov.w H_dig0, r4; add r4, r2; add r4, r3
 mov.l H_score, r1; mov.w r2, @r1; mov r3, r0; mov.w r0, @(2, r1)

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
 tst r4, r4; bf 3f
 mov #0, r0; bra 4f; nop
3:
 mov r4, r0; add #1, r4
4:
 mov.w r0, @r1; add #2, r1; dt r3; bf res_lp

 mov.l @(4, r8), r0; shlr2 r0; mov.l H_n1sx, r1; mov.w r0, @r1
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
 mov.l @(12, r11), r0; mov.w r0, @r1        ! cruiser_sx at OBJ (0x40)
 mov.l @(48, r8), r0; mov.w r0, @(8, r1)    ! orb_x at OBJ+8 (0x48)

 mov.l H_snd_mb, r1
 mov.l @(4, r11), r0; mov.w r0, @(2, r1)
 mov #0, r0; mov.l r0, @(4, r11)
 mov.l @(4, r8), r0; mov.w r0, @r1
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

! =========== SLAVE SH-2: VDP2 RBG0 KAst 3D FLOOR + VDP1 DMA LIST ============
.balign 4
slave_entry:
 mov.l S_st, r8
 mov r8, r11; add #64, r11
slv_wait:
 mov.l @r8, r0
 tst r0, r0
 bt slv_wait

 mov.l @(4, r8), r6
 ! Set RBG0 parameters with banking roll angle and forward speed + KAst table at 0x25E1A000
 mov.l S_rpt, r9
 mov.w S_mx, r0; extu.w r0, r0; shll16 r0; mov.l r0, @(0, r9)
 mov r6, r0; shll16 r0; neg r0, r0; mov.l r0, @(4, r9)
 mov.l S_65536, r0; mov.l r0, @(8, r9); mov.l r0, @(20, r9)
 mov.l @(8, r11), r2       ! horizon bank slope from player vx (-1..+1)
 mov.w S_bank, r0; dmuls.l r2, r0; sts macl, r3
 mov.l r3, @(12, r9)
 neg r3, r3; mov.l r3, @(16, r9)
 mov.w S_160, r0; mov.w r0, @(24, r9)
 mov.w S_106, r0; mov.w r0, @(26, r9)
 mov.w S_0800, r0; mov.w r0, @(28, r9)
 mov.w S_3400, r0; mov.w r0, @(30, r9)  ! KAst word 0x3400 << 2 = 0xD000w (byte 0x1A000)

 ! Fill 224 KAst entries: rows 0..107 transparent sky (0x8000), 108..223 = 36000 / (y - 96)
 mov.l S_kast, r1
 mov.l S_div_sr, r2
 mov.l S_div_nt, r3
 mov #0, r4
 mov.w S_224, r5
 mov.w S_sky, r7
kast_lp:
 mov #108, r0
 cmp/ge r0, r4
 bt k_ground
 mov.w r7, @r1
 bra k_next
 nop
k_ground:
 mov r4, r0; add #-96, r0
 mov.l r0, @r2
 mov.w S_knum, r0; extu.w r0, r0
 mov.l r0, @r3
 mov.l @r3, r0
 mov.w r0, @r1
k_next:
 add #2, r1; add #1, r4
 cmp/eq r5, r4; bf kast_lp

 ! Project 3D Cruiser screen X using HW Divider -> +(12, r11)
 mov.l @(32, r8), r1; mov.w S_160, r0; sub r0, r1
 mov.l S_div_sr, r2; mov.l @(36, r8), r0; mov.l r0, @r2
 shll8 r1
 mov.l S_div_nt, r3; mov.l r1, @r3
 mov.l @r3, r0
 mov.w S_160, r2; add r2, r0
 mov #20, r2; cmp/ge r2, r0; bt 1f; mov #20, r0
1:
 mov.w S_276, r2; cmp/gt r2, r0; bf 2f; mov r2, r0
2:
 mov.l r0, @(12, r11)

 ! Project 3D Arch width -> r7
 mov.l S_div_sr, r2; mov.l @(44, r8), r0; mov.l r0, @r2
 mov.w S_5600, r0; mov.l r0, @r3
 mov.l @r3, r7             ! half-width 28..140 px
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
S_mx:       .word 128
S_bank:     .word 4096
S_160:      .word 160
S_106:      .word 106
S_0800:     .word 0x0800
S_3400:     .word 0x3400
S_224:      .word 224
S_sky:      .word 0x8000
S_knum:     .word 36000
S_276:      .word 276
S_5600:     .word 5600

.balign 4
build_v1_list:

 ! Dynamic Gouraud ramp for Cruiser
 mov r6, r0; and #15, r0; add #12, r0
 mov.l S_grd, r1
 mov.w r0, @r1; mov.w S_gr1, r0; mov.w r0, @(2, r1)
 mov.w S_gr2, r0; mov.w r0, @(4, r1); mov.w S_gr3, r0; mov.w r0, @(6, r1)

 ! Build VDP1 Command List into V1_DMA_BUF (for SCU DMA Ch0!)
 mov.l S_dmabuf, r1
 mov #9, r0; mov.w r0, @(0, r1)
 mov.w S_319, r0; mov.w r0, @(20, r1)
 mov.w S_223, r0; mov.w r0, @(22, r1)
 add #32, r1

 mov #10, r0; mov.w r0, @(0, r1)
 mov #0, r0; mov.w r0, @(12, r1); mov.w r0, @(14, r1)
 add #32, r1

 ! Cmd 2: Approaching 3D Perspective Imperial Arch (Distorted Textured Quad)
 mov.l @(40, r8), r4
 mov #2, r0; mov.w r0, @(0, r1)
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w S_src_arch, r0; mov.w r0, @(8, r1)
 mov.w S_sz_arch, r0; mov.w r0, @(10, r1)
 mov r7, r3; shar r3       ! half-height
 mov #96, r5; sub r3, r5
 mov r4, r0; sub r7, r0; mov.w r0, @(12, r1); mov r5, r0; mov.w r0, @(14, r1)
 mov r4, r0; add r7, r0; mov.w r0, @(16, r1); mov r5, r0; mov.w r0, @(18, r1)
 mov #104, r5; add r3, r5
 mov r4, r0; add r7, r0; mov.w r0, @(20, r1); mov r5, r0; mov.w r0, @(22, r1)
 mov r4, r0; sub r7, r0; mov.w r0, @(24, r1); mov r5, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 3: 3D Armored Cruiser (Distorted 16bpp + Gouraud Quad)
 mov.l @(12, r11), r4
 mov #82, r5
 mov #2, r0; mov.w r0, @(0, r1)
 mov #0x2c, r0; mov.w r0, @(4, r1)
 mov.w S_src_enm, r0; mov.w r0, @(8, r1)
 mov.w S_sz_enm, r0; mov.w r0, @(10, r1)
 mov.w S_grda0, r0; mov.w r0, @(28, r1)
 mov r4, r0; add #-4, r0; mov.w r0, @(12, r1); mov r5, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #28, r0; mov.w r0, @(16, r1); mov r5, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #24, r0; mov.w r0, @(20, r1); mov r5, r0; add #24, r0; mov.w r0, @(22, r1)
 mov r4, r0; mov.w r0, @(24, r1); mov r5, r0; add #24, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 4: Plasma Orb
 mov #0, r0; mov.w r0, @(0, r1)
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w S_src_orb, r0; mov.w r0, @(8, r1)
 mov.w S_sz_orb, r0; mov.w r0, @(10, r1)
 mov.l @(48, r8), r0; mov.w r0, @(12, r1)
 mov.l @(52, r8), r0; mov.w r0, @(14, r1)
 add #32, r1

 ! Cmd 5: Half-Transparent Laser Shot (if shot_on)
 mov.l @(0, r11), r0; tst r0, r0; bt no_shot
 mov #4, r0; mov.w r0, @(0, r1)
 mov #3, r0; mov.w r0, @(4, r1)
 mov.w S_laser, r0; mov.w r0, @(6, r1)
 mov.l @(56, r8), r2; mov.l @(60, r8), r3
 mov r2, r0; mov.w r0, @(12, r1); mov r3, r0; mov.w r0, @(14, r1)
 mov r2, r0; add #5, r0; mov.w r0, @(16, r1); mov r3, r0; mov.w r0, @(18, r1)
 mov r2, r0; add #5, r0; mov.w r0, @(20, r1); mov r3, r0; add #14, r0; mov.w r0, @(22, r1)
 mov r2, r0; mov.w r0, @(24, r1); mov r3, r0; add #14, r0; mov.w r0, @(26, r1)
 add #32, r1

no_shot:
 ! Cmd 6: MESH Ground Shadow directly below Wyvern
 mov.l @(8, r8), r4; mov.l @(12, r8), r5
 mov #4, r0; mov.w r0, @(0, r1)
 mov.w S_mshad, r0; mov.w r0, @(4, r1)
 mov.w S_shcol, r0; mov.w r0, @(6, r1)
 mov r4, r0; add #6, r0;  mov.w r0, @(12, r1); mov r5, r0; add #34, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #28, r0; mov.w r0, @(16, r1); mov r5, r0; add #34, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #24, r0; mov.w r0, @(20, r1); mov r5, r0; add #42, r0; mov.w r0, @(22, r1)
 mov r4, r0; add #2, r0;  mov.w r0, @(24, r1); mov r5, r0; add #42, r0; mov.w r0, @(26, r1)
 add #32, r1

 ! Cmd 7: Armored Wyvern (Distorted 16bpp + wing flap & bank)
 mov.l @(28, r8), r0; tst #2, r0; bf end_cmds
 mov #2, r0; mov.w r0, @(0, r1)
 mov #0x28, r0; mov.w r0, @(4, r1)
 mov.w S_src_shp, r0; mov.w r0, @(8, r1)
 mov.w S_sz_shp, r0; mov.w r0, @(10, r1)
 mov.l @(8, r11), r2; shll r2; shll r2
 mov r4, r0; add #2, r0; add r2, r0; mov.w r0, @(12, r1); mov r5, r0; mov.w r0, @(14, r1)
 mov r4, r0; add #30, r0; add r2, r0; mov.w r0, @(16, r1); mov r5, r0; mov.w r0, @(18, r1)
 mov r4, r0; add #32, r0; mov.w r0, @(20, r1); mov r5, r0; add #32, r0; mov.w r0, @(22, r1)
 mov r4, r0; mov.w r0, @(24, r1); mov r5, r0; add #32, r0; mov.w r0, @(26, r1)
 add #32, r1

end_cmds:
 mov.w S_endr, r0; mov.w r0, @r1
 mov #0, r0; mov.l r0, @r8
 bra slv_wait
 nop

.balign 4
S_grd:      .long VDP1_GRD
S_dmabuf:   .long V1_DMA_BUF
.balign 2
S_319:      .word 319
S_223:      .word 223
S_gr1:      .word 0x6218
S_gr2:      .word 0x3194
S_gr3:      .word 0x4a5f
S_grda0:    .word 0x0400
S_src_shp:  .word 0x0800
S_sz_shp:   .word 0x0420
S_src_enm:  .word 0x0900
S_sz_enm:   .word 0x0318
S_src_arch: .word 0x0990
S_sz_arch:  .word 0x0420
S_src_orb:  .word 0x0a90
S_sz_orb:   .word 0x0210
S_laser:    .word 0x83ff
S_mshad:    .word 0x0100
S_shcol:    .word 0x9084
S_endr:     .word 0x8000
