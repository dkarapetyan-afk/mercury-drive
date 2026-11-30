! Rivet Storm (Sega Saturn): an original side-scrolling run-and-gun.
! Wren, a shipbreaker armed with a rivet gun, fights through twelve zones of a
! storm-lashed breaker yard held by its own yard machines and their Foreman.
!
! Master SH-2: pad, game rules, HUD, telemetry and the sound mailbox.
! Slave SH-2:  builds the VDP1 command list that SCU DMA Ch0 hands to VDP1.
! VDP2: per-line backdrop sky, NBG1 8bpp skyline at half speed, RBG0 steel deck with a
!       per-scanline KAst perspective table (unit scale on the walking lane), NBG0 HUD.
! VDP1: 4bpp lookup-table sprites, mirrored for facing, plus 50% half-transparent
!       shadows, clouds, rain and lightning blended over VDP2 through CCCTL.
! Linked at 0x06004000; loaded from ISO9660 root directory file #0 by the IP.BIN boot.
.equ ST_BASE,      0x06030000
.equ ENT_BASE,     0x06030400
.equ V1_DMA_BUF,   0x06032000
.equ WRAM_SCRATCH, 0x06040000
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
.equ VDP1_TVMR,    0x25d00000
.equ VDP1_PTMR,    0x25d00004
.equ VDP2_VRAM,    0x25e00000
.equ VDP2_CRAM,    0x25f00000
.equ VDP2_REG,     0x25f80000
.equ SCU_D0R,      0x25fe0000
.equ SCU_IST,      0x25fe00a4
.equ DIV_SR,       0xffffff00
.equ HUD_MAP,      VDP2_VRAM+0x2800

.equ GROUND_Y, 190
.equ PAD_RIGHT, 0x80
.equ PAD_LEFT,  0x40
.equ PAD_DOWN,  0x20
.equ PAD_UP,    0x10
.equ PAD_START, 0x08
.equ PAD_Z,     0x04
.equ PAD_C,     0x02
.equ PAD_X,     0x01

! Game state, addressed through GBR on both CPUs (32-bit cells).
.equ G_GO, 0
.equ G_CLOCK, 4
.equ G_PX, 8
.equ G_PY, 12
.equ G_POINTS, 16
.equ G_HEALTH, 20
.equ G_RESULT, 24
.equ G_PVY, 28
.equ G_PYF, 32
.equ G_PGND, 36
.equ G_PDIR, 40
.equ G_PAIM, 44
.equ G_PCROUCH, 48
.equ G_PCD, 52
.equ G_PINV, 56
.equ G_PWEAP, 60
.equ G_PAMMO, 64
.equ G_PGREN, 68
.equ G_PRUN, 72
.equ G_PSHOOT, 76
.equ G_PTHROW, 80
.equ G_PAD, 84
.equ G_EDGE, 88
.equ G_PMOVE, 92
.equ G_CAMX, 96
.equ G_CAMDRAW, 100
.equ G_ZONE, 104
.equ G_SCRPTR, 108
.equ G_SCRTMR, 112
.equ G_NENEMY, 116
.equ G_SFX, 120
.equ G_BOSSON, 124
.equ G_BOSSHP, 128
.equ G_FLASH, 132
.equ G_LISTLEN, 136
.equ G_LEGSPR, 140
.equ G_TORSPR, 144
.equ G_PDROP, 148
.equ G_SHAKE, 152
.equ G_RNG, 156
.equ G_GOFLAG, 160

! Entities: 40 slots of 64 bytes. Positions are whole pixels; velocities are 1/16 pixel
! per frame and accumulate through the XF/YF fraction cells.
.equ E_TYPE, 0
.equ E_X, 4
.equ E_Y, 8
.equ E_VX, 12
.equ E_VY, 16
.equ E_XF, 20
.equ E_YF, 24
.equ E_HP, 28
.equ E_ST, 32
.equ E_TMR, 36
.equ E_DIR, 40
.equ E_SPR, 44
.equ E_FLS, 48
.equ E_P1, 52
.equ E_P2, 56
.equ E_ATTR, 60
.equ ENT_ENEMY, ENT_BASE
.equ ENT_PSHOT, ENT_BASE+64*8
.equ ENT_GREN,  ENT_BASE+64*14
.equ ENT_ESHOT, ENT_BASE+64*16
.equ ENT_FX,    ENT_BASE+64*26
.equ ENT_PICK,  ENT_BASE+64*38

.equ EN_SCRAP, 1
.equ EN_GULL, 2
.equ EN_HOUND, 3
.equ EN_HAULER, 4
.equ EN_BOSS, 5
.equ SC_WAIT, 0x7f
.equ PK_BASE, 16
.equ FX_EXPLO, 1
.equ FX_SPARK, 2
.equ FX_BIG, 3
.equ FX_SMOKE, 4
.equ FX_TARGET, 5
.equ AT_HALF, 1
.equ AT_BIG, 2
.equ BOSS_DYING, 5
.equ SFX_SHOT, 1
.equ SFX_HIT, 2
.equ SFX_BOOM, 4
.equ SFX_PICK, 8
.equ SFX_HURT, 16
.equ SFX_ESHOT, 32
.equ SFX_THUNDER, 64
.equ SFX_CLEAR, 128
.equ SFX_BIG, 256

! ------------------------------- macros ------------------------------------
! Local labels 7, 8 and 9 belong to these macros. Delay slots always hold a nop.
.macro LI val, reg
 .if ((\val) >= -128) && ((\val) <= 127)
 mov #(\val), \reg
 .elseif ((\val) >= -32768) && ((\val) <= 32767)
 mov.w 9f, \reg
 bra 8f
 nop
9: .word (\val)
8:
 .else
 mov.l 9f, \reg
 bra 8f
 nop
 .balign 4
9: .long (\val)
8:
 .endif
.endm
.macro LA sym, reg
 mov.l 9f, \reg
 bra 8f
 nop
 .balign 4
9: .long \sym
8:
.endm
.macro GET var, reg=r0
 mov.l @(\var, gbr), r0
 .ifnc \reg, r0
 mov r0, \reg
 .endif
.endm
.macro PUT reg, var
 .ifnc \reg, r0
 mov \reg, r0
 .endif
 mov.l r0, @(\var, gbr)
.endm
.macro DECG var
 mov.l @(\var, gbr), r0
 tst r0, r0
 bt 7f
 add #-1, r0
 mov.l r0, @(\var, gbr)
7:
.endm
.macro JT lbl
 bf 7f
 bra \lbl
 nop
7:
.endm
.macro JF lbl
 bt 7f
 bra \lbl
 nop
7:
.endm
.macro CALL fn
 bsr \fn
 nop
.endm
.macro FCALL fn
 mov.l 9f, r3
 jsr @r3
 nop
 bra 8f
 nop
 .balign 4
9: .long \fn
8:
.endm
.macro JMP lbl
 bra \lbl
 nop
.endm
.macro RET
 rts
 nop
.endm
.macro ENTER
 sts.l pr, @-r15
.endm
.macro LEAVE
 lds.l @r15+, pr
 rts
 nop
.endm
.macro PUSH reg
 mov.l \reg, @-r15
.endm
.macro POP reg
 mov.l @r15+, \reg
.endm
.macro SFX bits
 mov.l @(G_SFX, gbr), r0
 .if (\bits) > 255
 mov r0, r1
 LI \bits, r0
 or r1, r0
 .else
 or #(\bits), r0
 .endif
 mov.l r0, @(G_SFX, gbr)
.endm
.macro SPAWN trig, delay, type, xoff, y, p1=0, p2=0, drop=0
 .word \trig, \delay, \type, \xoff, \y, \p1, \p2, \drop
.endm

.section .text
.balign 4
! =============================== MASTER SH-2 ===============================
_start:
 LI ST_BASE, r0
 ldc r0, gbr
 FCALL load_assets
 FCALL init_video
 LI SLAVE_VEC, r1
 LA slave_entry, r0
 mov.l r0, @r1
 LI SMPC_COMREG, r1
 mov #0x02, r0
 mov.b r0, @r1
 mov #0x06, r0
 mov.b r0, @r1
 FCALL reset_game

main_loop:
 LI SCU_IST, r1
 mov #-2, r2
 mov.l r2, @r1
ml_vbl:
 mov.l @r1, r0
 tst #1, r0
 bt ml_vbl
 ! The frame buffer that just flipped in was drawn with G_CAMDRAW: scroll VDP2 to match.
 FCALL apply_scroll
 LI SMPC_COMREG, r1
 mov #0x10, r0
 mov.b r0, @r1
 LI SMPC_OREG2, r1
 mov.b @r1, r0
 not r0, r0
 extu.b r0, r0
 mov r0, r1
 GET G_PAD, r2
 PUT r1, G_PAD
 not r2, r2
 and r1, r2
 PUT r2, G_EDGE
 GET G_CLOCK
 add #1, r0
 mov.l r0, @(G_CLOCK, gbr)
 GET G_RESULT
 tst r0, r0
 bt ml_play
 GET G_EDGE
 tst #PAD_START, r0
 bt ml_draw
 FCALL reset_game
 JMP ml_draw
ml_play:
 FCALL update_game
ml_draw:
 mov #1, r0
 mov.l r0, @(G_GO, gbr)
ml_slave:
 mov.l @(G_GO, gbr), r0
 tst r0, r0
 bf ml_slave
 LI SCU_D0R, r1
 LI V1_DMA_BUF, r0
 mov.l r0, @r1
 LI VDP1_VRAM, r0
 mov.l r0, @(4, r1)
 GET G_LISTLEN
 mov.l r0, @(8, r1)
 LI 0x0101, r0
 mov.l r0, @(16, r1)
 LI VDP1_PTMR, r1
 mov #1, r0
 mov.w r0, @r1
 GET G_CAMX
 mov.l r0, @(G_CAMDRAW, gbr)
 FCALL update_hud
 FCALL push_telemetry
 JMP main_loop

! CD-Block: sound driver, sound bank and the asset file; then SCU DMA Ch0 spreads the
! asset blocks over CRAM, VDP2 VRAM and VDP1 VRAM.
load_assets:
 LI CDB_SEL, r1
 LI CDB_DST, r2
 LI CDB_TRG, r3
 mov #1, r0
 mov.l r0, @r1
 LI SND_RAM, r0
 mov.l r0, @r2
 mov #1, r0
 mov.l r0, @r3
 mov #2, r0
 mov.l r0, @r1
 LI SND_RAM+0x1000, r0
 mov.l r0, @r2
 mov #1, r0
 mov.l r0, @r3
 mov #3, r0
 mov.l r0, @r1
 LI WRAM_SCRATCH, r0
 mov.l r0, @r2
 mov #1, r0
 mov.l r0, @r3
 LA load_jobs, r4
 mov #RV_JOB_COUNT, r5
 LI SCU_D0R, r1
la_job:
 mov.l @r4+, r0
 mov.l r0, @r1
 mov.l @r4+, r0
 mov.l r0, @(4, r1)
 mov.l @r4+, r0
 mov.l r0, @(8, r1)
 LI 0x0101, r0
 mov.l r0, @(16, r1)
 dt r5
 bf la_job
 RET

init_video:
 LA video_regs, r4
 LI VDP2_REG, r5
iv_reg:
 mov.w @r4+, r0
 cmp/eq #-1, r0
 bt iv_done
 mov r0, r1
 add r5, r1
 mov.w @r4+, r0
 mov.w r0, @r1
 JMP iv_reg
iv_done:
 LI VDP1_TVMR, r1
 mov #0, r0
 mov.w r0, @r1
 mov.w r0, @(2, r1)
 mov.w r0, @(4, r1)
 mov.w r0, @(6, r1)
 RET

apply_scroll:
 GET G_CAMDRAW, r4
 mov r4, r0
 shlr r0
 LI VDP2_REG+0x80, r1
 mov.w r0, @r1
 mov r4, r0
 LI 1184, r1
 add r1, r0
 shll16 r0
 LI VDP2_VRAM+0x7000, r1
 mov.l r0, @r1
 RET

reset_game:
 LI ST_BASE, r1
 LI 0x380, r2
 mov #0, r0
rg_clr:
 mov.l r0, @r1
 add #4, r1
 dt r2
 bf rg_clr
 mov #1, r0
 mov.l r0, @(G_CLOCK, gbr)
 mov.l r0, @(G_PGND, gbr)
 mov #64, r0
 mov.l r0, @(G_PX, gbr)
 LI GROUND_Y, r0
 mov.l r0, @(G_PY, gbr)
 mov #3, r0
 mov.l r0, @(G_HEALTH, gbr)
 mov #6, r0
 mov.l r0, @(G_PGREN, gbr)
 LA level_script, r0
 mov.l r0, @(G_SCRPTR, gbr)
 LI 0x2f6e2b1d, r0
 mov.l r0, @(G_RNG, gbr)
 LI SPR_W_STAND, r0
 mov.l r0, @(G_LEGSPR, gbr)
 LI SPR_W_TFWD, r0
 mov.l r0, @(G_TORSPR, gbr)
 RET

update_game:
 ENTER
 FCALL player_update
 FCALL camera_update
 FCALL script_update
 FCALL enemies_update
 FCALL pshots_update
 FCALL eshots_update
 FCALL fx_update
 FCALL pickups_update
 FCALL player_anim
 FCALL ambience_update
 LEAVE

! ------------------------------- helpers -----------------------------------
! ent_alloc: r1 = first slot, r2 = slot count. Returns r0 = cleared entity or 0. Clobbers r1-r3.
ent_alloc:
 mov.l @r1, r0
 tst r0, r0
 bt ea_found
 add #64, r1
 dt r2
 bf ent_alloc
 mov #0, r0
 RET
ea_found:
 mov r1, r3
 mov #16, r2
 mov #0, r0
ea_clr:
 mov.l r0, @r3
 add #4, r3
 dt r2
 bf ea_clr
 mov r1, r0
 RET

! ent_move: r8 = entity. Applies VX/VY through the fraction cells. Clobbers r0-r2.
ent_move:
 mov.l @(E_VX, r8), r0
 mov.l @(E_XF, r8), r1
 add r0, r1
 mov r1, r2
 shar r2
 shar r2
 shar r2
 shar r2
 mov.l @(E_X, r8), r0
 add r2, r0
 mov.l r0, @(E_X, r8)
 mov #15, r0
 and r0, r1
 mov.l r1, @(E_XF, r8)
 mov.l @(E_VY, r8), r0
 mov.l @(E_YF, r8), r1
 add r0, r1
 mov r1, r2
 shar r2
 shar r2
 shar r2
 shar r2
 mov.l @(E_Y, r8), r0
 add r2, r0
 mov.l r0, @(E_Y, r8)
 mov #15, r0
 and r0, r1
 mov.l r1, @(E_YF, r8)
 RET

! ent_onscreen: r8 = entity. T = 1 while it is inside the visible columns. Clobbers r0, r1.
ent_onscreen:
 mov.l @(G_CAMX, gbr), r0
 mov.l @(E_X, r8), r1
 sub r0, r1
 add #-8, r1
 LI 304, r0
 cmp/hi r1, r0
 RET

! ent_gone: r8 = entity. T = 1 once it has left the screen by a margin. Clobbers r0, r1.
ent_gone:
 mov.l @(G_CAMX, gbr), r0
 mov.l @(E_X, r8), r1
 sub r0, r1
 add #24, r1
 LI 368, r0
 cmp/hs r0, r1
 RET

! fx_spawn: r4 = x, r5 = y, r6 = kind. Clobbers r0-r3.
fx_spawn:
 ENTER
 LI ENT_FX, r1
 mov #12, r2
 CALL ent_alloc
 tst r0, r0
 bt fs_done
 mov.l r6, @(E_TYPE, r0)
 mov.l r4, @(E_X, r0)
 mov.l r5, @(E_Y, r0)
fs_done:
 LEAVE

! eshot_spawn: r4 = x, r5 = y, r6 = vx, r7 = vy. Returns r0 = straight shot or 0. Clobbers r1-r3.
eshot_spawn:
 ENTER
 LI ENT_ESHOT, r1
 mov #10, r2
 CALL ent_alloc
 tst r0, r0
 bt es_spawned
 mov #1, r1
 mov.l r1, @(E_TYPE, r0)
 mov.l r4, @(E_X, r0)
 mov.l r5, @(E_Y, r0)
 mov.l r6, @(E_VX, r0)
 mov.l r7, @(E_VY, r0)
 LI SPR_EB0, r1
 mov.l r1, @(E_SPR, r0)
es_spawned:
 LEAVE

! shell_spawn: like eshot_spawn, then turns the shot into a falling shell with blast radius r3.
shell_spawn:
 ENTER
 PUSH r3
 CALL eshot_spawn
 POP r3
 tst r0, r0
 bt sh_done
 mov #2, r1
 mov.l r1, @(E_TYPE, r0)
 mov #4, r1
 mov.l r1, @(E_P1, r0)
 mov.l r3, @(E_HP, r0)
 LI SPR_SHELL0, r1
 mov.l r1, @(E_SPR, r0)
sh_done:
 LEAVE

! pickup_spawn: r4 = x, r5 = y, r6 = kind (1 repeater, 2 grenades, 3 repair). Clobbers r0-r3.
pickup_spawn:
 ENTER
 LI ENT_PICK, r1
 mov #2, r2
 CALL ent_alloc
 tst r0, r0
 bt pk_done
 mov.l r6, @(E_TYPE, r0)
 mov.l r4, @(E_X, r0)
 mov.l r5, @(E_Y, r0)
 mov #-40, r1
 mov.l r1, @(E_VY, r0)
 LI 720, r1
 mov.l r1, @(E_TMR, r0)
 LI SPR_PK_R-1, r1
 add r6, r1
 mov.l r1, @(E_SPR, r0)
pk_done:
 LEAVE

! player_overlap: r4 = x, r5 = bottom y, r6 = half width, r7 = height.
! T = 1 when that box touches Wren (who ducks to 16 pixels). Clobbers r0-r3.
player_overlap:
 mov.l @(G_PX, gbr), r0
 sub r4, r0
 add r6, r0
 add #6, r0
 mov r6, r1
 add #6, r1
 shll r1
 cmp/hs r1, r0
 bt po_miss
 mov.l @(G_PCROUCH, gbr), r0
 mov #34, r2
 tst r0, r0
 bt po_tall
 mov #16, r2
po_tall:
 mov.l @(G_PY, gbr), r0
 mov r5, r1
 sub r0, r1
 add r2, r1
 mov r2, r3
 add r7, r3
 cmp/hs r3, r1
 bt po_miss
 cmp/pl r1
 RET
po_miss:
 clrt
 RET

! player_hurt: one life pip unless Wren is still flashing. Clobbers r0, r1.
player_hurt:
 mov.l @(G_PINV, gbr), r0
 tst r0, r0
 bf ph_done
 mov.l @(G_HEALTH, gbr), r0
 add #-1, r0
 mov.l r0, @(G_HEALTH, gbr)
 tst r0, r0
 bf ph_alive
 mov #2, r0
 mov.l r0, @(G_RESULT, gbr)
ph_alive:
 mov #90, r0
 mov.l r0, @(G_PINV, gbr)
 mov #5, r0
 mov.l r0, @(G_SHAKE, gbr)
 SFX SFX_HURT
ph_done:
 RET

! rng: r0 = next pseudo-random value (upper bits are the lively ones). Clobbers r1.
rng:
 mov.l @(G_RNG, gbr), r0
 LI 1103515245, r1
 mul.l r1, r0
 sts macl, r0
 LI 12345, r1
 add r1, r0
 mov.l r0, @(G_RNG, gbr)
 shlr16 r0
 RET

! -------------------------------- player -----------------------------------
player_update:
 ENTER
 DECG G_PCD
 DECG G_PINV
 DECG G_PSHOOT
 DECG G_PTHROW
 DECG G_PDROP
 GET G_PAD, r10
 ! Crouching needs the ground.
 mov #0, r1
 GET G_PGND
 tst r0, r0
 bt pu_c1
 mov r10, r0
 tst #PAD_DOWN, r0
 bt pu_c1
 mov #1, r1
pu_c1:
 PUT r1, G_PCROUCH
 ! Aim: up wins; down only in the air.
 mov #0, r1
 mov r10, r0
 tst #PAD_UP, r0
 bt pu_a1
 mov #1, r1
 JMP pu_a2
pu_a1:
 GET G_PGND
 tst r0, r0
 bf pu_a2
 mov r10, r0
 tst #PAD_DOWN, r0
 bt pu_a2
 mov #2, r1
pu_a2:
 PUT r1, G_PAIM
 ! Run. A crouch still turns but does not travel.
 mov #0, r5
 mov r10, r0
 tst #PAD_LEFT, r0
 bt pu_r1
 mov #-2, r5
 mov #1, r0
 mov.l r0, @(G_PDIR, gbr)
pu_r1:
 mov r10, r0
 tst #PAD_RIGHT, r0
 bt pu_r2
 mov #2, r5
 mov #0, r0
 mov.l r0, @(G_PDIR, gbr)
pu_r2:
 GET G_PCROUCH
 tst r0, r0
 bt pu_r3
 mov #0, r5
pu_r3:
 PUT r5, G_PMOVE
 GET G_PX, r4
 add r5, r4
 GET G_CAMX, r1
 mov r1, r2
 add #12, r2
 cmp/ge r2, r4
 bt pu_xlo
 mov r2, r4
pu_xlo:
 LI 308, r2
 add r1, r2
 cmp/gt r2, r4
 bf pu_xhi
 mov r2, r4
pu_xhi:
 PUT r4, G_PX
 tst r5, r5
 bt pu_norun
 GET G_PRUN
 add #1, r0
 cmp/eq #24, r0
 bf pu_run1
 mov #0, r0
pu_run1:
 mov.l r0, @(G_PRUN, gbr)
 JMP pu_jump
pu_norun:
 mov #0, r0
 mov.l r0, @(G_PRUN, gbr)
pu_jump:
 GET G_EDGE
 tst #PAD_Z, r0
 bt pu_nojump
 GET G_PGND
 tst r0, r0
 bt pu_nojump
 ! Down + jump on a platform drops through it.
 mov r10, r0
 tst #PAD_DOWN, r0
 bt pu_dojump
 GET G_PY, r1
 LI GROUND_Y, r2
 cmp/ge r2, r1
 bt pu_dojump
 mov #6, r0
 mov.l r0, @(G_PDROP, gbr)
 mov #0, r0
 mov.l r0, @(G_PGND, gbr)
 mov.l r0, @(G_PVY, gbr)
 JMP pu_nojump
pu_dojump:
 mov #-104, r0
 mov.l r0, @(G_PVY, gbr)
 mov #0, r0
 mov.l r0, @(G_PGND, gbr)
 mov.l r0, @(G_PYF, gbr)
 mov.l r0, @(G_PCROUCH, gbr)
pu_nojump:
 ! Letting go of the button cuts the rise short.
 mov r10, r0
 tst #PAD_Z, r0
 bf pu_phys
 GET G_PVY, r1
 mov #-40, r2
 cmp/ge r2, r1
 bt pu_phys
 PUT r2, G_PVY
pu_phys:
 GET G_PGND
 tst r0, r0
 JF pu_support
 GET G_PY, r4
 GET G_PVY, r1
 add #6, r1
 mov #112, r2
 cmp/gt r2, r1
 bf pu_v1
 mov r2, r1
pu_v1:
 PUT r1, G_PVY
 GET G_PYF, r2
 add r1, r2
 mov r2, r3
 shar r3
 shar r3
 shar r3
 shar r3
 mov r4, r5
 add r3, r5
 mov #15, r0
 and r0, r2
 PUT r2, G_PYF
 cmp/pz r1
 JF pu_sety
 GET G_PDROP
 tst r0, r0
 bf pu_ground
 LA plat_table, r6
 GET G_PX, r7
pu_pl:
 mov.w @r6, r0
 LI 0x7fff, r2
 cmp/eq r2, r0
 bt pu_ground
 cmp/ge r0, r7
 bf pu_plnext
 mov.w @(2, r6), r0
 cmp/gt r0, r7
 bt pu_plnext
 mov.w @(4, r6), r0
 cmp/gt r0, r4
 bt pu_plnext
 cmp/ge r0, r5
 bf pu_plnext
 mov r0, r5
 JMP pu_land
pu_plnext:
 add #8, r6
 JMP pu_pl
pu_ground:
 LI GROUND_Y, r0
 cmp/ge r0, r5
 bf pu_sety
 mov r0, r5
pu_land:
 mov #1, r0
 mov.l r0, @(G_PGND, gbr)
 mov #0, r0
 mov.l r0, @(G_PVY, gbr)
 mov.l r0, @(G_PYF, gbr)
pu_sety:
 PUT r5, G_PY
 JMP pu_fire
pu_support:
 ! Standing on a platform: walking off its edge starts a fall.
 GET G_PY, r4
 LI GROUND_Y, r0
 cmp/ge r0, r4
 bt pu_fire
 LA plat_table, r6
 GET G_PX, r7
pu_sp:
 mov.w @r6, r0
 LI 0x7fff, r2
 cmp/eq r2, r0
 bt pu_fall
 cmp/ge r0, r7
 bf pu_spnext
 mov.w @(2, r6), r0
 cmp/gt r0, r7
 bt pu_spnext
 mov.w @(4, r6), r0
 cmp/eq r0, r4
 bt pu_fire
pu_spnext:
 add #8, r6
 JMP pu_sp
pu_fall:
 mov #0, r0
 mov.l r0, @(G_PGND, gbr)
 mov.l r0, @(G_PVY, gbr)
pu_fire:
 mov r10, r0
 tst #PAD_X, r0
 JT pu_gren
 GET G_PCD
 tst r0, r0
 JF pu_gren
 LI ENT_PSHOT, r1
 mov #6, r2
 CALL ent_alloc
 tst r0, r0
 JT pu_gren
 mov r0, r8
 mov #1, r0
 mov.l r0, @(E_TYPE, r8)
 mov.l r0, @(E_HP, r8)
 GET G_PWEAP, r11
 GET G_PX, r4
 GET G_PY, r5
 GET G_PDIR, r6
 LI SPR_SHOT, r7
 add r11, r7
 add r11, r7
 GET G_PAIM
 cmp/eq #1, r0
 bt pu_fup
 cmp/eq #2, r0
 bt pu_fdown
 mov #19, r1
 mov #112, r2
 tst r6, r6
 bt pu_ff1
 neg r1, r1
 neg r2, r2
pu_ff1:
 add r1, r4
 mov.l r2, @(E_VX, r8)
 mov #-22, r1
 GET G_PCROUCH
 tst r0, r0
 bt pu_ff2
 mov #-15, r1
pu_ff2:
 add r1, r5
 mov.l r6, @(E_DIR, r8)
 JMP pu_fcommon
pu_fup:
 mov #5, r1
 tst r6, r6
 bt pu_fu1
 neg r1, r1
pu_fu1:
 add r1, r4
 add #-45, r5
 mov #-112, r0
 mov.l r0, @(E_VY, r8)
 add #1, r7
 JMP pu_fcommon
pu_fdown:
 mov #5, r1
 tst r6, r6
 bt pu_fd1
 neg r1, r1
pu_fd1:
 add r1, r4
 add #-4, r5
 mov #112, r0
 mov.l r0, @(E_VY, r8)
 add #1, r7
 mov #2, r0
 mov.l r0, @(E_DIR, r8)
pu_fcommon:
 mov.l r4, @(E_X, r8)
 mov.l r5, @(E_Y, r8)
 mov.l r7, @(E_SPR, r8)
 mov #9, r1
 tst r11, r11
 bt pu_fc1
 mov #4, r1
 GET G_PAMMO
 add #-1, r0
 mov.l r0, @(G_PAMMO, gbr)
 tst r0, r0
 bf pu_fc1
 mov.l r0, @(G_PWEAP, gbr)
pu_fc1:
 PUT r1, G_PCD
 mov #5, r0
 mov.l r0, @(G_PSHOOT, gbr)
 SFX SFX_SHOT
pu_gren:
 GET G_EDGE
 tst #PAD_C, r0
 JT pu_done
 GET G_PGREN
 tst r0, r0
 JT pu_done
 LI ENT_GREN, r1
 mov #2, r2
 CALL ent_alloc
 tst r0, r0
 JT pu_done
 mov r0, r8
 mov #2, r0
 mov.l r0, @(E_TYPE, r8)
 GET G_PX, r4
 GET G_PY, r5
 add #-26, r5
 mov #40, r1
 GET G_PDIR
 tst r0, r0
 bt pu_g1
 neg r1, r1
pu_g1:
 mov.l r1, @(E_VX, r8)
 mov #-80, r0
 mov.l r0, @(E_VY, r8)
 mov.l r4, @(E_X, r8)
 mov.l r5, @(E_Y, r8)
 LI SPR_GREN0, r0
 mov.l r0, @(E_SPR, r8)
 GET G_PGREN
 add #-1, r0
 mov.l r0, @(G_PGREN, gbr)
 mov #12, r0
 mov.l r0, @(G_PTHROW, gbr)
 SFX SFX_ESHOT
pu_done:
 LEAVE

! Chooses the leg and torso sprites; the slave joins them at the hip.
player_anim:
 GET G_HEALTH
 tst r0, r0
 bf pa_alive
 LI SPR_W_DOWN, r1
 PUT r1, G_LEGSPR
 mov #0, r0
 mov.l r0, @(G_TORSPR, gbr)
 RET
pa_alive:
 GET G_PGND
 tst r0, r0
 bf pa_ground
 LI SPR_W_FALL, r1
 GET G_PVY
 cmp/pz r0
 bt pa_legs
 LI SPR_W_RISE, r1
 JMP pa_legs
pa_ground:
 LI SPR_W_CROUCH, r1
 GET G_PCROUCH
 tst r0, r0
 bf pa_legs
 LI SPR_W_STAND, r1
 GET G_PMOVE
 tst r0, r0
 bt pa_legs
 GET G_PRUN
 shlr2 r0
 LI SPR_W_RUN0, r1
 add r0, r1
pa_legs:
 PUT r1, G_LEGSPR
 GET G_PAIM
 cmp/eq #2, r0
 bf pa_t1
 LI SPR_W_TDOWN, r1
 JMP pa_torso
pa_t1:
 mov #0, r2
 cmp/eq #1, r0
 bf pa_t2
 mov #2, r2
 JMP pa_t3
pa_t2:
 GET G_PTHROW
 tst r0, r0
 bt pa_t3
 LI SPR_W_TTHROW, r1
 JMP pa_torso
pa_t3:
 GET G_PSHOOT
 tst r0, r0
 bt pa_t4
 add #1, r2
pa_t4:
 LI SPR_W_TFWD, r1
 add r2, r1
pa_torso:
 PUT r1, G_TORSPR
 RET

! The camera only ever advances, and never past the current zone's lock.
camera_update:
 GET G_PX, r1
 add #-120, r1
 GET G_CAMX, r2
 mov #0, r6
 cmp/gt r2, r1
 bf cu_arrow
 mov r2, r3
 add #3, r3
 cmp/gt r3, r1
 bf cu_step
 mov r3, r1
cu_step:
 GET G_ZONE, r4
 LA zone_lock, r5
 shll r4
 add r4, r5
 mov.w @r5, r0
 cmp/gt r0, r1
 bf cu_set
 mov r0, r1
cu_set:
 PUT r1, G_CAMX
 mov r1, r2
cu_arrow:
 ! GO prompt: nothing left to fight and the lock is still ahead.
 GET G_NENEMY
 tst r0, r0
 bf cu_done
 GET G_ZONE, r4
 LA zone_lock, r5
 shll r4
 add r4, r5
 mov.w @r5, r0
 cmp/gt r2, r0
 bf cu_done
 mov #1, r6
cu_done:
 PUT r6, G_GOFLAG
 RET

! Level script: spawns keyed to the camera, and the zone counter that is the score.
script_update:
 ENTER
 GET G_CAMX, r10
 GET G_SCRPTR, r8
 mov.w @(4, r8), r0
 mov r0, r9
 tst r9, r9
 JT su_zone
 mov.w @r8, r0
 cmp/ge r0, r10
 JF su_zone
 mov #SC_WAIT, r1
 cmp/eq r1, r9
 bf su_delay
 GET G_NENEMY
 tst r0, r0
 JF su_zone
 JMP su_adv
su_delay:
 GET G_SCRTMR, r1
 mov.w @(2, r8), r0
 cmp/ge r0, r1
 bt su_spawn
 add #1, r1
 PUT r1, G_SCRTMR
 JMP su_zone
su_spawn:
 mov #PK_BASE, r1
 cmp/ge r1, r9
 bt su_pick
 LI ENT_ENEMY, r1
 mov #8, r2
 CALL ent_alloc
 tst r0, r0
 JT su_zone
 mov r0, r11
 mov.l r9, @(E_TYPE, r11)
 mov.w @(6, r8), r0
 add r10, r0
 mov.l r0, @(E_X, r11)
 mov.w @(8, r8), r0
 mov.l r0, @(E_Y, r11)
 mov.w @(10, r8), r0
 mov.l r0, @(E_P1, r11)
 mov.w @(12, r8), r0
 mov.l r0, @(E_P2, r11)
 mov.w @(14, r8), r0
 shll16 r0
 mov.l r0, @(E_ATTR, r11)
 LA enemy_hp, r1
 mov r9, r0
 shll r0
 add r0, r1
 mov.w @r1, r0
 mov.l r0, @(E_HP, r11)
 mov #50, r0
 mov.l r0, @(E_TMR, r11)
 GET G_NENEMY
 add #1, r0
 mov.l r0, @(G_NENEMY, gbr)
 JMP su_adv
su_pick:
 mov.w @(6, r8), r0
 mov r0, r4
 add r10, r4
 mov.w @(8, r8), r0
 mov r0, r5
 mov r9, r6
 add #-15, r6
 CALL pickup_spawn
su_adv:
 add #16, r8
 PUT r8, G_SCRPTR
 mov #0, r0
 mov.l r0, @(G_SCRTMR, gbr)
su_zone:
 ! A zone is clear when nothing is left alive, the camera sits on the lock and the
 ! next script record belongs to a later zone.
 GET G_NENEMY
 tst r0, r0
 JF su_done
 GET G_ZONE, r4
 LA zone_lock, r5
 mov r4, r0
 shll r0
 add r0, r5
 mov.w @r5, r0
 mov r0, r6
 cmp/ge r6, r10
 JF su_done
 GET G_SCRPTR, r8
 mov.w @(4, r8), r0
 tst r0, r0
 bt su_clear
 mov.w @r8, r0
 cmp/gt r6, r0
 JF su_done
su_clear:
 GET G_POINTS
 add #1, r0
 mov.l r0, @(G_POINTS, gbr)
 add #1, r4
 mov #12, r1
 cmp/ge r1, r4
 bf su_next
 mov #1, r0
 mov.l r0, @(G_RESULT, gbr)
 mov #11, r4
su_next:
 PUT r4, G_ZONE
 SFX SFX_CLEAR
su_done:
 LEAVE

! -------------------------------- enemies ----------------------------------
enemies_update:
 ENTER
 LI ENT_ENEMY, r8
 mov #8, r9
 mov #0, r13
eu_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 bt eu_next
 add #1, r13
 mov.l @(E_FLS, r8), r1
 tst r1, r1
 bt eu_go
 add #-1, r1
 mov.l r1, @(E_FLS, r8)
eu_go:
 shll2 r0
 LA en_vec, r1
 mov.l @(r0, r1), r1
 jsr @r1
 nop
eu_next:
 add #64, r8
 dt r9
 JF eu_lp
 PUT r13, G_NENEMY
 LEAVE
.balign 4
en_vec: .long 0, ai_scrapper, ai_gull, ai_hound, ai_hauler, ai_boss

! ai_face: r10 = PX - X, r11 = |r10|; turns the enemy toward Wren. Clobbers r0.
ai_face:
 mov.l @(G_PX, gbr), r0
 mov.l @(E_X, r8), r10
 sub r10, r0
 mov r0, r10
 mov r0, r11
 mov #0, r0
 cmp/pz r11
 bt af_set
 neg r11, r11
 mov #1, r0
af_set:
 mov.l r0, @(E_DIR, r8)
 RET

! Scrapper: walks to its stand-off range (P2), levels its gun, fires, cools down.
! P1 != 0 marks a sentry that holds its platform.
ai_scrapper:
 ENTER
 CALL ai_face
 mov.l @(E_ST, r8), r0
 cmp/eq #1, r0
 JT sc_aim
 cmp/eq #2, r0
 JT sc_cool
 mov.l @(E_P1, r8), r0
 tst r0, r0
 bf sc_stand
 mov.l @(E_P2, r8), r1
 cmp/gt r1, r11
 bf sc_stand
 mov #12, r1
 cmp/pz r10
 bt sc_w1
 neg r1, r1
sc_w1:
 mov.l r1, @(E_VX, r8)
 mov.l @(G_CLOCK, gbr), r0
 shlr2 r0
 shlr r0
 and #3, r0
 LI SPR_SCR_W0, r1
 add r1, r0
 mov.l r0, @(E_SPR, r8)
 CALL ent_move
 LEAVE
sc_stand:
 mov #0, r0
 mov.l r0, @(E_VX, r8)
 LI SPR_SCR_AIM, r0
 mov.l r0, @(E_SPR, r8)
 CALL ent_onscreen
 bf sc_ret
 mov #1, r0
 mov.l r0, @(E_ST, r8)
 mov #26, r0
 mov.l r0, @(E_TMR, r8)
sc_ret:
 LEAVE
sc_aim:
 LI SPR_SCR_AIM, r0
 mov.l r0, @(E_SPR, r8)
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 tst r0, r0
 bf sc_ret
 ! Fire: level, or angled when Wren stands well above or below.
 mov.l @(E_X, r8), r4
 mov #13, r1
 mov #36, r6
 mov.l @(E_DIR, r8), r0
 tst r0, r0
 bt sc_f1
 neg r1, r1
 neg r6, r6
sc_f1:
 add r1, r4
 mov.l @(E_Y, r8), r5
 mov r5, r2
 add #-21, r5
 mov #0, r7
 mov.l @(G_PY, gbr), r0
 sub r2, r0
 mov #24, r1
 cmp/gt r1, r0
 bf sc_f2
 mov #24, r7
sc_f2:
 mov #-24, r1
 cmp/ge r1, r0
 bt sc_f3
 mov #-24, r7
sc_f3:
 CALL eshot_spawn
 SFX SFX_ESHOT
 mov #2, r0
 mov.l r0, @(E_ST, r8)
 mov #76, r0
 mov.l r0, @(E_TMR, r8)
 LEAVE
sc_cool:
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 mov r0, r2
 LI SPR_SCR_AIM, r1
 mov #70, r0
 cmp/gt r0, r2
 bf sc_c1
 LI SPR_SCR_FIRE, r1
sc_c1:
 mov.l r1, @(E_SPR, r8)
 tst r2, r2
 bf sc_ret2
 mov #0, r0
 mov.l r0, @(E_ST, r8)
sc_ret2:
 LEAVE

! Gull: steers toward a hover point over Wren (offset P1, height P2) and drops bombs.
ai_gull:
 ENTER
 CALL ai_face
 mov.l @(E_P1, r8), r0
 add r0, r10
 mov.l @(E_VX, r8), r1
 cmp/pz r10
 bt gu_x1
 add #-1, r1
 JMP gu_x2
gu_x1:
 add #1, r1
gu_x2:
 mov #28, r0
 cmp/gt r0, r1
 bf gu_x3
 mov r0, r1
gu_x3:
 mov #-28, r0
 cmp/ge r0, r1
 bt gu_x4
 mov r0, r1
gu_x4:
 mov.l r1, @(E_VX, r8)
 mov.l @(E_P2, r8), r0
 mov.l @(E_Y, r8), r2
 mov.l @(E_VY, r8), r1
 cmp/gt r2, r0
 bf gu_y1
 add #1, r1
 JMP gu_y2
gu_y1:
 add #-1, r1
gu_y2:
 mov #10, r0
 cmp/gt r0, r1
 bf gu_y3
 mov r0, r1
gu_y3:
 mov #-10, r0
 cmp/ge r0, r1
 bt gu_y4
 mov r0, r1
gu_y4:
 mov.l r1, @(E_VY, r8)
 CALL ent_move
 mov.l @(G_CLOCK, gbr), r0
 shlr r0
 and #1, r0
 LI SPR_GULL0, r1
 add r1, r0
 mov.l r0, @(E_SPR, r8)
 mov.l @(E_TMR, r8), r0
 tst r0, r0
 bt gu_ready
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 LEAVE
gu_ready:
 mov.l @(G_PX, gbr), r0
 mov.l @(E_X, r8), r1
 sub r1, r0
 add #24, r0
 mov #48, r1
 cmp/hs r1, r0
 bt gu_ret
 CALL ent_onscreen
 bf gu_ret
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 add #-2, r5
 mov.l @(E_VX, r8), r6
 shar r6
 mov #0, r7
 mov #16, r3
 CALL shell_spawn
 tst r0, r0
 bt gu_ret
 LI SPR_BOMB, r1
 mov.l r1, @(E_SPR, r0)
 mov #96, r0
 mov.l r0, @(E_TMR, r8)
gu_ret:
 LEAVE

! Hound: sprints at Wren, leaps from close range, skids and turns. Its bite is contact.
ai_hound:
 ENTER
 mov.l @(E_ST, r8), r0
 cmp/eq #1, r0
 JT ho_leap
 cmp/eq #2, r0
 JT ho_skid
 CALL ai_face
 mov #36, r1
 cmp/pz r10
 bt ho_r1
 neg r1, r1
ho_r1:
 mov.l r1, @(E_VX, r8)
 CALL ent_move
 mov.l @(G_CLOCK, gbr), r0
 shlr2 r0
 and #3, r0
 LI SPR_HND0, r1
 add r1, r0
 mov.l r0, @(E_SPR, r8)
 mov #56, r0
 cmp/gt r0, r11
 JT ho_touch
 mov #1, r0
 mov.l r0, @(E_ST, r8)
 mov #-72, r0
 mov.l r0, @(E_VY, r8)
 mov.l @(E_VX, r8), r0
 mov r0, r1
 shar r1
 shar r1
 add r1, r0
 mov.l r0, @(E_VX, r8)
 LI SPR_HND_LEAP, r0
 mov.l r0, @(E_SPR, r8)
 JMP ho_touch
ho_leap:
 mov.l @(E_VY, r8), r0
 add #5, r0
 mov.l r0, @(E_VY, r8)
 CALL ent_move
 mov.l @(E_Y, r8), r0
 LI GROUND_Y, r1
 cmp/ge r1, r0
 JF ho_touch
 mov.l r1, @(E_Y, r8)
 mov #0, r0
 mov.l r0, @(E_VY, r8)
 mov.l r0, @(E_YF, r8)
 mov #2, r0
 mov.l r0, @(E_ST, r8)
 mov #26, r0
 mov.l r0, @(E_TMR, r8)
 JMP ho_touch
ho_skid:
 mov.l @(E_VX, r8), r0
 mov r0, r1
 shar r1
 shar r1
 shar r1
 sub r1, r0
 mov.l r0, @(E_VX, r8)
 CALL ent_move
 LI SPR_HND0, r0
 mov.l r0, @(E_SPR, r8)
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 tst r0, r0
 bf ho_touch
 mov.l r0, @(E_ST, r8)
ho_touch:
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 mov #12, r6
 mov #18, r7
 CALL player_overlap
 bf ho_ret
 CALL player_hurt
ho_ret:
 LEAVE

! Hauler: lumbers to range (P2), marks Wren's position and lobs a mortar shell onto it.
ai_hauler:
 ENTER
 CALL ai_face
 mov.l @(E_ST, r8), r0
 cmp/eq #1, r0
 JT ha_aim
 cmp/eq #2, r0
 JT ha_cool
 mov.l @(E_P2, r8), r1
 cmp/gt r1, r11
 bf ha_stop
 mov #6, r1
 cmp/pz r10
 bt ha_w1
 neg r1, r1
ha_w1:
 mov.l r1, @(E_VX, r8)
 CALL ent_move
 mov.l @(G_CLOCK, gbr), r0
 shlr2 r0
 shlr2 r0
 and #1, r0
 LI SPR_HAUL0, r1
 add r1, r0
 mov.l r0, @(E_SPR, r8)
 LEAVE
ha_stop:
 LI SPR_HAUL0, r0
 mov.l r0, @(E_SPR, r8)
 CALL ent_onscreen
 bf ha_ret
 mov #1, r0
 mov.l r0, @(E_ST, r8)
 mov #44, r0
 mov.l r0, @(E_TMR, r8)
 mov.l @(G_PX, gbr), r0
 mov.l r0, @(E_P1, r8)
 mov r0, r4
 LI GROUND_Y+4, r5
 mov #FX_TARGET, r6
 CALL fx_spawn
ha_ret:
 LEAVE
ha_aim:
 LI SPR_HAUL_AIM, r0
 mov.l r0, @(E_SPR, r8)
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 tst r0, r0
 bf ha_ret
 ! About 70 frames of flight from the tube: vx = dx * 59/256 sixteenths per frame.
 mov.l @(E_X, r8), r4
 mov.l @(E_P1, r8), r6
 sub r4, r6
 mov #59, r1
 muls.w r1, r6
 sts macl, r6
 .rept 8
 shar r6
 .endr
 mov.l @(E_Y, r8), r5
 add #-50, r5
 mov #-128, r7
 mov #22, r3
 CALL shell_spawn
 SFX SFX_ESHOT
 mov #2, r0
 mov.l r0, @(E_ST, r8)
 mov #100, r0
 mov.l r0, @(E_TMR, r8)
 LEAVE
ha_cool:
 LI SPR_HAUL0, r0
 mov.l r0, @(E_SPR, r8)
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 tst r0, r0
 bf ha_ret2
 mov.l r0, @(E_ST, r8)
ha_ret2:
 LEAVE

! The Foreman: rolls in, then cycles hull-gun volleys (high shots are ducked, low shots
! are jumped), mortar spreads and, once half wrecked, hound releases.
ai_boss:
 ENTER
 mov #1, r0
 mov.l r0, @(E_DIR, r8)
 mov.l r0, @(G_BOSSON, gbr)
 LI SPR_BOSS, r0
 mov.l r0, @(E_SPR, r8)
 mov.l @(E_HP, r8), r0
 cmp/pz r0
 bt bo_hp
 mov #0, r0
bo_hp:
 mov.l r0, @(G_BOSSHP, gbr)
 mov.l @(E_ST, r8), r0
 cmp/eq #BOSS_DYING, r0
 JT bo_dying
 ! The hull itself hurts.
 mov.l @(E_X, r8), r1
 add #-62, r1
 mov.l @(G_PX, gbr), r0
 cmp/gt r1, r0
 bf bo_smoke
 CALL player_hurt
bo_smoke:
 mov.l @(E_HP, r8), r0
 mov #64, r1
 cmp/gt r1, r0
 bt bo_state
 mov.l @(G_CLOCK, gbr), r0
 and #15, r0
 tst r0, r0
 bf bo_state
 mov.l @(E_X, r8), r4
 add #28, r4
 mov.l @(E_Y, r8), r5
 add #-116, r5
 mov #FX_SMOKE, r6
 CALL fx_spawn
bo_state:
 mov.l @(E_ST, r8), r0
 cmp/eq #0, r0
 JT bo_enter
 cmp/eq #2, r0
 JT bo_guns
 cmp/eq #3, r0
 JT bo_mortar
 cmp/eq #4, r0
 JT bo_hounds
 ! 1: idle until the timer runs out, then the next attack of the cycle.
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 cmp/pl r0
 JT bo_ret
 mov.l @(E_P1, r8), r0
 mov r0, r1
 add #1, r1
 mov.l r1, @(E_P1, r8)
 and #3, r0
 LA boss_seq, r1
 mov.b @(r0, r1), r0
 mov.l r0, @(E_ST, r8)
 mov #0, r0
 mov.l r0, @(E_P2, r8)
 mov #1, r0
 mov.l r0, @(E_TMR, r8)
bo_ret:
 LEAVE
bo_enter:
 mov #-16, r0
 mov.l r0, @(E_VX, r8)
 CALL ent_move
 mov #2, r0
 mov.l r0, @(G_SHAKE, gbr)
 mov.l @(G_CAMX, gbr), r0
 LI 250, r1
 add r1, r0
 mov.l @(E_X, r8), r1
 cmp/gt r0, r1
 bt bo_ret
 mov #1, r0
 mov.l r0, @(E_ST, r8)
 mov #50, r0
 mov.l r0, @(E_TMR, r8)
 mov #0, r0
 mov.l r0, @(E_VX, r8)
 LEAVE
bo_guns:
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 cmp/pl r0
 JT bo_ret
 mov.l @(E_P2, r8), r2
 mov.l @(E_P1, r8), r0
 shlr r0
 and #3, r0
 LA boss_pat, r1
 mov.b @(r0, r1), r0
bo_g1:
 tst r2, r2
 bt bo_g2
 shlr r0
 add #-1, r2
 JMP bo_g1
bo_g2:
 mov #-10, r5
 tst #1, r0
 bt bo_g3
 mov #-31, r5
bo_g3:
 mov.l @(E_Y, r8), r0
 add r0, r5
 mov.l @(E_X, r8), r4
 add #-62, r4
 mov #-44, r6
 mov #0, r7
 CALL eshot_spawn
 SFX SFX_ESHOT
 mov.l @(E_P2, r8), r0
 add #1, r0
 mov.l r0, @(E_P2, r8)
 cmp/eq #4, r0
 bt bo_rest
 mov #22, r0
 mov.l r0, @(E_TMR, r8)
 LEAVE
bo_rest:
 mov #1, r0
 mov.l r0, @(E_ST, r8)
 mov #70, r2
 mov.l @(E_HP, r8), r0
 mov #64, r1
 cmp/gt r1, r0
 bt bo_r1
 mov #44, r2
bo_r1:
 mov.l r2, @(E_TMR, r8)
 LEAVE
bo_mortar:
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 cmp/pl r0
 JT bo_ret2
 ! Three shells bracket Wren: left of, on and right of the current position.
 mov.l @(E_P2, r8), r0
 add #-1, r0
 mov #36, r1
 muls.w r1, r0
 sts macl, r1
 mov.l @(G_PX, gbr), r0
 add r0, r1
 mov r1, r10
 mov r1, r4
 LI GROUND_Y+4, r5
 mov #FX_TARGET, r6
 CALL fx_spawn
 mov.l @(E_X, r8), r4
 add #6, r4
 mov r10, r6
 sub r4, r6
 mov #54, r1
 muls.w r1, r6
 sts macl, r6
 .rept 8
 shar r6
 .endr
 mov.l @(E_Y, r8), r5
 add #-112, r5
 mov #-128, r7
 mov #22, r3
 CALL shell_spawn
 SFX SFX_ESHOT
 mov.l @(E_P2, r8), r0
 add #1, r0
 mov.l r0, @(E_P2, r8)
 cmp/eq #3, r0
 JT bo_rest
 mov #24, r0
 mov.l r0, @(E_TMR, r8)
bo_ret2:
 LEAVE
bo_hounds:
 mov.l @(E_HP, r8), r0
 mov #64, r1
 cmp/gt r1, r0
 bf bo_h1
 mov #3, r0
 mov.l r0, @(E_ST, r8)
 LEAVE
bo_h1:
 mov #2, r10
bo_h2:
 LI ENT_ENEMY, r1
 mov #8, r2
 CALL ent_alloc
 tst r0, r0
 bt bo_h3
 mov #EN_HOUND, r1
 mov.l r1, @(E_TYPE, r0)
 mov #1, r1
 mov.l r1, @(E_HP, r0)
 LI GROUND_Y, r1
 mov.l r1, @(E_Y, r0)
 mov.l @(E_X, r8), r1
 add #-70, r1
 mov r10, r2
 shll2 r2
 shll2 r2
 shll r2
 sub r2, r1
 mov.l r1, @(E_X, r0)
bo_h3:
 dt r10
 bf bo_h2
 JMP bo_rest
bo_dying:
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 tst r0, r0
 bt bo_dead
 and #7, r0
 tst r0, r0
 bf bo_ret3
 CALL rng
 mov r0, r2
 and #127, r0
 add #-64, r0
 mov.l @(E_X, r8), r4
 add r0, r4
 mov r2, r0
 shlr8 r0
 and #63, r0
 neg r0, r0
 add #-24, r0
 mov.l @(E_Y, r8), r5
 add r0, r5
 mov #FX_EXPLO, r6
 CALL fx_spawn
 SFX SFX_BOOM
 mov #4, r0
 mov.l r0, @(G_SHAKE, gbr)
bo_ret3:
 LEAVE
bo_dead:
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 add #-60, r5
 mov #FX_BIG, r6
 CALL fx_spawn
 mov.l @(E_X, r8), r4
 add #-30, r4
 mov.l @(E_Y, r8), r5
 add #-30, r5
 mov #FX_BIG, r6
 CALL fx_spawn
 SFX SFX_BIG
 mov #12, r0
 mov.l r0, @(G_SHAKE, gbr)
 mov #0, r0
 mov.l r0, @(E_TYPE, r8)
 mov.l r0, @(G_BOSSHP, gbr)
 mov.l r0, @(G_BOSSON, gbr)
 LEAVE

! enemy_kill: r8 = enemy. Explosion, pickup drop, slot freed. Clobbers r0-r7.
enemy_kill:
 ENTER
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 add #-16, r5
 mov #FX_EXPLO, r6
 mov.l @(E_TYPE, r8), r0
 cmp/eq #EN_HAULER, r0
 bf ek_fx
 mov #FX_BIG, r6
 add #-10, r5
ek_fx:
 CALL fx_spawn
 SFX SFX_BOOM
 mov.l @(E_ATTR, r8), r0
 shlr16 r0
 tst r0, r0
 bt ek_free
 mov r0, r6
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 add #-20, r5
 CALL pickup_spawn
ek_free:
 mov #0, r0
 mov.l r0, @(E_TYPE, r8)
 LEAVE

! enemy_damage: r8 = enemy, r4 = damage. Clobbers r0-r7.
enemy_damage:
 ENTER
 mov.l @(E_HP, r8), r0
 sub r4, r0
 mov.l r0, @(E_HP, r8)
 mov #5, r1
 mov.l r1, @(E_FLS, r8)
 cmp/pl r0
 bt ed_done
 mov.l @(E_TYPE, r8), r0
 cmp/eq #EN_BOSS, r0
 bt ed_boss
 CALL enemy_kill
 LEAVE
ed_boss:
 mov.l @(E_ST, r8), r0
 cmp/eq #BOSS_DYING, r0
 bt ed_done
 mov #BOSS_DYING, r0
 mov.l r0, @(E_ST, r8)
 LI 150, r0
 mov.l r0, @(E_TMR, r8)
ed_done:
 LEAVE

! ------------------------------ projectiles --------------------------------
pshots_update:
 ENTER
 LI ENT_PSHOT, r8
 mov #8, r9
ps_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 JT ps_next
 cmp/eq #2, r0
 bf ps_move
 mov.l @(E_VY, r8), r0
 add #5, r0
 mov.l r0, @(E_VY, r8)
 mov.l @(G_CLOCK, gbr), r0
 shlr2 r0
 and #1, r0
 LI SPR_GREN0, r1
 add r1, r0
 mov.l r0, @(E_SPR, r8)
ps_move:
 CALL ent_move
 CALL ent_gone
 JT ps_free
 mov.l @(E_Y, r8), r2
 mov #8, r1
 cmp/ge r1, r2
 JF ps_free
 LI GROUND_Y+6, r1
 cmp/ge r1, r2
 bf ps_hit
 mov.l @(E_TYPE, r8), r0
 cmp/eq #2, r0
 JT ps_boom
 mov.l @(E_X, r8), r4
 mov r2, r5
 mov #FX_SPARK, r6
 CALL fx_spawn
 JMP ps_free
ps_hit:
 LI ENT_ENEMY, r10
 mov #8, r11
ps_en:
 mov.l @(E_TYPE, r10), r0
 tst r0, r0
 bt ps_ennext
 shll2 r0
 LA enemy_box, r1
 add r0, r1
 mov.w @r1, r0
 mov r0, r2
 mov.w @(2, r1), r0
 mov r0, r3
 mov.l @(E_X, r8), r0
 mov.l @(E_X, r10), r1
 sub r1, r0
 add r2, r0
 shll r2
 cmp/hs r2, r0
 bt ps_ennext
 mov.l @(E_Y, r10), r0
 mov.l @(E_Y, r8), r1
 sub r1, r0
 cmp/hs r3, r0
 bt ps_ennext
 mov.l @(E_TYPE, r8), r0
 cmp/eq #2, r0
 JT ps_boom
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 mov #FX_SPARK, r6
 CALL fx_spawn
 SFX SFX_HIT
 PUSH r8
 mov.l @(E_HP, r8), r4
 mov r10, r8
 CALL enemy_damage
 POP r8
 JMP ps_free
ps_ennext:
 add #64, r10
 dt r11
 JF ps_en
 JMP ps_next
ps_boom:
 CALL grenade_blast
ps_free:
 mov #0, r0
 mov.l r0, @(E_TYPE, r8)
ps_next:
 add #64, r8
 dt r9
 JF ps_lp
 LEAVE

! grenade_blast: r8 = grenade. Five damage to every machine in reach.
grenade_blast:
 ENTER
 PUSH r10
 PUSH r11
 PUSH r12
 mov r8, r12
 mov.l @(E_X, r12), r4
 mov.l @(E_Y, r12), r5
 add #-8, r5
 mov #FX_BIG, r6
 CALL fx_spawn
 SFX SFX_BIG
 mov #6, r0
 mov.l r0, @(G_SHAKE, gbr)
 LI ENT_ENEMY, r10
 mov #8, r11
gb_lp:
 mov.l @(E_TYPE, r10), r0
 tst r0, r0
 bt gb_next
 shll2 r0
 LA enemy_box, r1
 add r0, r1
 mov.w @r1, r0
 mov r0, r2
 add #30, r2
 mov.l @(E_X, r12), r0
 mov.l @(E_X, r10), r1
 sub r1, r0
 add r2, r0
 shll r2
 cmp/hs r2, r0
 bt gb_next
 mov.l @(E_Y, r10), r0
 mov.l @(E_Y, r12), r1
 sub r1, r0
 add #60, r0
 mov #120, r1
 cmp/hs r1, r0
 bt gb_next
 mov r10, r8
 mov #5, r4
 CALL enemy_damage
gb_next:
 add #64, r10
 dt r11
 JF gb_lp
 mov r12, r8
 POP r12
 POP r11
 POP r10
 LEAVE

eshots_update:
 ENTER
 LI ENT_ESHOT, r8
 mov #10, r9
eo_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 JT eo_next
 cmp/eq #2, r0
 bt eo_shell
 mov.l @(G_CLOCK, gbr), r0
 shlr2 r0
 and #1, r0
 LI SPR_EB0, r1
 add r1, r0
 mov.l r0, @(E_SPR, r8)
 CALL ent_move
 CALL ent_gone
 JT eo_free
 mov.l @(E_Y, r8), r5
 LI GROUND_Y+8, r1
 cmp/ge r1, r5
 JT eo_free
 mov.l @(E_X, r8), r4
 add #2, r5
 mov #2, r6
 mov #5, r7
 CALL player_overlap
 JF eo_next
 CALL player_hurt
 JMP eo_free
eo_shell:
 mov.l @(E_VY, r8), r0
 mov.l @(E_P1, r8), r1
 add r1, r0
 mov.l r0, @(E_VY, r8)
 CALL ent_move
 mov.l @(E_Y, r8), r5
 LI GROUND_Y, r1
 cmp/ge r1, r5
 bt eo_blast
 mov.l @(E_X, r8), r4
 add #4, r5
 mov #4, r6
 mov #8, r7
 CALL player_overlap
 JF eo_next
eo_blast:
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 add #-6, r5
 mov #FX_EXPLO, r6
 CALL fx_spawn
 SFX SFX_BOOM
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 add #2, r5
 mov.l @(E_HP, r8), r6
 mov #20, r7
 CALL player_overlap
 bf eo_free
 CALL player_hurt
eo_free:
 mov #0, r0
 mov.l r0, @(E_TYPE, r8)
eo_next:
 add #64, r8
 dt r9
 JF eo_lp
 LEAVE

! Effects play a short sprite strip from fx_tab and then free themselves.
fx_update:
 LI ENT_FX, r8
 mov #12, r9
fx_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 bt fx_next
 shll2 r0
 shll2 r0
 LA fx_tab, r1
 add r0, r1
 mov.l @(E_TMR, r8), r2
 mov r2, r3
 add #1, r3
 mov.l r3, @(E_TMR, r8)
 mov.w @(10, r1), r0
 tst r0, r0
 bt fx_still
 mov r2, r0
 tst #1, r0
 bt fx_still
 mov.l @(E_Y, r8), r0
 add #-1, r0
 mov.l r0, @(E_Y, r8)
fx_still:
 mov.w @(4, r1), r0
fx_sh:
 tst r0, r0
 bt fx_shd
 shlr r2
 add #-1, r0
 JMP fx_sh
fx_shd:
 mov.w @(2, r1), r0
 cmp/ge r0, r2
 bt fx_end
 mov.w @(8, r1), r0
 and r0, r2
 mov.w @r1, r0
 add r2, r0
 mov.l r0, @(E_SPR, r8)
 mov.w @(6, r1), r0
 mov.l r0, @(E_ATTR, r8)
 JMP fx_next
fx_end:
 mov #0, r0
 mov.l r0, @(E_TYPE, r8)
fx_next:
 add #64, r8
 dt r9
 JF fx_lp
 RET

pickups_update:
 ENTER
 LI ENT_PICK, r8
 mov #2, r9
pi_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 JT pi_next
 mov.l @(E_Y, r8), r1
 LI GROUND_Y, r2
 cmp/ge r2, r1
 bt pi_rest
 mov.l @(E_VY, r8), r0
 add #4, r0
 mov.l r0, @(E_VY, r8)
 FCALL ent_move
 mov.l @(E_Y, r8), r1
 LI GROUND_Y, r2
 cmp/ge r2, r1
 bf pi_rest
 mov.l r2, @(E_Y, r8)
pi_rest:
 mov.l @(E_TMR, r8), r0
 add #-1, r0
 mov.l r0, @(E_TMR, r8)
 tst r0, r0
 JT pi_free
 ! Blink through the last two seconds.
 mov r0, r2
 LI SPR_PK_R-1, r1
 mov.l @(E_TYPE, r8), r0
 add r0, r1
 mov #120, r0
 cmp/gt r0, r2
 bt pi_show
 mov r2, r0
 tst #4, r0
 bt pi_show
 mov #0, r1
pi_show:
 mov.l r1, @(E_SPR, r8)
 mov.l @(E_X, r8), r4
 mov.l @(E_Y, r8), r5
 mov #9, r6
 mov #18, r7
 CALL player_overlap
 JF pi_next
 mov.l @(E_TYPE, r8), r0
 cmp/eq #1, r0
 bf pi_k2
 mov.l r0, @(G_PWEAP, gbr)
 LI 150, r0
 mov.l r0, @(G_PAMMO, gbr)
 JMP pi_got
pi_k2:
 cmp/eq #2, r0
 bf pi_k3
 GET G_PGREN
 add #5, r0
 mov #20, r1
 cmp/gt r1, r0
 bf pi_g1
 mov r1, r0
pi_g1:
 mov.l r0, @(G_PGREN, gbr)
 JMP pi_got
pi_k3:
 GET G_HEALTH
 cmp/eq #3, r0
 bt pi_got
 add #1, r0
 mov.l r0, @(G_HEALTH, gbr)
pi_got:
 SFX SFX_PICK
pi_free:
 mov #0, r0
 mov.l r0, @(E_TYPE, r8)
pi_next:
 add #64, r8
 dt r9
 JF pi_lp
 LEAVE

! Lightning on a slow clock, a blinking crane beacon in CRAM, and the shake timer.
ambience_update:
 DECG G_FLASH
 DECG G_SHAKE
 GET G_CLOCK, r2
 LI 511, r1
 and r2, r1
 LI 300, r0
 cmp/eq r0, r1
 bf am_beacon
 mov #7, r0
 mov.l r0, @(G_FLASH, gbr)
 SFX SFX_THUNDER
am_beacon:
 mov r2, r0
 and #31, r0
 tst r0, r0
 bf am_done
 LI RV_BEACON_ON, r1
 mov r2, r0
 tst #32, r0
 bt am_set
 LI RV_BEACON_OFF, r1
am_set:
 LI VDP2_CRAM+RV_BEACON*2, r2
 mov.w r1, @r2
am_done:
 RET

! ---------------------------------- HUD ------------------------------------
! hud_num2: r4 = 0..99, r1 = map cell. Writes two digit tiles. Clobbers r0, r2, r3.
hud_num2:
 LI DIV_SR, r2
 mov #10, r0
 mov.l r0, @r2
 mov.l r4, @(4, r2)
 mov.l @(4, r2), r0
 mov.l @(16, r2), r3
 LI T_DIGIT0, r2
 add r2, r0
 mov.w r0, @r1
 add r2, r3
 mov r3, r0
 mov.w r0, @(2, r1)
 RET

update_hud:
 ENTER
 ! Life pips.
 LI HUD_MAP+(64+7)*2, r1
 GET G_HEALTH, r2
 mov #0, r3
uh_pip:
 LI T_EMPTY, r0
 cmp/gt r3, r2
 bf uh_pip1
 LI T_LIFE, r0
uh_pip1:
 mov.w r0, @r1
 add #2, r1
 add #1, r3
 mov r3, r0
 cmp/eq #3, r0
 bf uh_pip
 ! Grenades and zone.
 GET G_PGREN, r4
 LI HUD_MAP+(64+15)*2, r1
 CALL hud_num2
 GET G_POINTS, r4
 LI HUD_MAP+(64+32)*2, r1
 CALL hud_num2
 ! Repeater rounds, or dashes for the endless rivet gun.
 LI HUD_MAP+(64+22)*2, r1
 GET G_PWEAP
 tst r0, r0
 bf uh_ammo
 LI T_DASH, r0
 mov.w r0, @r1
 mov.w r0, @(2, r1)
 mov.w r0, @(4, r1)
 JMP uh_boss
uh_ammo:
 GET G_PAMMO, r4
 LI T_DIGIT0, r5
 mov #100, r2
 cmp/ge r2, r4
 bf uh_a1
 sub r2, r4
 add #1, r5
uh_a1:
 mov r5, r0
 mov.w r0, @r1
 add #2, r1
 CALL hud_num2
uh_boss:
 ! Foreman gauge: sixteen cells of four steps (half a hit point per step).
 LI HUD_MAP+(64*4+5)*2, r1
 GET G_BOSSON
 tst r0, r0
 bf uh_b1
 mov #25, r2
uh_b0:
 mov.w r0, @r1
 add #2, r1
 dt r2
 bf uh_b0
 JMP uh_banner
uh_b1:
 LI T_BOSSNAME, r0
 mov #7, r2
uh_b2:
 mov.w r0, @r1
 add #1, r0
 add #2, r1
 dt r2
 bf uh_b2
 add #2, r1
 GET G_BOSSHP, r4
 shlr r4
 mov #16, r2
uh_b3:
 mov r4, r0
 cmp/pz r0
 bt uh_b4
 mov #0, r0
uh_b4:
 mov #4, r3
 cmp/gt r3, r0
 bf uh_b5
 mov r3, r0
uh_b5:
 LI T_HP0, r3
 add r3, r0
 mov.w r0, @r1
 add #2, r1
 add #-4, r4
 dt r2
 bf uh_b3
uh_banner:
 LI HUD_MAP+(64*12+18)*2, r1
 mov #0, r4
 GET G_RESULT
 tst r0, r0
 bt uh_bw
 LI T_WIN, r4
 cmp/eq #1, r0
 bt uh_bw
 LI T_END, r4
uh_bw:
 mov #4, r2
uh_bl:
 mov r4, r0
 mov.w r0, @r1
 tst r4, r4
 bt uh_bn
 add #1, r4
uh_bn:
 add #2, r1
 dt r2
 bf uh_bl
 LEAVE

! scan_nearest: r8 = first slot, r9 = count. Returns the entity nearest Wren:
! r4 = screen x (0 = none), r5 = y, r6 = type. Clobbers r0, r1, r7-r9.
scan_nearest:
 mov #0, r4
 mov #0, r5
 mov #0, r6
 LI 0x7fff, r7
sn_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 bt sn_next
 mov.l @(G_PX, gbr), r0
 mov.l @(E_X, r8), r1
 sub r1, r0
 cmp/pz r0
 bt sn_abs
 neg r0, r0
sn_abs:
 cmp/gt r0, r7
 bf sn_next
 mov r0, r7
 mov.l @(G_CAMX, gbr), r0
 mov r1, r4
 sub r0, r4
 cmp/pl r4
 bt sn_pos
 mov #1, r4
sn_pos:
 mov.l @(E_Y, r8), r5
 mov.l @(E_TYPE, r8), r6
sn_next:
 add #64, r8
 dt r9
 bf sn_lp
 RET

! Telemetry mirrors the other titles (clock, score, result, position, lives, nearest
! target and hazard) and adds what a controller needs; then the sound mailbox.
push_telemetry:
 ENTER
 LI BACKUP_TELEM, r10
 GET G_CLOCK
 mov.w r0, @r10
 GET G_POINTS
 mov.w r0, @(6, r10)
 GET G_RESULT
 mov.w r0, @(8, r10)
 GET G_PX
 mov.w r0, @(16, r10)
 GET G_PY
 mov.w r0, @(18, r10)
 GET G_HEALTH
 mov.w r0, @(26, r10)
 add #64, r10
 LI ENT_ENEMY, r8
 mov #8, r9
 CALL scan_nearest
 mov r4, r0
 mov.w r0, @r10
 mov r5, r0
 mov.w r0, @(2, r10)
 mov r6, r0
 mov.w r0, @(4, r10)
 GET G_NENEMY
 mov.w r0, @(6, r10)
 LI ENT_ESHOT, r8
 mov #10, r9
 CALL scan_nearest
 mov r4, r0
 mov.w r0, @(8, r10)
 mov r5, r0
 mov.w r0, @(10, r10)
 mov r6, r0
 mov.w r0, @(12, r10)
 GET G_CAMX
 mov.w r0, @(14, r10)
 GET G_PGND
 mov.w r0, @(16, r10)
 GET G_PWEAP
 mov.w r0, @(18, r10)
 GET G_PGREN
 mov.w r0, @(20, r10)
 GET G_ZONE
 mov.w r0, @(22, r10)
 GET G_BOSSHP
 mov.w r0, @(24, r10)
 GET G_GOFLAG
 mov.w r0, @(26, r10)
 LI SND_MBOX, r1
 GET G_SFX
 tst r0, r0
 bt pt_clock
 mov.w r0, @(2, r1)
 mov #0, r0
 mov.l r0, @(G_SFX, gbr)
pt_clock:
 GET G_CLOCK
 mov.w r0, @r1
 LEAVE

! ================================ SLAVE SH-2 ===============================
! r14 walks the command list, r13 is the camera and r12 the frame clock.
slave_entry:
 LI ST_BASE, r0
 ldc r0, gbr
sl_wait:
 mov.l @(G_GO, gbr), r0
 tst r0, r0
 bt sl_wait
 FCALL build_list
 mov #0, r0
 mov.l r0, @(G_GO, gbr)
 JMP sl_wait

! emit_spr: r4 = sprite, r5 = screen x, r6 = screen y of its anchor,
! r7 = flags (1 mirror, 2 flip, 4 half-transparent, 8 white flash).
! Appends one normal-sprite command. Clobbers r0-r3.
emit_spr:
 mov r4, r2
 shll2 r2
 shll2 r2
 mov.l emit_tab, r0
 add r0, r2
 mov r7, r0
 tst #1, r0
 bt em_x1
 mov.w @(10, r2), r0
 JMP em_x2
em_x1:
 mov.w @(6, r2), r0
em_x2:
 mov r5, r3
 sub r0, r3
 mov.w emit_320, r1
 cmp/ge r1, r3
 bt em_skip
 mov #-128, r1
 cmp/ge r1, r3
 bf em_skip
 mov r3, r0
 mov.w r0, @(12, r14)
 mov.w @(8, r2), r0
 mov r6, r1
 sub r0, r1
 mov r1, r0
 mov.w r0, @(14, r14)
 mov.w @r2, r0
 mov.w r0, @(8, r14)
 mov.w @(2, r2), r0
 mov.w r0, @(10, r14)
 mov.w @(4, r2), r0
 mov.w r0, @(6, r14)
 mov r7, r0
 and #3, r0
 shll2 r0
 shll2 r0
 mov.w r0, @r14
 mov #8, r1
 mov r7, r0
 tst #4, r0
 bt em_m1
 add #3, r1
em_m1:
 tst #8, r0
 bt em_m2
 add #4, r1
 mov.w emit_grda, r0
 mov.w r0, @(28, r14)
em_m2:
 mov r1, r0
 mov.w r0, @(4, r14)
 add #32, r14
em_skip:
 RET
.balign 4
emit_tab: .long WRAM_SCRATCH+A_SPRTAB
emit_320: .word 320
emit_grda: .word 0x0400

! emit_big: same arguments; a scaled-sprite command at twice the size, centred on the anchor.
emit_big:
 mov r4, r2
 shll2 r2
 shll2 r2
 mov.l emit_tab2, r0
 add r0, r2
 mov.w @(2, r2), r0
 mov r0, r1
 extu.b r1, r1
 shlr8 r0
 and #63, r0
 shll2 r0
 shll r0
 mov r0, r3
 mov r5, r0
 sub r3, r0
 mov.w r0, @(12, r14)
 mov r5, r0
 add r3, r0
 add #-1, r0
 mov.w r0, @(20, r14)
 mov r6, r0
 sub r1, r0
 mov.w r0, @(14, r14)
 mov r6, r0
 add r1, r0
 add #-1, r0
 mov.w r0, @(22, r14)
 mov.w @r2, r0
 mov.w r0, @(8, r14)
 mov.w @(2, r2), r0
 mov.w r0, @(10, r14)
 mov.w @(4, r2), r0
 mov.w r0, @(6, r14)
 mov #1, r0
 mov.w r0, @r14
 mov #8, r1
 mov r7, r0
 tst #4, r0
 bt eb_m1
 add #3, r1
eb_m1:
 mov r1, r0
 mov.w r0, @(4, r14)
 add #32, r14
 RET
.balign 4
emit_tab2: .long WRAM_SCRATCH+A_SPRTAB

! draw_ents: r8 = first slot, r9 = count. Draws every live entity that has a sprite.
draw_ents:
 ENTER
de_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 bt de_next
 mov.l @(E_SPR, r8), r4
 tst r4, r4
 bt de_next
 mov.l @(E_X, r8), r5
 sub r13, r5
 mov.l @(E_Y, r8), r6
 mov.l @(E_DIR, r8), r7
 mov.l @(E_FLS, r8), r0
 tst r0, r0
 bt de_a1
 add #8, r7
de_a1:
 mov.l @(E_ATTR, r8), r0
 tst #AT_HALF, r0
 bt de_a2
 add #4, r7
de_a2:
 tst #AT_BIG, r0
 bt de_norm
 CALL emit_big
 JMP de_next
de_norm:
 CALL emit_spr
de_next:
 add #64, r8
 dt r9
 bf de_lp
 LEAVE

! draw_shadows: r8 = first slot, r9 = count. A half-transparent blob on the deck under each walker.
draw_shadows:
 ENTER
ds_lp:
 mov.l @(E_TYPE, r8), r0
 tst r0, r0
 bt ds_next
 cmp/eq #EN_BOSS, r0
 bt ds_next
 LI SPR_SHADOW, r4
 cmp/eq #EN_HAULER, r0
 bf ds_small
 LI SPR_SHADOW_L, r4
ds_small:
 mov.l @(E_X, r8), r5
 sub r13, r5
 LI GROUND_Y+2, r6
 mov #4, r7
 CALL emit_spr
ds_next:
 add #64, r8
 dt r9
 bf ds_lp
 LEAVE

build_list:
 ENTER
 LI V1_DMA_BUF, r14
 GET G_CAMX, r13
 GET G_CLOCK, r12
 ! System clip, then local coordinates carrying the screen shake.
 mov #9, r0
 mov.w r0, @r14
 LI 319, r0
 mov.w r0, @(20, r14)
 LI 223, r0
 mov.w r0, @(22, r14)
 add #32, r14
 mov #10, r0
 mov.w r0, @r14
 mov #0, r1
 GET G_SHAKE
 tst r0, r0
 bt bl_sh1
 mov #2, r1
 tst #1, r0
 bt bl_sh1
 mov #-2, r1
bl_sh1:
 mov r1, r0
 mov.w r0, @(12, r14)
 mov #0, r0
 mov.w r0, @(14, r14)
 add #32, r14
 ! Lightning: a half-transparent sheet under everything, in two quick pulses.
 GET G_FLASH
 tst r0, r0
 bt bl_noflash
 add #1, r0
 tst #2, r0
 bt bl_noflash
 mov #4, r0
 mov.w r0, @r14
 mov #3, r0
 mov.w r0, @(4, r14)
 LI 0xffde, r0
 mov.w r0, @(6, r14)
 mov #0, r0
 mov.w r0, @(12, r14)
 mov.w r0, @(24, r14)
 mov #24, r0
 mov.w r0, @(14, r14)
 mov.w r0, @(18, r14)
 LI 319, r0
 mov.w r0, @(16, r14)
 mov.w r0, @(20, r14)
 LI 223, r0
 mov.w r0, @(22, r14)
 mov.w r0, @(26, r14)
 add #32, r14
bl_noflash:
 ! Three clouds drifting on the wind at an eighth of the camera speed.
 mov #0, r10
bl_cloud:
 mov r10, r0
 LI 170, r1
 mulu.w r1, r0
 sts macl, r5
 mov r13, r0
 shlr2 r0
 shlr r0
 sub r0, r5
 mov r12, r0
 shlr2 r0
 shlr2 r0
 sub r0, r5
 LI 511, r0
 and r0, r5
 add #-96, r5
 mov r10, r0
 mov #19, r1
 mulu.w r1, r0
 sts macl, r6
 add #46, r6
 mov r10, r0
 and #1, r0
 LI SPR_CLOUD0, r4
 add r0, r4
 mov #4, r7
 CALL emit_spr
 add #1, r10
 mov r10, r0
 cmp/eq #3, r0
 bf bl_cloud
 ! Scenery behind the action: hooks, lamps, signs, cargo and the platforms themselves.
 LA scenery, r8
bl_scn:
 mov.w @r8, r0
 tst r0, r0
 bt bl_scnd
 mov r0, r4
 mov.w @(2, r8), r0
 mov r0, r5
 sub r13, r5
 mov.w @(4, r8), r0
 mov r0, r6
 mov #0, r7
 CALL emit_spr
 add #8, r8
 JMP bl_scn
bl_scnd:
 ! Shadows first so that the figures stand on them.
 LI ENT_ENEMY, r8
 mov #8, r9
 CALL draw_shadows
 GET G_PX, r5
 sub r13, r5
 LI GROUND_Y+2, r6
 GET G_PGND
 tst r0, r0
 bt bl_psh
 GET G_PY, r6
 add #2, r6
bl_psh:
 LI SPR_SHADOW, r4
 mov #4, r7
 CALL emit_spr
 LI ENT_PICK, r8
 mov #2, r9
 CALL draw_ents
 LI ENT_ENEMY, r8
 mov #8, r9
 CALL draw_ents
 ! The Foreman's furnace breathes through its grille.
 GET G_BOSSON
 tst r0, r0
 bt bl_player
 mov r12, r0
 tst #8, r0
 bt bl_player
 LI ENT_ENEMY, r8
 mov #8, r9
bl_core:
 mov.l @(E_TYPE, r8), r0
 cmp/eq #EN_BOSS, r0
 bf bl_coren
 mov.l @(E_X, r8), r5
 sub r13, r5
 add #-19, r5
 mov.l @(E_Y, r8), r6
 add #-63, r6
 LI SPR_GLOW, r4
 mov #4, r7
 CALL emit_spr
bl_coren:
 add #64, r8
 dt r9
 bf bl_core
bl_player:
 ! Wren: legs, then the torso seated on the hip of that leg frame, then the muzzle flash.
 GET G_PINV
 tst #2, r0
 JF bl_shots
 GET G_LEGSPR, r4
 mov r4, r11
 GET G_PX, r5
 sub r13, r5
 mov r5, r10
 GET G_PY, r6
 GET G_PDIR, r7
 CALL emit_spr
 GET G_TORSPR, r4
 tst r4, r4
 JT bl_shots
 mov r11, r2
 shll2 r2
 shll2 r2
 LI WRAM_SCRATCH+A_SPRTAB, r0
 add r0, r2
 mov.w @(12, r2), r0
 GET G_PY, r6
 sub r0, r6
 mov r6, r11
 mov r10, r5
 GET G_PDIR, r7
 CALL emit_spr
 GET G_PSHOOT
 mov #3, r1
 cmp/ge r1, r0
 JF bl_shots
 GET G_PAIM
 tst r0, r0
 JF bl_shots
 mov r10, r5
 mov #19, r1
 GET G_PDIR, r7
 tst r7, r7
 bt bl_mz1
 neg r1, r1
bl_mz1:
 add r1, r5
 mov r11, r6
 add #-8, r6
 mov r12, r0
 and #1, r0
 LI SPR_MUZ0, r4
 add r0, r4
 CALL emit_spr
bl_shots:
 LI ENT_PSHOT, r8
 mov #18, r9
 CALL draw_ents
 LI ENT_FX, r8
 mov #12, r9
 CALL draw_ents
 ! Foreground hardware slides past at one and a half times the lane speed.
 LA foreground, r8
bl_fg:
 mov.w @r8, r0
 tst r0, r0
 bt bl_fgd
 mov r0, r4
 mov.w @(2, r8), r0
 sub r13, r0
 LI 160, r1
 sub r1, r0
 mov r0, r5
 shar r0
 add r0, r5
 add r1, r5
 LI 223, r6
 mov #0, r7
 CALL emit_spr
 add #4, r8
 JMP bl_fg
bl_fgd:
 ! Rain: fourteen slanted half-transparent streaks.
 mov #14, r9
 mov #0, r10
 mov #0, r11
bl_rain:
 mov r12, r0
 shll r0
 add r12, r0
 mov r10, r5
 sub r0, r5
 sub r13, r5
 LI 511, r0
 and r0, r5
 add #-96, r5
 mov r12, r0
 shll2 r0
 shll r0
 sub r12, r0
 add r11, r0
 extu.b r0, r6
 add #-16, r6
 mov #6, r0
 mov.w r0, @r14
 mov #3, r0
 mov.w r0, @(4, r14)
 LI 0xe310, r0
 mov.w r0, @(6, r14)
 mov r5, r0
 mov.w r0, @(12, r14)
 add #-3, r0
 mov.w r0, @(16, r14)
 mov r6, r0
 mov.w r0, @(14, r14)
 add #9, r0
 mov.w r0, @(18, r14)
 add #32, r14
 add #61, r10
 add #37, r11
 dt r9
 bf bl_rain
 ! GO prompt.
 GET G_GOFLAG
 tst r0, r0
 bt bl_end
 mov r12, r0
 tst #16, r0
 bt bl_end
 LI SPR_GO, r4
 LI 286, r5
 mov #96, r6
 mov #0, r7
 CALL emit_spr
bl_end:
 LI 0x8000, r0
 mov.w r0, @r14
 add #32, r14
 LI V1_DMA_BUF, r0
 sub r0, r14
 PUT r14, G_LISTLEN
 LEAVE

! ================================== DATA ===================================
.balign 4
load_jobs:
 RV_LOAD_JOBS
! VDP2 register offset / value pairs.
video_regs:
 .word 0x00, 0x8000, 0x20, 0x0013, 0x28, 0x1000, 0x30, 0x0001, 0x32, 0x0080
 .word 0x40, 0x0005, 0x44, 0x000b, 0x70, 0, 0x74, 0, 0x80, 0, 0x84, 0
 .word 0xac, 0x8000, 0xae, 0, 0xb4, 0, 0xb6, 0x7000, 0x100, 0x0040, -1
! Camera locks: clearing zone N lets the camera run on to lock N+1.
zone_lock:
 .word 96, 400, 700, 1000, 1300, 1600, 1900, 2200, 2500, 2800, 3100, 3400
enemy_hp:
 .word 0, 2, 2, 1, 12, 128
! Hit boxes: half width, height above the feet.
enemy_box:
 .word 0, 0, 9, 36, 14, 20, 14, 20, 20, 54, 52, 112
! Effects: first sprite, frames, ticks-per-frame shift, attributes, frame mask, drift up.
fx_tab:
 .word 0, 0, 0, 0, 0, 0, 0, 0
 .word SPR_EX0, 6, 2, 0, 7, 0, 0, 0
 .word SPR_SPK0, 3, 1, 0, 3, 0, 0, 0
 .word SPR_EX0, 6, 2, AT_BIG, 7, 0, 0, 0
 .word SPR_SMK0, 3, 3, AT_HALF, 3, 1, 0, 0
 .word SPR_TGT0, 29, 2, 0, 1, 0, 0, 0
boss_seq: .byte 2, 3, 2, 4
boss_pat: .byte 0b0101, 0b0011, 0b1010, 0b0110
.balign 2
! Platforms Wren can land on: left, right, top, spare.
plat_table:
 .word 557, 643, 149, 0
 .word 872, 928, 141, 0
 .word 1457, 1543, 149, 0
 .word 1992, 2048, 141, 0
 .word 2087, 2173, 149, 0
 .word 2657, 2743, 149, 0
 .word 2972, 3028, 141, 0
 .word 3207, 3293, 149, 0
 .word 0x7fff
! Scenery, back to front: sprite, world x, y, spare.
scenery:
 .word SPR_HOOK, 1010, 104, 0
 .word SPR_HOOK, 2260, 92, 0
 .word SPR_HOOK, 3500, 100, 0
 .word SPR_LAMP, 180, 186, 0
 .word SPR_LAMP, 770, 186, 0
 .word SPR_LAMP, 1390, 186, 0
 .word SPR_LAMP, 1990, 186, 0
 .word SPR_LAMP, 2590, 186, 0
 .word SPR_LAMP, 3180, 186, 0
 .word SPR_LAMP, 3560, 186, 0
 .word SPR_SIGN, 470, 187, 0
 .word SPR_SIGN, 1710, 187, 0
 .word SPR_SIGN, 2910, 187, 0
 .word SPR_BARRELS, 330, 187, 0
 .word SPR_BARRELS, 1130, 187, 0
 .word SPR_BARRELS, 2370, 187, 0
 .word SPR_CRATES, 1250, 187, 0
 .word SPR_CRATES, 1810, 187, 0
 .word SPR_CRATES, 3340, 187, 0
 .word SPR_CONTAINER, 600, GROUND_Y, 0
 .word SPR_SCAFFOLD, 900, GROUND_Y, 0
 .word SPR_CONTAINER, 1500, GROUND_Y, 0
 .word SPR_SCAFFOLD, 2020, GROUND_Y, 0
 .word SPR_CONTAINER, 2130, GROUND_Y, 0
 .word SPR_CONTAINER, 2700, GROUND_Y, 0
 .word SPR_SCAFFOLD, 3000, GROUND_Y, 0
 .word SPR_CONTAINER, 3250, GROUND_Y, 0
 .word 0
! Foreground: sprite, world x at the front edge of the deck.
foreground:
 .word SPR_BOLLARD, 250
 .word SPR_CHAIN, 640
 .word SPR_BOLLARD, 990
 .word SPR_CHAIN, 1420
 .word SPR_BOLLARD, 1660
 .word SPR_DRUM, 1960
 .word SPR_BOLLARD, 2310
 .word SPR_CHAIN, 2720
 .word SPR_BOLLARD, 3060
 .word SPR_CHAIN, 3460
 .word 0
! Level script: camera trigger, delay since the previous record, type, x offset from
! the camera, y, two parameters and a pickup to drop. Records up to a lock belong to
! that zone. Scrapper: P1 sentry flag, P2 stand-off. Gull: P1 hover offset, P2 height.
level_script:
 ! Zone 1: the gate.
 SPAWN 0, 30, EN_SCRAP, 340, GROUND_Y, 0, 120
 SPAWN 0, 90, EN_SCRAP, 340, GROUND_Y, 0, 160
 SPAWN 0, 0, SC_WAIT, 0, 0
 SPAWN 0, 30, EN_SCRAP, 340, GROUND_Y, 0, 130
 ! Zone 2: gulls over the first container.
 SPAWN 180, 0, EN_GULL, 340, 60, 30, 84
 SPAWN 300, 0, EN_SCRAP, 340, GROUND_Y, 0, 140
 SPAWN 400, 20, EN_GULL, 340, 50, -30, 96
 SPAWN 400, 90, EN_GULL, -30, 56, 0, 78
 ! Zone 3: hounds, and a sentry up on the scaffold.
 SPAWN 480, 0, EN_HOUND, 340, GROUND_Y
 SPAWN 565, 0, EN_SCRAP, 335, 141, 1, 0
 SPAWN 700, 30, EN_HOUND, 340, GROUND_Y
 SPAWN 700, 70, EN_HOUND, -30, GROUND_Y, 0, 0, 2
 ! Zone 4: a pincer.
 SPAWN 800, 0, EN_SCRAP, 340, GROUND_Y, 0, 150
 SPAWN 900, 0, EN_GULL, 340, 50, 20, 80
 SPAWN 1000, 10, EN_SCRAP, -24, GROUND_Y, 0, 90
 SPAWN 1000, 50, EN_SCRAP, 340, GROUND_Y, 0, 110
 SPAWN 1000, 60, EN_SCRAP, -24, GROUND_Y, 0, 140
 ! Zone 5: the first hauler carries a repeater.
 SPAWN 1150, 0, EN_SCRAP, 340, GROUND_Y, 0, 120
 SPAWN 1300, 10, EN_HAULER, 350, GROUND_Y, 0, 170, 1
 SPAWN 1300, 100, EN_SCRAP, 340, GROUND_Y, 0, 100
 SPAWN 1300, 60, EN_GULL, -30, 50, 0, 86
 ! Zone 6: a flight of gulls.
 SPAWN 1420, 0, EN_GULL, 340, 40, 40, 74
 SPAWN 1500, 0, EN_GULL, 340, 60, -40, 96
 SPAWN 1600, 10, EN_GULL, -30, 50, 0, 84
 SPAWN 1600, 40, EN_HOUND, 340, GROUND_Y
 SPAWN 1600, 90, EN_GULL, 340, 44, 20, 70
 ! Zone 7: the catwalk, held from the scaffold and the container beside it.
 SPAWN 1685, 0, EN_SCRAP, 335, 141, 1, 0
 SPAWN 1795, 0, EN_SCRAP, 335, 149, 1, 0
 SPAWN 1900, 20, EN_HOUND, -30, GROUND_Y
 SPAWN 1900, 80, EN_HOUND, 340, GROUND_Y, 0, 0, 3
 ! Zone 8.
 SPAWN 2000, 0, EN_GULL, 340, 50, 30, 80
 SPAWN 2200, 10, EN_HAULER, 350, GROUND_Y, 0, 180
 SPAWN 2200, 60, EN_SCRAP, -24, GROUND_Y, 0, 110
 SPAWN 2200, 120, EN_GULL, 340, 46, -20, 90
 ! Zone 9: the kennel.
 SPAWN 2300, 0, EN_HOUND, 340, GROUND_Y
 SPAWN 2400, 0, EN_SCRAP, 340, GROUND_Y, 0, 150
 SPAWN 2500, 10, EN_HOUND, 340, GROUND_Y
 SPAWN 2500, 50, EN_HOUND, -30, GROUND_Y
 SPAWN 2500, 60, EN_SCRAP, 340, GROUND_Y, 0, 100
 SPAWN 2500, 60, EN_HOUND, 340, GROUND_Y, 0, 0, 2
 ! Zone 10: twin haulers under a scaffold sentry.
 SPAWN 2600, 0, EN_GULL, 340, 50, 0, 80
 SPAWN 2665, 0, EN_SCRAP, 335, 141, 1, 0
 SPAWN 2800, 10, EN_HAULER, 350, GROUND_Y, 0, 190
 SPAWN 2800, 150, EN_HAULER, -40, GROUND_Y, 0, 150, 1
 SPAWN 2800, 60, EN_SCRAP, 340, GROUND_Y, 0, 110
 ! Zone 11: the last stand before the slipway.
 SPAWN 2900, 0, EN_SCRAP, 340, GROUND_Y, 0, 140
 SPAWN 3000, 0, EN_GULL, 340, 50, 30, 76
 SPAWN 3100, 10, EN_HOUND, 340, GROUND_Y
 SPAWN 3100, 30, EN_SCRAP, -24, GROUND_Y, 0, 100
 SPAWN 3100, 60, EN_GULL, -30, 56, -30, 92
 SPAWN 3100, 60, EN_HOUND, -30, GROUND_Y
 SPAWN 3100, 40, EN_SCRAP, 340, GROUND_Y, 0, 150, 3
 SPAWN 3100, 0, SC_WAIT, 0, 0
 SPAWN 3100, 20, PK_BASE+1, 150, 30
 ! Zone 12: the Foreman.
 SPAWN 3400, 40, EN_BOSS, 420, GROUND_Y
 .word 0, 0, 0, 0, 0, 0, 0, 0
