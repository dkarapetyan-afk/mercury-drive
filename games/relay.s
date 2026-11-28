| Ember Relay. Each shot has a cartridge RAM position, range, and hit test.
| Robot and platform positions share the scrolling camera coordinate system.
.equ GROUNDED,0xff0020
.equ COOLDOWN,0xff0022
.equ HOSTILEX,0xff0024
.equ HOSTILEY,0xff0026
game_init:
 move.w #51,PX
 move.w #156,PY
 move.w #1,GROUNDED
 move.w #3,HEALTH
 move.w #212,OBJ
 move.w #335,OBJ+8
 move.w #460,OBJ+16
 rts
game_update:
 move.w CLOCK,%d0
 andi.w #63,%d0
 cmpi.w #31,%d0
 ble drone_height
 neg.w %d0
 addi.w #63,%d0
drone_height:
 lsr.w #1,%d0
 addi.w #119,%d0
 move.w %d0,0xff0030
 tst.w 0xff002a
 beq fx_idle
 subq.w #1,0xff002a
fx_idle:
 addq.w #1,CAMERA
 move.w PAD,%d0
 btst #2,%d0
 beq 1f
 subq.w #3,PX
1: btst #3,%d0
 beq 2f
 addq.w #3,PX
2: cmpi.w #8,PX
 bge 3f
 move.w #8,PX
3: cmpi.w #277,PX
 ble 4f
 move.w #277,PX
4: move.w EDGE,%d1
 andi.w #65,%d1
 beq gravity
 tst.w GROUNDED
 beq gravity
 move.w #-10,VY
 clr.w GROUNDED
gravity:
 move.w PY,%d4
 move.w VY,%d0
 add.w %d0,PY
 addq.w #1,VY
 clr.w GROUNDED
 cmpi.w #156,PY
 blt platform_test
 move.w #156,PY
 clr.w VY
 move.w #1,GROUNDED
 bra weapon
platform_test:
 tst.w VY
 blt weapon
 cmpi.w #119,%d4
 bgt weapon
 cmpi.w #119,PY
 blt weapon
 bsr platform_x
 move.w PX,%d1
 sub.w %d0,%d1
 cmpi.w #-16,%d1
 blt weapon
 cmpi.w #60,%d1
 bgt weapon
 move.w #119,PY
 clr.w VY
 move.w #1,GROUNDED
weapon:
 tst.w COOLDOWN
 beq 1f
 subq.w #1,COOLDOWN
1: move.w PAD,%d0
 andi.w #48,%d0
 beq bullets
 tst.w COOLDOWN
 bne bullets
 lea SHOTS,%a1
 moveq #3,%d6
 lea 0xff00d0,%a3
allocate:
 tst.w (%a1)
 beq fire
 addq.l #4,%a1
 addq.l #2,%a3
 dbra %d6,allocate
 bra bullets
fire:
 move.w PX,%d0
 addi.w #18,%d0
 move.w %d0,(%a1)
 move.w PY,%d0
 addi.w #11,%d0
 move.w %d0,2(%a1)
 clr.w (%a3)
 btst #5,PAD+1
 beq volley_done
 | C adds an angled shot to the horizontal round when a second slot is free.
 lea SHOTS,%a2
 lea 0xff00d0,%a4
 moveq #3,%d4
spread_slot:
 tst.w (%a2)
 beq spread_emit
 addq.l #4,%a2
 addq.l #2,%a4
 dbra %d4,spread_slot
 bra volley_done
spread_emit:
 move.w (%a1),(%a2)
 move.w 2(%a1),2(%a2)
 move.w #-2,(%a4)
volley_done:
 move.w #9,COOLDOWN
 move.w #5,EFFECT
bullets:
 lea 0xff00d0,%a3
 lea SHOTS,%a1
 moveq #3,%d6
bullet_loop:
 tst.w (%a1)
 beq bullet_next
 addq.w #7,(%a1)
 move.w (%a3),%d0
 add.w %d0,2(%a1)
 cmpi.w #319,(%a1)
 ble bullet_test
 clr.w (%a1)
 bra bullet_next
bullet_test:
 lea OBJ,%a2
 moveq #2,%d5
hit_loop:
 move.w (%a1),%d0
 sub.w (%a2),%d0
 cmpi.w #-11,%d0
 blt hit_next
 cmpi.w #19,%d0
 bgt hit_next
 move.w 2(%a1),%d1
 tst.w %d5
 bne hit_runner
 sub.w 0xff0030,%d1
 cmpi.w #-4,%d1
 blt hit_next
 cmpi.w #15,%d1
 bgt hit_next
 bra target_hit
hit_runner:
 cmpi.w #151,%d1
 blt hit_next
 cmpi.w #185,%d1
 bgt hit_next
target_hit:
 move.w #153,0xff002e
 tst.w %d5
 bne hit_location
 move.w 0xff0030,0xff002e
hit_location:
 move.w #12,0xff002a
 move.w (%a2),0xff002c
 clr.w (%a1)
 addi.w #320,(%a2)
 addq.w #1,POINTS
 move.w #9,EFFECT
 cmpi.w #12,POINTS
 blt bullet_next
 move.w #1,RESULT
 bra bullet_next
hit_next:
 addq.l #8,%a2
 dbra %d5,hit_loop
bullet_next:
 addq.l #2,%a3
 addq.l #4,%a1
 dbra %d6,bullet_loop
 tst.w FLASH
 beq robots
 subq.w #1,FLASH
robots:
 lea OBJ,%a2
 moveq #2,%d5
robot_loop:
 subq.w #1,(%a2)
 cmpi.w #-24,(%a2)
 bge 1f
 addi.w #375,(%a2)
1: tst.w %d5
 beq robot_next
 move.w PX,%d0
 sub.w (%a2),%d0
 cmpi.w #-13,%d0
 blt robot_next
 cmpi.w #16,%d0
 bgt robot_next
 cmpi.w #137,PY
 blt robot_next
 bsr damage
robot_next:
 addq.l #8,%a2
 dbra %d5,robot_loop
 tst.w HOSTILEX
 beq enemy_fire
 subq.w #3,HOSTILEX
 cmpi.w #2,HOSTILEX
 bgt enemy_hit
 clr.w HOSTILEX
 bra scrolling
enemy_hit:
 move.w HOSTILEX,%d0
 sub.w PX,%d0
 cmpi.w #0,%d0
 blt scrolling
 cmpi.w #17,%d0
 bgt scrolling
 cmpi.w #139,PY
 blt scrolling
 clr.w HOSTILEX
 bsr damage
 bra scrolling
enemy_fire:
 move.w CLOCK,%d0
 andi.w #31,%d0
 bne scrolling
 move.w OBJ,%d0
 cmpi.w #25,%d0
 blt scrolling
 cmpi.w #315,%d0
 bgt scrolling
 move.w %d0,HOSTILEX
 move.w #164,HOSTILEY
scrolling:
 move.l #0x58000003,(%a6)
 move.w CAMERA,%d0
 neg.w %d0
 move.w %d0,(%a5)
 asr.w #2,%d0
 move.w %d0,(%a5)
 rts
damage:
 tst.w FLASH
 bne 1f
 move.w #60,FLASH
 move.w #14,EFFECT
 subq.w #1,HEALTH
 bne 1f
 move.w #2,RESULT
1: rts
platform_x:
 move.w CAMERA,%d0
 neg.w %d0
 addi.w #205,%d0
 andi.w #511,%d0
 subi.w #32,%d0
 rts
game_sprites:
 move.w FLASH,%d0
 andi.w #2,%d0
 bne draw_robots
 move.w PX,%d0
 move.w PY,%d1
 move.w #(0xc000+T_RUN0),%d2
 btst #2,CLOCK+1
 beq 1f
 move.w #(0xc000+T_RUN1),%d2
1: moveq #11,%d3
 bsr place
draw_robots:
 move.w 0xff002a,%d4
 beq no_spark
 move.w 0xff002c,%d0
 move.w 0xff002e,%d1
 move.w #(0xc000+T_FX2),%d2
 cmpi.w #4,%d4
 blt spark_out
 move.w #(0xc000+T_FX1),%d2
 cmpi.w #8,%d4
 blt spark_out
 move.w #(0xc000+T_FX0),%d2
spark_out: moveq #10,%d3
 bsr place
no_spark:
 lea OBJ,%a2
 moveq #2,%d5
2: move.w (%a2),%d0
 cmpi.w #318,%d0
 bgt 4f
 tst.w %d5
 bne runner_sprite
 move.w 0xff0030,%d1
 move.w #(0xc000+T_DRONE0),%d2
 btst #2,CLOCK+1
 beq drone_sprite
 move.w #(0xc000+T_DRONE1),%d2
drone_sprite:
 moveq #9,%d3
 bsr place
 bra 4f
runner_sprite:
 move.w #156,%d1
 move.w #(0xc800+T_BOT0),%d2
 btst #3,CLOCK+1
 beq 3f
 move.w #(0xc800+T_BOT1),%d2
3: moveq #11,%d3
 bsr place
4: addq.l #8,%a2
 dbra %d5,2b
 lea SHOTS,%a1
 moveq #3,%d6
5: move.w (%a1),%d0
 beq 6f
 move.w 2(%a1),%d1
 move.w #(0xc000+T_SHOT),%d2
 moveq #4,%d3
 bsr place
6: addq.l #4,%a1
 dbra %d6,5b
 move.w HOSTILEX,%d0
 beq 7f
 move.w HOSTILEY,%d1
 move.w #(0xc000+T_ORB),%d2
 moveq #0,%d3
 bsr place
7: bsr platform_x
 move.w %d0,%d4
 move.w #150,%d1
 move.w #(0xc000+T_PLAT),%d2
 moveq #12,%d3
 bsr place
 move.w %d4,%d0
 addi.w #32,%d0
 move.w #150,%d1
 move.w #(0xc000+T_PLAT),%d2
 moveq #12,%d3
 bsr place
 rts
game_sound: move.b #0x9f,PSGPORT
 rts
