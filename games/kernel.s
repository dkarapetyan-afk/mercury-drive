| Shared 68000 console startup, VBlank, 3-button pad, SAT and audio driver.
.equ CLOCK,0xff0000
.equ PAD,0xff0002
.equ EDGE,0xff0004
.equ POINTS,0xff0006
.equ RESULT,0xff0008
.equ EFFECT,0xff000a
.equ PX,0xff0010
.equ PY,0xff0012
.equ VX,0xff0014
.equ VY,0xff0016
.equ CAMERA,0xff0018
.equ HEALTH,0xff001a
.equ FLASH,0xff001c
.equ AGE,0xff001e
.equ OBJ,0xff0040
.equ SHOTS,0xff0080
.equ BALLS,0xff00b0
.equ BLOCKS,0xff0100
.equ PSGPORT,0xc00011
.equ YMADDR,0xa04000
.equ YMDATA,0xa04001
.section .text
.long 0x00fffff0,start
.rept 22
.long trap
.endr
.rept 8
.long irq
.endr
.rept 32
.long trap
.endr
.org 0x200
start:
 move.w #0x2700,%sr
 move.b 0xa10001,%d0
 andi.b #15,%d0
 beq 1f
 move.l #0x53454741,0xa14000
1:
 lea 0xc00000,%a5
 lea 0xc00004,%a6
 move.w (%a6),%d0
 move.w #0x0100,0xa11100
 move.w #0x0100,0xa11200
2: btst #0,0xa11100
 bne 2b
 move.b #0x40,0xa10009
 move.b #0x40,0xa10003
 lea 0xff0000,%a0
 move.w #255,%d0
3: clr.w (%a0)+
 dbra %d0,3b
 lea regs,%a0
 moveq #18,%d0
4: move.w (%a0)+,(%a6)
 dbra %d0,4b
 | Explicitly empty all VRAM; physical power-on VRAM has no defined contents.
 move.l #0x40000000,(%a6)
 move.w #32767,%d0
5: move.w #0,(%a5)
 dbra %d0,5b
 move.l #0xc0000000,(%a6)
 lea palette_data,%a0
 moveq #63,%d0
 bsr copy_words
 move.l #0x40000000,(%a6)
 lea tile_data,%a0
 move.w #(tile_end-tile_data)/2-1,%d0
 bsr copy_words
 move.l #0x40000003,(%a6)
 lea plane_a,%a0
 move.w #2047,%d0
 bsr copy_words
 move.l #0x60000003,(%a6)
 lea plane_b,%a0
 move.w #2047,%d0
 bsr copy_words
 move.l #0x70000002,(%a6)
 lea window_map,%a0
 move.w #191,%d0
 bsr copy_words
 move.w #0,0xa11200
 lea sound_program,%a0
 lea 0xa00000,%a1
 move.w #sound_program_end-sound_program-1,%d0
copy_driver: move.b (%a0)+,(%a1)+
 dbra %d0,copy_driver
 clr.b 0xa01ff0
 clr.b 0xa01ff4
 move.w #0x100,0xa11200
 bsr sound_init
 move.w #0,0xa11100
 bsr game_init
 bsr sprites
 move.w #0x8174,(%a6)
loop:
 stop #0x2300
 addq.w #1,CLOCK
 bsr controller
 tst.w RESULT
 beq playing
 btst #7,EDGE+1
 beq display_frame
 jmp start
playing:
 bsr game_update
display_frame:
 bsr sprites
 bsr hud_score
 move.w #0x100,0xa11100
take_sound_bus: btst #0,0xa11100
 bne take_sound_bus
 bsr music
 move.w #0,0xa11100
 bra loop
irq: rte
trap: stop #0x2700
 bra trap
copy_words:
 move.w (%a0)+,(%a5)
 dbra %d0,copy_words
 rts
controller:
 move.b #0x40,0xa10003
 nop
 nop
 moveq #0,%d0
 move.b 0xa10003,%d0
 not.b %d0
 andi.w #63,%d0
 move.b #0,0xa10003
 nop
 nop
 moveq #0,%d1
 move.b 0xa10003,%d1
 not.b %d1
 andi.w #48,%d1
 lsl.w #2,%d1
 or.w %d1,%d0
 move.b #0x40,0xa10003
 move.w PAD,%d1
 not.w %d1
 and.w %d0,%d1
 move.w %d1,EDGE
 move.w %d0,PAD
 rts
| Accept a VRAM byte address in d0. Reg 15 stays at auto-increment 2.
vwrite:
 move.l %d0,%d1
 andi.l #0x3fff,%d0
 swap %d0
 ori.l #0x40000000,%d0
 lsr.w #8,%d1
 lsr.w #6,%d1
 andi.l #3,%d1
 or.l %d1,%d0
 move.l %d0,(%a6)
 rts
hud_score:
 move.l #0x70a80002,(%a6)
 move.w HEALTH,%d0
 moveq #0,%d1
hud_lamps:
 move.w #(0x6000+T_EMPTY),%d2
 cmp.w %d0,%d1
 bge hud_lamp_out
 move.w #(0x6000+T_LIFE),%d2
hud_lamp_out: move.w %d2,(%a5)
 addq.w #1,%d1
 cmpi.w #3,%d1
 blt hud_lamps
 move.l #0x70c00002,%d0
 | Window row 1, column 32: 0xb000 + 128 + 64 = 0xb0c0.
 move.l %d0,(%a6)
 moveq #0,%d0
 move.w POINTS,%d0
 divu.w #10,%d0
 move.w %d0,%d1
 andi.w #15,%d1
 addi.w #(0x6000+T_DIGIT0),%d1
 move.w %d1,(%a5)
 swap %d0
 addi.w #(0x6000+T_DIGIT0),%d0
 move.w %d0,(%a5)
 rts
sprites:
 move.l #0x50000003,(%a6)
 moveq #1,%d7
 bsr game_sprites
 tst.w RESULT
 beq 1f
 move.w #146,%d0
 move.w #92,%d1
 move.w #(0xE000+T_WIN),%d2
 cmpi.w #1,RESULT
 beq 2f
 move.w #(0xE000+T_END),%d2
2: moveq #12,%d3
 bsr place
1: move.l #0,(%a5)
 move.l #0,(%a5)
 rts
| Sprite screen x/y, pattern+attributes, size nibble. d4-d6 preserved.
place:
 addi.w #128,%d1
 move.w %d1,(%a5)
 lsl.w #8,%d3
 or.w %d7,%d3
 move.w %d3,(%a5)
 move.w %d2,(%a5)
 addi.w #128,%d0
 move.w %d0,(%a5)
 addq.w #1,%d7
 rts
sound_init:
 move.b #0x9f,PSGPORT
 move.b #0xbf,PSGPORT
 move.b #0xdf,PSGPORT
 move.b #0xff,PSGPORT
 lea fm_patch,%a0
1: moveq #0,%d0
 move.b (%a0)+,%d0
 cmpi.b #255,%d0
 beq 2f
 move.b (%a0)+,%d1
 bsr ymreg
 addq.w #1,%d0
 bsr ymreg
 bra 1b
2: move.w #0xb4,%d0
 move.w #0x80,%d1
 bsr ymreg
 move.w #0xb5,%d0
 move.w #0x40,%d1
 bsr ymreg
 rts
ymreg:
 btst #7,YMADDR
 bne ymreg
 move.b %d0,YMADDR
 nop
 nop
 move.b %d1,YMDATA
 rts
music:
 move.w CLOCK,%d5
 move.w %d5,%d6
 andi.w #7,%d6
 bne music_decay
 lsr.w #3,%d5
 andi.w #15,%d5
 lsl.w #3,%d5
 lea notes,%a0
 adda.w %d5,%a0
 moveq #0,%d1
 move.w #0x28,%d0
 bsr ymreg
 moveq #1,%d1
 bsr ymreg
 move.w #0xa4,%d0
 move.b (%a0)+,%d1
 bsr ymreg
 move.w #0xa0,%d0
 move.b (%a0)+,%d1
 bsr ymreg
 move.w #0xa5,%d0
 move.b (%a0)+,%d1
 bsr ymreg
 move.w #0xa1,%d0
 move.b (%a0)+,%d1
 bsr ymreg
 move.w #0x28,%d0
 move.w #0xf0,%d1
 bsr ymreg
 move.w #0xf1,%d1
 bsr ymreg
 move.b (%a0)+,PSGPORT
 move.b (%a0)+,PSGPORT
 move.b (%a0)+,0xa01ff1
 move.b (%a0)+,0xa01ff2
 move.b #0xda,0xa01ff3
 move.b #1,0xa01ff0
 move.b #0xb9,PSGPORT
 move.b #0xe5,PSGPORT
 move.b #0xf9,PSGPORT
 bra music_effect
music_decay:
 cmpi.w #2,%d6
 bne 1f
 move.b #0xff,PSGPORT
1: cmpi.w #6,%d6
 bne music_effect
 move.b #0xbd,PSGPORT
music_effect:
 tst.w EFFECT
 beq 2f
 subq.w #1,EFFECT
 move.w EFFECT,%d0
 addi.w #0x82,%d0
 move.b %d0,PSGPORT
 move.b #9,PSGPORT
 move.b #0x92,PSGPORT
 rts
2: bsr game_sound
 rts
regs:
 .word 0x8004,0x8114,0x8230,0x832c,0x8407,0x8568,0x8700,0x8a00,0x8b00,0x8c81
 .word 0x8d36,0x8f02,0x9001,0x9100,0x9203,0x9300,0x9400,0x9500,0x9600
| Register-order operators are 1,3,2,4. Algorithm 4 has two carrier pairs.
fm_patch:
 .byte 0x30,1,0x34,2,0x38,1,0x3c,1,0x40,0x21,0x44,0x29,0x48,0x12,0x4c,0x14
 .byte 0x50,0x1f,0x54,0x1f,0x58,0x1f,0x5c,0x1f,0x60,0x0c,0x64,0x0d,0x68,0x0a,0x6c,0x0a
 .byte 0x70,3,0x74,4,0x78,3,0x7c,3,0x80,0x38,0x84,0x38,0x88,0x58,0x8c,0x58,0xb0,0x1c,255,0
.even

| A functional Z80 sound driver in Z80 machine code. The 68000 uploads this
| block to sound RAM. The Z80 consumes a mailbox and writes a third PSG voice.
sound_program:
 .byte 0xf3                           | DI
 .byte 0x31,0x00,0x1f                 | LD SP,$1f00
z_poll:
 .byte 0x3a,0xf0,0x1f                 | LD A,($1ff0)
 .byte 0xb7                           | OR A
 .byte 0xca,z_poll-sound_program,0    | JP Z,z_poll
 .byte 0x21,0xf1,0x1f                 | LD HL,$1ff1
 .byte 0x7e,0x32,0x11,0x7f,0x23       | LD A,(HL) / LD ($7f11),A / INC HL
 .byte 0x7e,0x32,0x11,0x7f,0x23
 .byte 0x7e,0x32,0x11,0x7f
 .byte 0x3a,0xf4,0x1f,0x3c            | LD A,($1ff4) / INC A
 .byte 0x32,0xf4,0x1f                 | LD ($1ff4),A (consumed notes)
 .byte 0xaf,0x32,0xf0,0x1f            | XOR A / LD ($1ff0),A
 .byte 0xc3,z_poll-sound_program,0    | JP z_poll
sound_program_end:
.even
