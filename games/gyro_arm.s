@ Gyro Atoll - Game Boy Advance. An original demonstration program for Mercury Drive.
@ A flyer circles a ring-island sea and gathers twelve beacons. The sea is one rotating and zooming
@ layer (BG2 of mode 1), cloud shadows are a second layer blended over it, the beacons are rotated
@ and scaled sprites, the count is a text layer and the tune is played on the two square-wave channels.
    .arm
    .text
    .global _start
    .equ FRAME,0x00
    .equ CX,0x04
    .equ CY,0x08
    .equ ANGLE,0x0c
    .equ ZOOM,0x10
    .equ COUNT,0x14
    .equ MASK,0x18
    .equ KEYS,0x1c
    .equ STATE,0x20
    .equ SFX,0x24
    .equ SH_P,0x30
    .equ SH_X,0x38
    .equ SH_Y,0x3c
    .equ INVZ,0x40
    .equ OAMSH,0x100
_start:
    b       main
    .space  156                         @ the maker's logo is left blank
    .ascii  "GYRO ATOLL\0\0"
    .ascii  "GYRE"
    .ascii  "MD"
    .byte   0x96, 0, 0
    .space  7
    .byte   0, 0                        @ version, header checksum (set by the build)
    .space  2
main:
    mov     r0, #0xd2                   @ interrupt mode: its own stack
    msr     cpsr_c, r0
    ldr     sp, =0x03007fa0
    mov     r0, #0x1f                   @ system mode, interrupts allowed
    msr     cpsr_c, r0
    ldr     sp, =0x03007f00
    mov     r11, #0x03000000
    mov     r10, #0x04000000
    mov     r0, #0x80
    strh    r0, [r10]                   @ screen blanked while memory is filled
    ldr     r0, =pal_bg
    mov     r1, #0x05000000
    mov     r2, #512
    bl      copy
    ldr     r0, =pal_obj
    ldr     r1, =0x05000200
    mov     r2, #32
    bl      copy
    ldr     r0, =tiles8
    mov     r1, #0x06000000
    mov     r2, #16384
    bl      copy
    ldr     r0, =tiles4
    ldr     r1, =0x06004000
    ldr     r2, sz_tiles4
    bl      copy
    ldr     r0, =map2
    ldr     r1, =0x06008000
    mov     r2, #4096
    bl      copy
    ldr     r0, =map1
    ldr     r1, =0x0600a000
    mov     r2, #2048
    bl      copy
    ldr     r0, =objtiles
    ldr     r1, =0x06010000
    ldr     r2, sz_obj
    bl      copy
    ldr     r1, =0x0600a800             @ the text layer starts empty
    mov     r2, #512
    mov     r0, #0
1:  str     r0, [r1], #4
    subs    r2, r2, #1
    bne     1b
    mov     r1, #0x07000000             @ every sprite off the picture
    mov     r2, #128
    mov     r0, #0x200
2:  str     r0, [r1], #8
    subs    r2, r2, #1
    bne     2b
    ldr     r0, =0x1504                 @ BG0: text, in front
    strh    r0, [r10, #0x08]
    ldr     r0, =0x1405                 @ BG1: clouds
    strh    r0, [r10, #0x0a]
    ldr     r0, =0xb002                 @ BG2: the sea, 512 square, wrapping
    strh    r0, [r10, #0x0c]
    ldr     r0, =0x3442                 @ clouds blended over the sea, the sprites and the backdrop
    strh    r0, [r10, #0x50]
    ldr     r0, =0x0c07
    strh    r0, [r10, #0x52]
    mov     r0, #0x80                   @ sound on, both square channels to both sides
    strh    r0, [r10, #0x84]
    ldr     r0, =0x3377
    strh    r0, [r10, #0x80]
    mov     r0, #2
    strh    r0, [r10, #0x82]
    mov     r0, #0x08
    strh    r0, [r10, #0x60]
    ldr     r0, =irq                    @ the vertical-blank interrupt
    ldr     r1, =0x03007ffc
    str     r0, [r1]
    mov     r0, #0x08
    strh    r0, [r10, #0x04]
    add     r1, r10, #0x200
    mov     r0, #1
    strh    r0, [r1]
    strh    r0, [r1, #8]
    bl      new_game
    bl      project
    bl      flush
    ldr     r0, =0x1741                 @ mode 1, three layers and sprites
    strh    r0, [r10]
loop:
    swi     0x050000                    @ wait for the vertical blank
    bl      flush
    add     r1, r10, #0x100
    ldrh    r0, [r1, #0x30]
    mvn     r0, r0
    mov     r0, r0, lsl #22
    mov     r0, r0, lsr #22
    str     r0, [r11, #KEYS]
    bl      game
    bl      project
    bl      music
    ldr     r0, [r11, #FRAME]
    add     r0, r0, #1
    str     r0, [r11, #FRAME]
    b       loop
sz_tiles4: .word tiles4_end-tiles4
sz_obj:    .word objtiles_end-objtiles
    .ltorg

irq:
    mov     r0, #0x04000000
    add     r0, r0, #0x200
    ldrh    r1, [r0]
    ldrh    r2, [r0, #2]
    and     r1, r1, r2
    strh    r1, [r0, #2]                @ acknowledge
    ldr     r0, =0x03007ff8             @ and tell the waiting BIOS call
    ldrh    r2, [r0]
    orr     r2, r2, r1
    strh    r2, [r0]
    bx      lr

@ r0 source, r1 destination, r2 bytes (rounded up to words)
copy:
    ldr     r3, [r0], #4
    str     r3, [r1], #4
    subs    r2, r2, #4
    bgt     copy
    bx      lr

@ r0 text (ends with 0), r1 place in the text layer
print:
    ldrb    r2, [r0], #1
    cmp     r2, #0
    bxeq    lr
    sub     r2, r2, #32
    strh    r2, [r1], #2
    b       print

new_game:
    stmfd   sp!, {lr}
    mov     r0, #0x10000                @ the middle of the sea
    str     r0, [r11, #CX]
    str     r0, [r11, #CY]
    mov     r0, #0
    str     r0, [r11, #ANGLE]
    str     r0, [r11, #COUNT]
    str     r0, [r11, #STATE]
    str     r0, [r11, #SFX]
    mov     r0, #0x100
    str     r0, [r11, #ZOOM]
    ldr     r0, =0xfff
    str     r0, [r11, #MASK]
    ldr     r1, =0x0600a800+9*64        @ clear the two message rows
    mov     r2, #48
    mov     r0, #0
1:  str     r0, [r1], #4
    subs    r2, r2, #1
    bne     1b
    ldr     r0, =t_title
    ldr     r1, =0x0600a800+1*64+1*2
    bl      print
    ldmfd   sp!, {lr}
    bx      lr

@ Put what was worked out during the last frame into the video chip.
flush:
    add     r0, r11, #SH_P
    ldrh    r1, [r0]
    strh    r1, [r10, #0x20]
    ldrh    r1, [r0, #2]
    strh    r1, [r10, #0x22]
    ldrh    r1, [r0, #4]
    strh    r1, [r10, #0x24]
    ldrh    r1, [r0, #6]
    strh    r1, [r10, #0x26]
    ldr     r1, [r11, #SH_X]
    str     r1, [r10, #0x28]
    ldr     r1, [r11, #SH_Y]
    str     r1, [r10, #0x2c]
    ldr     r1, [r11, #FRAME]           @ the clouds drift
    mov     r2, r1, lsr #2
    strh    r2, [r10, #0x14]
    mov     r2, r1, lsr #3
    strh    r2, [r10, #0x16]
    add     r0, r11, #OAMSH             @ sprites 0-12 (the scaling of the beacons rides in the first four)
    mov     r1, #0x07000000
    mov     r2, #26
1:  ldr     r3, [r0], #4
    str     r3, [r1], #4
    subs    r2, r2, #1
    bne     1b
    ldr     r0, [r11, #COUNT]           @ the count, two digits
    mov     r2, #16
    cmp     r0, #10
    subge   r0, r0, #10
    addge   r2, r2, #1
    add     r0, r0, #16
    ldr     r1, =0x0600a800+1*64+9*2
    strh    r2, [r1]
    strh    r0, [r1, #2]
    bx      lr

@ One step of the game.
game:
    stmfd   sp!, {r4-r9, lr}
    ldr     r4, [r11, #KEYS]
    ldr     r5, [r11, #ANGLE]
    ldr     r0, [r11, #STATE]
    cmp     r0, #0
    bne     won
    tst     r4, #0x10                   @ right and left turn the flyer
    addne   r5, r5, #1
    tst     r4, #0x20
    subne   r5, r5, #1
    and     r5, r5, #255
    str     r5, [r11, #ANGLE]
    ldr     r0, [r11, #ZOOM]            @ up climbs (more sea in view), down dives
    tst     r4, #0x40
    addne   r0, r0, #4
    tst     r4, #0x80
    subne   r0, r0, #4
    cmp     r0, #0x90
    movlt   r0, #0x90
    cmp     r0, #0x200
    movgt   r0, #0x200
    str     r0, [r11, #ZOOM]
    mov     r8, #0x140                  @ speed: A hurries, B holds back
    tst     r4, #1
    movne   r8, #0x300
    tst     r4, #2
    movne   r8, #0x60
    ldr     r0, =sine
    add     r1, r0, r5, lsl #1
    ldrsh   r6, [r1]                    @ sine
    add     r2, r5, #64
    and     r2, r2, #255
    add     r1, r0, r2, lsl #1
    ldrsh   r7, [r1]                    @ cosine
    ldr     r0, [r11, #CX]
    mul     r1, r8, r6
    add     r0, r0, r1, asr #8
    mov     r0, r0, lsl #15
    mov     r0, r0, lsr #15
    str     r0, [r11, #CX]
    mov     r9, r0
    ldr     r0, [r11, #CY]
    mul     r1, r8, r7
    sub     r0, r0, r1, asr #8
    mov     r0, r0, lsl #15
    mov     r0, r0, lsr #15
    str     r0, [r11, #CY]
    mov     r8, r0
    @ a beacon within reach is gathered
    ldr     r4, =spots
    ldr     r5, [r11, #MASK]
    mov     r6, #0
1:  mov     r0, #1
    tst     r5, r0, lsl r6
    beq     2f
    ldrh    r1, [r4]
    rsb     r1, r9, r1, lsl #8
    mov     r1, r1, lsl #15
    movs    r1, r1, asr #15
    rsbmi   r1, r1, #0
    cmp     r1, #14*256
    bge     2f
    ldrh    r1, [r4, #2]
    rsb     r1, r8, r1, lsl #8
    mov     r1, r1, lsl #15
    movs    r1, r1, asr #15
    rsbmi   r1, r1, #0
    cmp     r1, #14*256
    bge     2f
    bic     r5, r5, r0, lsl r6
    ldr     r1, [r11, #COUNT]
    add     r1, r1, #1
    str     r1, [r11, #COUNT]
    mov     r1, #24
    str     r1, [r11, #SFX]
2:  add     r4, r4, #4
    add     r6, r6, #1
    cmp     r6, #12
    bne     1b
    str     r5, [r11, #MASK]
    cmp     r5, #0
    bne     9f
    mov     r0, #1                      @ all twelve: say so
    str     r0, [r11, #STATE]
    ldr     r0, =t_won
    ldr     r1, =0x0600a800+9*64+4*2
    bl      print
    ldr     r0, =t_again
    ldr     r1, =0x0600a800+11*64+9*2
    bl      print
    b       9f
won:
    add     r5, r5, #2                  @ a slow victory spin until Start
    and     r5, r5, #255
    str     r5, [r11, #ANGLE]
    tst     r4, #8
    blne    new_game
9:  ldmfd   sp!, {r4-r9, lr}
    bx      lr
    .ltorg

@ The sea's rotation and the sprites' places for the picture after this one.
project:
    stmfd   sp!, {r4-r9, lr}
    ldr     r5, [r11, #ANGLE]
    ldr     r0, =sine
    add     r1, r0, r5, lsl #1
    ldrsh   r6, [r1]
    add     r2, r5, #64
    and     r2, r2, #255
    add     r1, r0, r2, lsl #1
    ldrsh   r7, [r1]
    ldr     r4, [r11, #ZOOM]
    mul     r0, r4, r7
    mov     r0, r0, asr #8              @ PA = PD = zoom * cosine
    mul     r1, r4, r6
    mov     r1, r1, asr #8              @ PC = zoom * sine, PB = -PC
    rsb     r2, r1, #0
    add     r3, r11, #SH_P
    strh    r0, [r3]
    strh    r2, [r3, #2]
    strh    r1, [r3, #4]
    strh    r0, [r3, #6]
    mov     r8, #120                    @ the flyer sits at (120,96) on the screen
    mov     r9, #96
    ldr     r3, [r11, #CX]
    mul     r12, r0, r8
    sub     r3, r3, r12
    mul     r12, r2, r9
    sub     r3, r3, r12
    str     r3, [r11, #SH_X]
    ldr     r3, [r11, #CY]
    mul     r12, r1, r8
    sub     r3, r3, r12
    mul     r12, r0, r9
    sub     r3, r3, r12
    str     r3, [r11, #SH_Y]
    mov     r0, #0x10000                @ 1 / zoom, by the BIOS
    mov     r1, r4
    swi     0x060000
    str     r0, [r11, #INVZ]
    @ sprite 0: the flyer, its engine flickering
    add     r4, r11, #OAMSH
    mov     r0, #88
    strh    r0, [r4]
    ldr     r0, =0x4070
    strh    r0, [r4, #2]
    ldr     r0, [r11, #FRAME]
    and     r0, r0, #4
    orr     r0, r0, #0x400
    strh    r0, [r4, #4]
    @ the beacons breathe: one scaling shared by all of them
    ldr     r0, [r11, #FRAME]
    mov     r0, r0, lsl #3
    and     r0, r0, #255
    ldr     r1, =sine
    add     r1, r1, r0, lsl #1
    ldrsh   r0, [r1]
    mov     r0, r0, asr #2
    add     r0, r0, #0x100
    mov     r1, #0
    strh    r0, [r4, #6]
    strh    r1, [r4, #14]
    strh    r1, [r4, #22]
    strh    r0, [r4, #30]
    @ sprites 1-12: the beacons still to be gathered
    ldr     r5, =spots
    mov     r8, #0
1:  add     r4, r4, #8
    mov     r0, #0x200                  @ hidden unless shown below
    ldr     r1, [r11, #MASK]
    mov     r2, #1
    tst     r1, r2, lsl r8
    beq     3f
    ldrh    r1, [r5]
    ldr     r2, [r11, #CX]
    rsb     r1, r2, r1, lsl #8
    mov     r1, r1, lsl #15
    mov     r1, r1, asr #15             @ how far east of the flyer
    ldrh    r2, [r5, #2]
    ldr     r3, [r11, #CY]
    rsb     r2, r3, r2, lsl #8
    mov     r2, r2, lsl #15
    mov     r2, r2, asr #15             @ how far south
    mul     r3, r7, r1
    mul     r12, r6, r2
    add     r3, r3, r12
    mov     r3, r3, asr #8              @ across the screen, before the zoom
    mul     r12, r7, r2
    mul     r9, r6, r1
    sub     r12, r12, r9
    mov     r12, r12, asr #8            @ down the screen
    ldr     r9, [r11, #INVZ]
    mul     r1, r3, r9
    mov     r1, r1, asr #16
    mul     r2, r12, r9
    mov     r2, r2, asr #16
    add     r1, r1, #120-16
    add     r2, r2, #96-16
    cmn     r1, #32
    ble     3f
    cmp     r1, #240
    bge     3f
    cmn     r2, #32
    ble     3f
    cmp     r2, #160
    bge     3f
    and     r2, r2, #255
    orr     r0, r2, #0x300              @ rotated and scaled, in a box twice its size
    mov     r1, r1, lsl #23
    mov     r1, r1, lsr #23
    orr     r1, r1, #0x4000
    strh    r1, [r4, #2]
    ldr     r1, =0x808                  @ picture 8, behind the clouds
    strh    r1, [r4, #4]
3:  strh    r0, [r4]
    add     r5, r5, #4
    add     r8, r8, #1
    cmp     r8, #12
    bne     1b
    ldmfd   sp!, {r4-r9, lr}
    bx      lr
    .ltorg

@ The tune: a melody step every eight frames on channel 1, the bar's bass note on channel 2; a rising
@ run on channel 1 when a beacon is gathered.
music:
    ldr     r0, [r11, #FRAME]
    ldr     r3, =notes
    ldr     r1, [r11, #SFX]
    cmp     r1, #0
    beq     1f
    sub     r1, r1, #1
    str     r1, [r11, #SFX]
    tst     r1, #3
    bxne    lr
    rsb     r1, r1, #24
    mov     r1, r1, lsr #1
    and     r1, r1, #14
    add     r1, r1, #2
    ldrh    r2, [r3, r1]
    rsb     r2, r2, #2048               @ an octave up: half the period
    mov     r2, r2, lsr #1
    rsb     r2, r2, #2048
    ldr     r1, =0xf180
    strh    r1, [r10, #0x62]
    orr     r2, r2, #0x8000
    strh    r2, [r10, #0x64]
    bx      lr
1:  tst     r0, #7
    bxne    lr
    mov     r0, r0, lsr #3
    and     r0, r0, #15
    mov     r1, r0, lsl #1
    ldrh    r2, [r3, r1]
    ldr     r1, =0xa280
    strh    r1, [r10, #0x62]
    orr     r2, r2, #0x8000
    strh    r2, [r10, #0x64]
    tst     r0, #3
    bxne    lr
    mov     r0, r0, lsr #1
    add     r0, r0, #32
    ldrh    r2, [r3, r0]
    ldr     r1, =0x9340
    strh    r1, [r10, #0x68]
    orr     r2, r2, #0x8000
    strh    r2, [r10, #0x6c]
    bx      lr
    .ltorg

t_title: .asciz "BEACONS 00/12"
t_won:   .asciz "ALL TWELVE BEACONS LIT"
t_again: .asciz "PRESS START"
    .balign 4
sine:     .incbin "sin.bin"
notes:    .incbin "notes.bin"
spots:    .incbin "spots.bin"
pal_bg:   .incbin "pal_bg.bin"
pal_obj:  .incbin "pal_obj.bin"
    .balign 4
tiles8:   .incbin "tiles8.bin"
map2:     .incbin "map2.bin"
map1:     .incbin "map1.bin"
tiles4:   .incbin "tiles4.bin"
tiles4_end:
    .balign 4
objtiles: .incbin "obj.bin"
objtiles_end:
    .balign 4
