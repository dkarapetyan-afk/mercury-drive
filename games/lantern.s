| Lantern Tide - Neo Geo CD. An original demonstration program for Mercury Drive.
| Paper lanterns drift over a night harbour at six depths; a spark is steered to them and lights
| them, and a lit lantern rises and dwindles away. Everything but the writing is sprites: the
| night is a chain of twenty strips, each lantern three strips whose size comes from the shrink
| values, so one drawing serves at every distance. The count is on the text layer, and each event
| is passed to the Z80, which plays it on the YM2610.
    .equ FRAME, 0
    .equ VBL, 2
    .equ STATE, 3
    .equ COUNT, 4
    .equ CURX, 6
    .equ CURY, 8
    .equ PAD, 10
    .equ PADOLD, 11
    .equ SNDQ, 12
    .equ MSG, 13
    .equ SEED, 14
    .equ LAN, 32                        | six lanterns of x, y, size, state, phase, resting y, resting x
    .org 0
    .long 0x0010F300, 0x00C00402
    .fill 23, 4, 0x00C00426
    .long 0x00C00426, vblank_irq, 0x00C00426
    .org 0x100
    .ascii "NEO-GEO"
    .byte 2
    .word 0x0A26
    .long 0x00100000, 0x00100000
    .word 0
    .byte 2, 0
    .long 0, 0, 0
    .org 0x122
    jmp user
    .org 0x128
    jmp idle
    .org 0x12e
    jmp idle
    .org 0x134
    jmp idle
    .org 0x13a
    .word 0
    .org 0x200
user:
    tst.b   0x10FDAE                    | asked to initialise: nothing to do
    bne     game
    jmp     0xC00444
idle:
    rts
game:
    move.w  #0x2700,%sr
    lea     0x100000,%a5
    move.l  %a5,%a0
    moveq   #63,%d0
1:  clr.l   (%a0)+
    dbra    %d0,1b
    move.w  #0x1234,SEED(%a5)
    lea     pals,%a0                    | five palettes
    lea     0x400000,%a1
    moveq   #5*16-1,%d0
1:  move.w  (%a0)+,(%a1)+
    dbra    %d0,1b
    move.w  #0x0001,0x401FFE            | the backdrop, nearly black
    lea     0x3C0000,%a6
    move.w  #1,4(%a6)
    move.w  #0x7000,(%a6)               | the text layer empty
    move.w  #40*32-1,%d0
1:  move.w  #0x0020,2(%a6)
    dbra    %d0,1b
    move.w  #0x8200,(%a6)               | every sprite of no height
    move.w  #383,%d0
1:  move.w  #0,2(%a6)
    dbra    %d0,1b
    lea     bgmap,%a0                   | the night: sprites 1-20, fourteen tiles each
    moveq   #1,%d1
2:  move.w  %d1,%d0
    lsl.w   #6,%d0
    move.w  %d0,(%a6)
    moveq   #13,%d2
3:  move.w  (%a0)+,2(%a6)
    move.w  #0x0100,2(%a6)
    dbra    %d2,3b
    addq.w  #1,%d1
    cmpi.w  #21,%d1
    bne     2b
    move.w  #0x8001,(%a6)
    moveq   #19,%d0
1:  move.w  #0x0FFF,2(%a6)
    dbra    %d0,1b
    move.w  #0x8201,(%a6)
    move.w  #(496<<7)+14,2(%a6)         | the first strip at the top; the rest follow it
    moveq   #18,%d0
1:  move.w  #0x0040,2(%a6)
    dbra    %d0,1b
    move.w  #0x8401,(%a6)
    move.w  #0,2(%a6)
    lea     t_count,%a0
    move.w  #0x7000+2*32+3,%d0
    bsr     print
    bsr     new_game
    move.b  #0x80,0x10FD80              | the program takes the vertical blank itself
    move.w  #0x2000,%sr
loop:
    tst.b   VBL(%a5)
    beq     loop
    clr.b   VBL(%a5)
    bsr     step
    bra     loop

| a0 = text (ends with 0), d0 = its place on the text layer; letters go across
print:
    move.w  #32,4(%a6)
    move.w  %d0,(%a6)
1:  moveq   #0,%d1
    move.b  (%a0)+,%d1
    beq     2f
    move.w  %d1,2(%a6)
    bra     1b
2:  move.w  #1,4(%a6)
    rts

vblank_irq:
    move.w  #4,0x3C000C
    tst.b   0x10FD80
    bmi     1f
    jmp     0xC00438
1:  movem.l %d0-%d7/%a0-%a6,-(%sp)
    jsr     0xC0044A                    | the pad into the system's memory
    lea     0x100000,%a5
    bsr     video
    st      VBL(%a5)
    movem.l (%sp)+,%d0-%d7/%a0-%a6
    rte

random:
    move.w  SEED(%a5),%d0
    mulu    #25173,%d0
    addi.w  #13849,%d0
    move.w  %d0,SEED(%a5)
    rts

| a0 = lantern, d7 = which: a new one comes up from below the picture
place:
    bsr     random
    move.w  %d0,%d1
    lsr.w   #4,%d1
    andi.w  #255,%d1
    addi.w  #32,%d1
    move.w  %d1,12(%a0)
    move.w  %d1,(%a0)
    lsr.w   #8,%d0
    lsr.w   #2,%d0
    andi.w  #63,%d0
    addi.w  #70,%d0
    move.w  %d0,10(%a0)
    move.w  #270,2(%a0)
    move.w  %d7,%d0
    mulu    #30,%d0
    addi.w  #88,%d0
    move.w  %d0,4(%a0)                  | the farther slots are the smaller
    move.w  #2,6(%a0)
    rts

new_game:
    clr.w   COUNT(%a5)
    clr.b   STATE(%a5)
    move.w  #160,CURX(%a5)
    move.w  #120,CURY(%a5)
    lea     LAN(%a5),%a0
    moveq   #0,%d7
1:  bsr     place
    move.w  10(%a0),2(%a0)              | already in place and drifting
    clr.w   6(%a0)
    move.w  %d7,%d0
    mulu    #40,%d0
    move.w  %d0,8(%a0)
    lea     16(%a0),%a0
    addq.w  #1,%d7
    cmpi.w  #6,%d7
    bne     1b
    rts

| One step of the game.
step:
    addq.w  #1,FRAME(%a5)
    move.b  PAD(%a5),PADOLD(%a5)
    move.b  0x10FD96,%d0
    move.b  %d0,PAD(%a5)
    move.w  CURX(%a5),%d1               | the spark
    btst    #2,%d0
    beq     1f
    subq.w  #3,%d1
1:  btst    #3,%d0
    beq     1f
    addq.w  #3,%d1
1:  cmpi.w  #8,%d1
    bge     1f
    moveq   #8,%d1
1:  cmpi.w  #312,%d1
    ble     1f
    move.w  #312,%d1
1:  move.w  %d1,CURX(%a5)
    move.w  CURY(%a5),%d1
    btst    #0,%d0
    beq     1f
    subq.w  #3,%d1
1:  btst    #1,%d0
    beq     1f
    addq.w  #3,%d1
1:  cmpi.w  #24,%d1
    bge     1f
    moveq   #24,%d1
1:  cmpi.w  #216,%d1
    ble     1f
    move.w  #216,%d1
1:  move.w  %d1,CURY(%a5)
    tst.b   STATE(%a5)
    bne     won
    move.b  PADOLD(%a5),%d1             | a button just pressed: the nearest lantern under the spark is lit
    not.b   %d1
    and.b   %d0,%d1
    andi.b  #0x70,%d1
    beq     lanterns
    lea     LAN+5*16(%a5),%a0
    moveq   #5,%d7
2:  tst.w   6(%a0)
    bne     3f
    move.w  4(%a0),%d2
    lsr.w   #4,%d2
    addq.w  #1,%d2
    move.w  %d2,%d3
    add.w   %d2,%d3
    add.w   %d2,%d3
    lsr.w   #1,%d3
    addq.w  #4,%d3                      | half its width and a little
    move.w  CURX(%a5),%d4
    sub.w   (%a0),%d4
    bpl     4f
    neg.w   %d4
4:  cmp.w   %d3,%d4
    bgt     3f
    move.w  4(%a0),%d3
    addq.w  #1,%d3
    lsr.w   #3,%d3
    addq.w  #4,%d3                      | half its height and a little
    move.w  CURY(%a5),%d4
    sub.w   2(%a0),%d4
    bpl     4f
    neg.w   %d4
4:  cmp.w   %d3,%d4
    bgt     3f
    move.w  #1,6(%a0)
    addq.w  #1,COUNT(%a5)
    move.b  #0x40,SNDQ(%a5)
    cmpi.w  #12,COUNT(%a5)
    bne     lanterns
    move.b  #1,STATE(%a5)
    move.b  #1,MSG(%a5)
    bra     lanterns
3:  lea     -16(%a0),%a0
    dbra    %d7,2b
    bra     lanterns
won:
    btst    #0,0x10FDAC                 | Start begins again
    beq     lanterns
    bsr     new_game
    move.b  #2,MSG(%a5)
lanterns:
    lea     LAN(%a5),%a0
    lea     sine,%a1
    moveq   #0,%d7
1:  move.w  6(%a0),%d0
    beq     drift
    cmpi.w  #1,%d0
    beq     lit
    subq.w  #2,2(%a0)                   | coming up to its resting height
    move.w  2(%a0),%d1
    cmp.w   10(%a0),%d1
    bgt     next
    clr.w   6(%a0)
    bra     next
drift:
    addq.w  #1,8(%a0)
    move.w  8(%a0),%d1
    andi.w  #255,%d1
    move.b  (%a1,%d1.w),%d2
    ext.w   %d2
    asr.w   #2,%d2
    add.w   12(%a0),%d2
    move.w  %d2,(%a0)
    move.w  8(%a0),%d1
    add.w   %d1,%d1
    addi.w  #64,%d1
    andi.w  #255,%d1
    move.b  (%a1,%d1.w),%d2
    ext.w   %d2
    asr.w   #4,%d2
    add.w   10(%a0),%d2
    move.w  %d2,2(%a0)
    bra     next
lit:
    subq.w  #2,2(%a0)                   | rising and dwindling
    subq.w  #3,4(%a0)
    cmpi.w  #12,4(%a0)
    bge     next
    bsr     place
next:
    lea     16(%a0),%a0
    addq.w  #1,%d7
    cmpi.w  #6,%d7
    bne     1b
    move.w  FRAME(%a5),%d0              | a step of the tune every eight frames; a bell between steps
    andi.w  #7,%d0
    bne     1f
    move.w  FRAME(%a5),%d0
    lsr.w   #3,%d0
    andi.w  #15,%d0
    ori.b   #0x20,%d0
    move.b  %d0,0x320000
    rts
1:  move.b  SNDQ(%a5),%d0
    beq     2f
    move.b  %d0,0x320000
    clr.b   SNDQ(%a5)
2:  rts

| In the vertical blank: every lantern's size and place, the spark, the count, a message.
video:
    lea     0x3C0000,%a6
    move.w  #1,4(%a6)
    lea     LAN(%a5),%a0
    moveq   #0,%d7
1:  move.w  %d7,%d6
    mulu    #3,%d6
    addi.w  #30,%d6                     | its first sprite
    move.w  4(%a0),%d0
    move.w  %d0,%d1
    lsr.w   #4,%d1                      | width of each strip, less one
    move.w  %d1,%d2
    lsl.w   #8,%d2
    or.w    %d0,%d2
    move.w  %d6,%d3
    addi.w  #0x8000,%d3
    move.w  %d3,(%a6)
    move.w  %d2,2(%a6)
    move.w  %d2,2(%a6)
    move.w  %d2,2(%a6)
    move.w  %d0,%d3
    addq.w  #1,%d3
    lsr.w   #3,%d3                      | half its height
    move.w  2(%a0),%d4
    sub.w   %d3,%d4
    move.w  #496,%d5
    sub.w   %d4,%d5
    andi.w  #0x1ff,%d5
    lsl.w   #7,%d5
    addq.w  #4,%d5
    move.w  %d6,%d3
    addi.w  #0x8200,%d3
    move.w  %d3,(%a6)
    move.w  %d5,2(%a6)
    move.w  #0x40,2(%a6)
    move.w  #0x40,2(%a6)
    addq.w  #1,%d1
    move.w  %d1,%d3
    add.w   %d1,%d3
    add.w   %d1,%d3
    lsr.w   #1,%d3                      | half its width
    move.w  (%a0),%d4
    sub.w   %d3,%d4
    andi.w  #0x1ff,%d4
    lsl.w   #7,%d4
    move.w  %d6,%d3
    addi.w  #0x8400,%d3
    move.w  %d3,(%a6)
    move.w  %d4,2(%a6)
    move.w  #0x0200,%d5                 | unlit colours, or lit
    cmpi.w  #1,6(%a0)
    bne     2f
    move.w  #0x0300,%d5
2:  moveq   #0,%d2
3:  move.w  %d6,%d3
    add.w   %d2,%d3
    lsl.w   #6,%d3
    move.w  %d3,(%a6)
    move.w  #LTILE,%d3
    add.w   %d2,%d3
    moveq   #3,%d4
4:  move.w  %d3,2(%a6)
    move.w  %d5,2(%a6)
    addq.w  #3,%d3
    dbra    %d4,4b
    addq.w  #1,%d2
    cmpi.w  #3,%d2
    bne     3b
    lea     16(%a0),%a0
    addq.w  #1,%d7
    cmpi.w  #6,%d7
    bne     1b
    move.w  #60*64,(%a6)                | the spark: sprite 60, in front
    move.w  #CTILE,2(%a6)
    move.w  #0x0400,2(%a6)
    move.w  #0x8000+60,(%a6)
    move.w  #0x0FFF,2(%a6)
    move.w  #496+8,%d0
    sub.w   CURY(%a5),%d0
    andi.w  #0x1ff,%d0
    lsl.w   #7,%d0
    addq.w  #1,%d0
    move.w  #0x8200+60,(%a6)
    move.w  %d0,2(%a6)
    move.w  CURX(%a5),%d0
    subq.w  #8,%d0
    andi.w  #0x1ff,%d0
    lsl.w   #7,%d0
    move.w  #0x8400+60,(%a6)
    move.w  %d0,2(%a6)
    move.w  #32,4(%a6)                  | the count, two digits
    move.w  #0x7000+11*32+3,(%a6)
    move.w  COUNT(%a5),%d0
    moveq   #0x30,%d1
    cmpi.w  #10,%d0
    blt     5f
    subi.w  #10,%d0
    moveq   #0x31,%d1
5:  move.w  %d1,2(%a6)
    addi.w  #0x30,%d0
    move.w  %d0,2(%a6)
    move.b  MSG(%a5),%d0
    beq     7f
    clr.b   MSG(%a5)
    lea     t_won,%a0
    lea     t_again,%a1
    cmpi.b  #1,%d0
    beq     6f
    lea     t_blank,%a0
    lea     t_blank,%a1
6:  move.l  %a1,-(%sp)
    move.w  #0x7000+9*32+12,%d0
    bsr     print
    move.l  (%sp)+,%a0
    move.w  #0x7000+14*32+14,%d0
    bsr     print
7:  move.w  #1,4(%a6)
    rts

t_count: .asciz "LANTERNS 00/12"
t_won:   .asciz "ALL TWELVE LANTERNS LIT"
t_again: .asciz "PRESS START"
t_blank: .asciz "                       "
    .balign 2
pals:    .incbin "pals.bin"
bgmap:   .incbin "bgmap.bin"
sine:    .incbin "sine.bin"
    .balign 2
