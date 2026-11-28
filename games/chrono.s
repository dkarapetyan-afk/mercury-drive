| Chrono Rift (Sega CD): 360-degree rotating and zooming vortex arena via ASIC.
| Twelve rift beacons win. Three hits end the run.
.equ CD_MODE_ID, 2
.equ CD_VCELLS, 20
.equ CD_TOP_ROW, 8
.equ CD_DMA_WORDS, 12800

game_init:
 move.w #148,PX
 move.w #172,PY
 move.w #3,HEALTH
 move.w #220,AGE
 move.w #60,OBJ
 move.w #88,OBJ+2
 move.w #2,OBJ+4
 move.w #240,OBJ+8
 move.w #72,OBJ+10
 rts

game_update:
 addq.w #1,CAMERA
 move.w CLOCK,%d0
 andi.w #63,%d0
 cmpi.w #32,%d0
 blt 1f
 neg.w %d0
 addi.w #63,%d0
1: lsl.w #2,%d0
 addi.w #160,%d0
 move.w %d0,AGE

 move.w PAD,%d0
 btst #2,%d0
 beq 2f
 subq.w #3,PX
2: btst #3,%d0
 beq 3f
 addq.w #3,PX
3: btst #0,%d0
 beq 4f
 subq.w #3,PY
4: btst #1,%d0
 beq 5f
 addq.w #3,PY
5: cmpi.w #16,PX
 bge 6f
 move.w #16,PX
6: cmpi.w #280,PX
 ble 7f
 move.w #280,PX
7: cmpi.w #56,PY
 bge 8f
 move.w #56,PY
8: cmpi.w #188,PY
 ble 9f
 move.w #188,PY
9:
 tst.w FLASH
 beq 10f
 subq.w #1,FLASH
10: tst.w 0xff0020
 beq 11f
 subq.w #1,0xff0020
11:
 move.w PAD,%d0
 andi.w #112,%d0
 beq upd_shots
 tst.w 0xff0020
 bne upd_shots
 lea SHOTS,%a1
 moveq #3,%d6
find_shot:
 tst.w (%a1)
 beq fire_shot
 addq.l #4,%a1
 dbra %d6,find_shot
 bra upd_shots
fire_shot:
 move.w PX,%d0
 addq.w #8,%d0
 move.w %d0,(%a1)
 move.w PY,%d1
 subq.w #4,%d1
 move.w %d1,2(%a1)
 move.w #8,0xff0020
 ori.w #2,0xff003e

upd_shots:
 lea SHOTS,%a1
 moveq #3,%d6
sloop:
 tst.w (%a1)
 beq snext
 subq.w #6,2(%a1)
 cmpi.w #48,2(%a1)
 bge check_beacon
 clr.w (%a1)
 bra snext
check_beacon:
 move.w (%a1),%d0
 sub.w OBJ,%d0
 cmpi.w #-10,%d0
 blt snext
 cmpi.w #22,%d0
 bgt snext
 move.w 2(%a1),%d1
 sub.w OBJ+2,%d1
 cmpi.w #-10,%d1
 blt snext
 cmpi.w #22,%d1
 bgt snext
 clr.w (%a1)
 ori.w #1,0xff003e
 addq.w #1,POINTS
 move.w OBJ,%d0
 addi.w #73,%d0
 cmpi.w #270,%d0
 ble 1f
 subi.w #230,%d0
1: move.w %d0,OBJ
 move.w #80,OBJ+2
 cmpi.w #12,POINTS
 blt snext
 move.w #1,RESULT
 bra snext
snext:
 addq.l #4,%a1
 dbra %d6,sloop

 | Beacon sweeps horizontally and drops energy orb
 move.w OBJ+4,%d0
 add.w %d0,OBJ
 cmpi.w #24,OBJ
 bge 1f
 move.w #3,OBJ+4
1: cmpi.w #272,OBJ
 ble 2f
 move.w #-3,OBJ+4
2: addq.w #2,OBJ+10
 cmpi.w #216,OBJ+10
 ble orb_test
 move.w #72,OBJ+10
 move.w OBJ,%d0
 addq.w #8,%d0
 move.w %d0,OBJ+8
orb_test:
 tst.w FLASH
 bne done_chrono
 move.w OBJ+8,%d0
 sub.w PX,%d0
 cmpi.w #-8,%d0
 blt done_chrono
 cmpi.w #22,%d0
 bgt done_chrono
 move.w OBJ+10,%d1
 sub.w PY,%d1
 cmpi.w #-8,%d1
 blt done_chrono
 cmpi.w #20,%d1
 bgt done_chrono
 move.w #45,FLASH
 ori.w #3,0xff003e
 subq.w #1,HEALTH
 bne done_chrono
 move.w #2,RESULT
done_chrono:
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
 moveq #3,%d6
2: move.w (%a1),%d0
 beq 3f
 move.w 2(%a1),%d1
 move.w #(0xc000+T_SHOT),%d2
 moveq #0,%d3
 bsr place
3: addq.l #4,%a1
 dbra %d6,2b
 rts
