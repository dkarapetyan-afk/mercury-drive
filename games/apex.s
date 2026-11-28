| Apex Circuit. A perspective bridge drawn with 224 independent scroll pairs.
| Twelve clean passes win. Three collisions end the race.
game_init:
 move.w #0x8b03,(%a6)
 move.w #138,PX
 move.w #2,VX
 move.w #3,HEALTH
 move.w #32,AGE
 rts
game_update:
 move.w PAD,%d0
 btst #2,%d0
 beq 1f
 subi.w #4,PX
1: btst #3,%d0
 beq 2f
 addi.w #4,PX
2: cmpi.w #6,PX
 bge 3f
 move.w #6,PX
3: cmpi.w #266,PX
 ble 4f
 move.w #266,PX
4: move.w #2,VX
 move.w %d0,%d1
 andi.w #17,%d1
 beq 5f
 move.w #5,VX
5: btst #1,%d0
 beq 6f
 move.w #1,VX
6: cmpi.w #27,PX
 blt shoulder
 cmpi.w #249,PX
 ble on_road
shoulder: move.w #1,VX
on_road: move.w VX,%d1
 add.w %d1,CAMERA
 add.w %d1,AGE
 tst.w FLASH
 beq 7f
 subq.w #1,FLASH
7: moveq #0,%d0
 move.w CAMERA,%d0
 lsr.w #3,%d0
 andi.w #63,%d0
 mulu.w #896,%d0
 lea curves,%a0
 adda.l %d0,%a0
 | Copy the per-scanline offset table using the VDP's 68000 DMA.
 move.l %a0,%d0
 lsr.l #1,%d0
 move.w #0x93c0,(%a6)
 move.w #0x9401,(%a6)
 move.w %d0,%d1
 andi.w #255,%d1
 ori.w #0x9500,%d1
 move.w %d1,(%a6)
 lsr.l #8,%d0
 move.w %d0,%d1
 andi.w #255,%d1
 ori.w #0x9600,%d1
 move.w %d1,(%a6)
 lsr.l #8,%d0
 ori.w #0x9700,%d0
 move.w %d0,(%a6)
 move.l #0x58000083,(%a6)
 | Three pavement-marker colors circulate through the palette as the road advances.
 move.w CAMERA,%d0
 lsr.w #2,%d0
 andi.w #3,%d0
 mulu.w #6,%d0
 lea stripes,%a0
 adda.w %d0,%a0
 move.l #0xc03a0000,(%a6)
 move.w (%a0)+,(%a5)
 move.w (%a0)+,(%a5)
 move.w (%a0)+,(%a5)
 move.w AGE,%d1
 cmpi.w #190,%d1
 blt 8f
 clr.w AGE
 tst.w OBJ+2
 bne reset_opp
 addq.w #1,POINTS
 cmpi.w #12,POINTS
 blt reset_opp
 move.w #1,RESULT
reset_opp:
 clr.w OBJ+2
 addi.w #37,OBJ
8: bsr rival_xy
 cmpi.w #176,%d1
 blt 9f
 cmpi.w #206,%d1
 bgt 9f
 tst.w OBJ+2
 bne 9f
 sub.w PX,%d0
 cmpi.w #-14,%d0
 blt 9f
 cmpi.w #39,%d0
 bgt 9f
 move.w #1,OBJ+2
 move.w #28,FLASH
 move.w #14,EFFECT
 subq.w #1,HEALTH
 bne 9f
 move.w #2,RESULT
9: rts
| The rival and both rows of chevrons are projected using the same
| scanline curvature table that the VDP receives. d1 is the contact row.
road_center:
 moveq #0,%d4
 move.w CAMERA,%d4
 lsr.w #3,%d4
 andi.w #63,%d4
 mulu.w #896,%d4
 lea curves,%a0
 adda.l %d4,%a0
 move.w %d1,%d4
 cmpi.w #223,%d4
 ble center_valid
 move.w #223,%d4
center_valid:
 lsl.w #2,%d4
 move.w (%a0,%d4.w),%d0
 addi.w #160,%d0
 rts
rival_xy:
 moveq #0,%d1
 move.w AGE,%d1
 mulu.w %d1,%d1
 lsr.l #8,%d1
 addi.w #126,%d1
 bsr road_center
 move.w %d0,%d5
 move.w AGE,%d0
 lsr.w #1,%d0
 add.w OBJ,%d0
 andi.w #127,%d0
 lea wave,%a0
 move.b (%a0,%d0.w),%d0
 ext.w %d0
 move.w %d1,%d4
 subi.w #119,%d4
 muls.w %d4,%d0
 asr.l #6,%d0
 add.w %d5,%d0
 moveq #8,%d4
 moveq #8,%d5
 cmpi.w #148,%d1
 blt project_car
 moveq #12,%d4
 moveq #16,%d5
 cmpi.w #182,%d1
 blt project_car
 moveq #16,%d4
 moveq #24,%d5
project_car:
 sub.w %d4,%d0
 sub.w %d5,%d1
 rts
game_sprites:
 bsr rival_xy
 move.w #(0xc000+T_SMALL),%d2
 moveq #4,%d3
 cmpi.w #132,%d1
 blt 1f
 move.w #(0xc000+T_RIVAL),%d2
 moveq #9,%d3
 cmpi.w #158,%d1
 blt 1f
 move.w #(0xc000+T_NEAR),%d2
 moveq #14,%d3
1: bsr place
 moveq #0,%d6
marker_loop:
 move.w CAMERA,%d1
 andi.w #63,%d1
 add.w %d6,%d1
 mulu.w %d1,%d1
 lsr.l #8,%d1
 addi.w #121,%d1
 move.w %d1,0xff0030
 bsr road_center
 move.w %d0,0xff0032
 move.w %d1,%d4
 subi.w #119,%d4
 move.w %d4,%d5
 lsr.w #1,%d5
 add.w %d5,%d4
 addi.w #6,%d4
 move.w %d4,0xff0034
 moveq #8,%d5
 moveq #0,%d3
 move.w #(0xc000+T_MARKFAR),%d2
 cmpi.w #145,%d1
 blt marker_size
 moveq #16,%d5
 moveq #1,%d3
 move.w #(0xc000+T_MARKMID),%d2
 cmpi.w #181,%d1
 blt marker_size
 moveq #24,%d5
 moveq #6,%d3
 move.w #(0xc000+T_MARKNEAR),%d2
marker_size:
 sub.w %d5,%d1
 move.w %d1,0xff0036
 move.w %d2,0xff0038
 move.w %d3,0xff003a
 sub.w %d4,%d0
 subq.w #4,%d0
 bsr place
 move.w 0xff0032,%d0
 add.w 0xff0034,%d0
 subq.w #4,%d0
 move.w 0xff0036,%d1
 move.w 0xff0038,%d2
 ori.w #0x0800,%d2
 move.w 0xff003a,%d3
 bsr place
 addi.w #64,%d6
 cmpi.w #192,%d6
 blt marker_loop
 move.w FLASH,%d0
 andi.w #2,%d0
 bne 2f
 move.w PX,%d0
 move.w #186,%d1
 move.w #(0xc000+T_CARL),%d2
 moveq #11,%d3
 bsr place
 move.w PX,%d0
 addi.w #24,%d0
 move.w #186,%d1
 move.w #(0xc000+T_CARR),%d2
 moveq #11,%d3
 bsr place
2: rts
game_sound:
 | Low square-wave motor, pitch follows throttle with periodic modulation.
 move.w CAMERA,%d0
 lsr.w #2,%d0
 andi.w #15,%d0
 ori.w #0x80,%d0
 move.b %d0,PSGPORT
 moveq #36,%d0
 sub.w VX,%d0
 sub.w VX,%d0
 move.b %d0,PSGPORT
 move.b #0x99,PSGPORT
 rts
stripes: .word 0x0ccc,0x0664,0x0664,0x0664,0x0ccc,0x0664,0x0664,0x0664,0x0ccc,0x0ccc,0x0664,0x0664
