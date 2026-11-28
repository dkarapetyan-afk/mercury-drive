| Prism Vault. Forty-eight destructible bricks, independent ball physics,
| angle control by paddle contact, three serves and a clear condition.
game_init:
 move.w #144,PX
 move.w #3,HEALTH
 lea BLOCKS,%a0
 moveq #47,%d0
1: move.b #1,(%a0)+
 dbra %d0,1b
reset_ball:
 clr.w AGE
 clr.w VY
 move.w #2,VX
 move.w PX,%d0
 addi.w #12,%d0
 move.w %d0,BALLS
 move.w #190,BALLS+2
 rts
game_update:
 move.w PAD,%d0
 btst #2,%d0
 beq 1f
 subq.w #4,PX
1: btst #3,%d0
 beq 2f
 addq.w #4,PX
2: cmpi.w #12,PX
 bge 3f
 move.w #12,PX
3: cmpi.w #276,PX
 ble 4f
 move.w #276,PX
4: tst.w VY
 bne integrate
 move.w PX,%d0
 addi.w #12,%d0
 move.w %d0,BALLS
 addq.w #1,AGE
 move.w EDGE,%d0
 andi.w #0xd0,%d0
 bne serve
 cmpi.w #100,AGE
 blt done
serve: move.w #-3,VY
integrate:
 move.w VX,%d0
 add.w %d0,BALLS
 move.w VY,%d0
 add.w %d0,BALLS+2
 cmpi.w #12,BALLS
 bgt 5f
 move.w #12,BALLS
 neg.w VX
5: cmpi.w #301,BALLS
 blt 6f
 move.w #301,BALLS
 neg.w VX
6: cmpi.w #29,BALLS+2
 bgt 7f
 move.w #30,BALLS+2
 neg.w VY
7: cmpi.w #215,BALLS+2
 blt paddle_check
 subq.w #1,HEALTH
 bne reset_ball
 move.w #2,RESULT
 rts
paddle_check:
 tst.w VY
 ble bricks
 cmpi.w #191,BALLS+2
 blt bricks
 cmpi.w #198,BALLS+2
 bgt bricks
 move.w BALLS,%d0
 sub.w PX,%d0
 cmpi.w #-5,%d0
 blt bricks
 cmpi.w #31,%d0
 bgt bricks
 move.w #-3,VY
 move.w #-3,VX
 cmpi.w #8,%d0
 blt paddle_beep
 move.w #-1,VX
 cmpi.w #14,%d0
 blt paddle_beep
 move.w #2,VX
 cmpi.w #23,%d0
 blt paddle_beep
 move.w #3,VX
paddle_beep: move.w #4,EFFECT
bricks:
 move.w BALLS+2,%d0
 addq.w #3,%d0
 subi.w #48,%d0
 bmi done
 cmpi.w #31,%d0
 bgt done
 lsr.w #3,%d0
 move.w %d0,%d4
 moveq #0,%d1
 move.w BALLS,%d1
 addq.w #3,%d1
 subi.w #16,%d1
 bmi done
 cmpi.w #288,%d1
 bge done
 divu.w #24,%d1
 andi.l #0xffff,%d1
 move.w %d1,%d5
 mulu.w #12,%d0
 add.w %d1,%d0
 lea BLOCKS,%a0
 adda.w %d0,%a0
 tst.b (%a0)
 beq done
 clr.b (%a0)
 neg.w VY
 addq.w #1,POINTS
 move.w #7,EFFECT
 moveq #0,%d0
 move.w %d4,%d0
 addq.w #6,%d0
 lsl.w #7,%d0
 mulu.w #6,%d5
 add.w %d5,%d0
 addi.l #0xc004,%d0
 bsr vwrite
 move.l #0,(%a5)
 move.w #0,(%a5)
 cmpi.w #48,POINTS
 bne done
 move.w #1,RESULT
done: rts
game_sprites:
 move.w PX,%d0
 move.w #198,%d1
 move.w #(0xc000+T_PADDLE),%d2
 moveq #12,%d3
 bsr place
 move.w BALLS,%d0
 move.w BALLS+2,%d1
 move.w #(0xc000+T_BALL),%d2
 moveq #0,%d3
 bsr place
 rts
game_sound: move.b #0x9f,PSGPORT
 rts
