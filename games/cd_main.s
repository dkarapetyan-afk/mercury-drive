| Shared Sega CD Main 68000 boot, VDP, Word-RAM DMA, 3-button pad, SAT, and YM/Z80 audio.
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
 lea 0xc00000,%a5
 lea 0xc00004,%a6
 move.w (%a6),%d0
 move.w #0x0100,0xa11100
 move.w #0x0100,0xa11200
2: btst #0,0xa11100
 bne 2b
 move.b #0x40,0xa10009
 move.b #0x40,0xa10003
 | Release Sega CD Sub-CPU and wait for Sub-CPU ready flag ($A1200F bit 0).
 move.w #0x0001,0xa12000
wait_sub_ready:
 btst #0,0xa1200f
 beq wait_sub_ready

 lea 0xff0000,%a0
 move.w #255,%d0
3: clr.w (%a0)+
 dbra %d0,3b
 lea regs,%a0
 moveq #18,%d0
4: move.w (%a0)+,(%a6)
 dbra %d0,4b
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
 move.l #0x60000003,(%a6)
 lea plane_b,%a0
 move.w #2047,%d0
 bsr copy_words
 move.l #0x70000002,(%a6)
 lea window_map,%a0
 move.w #191,%d0
 bsr copy_words

 | Build Plane A nametable mapping ASIC column-major tiles at VRAM $4000 (tile 0x200).
 move.w #0,%d4
pa_rows:
 move.w #0,%d5
 move.w %d4,%d0
 addi.w #CD_TOP_ROW,%d0
 lsl.w #7,%d0
 bsr vwrite_c
pa_cols:
 move.w %d5,%d0
 mulu.w #CD_VCELLS,%d0
 add.w %d4,%d0
 addi.w #0x2200,%d0
 move.w %d0,(%a5)
 addq.w #1,%d5
 cmpi.w #40,%d5
 blt pa_cols
 addq.w #1,%d4
 cmpi.w #CD_VCELLS,%d4
 blt pa_rows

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
 bsr kick_sub_asic
 bsr dma_asic_to_vram
 bsr sprites
 bsr kick_sub_asic
 move.w #0x8174,(%a6)

loop:
 stop #0x2300
 bsr dma_asic_to_vram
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
 bsr kick_sub_asic
 bsr sprites
 bsr hud_score
 move.w #0x100,0xa11100
take_sound_bus: btst #0,0xa11100
 bne take_sound_bus
 bsr music
 move.w #0,0xa11100
 bra loop

kick_sub_asic:
 move.w #CD_MODE_ID,0xa12010
 move.w CAMERA,0xa12012
 move.w AGE,0xa12014
 move.w PX,0xa12016
 move.w 0xff003e,0xa12018
 clr.w 0xff003e
 move.w #0x0002,0xa12002
 rts

dma_asic_to_vram:
 btst #0,0xa12003
 beq dma_asic_to_vram
 | 68K-to-VDP DMA from Sega CD Word-RAM $220000 -> VRAM $4000
 move.w #0x9300+(CD_DMA_WORDS & 255),(%a6)
 move.w #0x9400+(CD_DMA_WORDS >> 8),(%a6)
 move.w #0x9500,(%a6)
 move.w #0x9600,(%a6)
 move.w #0x9711,(%a6)
 move.l #0x40000081,(%a6)
 rts

vwrite_c:
 andi.l #0xffff,%d0
 move.l %d0,%d1
 andi.l #0x3fff,%d0
 swap %d0
 ori.l #0x40000003,%d0
 lsr.w #8,%d1
 lsr.w #6,%d1
 andi.l #3,%d1
 or.l %d1,%d0
 move.l %d0,(%a6)
 rts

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
 bne 3f
 lsr.w #3,%d5
 andi.w #15,%d5
 move.w %d5,%d0
 lsl.w #8,%d0
 or.w %d0,0xff003e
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
3: rts

regs:
 .word 0x8004,0x8114,0x8230,0x832c,0x8407,0x8568,0x8700,0x8a00,0x8b00,0x8c81
 .word 0x8d36,0x8f02,0x9001,0x9100,0x9203,0x9300,0x9400,0x9500,0x9600
fm_patch:
 .byte 0x30,1,0x34,2,0x38,1,0x3c,1,0x40,0x21,0x44,0x29,0x48,0x12,0x4c,0x14
 .byte 0x50,0x1f,0x54,0x1f,0x58,0x1f,0x5c,0x1f,0x60,0x0c,0x64,0x0d,0x68,0x0a,0x6c,0x0a
 .byte 0x70,3,0x74,4,0x78,3,0x7c,3,0x80,0x38,0x84,0x38,0x88,0x58,0x8c,0x58,0xb0,0x1c,255,0
.even
sound_program:
 .byte 0xf3,0x31,0x00,0x1f
z_poll:
 .byte 0x3a,0xf0,0x1f,0xb7,0xca,z_poll-sound_program,0
 .byte 0x21,0xf1,0x1f,0x7e,0x32,0x11,0x7f,0x23,0x7e,0x32,0x11,0x7f,0x23,0x7e,0x32,0x11,0x7f
 .byte 0x3a,0xf4,0x1f,0x3c,0x32,0xf4,0x1f,0xaf,0x32,0xf0,0x1f,0xc3,z_poll-sound_program,0
sound_program_end:
.even
