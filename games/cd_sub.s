| Sega CD Sub-CPU (12.5 MHz 68000) driver.
| Parses ISO9660 Root Directory (Sector 18), loads STAMPS.BIN and PCM.BIN
| via CDC Sector DMA, renders the ASIC affine Trace Table every frame, and
| synthesizes multi-channel stereo PCM on the Ricoh RF5C164.
.equ GA_BASE,  0xff8000
.equ GA_MEM,   0xff8002
.equ GA_FLAGS, 0xff800f
.equ GA_CMD0,  0xff8010
.equ GA_CMD1,  0xff8012
.equ GA_CMD2,  0xff8014
.equ GA_CMD3,  0xff8016
.equ GA_CMD4,  0xff8018
.equ GA_STAT0, 0xff8020
.equ GA_IEN,   0xff8032
.equ CDC_LBA,  0xff8040
.equ CDC_CNT,  0xff8042
.equ CDC_DHI,  0xff8044
.equ CDC_DLO,  0xff8046
.equ CDC_TRIG, 0xff8048
.equ ASIC_CTL, 0xff8058
.equ ASIC_MAP, 0xff805a
.equ ASIC_VCL, 0xff805c
.equ ASIC_IMG, 0xff805e
.equ ASIC_OFF, 0xff8060
.equ ASIC_WID, 0xff8062
.equ ASIC_HGT, 0xff8064
.equ ASIC_TRB, 0xff8066

.equ RF_ENV,   0xff0001
.equ RF_PAN,   0xff0003
.equ RF_STPL,  0xff0005
.equ RF_STPH,  0xff0007
.equ RF_LOOPL, 0xff0009
.equ RF_LOOPH, 0xff000b
.equ RF_START, 0xff000d
.equ RF_CTL,   0xff000f
.equ RF_MASK,  0xff0011

.equ ISO_BUF,  0x040000
.equ WRAM,     0x080000
.equ TRACE_OFF,0x09e000

.section .text
.long 0x0007fff0, sub_start
.rept 23
.long sub_rte
.endr
.long sub_irq_gfx
.long sub_irq_vbl
.long sub_irq_timer
.rept 36
.long sub_rte
.endr

.org 0x200
sub_start:
 move.w #0x2700,%sr
 move.b #0x0e,GA_IEN
 move.w #0x0000,GA_MEM

 | Parse ISO9660 Root Directory Sector 18 via CDC DMA into ISO_BUF.
 move.w #18,CDC_LBA
 move.w #1,CDC_CNT
 move.l #ISO_BUF,CDC_DHI
 move.w #1,CDC_TRIG

 lea ISO_BUF,%a0
find_entries:
 moveq #0,%d0
 move.b (%a0),%d0
 beq entries_done
 moveq #0,%d1
 move.b 32(%a0),%d1
 cmpi.b #'S',33(%a0)
 bne check_pcm
 cmpi.b #'T',34(%a0)
 bne next_entry
 | Found STAMPS.BIN;1 -> DMA into Word-RAM ($080000).
 move.l 6(%a0),%d2
 move.l 14(%a0),%d3
 addi.l #2047,%d3
 lsr.l #8,%d3
 lsr.l #3,%d3
 move.w %d2,CDC_LBA
 move.w %d3,CDC_CNT
 move.l #WRAM,CDC_DHI
 move.w #1,CDC_TRIG
 bra next_entry
check_pcm:
 cmpi.b #'P',33(%a0)
 bne next_entry
 cmpi.b #'C',34(%a0)
 bne next_entry
 | Found PCM.BIN;1 -> select RF5C164 bank 0 and DMA 4 KB into Wave RAM.
 move.b #0x80,RF_CTL
 move.l 6(%a0),%d2
 move.l 14(%a0),%d3
 addi.l #2047,%d3
 lsr.l #8,%d3
 lsr.l #3,%d3
 move.w %d2,CDC_LBA
 move.w %d3,CDC_CNT
 move.l #0xff2000,CDC_DHI
 move.w #1,CDC_TRIG
next_entry:
 adda.l %d0,%a0
 bra find_entries

entries_done:
 | Configure RF5C164: Ch0 bass loop, Ch1 snare burst, Ch2 lead loop, Ch3 laser.
 move.b #0xc0,RF_CTL
 move.b #0x80,RF_ENV
 move.b #0xaf,RF_PAN
 move.b #0x00,RF_STPL
 move.b #0x03,RF_STPH
 move.b #0x00,RF_LOOPL
 move.b #0x00,RF_LOOPH
 move.b #0x00,RF_START

 move.b #0xc1,RF_CTL
 move.b #0xa0,RF_ENV
 move.b #0xfa,RF_PAN
 move.b #0x00,RF_STPL
 move.b #0x08,RF_STPH
 move.b #0xff,RF_LOOPL
 move.b #0x0f,RF_LOOPH
 move.b #0x04,RF_START

 move.b #0xc2,RF_CTL
 move.b #0x60,RF_ENV
 move.b #0x8f,RF_PAN
 move.b #0x00,RF_STPL
 move.b #0x05,RF_STPH
 move.b #0x00,RF_LOOPL
 move.b #0x08,RF_LOOPH
 move.b #0x08,RF_START

 move.b #0xc3,RF_CTL
 move.b #0xb0,RF_ENV
 move.b #0xff,RF_PAN
 move.b #0x00,RF_STPL
 move.b #0x08,RF_STPH
 move.b #0xff,RF_LOOPL
 move.b #0x0f,RF_LOOPH
 move.b #0x0c,RF_START

 | Enable Ch0 bass + Ch2 lead immediately; Ch1/Ch3 triggered on demand.
 move.b #0xfa,RF_MASK

 | Hand initial empty Word-RAM back and notify Main CPU ready (bit 0).
 move.w #0x0001,GA_MEM
 move.b #0x01,GA_FLAGS
 move.w #0x2000,%sr

sub_loop:
 btst #1,GA_MEM+1
 beq sub_loop

 | Read Main commands: CMD0=mode, CMD1=angle(0..255), CMD2=depth/zoom, CMD3=cx, CMD4=audio_cmd.
 move.w GA_CMD0,%d0
 move.w GA_CMD1,%d1
 move.w GA_CMD2,%d2
 move.w GA_CMD3,%d3
 move.w GA_CMD4,%d4
 bsr update_pcm
 cmpi.w #2,%d0
 beq build_vortex

build_trench:
 | Solaris Trench: 112 perspective rows (320x112) mapped with camera banking & lateral tracking.
 movea.w %d3,%a3
 andi.w #255,%d1
 lea sin_tab,%a2
 move.w %d1,%d5
 add.w %d5,%d5
 move.w (%a2,%d5.w),%d6      | d6 = sin(angle) * 256
 addi.w #64,%d1
 andi.w #255,%d1
 add.w %d1,%d1
 move.w (%a2,%d1.w),%d7      | d7 = cos(angle) * 256

 lea TRACE_OFF,%a0
 lea inv_tab,%a1
 moveq #0,%d4                | row = 0..111
trench_row:
 move.w %d4,%d5
 add.w %d5,%d5
 move.w (%a1,%d5.w),%d5      | d5 = scale z = 200..20
 | dX = (cos * z) >> 4, dY = (sin * z) >> 4 (5.11 fixed-point)
 move.w %d7,%d0
 muls.w %d5,%d0
 asr.l #4,%d0
 move.w %d6,%d1
 muls.w %d5,%d1
 asr.l #4,%d1
 | Xs = (1024 + ((px-148)<<2) - ((160 * dX) >> 8)) & 2047
 move.w %d0,%d3
 muls.w #160,%d3
 asr.l #8,%d3
 neg.w %d3
 addi.w #1024,%d3
 mov.w %d0,-(%a7)
 move.w %a3,%d0
 subi.w #148,%d0
 asl.w #2,%d0
 add.w %d0,%d3
 mov.w (%a7)+,%d0
 andi.w #2047,%d3
 | Ys = (cam_y + (z << 4)) & 2047
 lsl.w #4,%d5
 add.w %d2,%d5
 andi.w #2047,%d5
 move.w %d3,(%a0)+
 move.w %d5,(%a0)+
 move.w %d0,(%a0)+
 move.w %d1,(%a0)+
 addq.w #1,%d4
 cmpi.w #112,%d4
 blt trench_row

 move.w #0x0001,ASIC_CTL
 move.w #0x0000,ASIC_MAP
 move.w #13,ASIC_VCL
 move.w #0x8000,ASIC_IMG
 move.w #0x0000,ASIC_OFF
 move.w #320,ASIC_WID
 move.w #112,ASIC_HGT
 move.w #0x7800,ASIC_TRB
 bra hand_back

build_vortex:
 | Chrono Rift: 160 rows (320x160) spinning & zooming around (128,128).
 andi.w #255,%d1
 lea sin_tab,%a2
 move.w %d1,%d5
 add.w %d5,%d5
 move.w (%a2,%d5.w),%d6      | sin * 256
 addi.w #64,%d1
 andi.w #255,%d1
 add.w %d1,%d1
 move.w (%a2,%d1.w),%d7      | cos * 256
 | d2 = zoom step (180..360)
 muls.w %d2,%d7
 asr.l #5,%d7                | dX = cos * zoom >> 5
 muls.w %d2,%d6
 asr.l #5,%d6                | dY = sin * zoom >> 5

 lea TRACE_OFF,%a0
 moveq #0,%d4
vortex_row:
 move.w %d4,%d5
 subi.w #80,%d5              | dy = row - 80
 | Xs = 1024 - (160*dX >> 8) + (dy*dY >> 8)
 move.w %d7,%d0
 muls.w #160,%d0
 asr.l #8,%d0
 move.w %d6,%d1
 muls.w %d5,%d1
 asr.l #8,%d1
 move.w #1024,%d3
 sub.w %d0,%d3
 add.w %d1,%d3
 andi.w #2047,%d3
 | Ys = 1024 - (160*dY >> 8) - (dy*dX >> 8)
 move.w %d6,%d0
 muls.w #160,%d0
 asr.l #8,%d0
 move.w %d7,%d1
 muls.w %d5,%d1
 asr.l #8,%d1
 move.w #1024,%d5
 sub.w %d0,%d5
 sub.w %d1,%d5
 andi.w #2047,%d5
 move.w %d3,(%a0)+
 move.w %d5,(%a0)+
 move.w %d7,(%a0)+
 move.w %d6,(%a0)+
 addq.w #1,%d4
 cmpi.w #160,%d4
 blt vortex_row

 move.w #0x0001,ASIC_CTL
 move.w #0x0000,ASIC_MAP
 move.w #19,ASIC_VCL
 move.w #0x8000,ASIC_IMG
 move.w #0x0000,ASIC_OFF
 move.w #320,ASIC_WID
 move.w #160,ASIC_HGT
 move.w #0x7800,ASIC_TRB

hand_back:
 move.w #0x0001,GA_MEM
 bra sub_loop

update_pcm:
 | d4 = (bass_step_idx << 8) | trigger_flags (bit 0 = snare, bit 1 = laser, bit 2 = melody step)
 move.w %d4,%d5
 lsr.w #8,%d5
 andi.w #15,%d5
 lea pcm_steps,%a5
 move.b (%a5,%d5.w),%d5
 move.b #0xc0,RF_CTL
 move.b %d5,RF_STPH
 move.b #0xfa,%d5
 btst #0,%d4
 beq 1f
 bclr #1,%d5
1:
 btst #1,%d4
 beq 2f
 bclr #3,%d5
2:
 move.b #0xff,RF_MASK
 move.b %d5,RF_MASK
 rts

sub_irq_gfx:
sub_irq_vbl:
sub_irq_timer:
sub_rte:
 rte

.align 2
pcm_steps:
 .byte 3,3,4,4,5,5,4,3,3,4,6,5,4,5,6,7
.align 2
sin_tab:
 .word 0,6,13,19,25,31,38,44,50,56,62,68,74,80,86,92
 .word 98,104,109,115,121,126,132,137,142,147,152,157,162,167,172,177
 .word 181,185,190,194,198,202,206,209,213,216,220,223,226,229,231,234
 .word 237,239,241,243,245,247,248,250,251,252,253,254,255,255,256,256
 .word 256,256,256,255,255,254,253,252,251,250,248,247,245,243,241,239
 .word 237,234,231,229,226,223,220,216,213,209,206,202,198,194,190,185
 .word 181,177,172,167,162,157,152,147,142,137,132,126,121,115,109,104
 .word 98,92,86,80,74,68,62,56,50,44,38,31,25,19,13,6
 .word 0,-6,-13,-19,-25,-31,-38,-44,-50,-56,-62,-68,-74,-80,-86,-92
 .word -98,-104,-109,-115,-121,-126,-132,-137,-142,-147,-152,-157,-162,-167,-172,-177
 .word -181,-185,-190,-194,-198,-202,-206,-209,-213,-216,-220,-223,-226,-229,-231,-234
 .word -237,-239,-241,-243,-245,-247,-248,-250,-251,-252,-253,-254,-255,-255,-256,-256
 .word -256,-256,-256,-255,-255,-254,-253,-252,-251,-250,-248,-247,-245,-243,-241,-239
 .word -237,-234,-231,-229,-226,-223,-220,-216,-213,-209,-206,-202,-198,-194,-190,-185
 .word -181,-177,-172,-167,-162,-157,-152,-147,-142,-137,-132,-126,-121,-115,-109,-104
 .word -98,-92,-86,-80,-74,-68,-62,-56,-50,-44,-38,-31,-25,-19,-13,-6
inv_tab:
 .word 200,185,172,160,150,141,133,126,120,114,109,104,100,96,92,89
 .word 86,83,80,77,75,73,71,69,67,65,63,62,60,59,57,56
 .word 55,53,52,51,50,49,48,47,46,45,44,44,43,42,41,41
 .word 40,39,39,38,38,37,36,36,35,35,34,34,33,33,32,32
 .word 32,31,31,30,30,30,29,29,29,28,28,28,27,27,27,26
 .word 26,26,26,25,25,25,25,24,24,24,24,23,23,23,23,23
 .word 22,22,22,22,22,21,21,21,21,21,20,20,20,20,20,20
