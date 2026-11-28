| Solaris Trench (Sega CD): perspective fortress trench rendered via ASIC stamps.
| Twelve reactor cores win. Three hits end the run.
.equ CD_MODE_ID, 1
.equ CD_VCELLS, 14
.equ CD_TOP_ROW, 14
.equ CD_DMA_WORDS, 8960

game_init:
 move.w #148,PX
 move.w #176,PY
 move.w #3,HEALTH
 move.w #0,CAMERA
 move.w #4,VX
 move.w #200,OBJ
 move.w #120,OBJ+2
 move.w #1,OBJ+4
 move.w #240,OBJ+8
 move.w #160,OBJ+10
 rts

game_update:
 move.w PAD,%d0
 btst #2,%d0
 beq 1f
 subq.w #4,PX
1: btst #3,%d0
 beq 2f
 addq.w #4,PX
2: cmpi.w #20,PX
 bge 3f
 move.w #20,PX
3: cmpi.w #276,PX
 ble 4f
 move.w #276,PX
4: move.w PX,%d1
 subi.w #148,%d1
 move.w %d1,%d2
 asr.w #3,%d1
 andi.w #255,%d1
 move.w %d1,CAMERA
 move.w #14,VY
 btst #0,%d0
 beq 5f
 move.w #24,VY
5: btst #1,%d0
 beq 6f
 move.w #6,VY
6: move.w VY,%d1
 add.w %d1,AGE
 andi.w #2047,AGE

 | Keep Plane A locked at X=0..319; scroll Plane B sky/sun parallax only
 move.l #0x58000003,(%a6)
 move.w #0,(%a5)
 asr.w #4,%d2
 neg.w %d2
 move.w %d2,(%a5)

 | Cooldown & plasma fire (X or C)
 tst.w FLASH
 beq 7f
 subq.w #1,FLASH
7: tst.w 0xff0020
 beq 8f
 subq.w #1,0xff0020
8: move.w PAD,%d0
 andi.w #48,%d0
 beq update_shots
 tst.w 0xff0020
 bne update_shots
 lea SHOTS,%a1
 moveq #2,%d6
alloc_shot:
 tst.w (%a1)
 beq emit_shot
 addq.l #4,%a1
 dbra %d6,alloc_shot
 bra update_shots
emit_shot:
 move.w PX,%d0
 addq.w #8,%d0
 move.w %d0,(%a1)
 move.w #172,2(%a1)
 move.w #10,0xff0020
 ori.w #2,0xff003e

update_shots:
 lea SHOTS,%a1
 moveq #2,%d6
shot_loop:
 tst.w (%a1)
 beq shot_next
 subq.w #7,2(%a1)
 cmpi.w #96,2(%a1)
 bge hit_core
 clr.w (%a1)
 bra shot_next
hit_core:
 move.w (%a1),%d0
 sub.w OBJ,%d0
 cmpi.w #-12,%d0
 blt shot_next
 cmpi.w #22,%d0
 bgt shot_next
 move.w 2(%a1),%d1
 sub.w OBJ+2,%d1
 cmpi.w #-12,%d1
 blt shot_next
 cmpi.w #22,%d1
 bgt shot_next
 clr.w (%a1)
 ori.w #1,0xff003e
 addq.w #1,POINTS
 move.w #96,OBJ+2
 move.w OBJ,%d0
 addi.w #89,%d0
 cmpi.w #268,%d0
 ble 1f
 subi.w #220,%d0
1: move.w %d0,OBJ
 cmpi.w #12,POINTS
 blt shot_next
 move.w #1,RESULT
 bra shot_next
shot_next:
 addq.l #4,%a1
 dbra %d6,shot_loop

 | Reactor core patrols left/right and drifts toward player
 move.w OBJ+4,%d0
 add.w %d0,OBJ
 cmpi.w #24,OBJ
 bge 1f
 move.w #2,OBJ+4
1: cmpi.w #272,OBJ
 ble 2f
 move.w #-2,OBJ+4
2: move.w CLOCK,%d0
 andi.w #3,%d0
 bne hazard_orb
 addq.w #1,OBJ+2
 cmpi.w #160,OBJ+2
 ble hazard_orb
 move.w #112,OBJ+2

hazard_orb:
 addq.w #3,OBJ+10
 cmpi.w #216,OBJ+10
 ble orb_hit_test
 move.w #114,OBJ+10
 move.w OBJ,%d0
 addi.w #8,%d0
 move.w %d0,OBJ+8
orb_hit_test:
 tst.w FLASH
 bne done_update
 move.w OBJ+8,%d0
 sub.w PX,%d0
 cmpi.w #-8,%d0
 blt done_update
 cmpi.w #22,%d0
 bgt done_update
 move.w OBJ+10,%d1
 sub.w PY,%d1
 cmpi.w #-10,%d1
 blt done_update
 cmpi.w #18,%d1
 bgt done_update
 move.w #45,FLASH
 ori.w #3,0xff003e
 subq.w #1,HEALTH
 bne done_update
 move.w #2,RESULT
done_update:
 rts

game_sprites:
 move.w FLASH,%d0
 andi.w #2,%d0
 bne 1f
 move.w PX,%d0
 move.w PY,%d1
 move.w #(0xc000+T_SHIP),%d2
 moveq #10,%d3
 bsr place
1:
 move.w OBJ,%d0
 move.w OBJ+2,%d1
 move.w #(0xc000+T_CORE),%d2
 moveq #10,%d3
 bsr place
 move.w OBJ+8,%d0
 move.w OBJ+10,%d1
 move.w #(0xc000+T_ORB),%d2
 moveq #0,%d3
 bsr place
 lea SHOTS,%a1
 moveq #2,%d6
2: move.w (%a1),%d0
 beq 3f
 move.w 2(%a1),%d1
 move.w #(0xc000+T_SHOT),%d2
 moveq #0,%d3
 bsr place
3: addq.l #4,%a1
 dbra %d6,2b
 rts
