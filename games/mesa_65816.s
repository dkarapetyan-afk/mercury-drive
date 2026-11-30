; Mesa Glide - Super NES. An original demonstration program for Mercury Drive.
; A glider crosses a desert drawn by the rotation layer (mode 7) made into a receding floor: every
; line of it gets its own scaling from two tables the video chip reads by itself (HDMA). Above the
; horizon the same mechanism switches the screen to mode 1 for a far range of mesas and the count,
; and repaints the backdrop colour every few lines for the sky. Twelve sun discs stand on the floor
; as sprites placed by perspective. The sound processor is given a tiny program that passes register
; writes on to the sound chip, and the tune is played through it on one looped sample with echo.
.p816
.smart -
.a8
.i16

VH      = 81            ; the horizon's scanline, as the tables were made
; direct page
tmp     = $00
frame   = $10
camx    = $12
camz    = $14
count   = $16
mask    = $18
pad     = $1a
state   = $1c
sfx     = $1d
ready   = $1e
spcctr  = $1f
hofs    = $20
vofs    = $22
skyx    = $24
dz      = $26
adx     = $28
yoff    = $2a
prod    = $2c
sx      = $2e
txtptr  = $30
txtadr  = $32
bank    = $34
speed   = $36
dxs     = $38
ohi     = $40           ; sixteen bytes: the ninth x bit and the size bit of the first sixteen sprites
oam     = $0200

.segment "CODE"
reset:
    sei
    clc
    xce
    rep #$18
    sep #$20
    ldx #$1fff
    txs
    lda #$80
    sta $2100
    stz $4200
    stz $420b
    stz $420c
    ldx #$07ff
:   stz a:$0000,x
    dex
    bpl :-
    ldx #0                  ; every sprite below the picture
    lda #240
:   sta oam+1,x
    inx
    inx
    inx
    inx
    cpx #512
    bne :-
    jsr spc_upload
    ; registers that matter, from a table of address and value
    ldx #0
:   ldy regs,x
    lda regs+2,x
    sta a:$0000,y
    inx
    inx
    inx
    cpx #regs_end-regs
    bne :-
    ; the floor: its map in the low bytes and its tiles in the high bytes of the first half of video memory
    stz $2115
    ldx #$0000
    stx $2116
    stz $4300
    lda #$18
    sta $4301
    ldx #$8000
    stx $4302
    lda #$01
    sta $4304
    ldx #$4000
    stx $4305
    lda #$01
    sta $420b
    lda #$80
    sta $2115
    ldx #$0000
    stx $2116
    lda #$19
    sta $4301
    ldx #$c000
    stx $4302
    ldx #$4000
    stx $4305
    lda #$01
    sta $420b
    ; the far mesas, the letters, the sprites
    lda #$01
    sta $4300
    lda #$18
    sta $4301
    stz $4304
    ldx #$4000
    ldy #sky_tiles
    lda #>(sky_tiles_end-sky_tiles)
    xba
    lda #<(sky_tiles_end-sky_tiles)
    jsr vram
    ldx #$5000
    ldy #font
    lda #>1024
    xba
    lda #<1024
    jsr vram
    ldx #$5400
    ldy #sky_map
    lda #>2048
    xba
    lda #<2048
    jsr vram
    ldx #$6000
    ldy #objtiles
    lda #>4096
    xba
    lda #<4096
    jsr vram
    ; the text layer empty
    ldx #$5800
    stx $2116
    ldx #$0400
:   stz $2118
    stz $2119
    dex
    bne :-
    ; colours
    stz $2121
    stz $4300
    lda #$22
    sta $4301
    ldx #palette
    stx $4302
    ldx #512
    stx $4305
    lda #$01
    sta $420b
    ; the five tables the video chip follows down the screen
    ldx #0
:   lda hdma,x
    sta $4330,x
    inx
    cpx #80
    bne :-
    ldx #t_count
    stx txtptr
    ldx #$5800+1*32+2
    stx txtadr
    jsr text_now
    jsr new_game
    jsr step
    lda #$81
    sta $4200
    lda #$f8
    sta $420c
    lda #$0f
    sta $2100
main:
    lda #1
    sta ready
:   wai
    lda ready
    bne :-
:   lda $4212
    and #$01
    bne :-
    ldx $4218
    stx pad
    jsr step
    jsr music
    bra main

; x = place in video memory, y = source in bank 0, a (16 bits, set with xba) = bytes
vram:
    stx $2116
    sty $4302
    rep #$20
.a16
    sta $4305
    sep #$20
.a8
    lda #$01
    sta $420b
    rts

; --- vertical blank: hand the sprite table and this frame's positions to the video chip ---
nmi:
    rep #$30
    pha
    phx
    phy
    sep #$20
    lda $4210
    lda ready
    bne :+
    jmp @late
:   stz $2102
    stz $2103
    stz $4300
    lda #$04
    sta $4301
    ldx #oam
    stx $4302
    stz $4304
    ldx #544
    stx $4305
    lda #$01
    sta $420b
    lda hofs
    sta $210d
    lda hofs+1
    sta $210d
    lda vofs
    sta $210e
    lda vofs+1
    sta $210e
    lda camx
    sta $211f
    lda camx+1
    sta $211f
    lda camz
    sta $2120
    lda camz+1
    sta $2120
    lda skyx
    sta $210f
    lda skyx+1
    sta $210f
    lda #$80
    sta $2115
    ldx txtptr
    beq :+
    jsr text_now
:   ldx #$5800+1*32+8        ; the count, two digits
    stx $2116
    lda count
    ldy #$2010
    cmp #10
    bcc :+
    sbc #10
    iny
:   sty $2118
    clc
    adc #$10
    sta $2118
    lda #$20
    sta $2119
    stz ready
@late:
    rep #$30
    ply
    plx
    pla
    rti

; write the text at txtptr to the place txtadr of the text layer (in front of everything)
text_now:
    ldx txtadr
    stx $2116
    ldx txtptr
:   lda a:$0000,x
    beq :+
    sec
    sbc #32
    sta $2118
    lda #$20
    sta $2119
    inx
    bra :-
:   ldx #0
    stx txtptr
    rts

new_game:
    ldx #512
    stx camx
    ldx #0
    stx camz
    ldx #$0fff
    stx mask
    stz count
    stz state
    stz sfx
    rts

; --- one step of the game: the pad, the camera, and the sprite table for the next picture ---
step:
    rep #$20
.a16
    inc frame
    lda state
    and #$00ff
    beq @play
    ; all twelve gathered: the two lines of the message go up one a frame, then Start begins again
    cmp #1
    bne :+
    lda #t_won
    sta txtptr
    lda #$5800+4*32+6
    sta txtadr
    inc state
    bra @fly
:   cmp #2
    bne :+
    lda #t_again
    sta txtptr
    lda #$5800+6*32+10
    sta txtadr
    inc state
    bra @fly
:   cmp #3
    bne :+
    lda pad
    bit #$1000
    beq @fly
    lda #t_blank
    sta txtptr
    lda #$5800+4*32+6
    sta txtadr
    inc state
    bra @fly
:   lda #t_blank
    sta txtptr
    lda #$5800+6*32+6
    sta txtadr
    sep #$20
.a8
    jsr new_game
    rep #$20
.a16
@play:
@fly:
    stz bank
    lda pad
    bit #$0100              ; right
    beq :+
    lda camx
    clc
    adc #2
    sta camx
    lda #$0004
    sta bank
:   lda pad
    bit #$0200              ; left
    beq :+
    lda camx
    sec
    sbc #2
    sta camx
    lda #$4004
    sta bank
:   lda camx
    and #$03ff
    sta camx
    lda #2                  ; B hurries, Y holds back
    sta speed
    lda pad
    bit #$8000
    beq :+
    lda #4
    sta speed
:   lda pad
    bit #$4000
    beq :+
    lda #1
    sta speed
:   lda camz
    clc
    adc speed
    and #$03ff
    sta camz
    lda camx
    sec
    sbc #128
    sta hofs
    lda camz
    sec
    sbc #VH
    sta vofs
    lda camx
    lsr a
    lsr a
    sta skyx
    ; sprite 0 the glider (rocking a little, leaning into a turn), sprite 1 its shadow
    sep #$20
.a8
    lda #112
    sta oam
    lda frame
    lsr a
    lsr a
    lsr a
    lsr a
    and #1
    clc
    adc #150
    sta oam+1
    lda bank
    sta oam+2
    lda bank+1
    ora #$20
    sta oam+3
    lda #2
    sta ohi
    lda #120
    sta oam+4
    lda #204
    sta oam+5
    lda #$2c
    sta oam+6
    lda #$20
    sta oam+7
    stz ohi+1
    ; sprites 2-13: the discs still to be gathered
    ldx #0
@disc:
    ldy #0                  ; y = 0 until the disc is known to be in sight
    rep #$20
.a16
    lda mask
    and bits,x
    bne :+
    jmp @put
:   txa
    asl a
    tay
    lda spots+2,y
    sec
    sbc camz
    and #$03ff
    sta dz
    lda spots,y
    sec
    sbc camx
    and #$03ff
    cmp #$0200
    bcc :+
    ora #$fc00
:   sta dxs
    lda dxs                 ; (for its sign)
    bpl :+
    eor #$ffff
    inc a
:   sta adx
    ldy #0
    lda dz
    cmp #12
    bcs @far
    lda adx
    cmp #26
    bcs @far
    lda mask                ; flown over: gathered
    eor bits,x
    sta mask
    sep #$20
.a8
    inc count
    lda #24
    sta sfx
    lda count
    cmp #12
    bne :+
    lda #1
    sta state
:   jmp @put
.a16
@far:
    lda dz
    lsr a
    lsr a
    tay
    sep #$20
.a8
    lda recip,y
    sta yoff
    ldy #0
    lda yoff
    bne :+
    jmp @put                ; beyond sight, or behind
:   sta $4202
    lda adx
    sta $4203
    nop
    nop
    nop
    rep #$20
.a16
    lda $4216
    sta prod
    lda adx
    and #$ff00
    beq :+
    lda yoff
    and #$00ff
    cmp #20
    bcs @put
    xba
    clc
    adc prod
    sta prod
:   lda prod
    lsr a
    lsr a
    lsr a
    lsr a
    lsr a
    cmp #150
    bcs @put
    bit dxs
    bpl :+
    eor #$ffff
    inc a
:   clc
    adc #128
    sta sx
    lda yoff
    and #$00ff
    cmp #44
    bcs @near
    cmp #14
    bcs @mid
    ldy #$010e              ; far: the small picture
    bra @small
@mid:
    ldy #$010c
@small:
    sty tmp+2               ; picture, and y's low byte nonzero: shown
    lda sx
    sec
    sbc #8
    sta tmp
    lda yoff
    and #$00ff
    clc
    adc #VH-16+2
    sta tmp+4
    lda #0
    bra @shown
@near:
    ldy #$0108
    sty tmp+2
    lda sx
    sec
    sbc #16
    sta tmp
    lda yoff
    and #$00ff
    clc
    adc #VH-32+4
    sta tmp+4
    lda #2
@shown:
    sta tmp+6               ; size bit
    ldy #1
@put:
    ; x = disc number * 2; its sprite is number 2 + disc
    rep #$20
.a16
    txa
    asl a
    clc
    adc #8
    sta tmp+8               ; offset in the sprite table
    sep #$20
.a8
    cpy #0
    bne :+
    ldy tmp+8
    lda #240                ; out of sight: below the picture
    sta oam+1,y
    lda #0
    bra @hi
:   ldy tmp+8
    lda tmp
    sta oam,y
    lda tmp+4
    sta oam+1,y
    lda tmp+2
    sta oam+2,y
    lda #$20
    sta oam+3,y
    lda tmp+1
    and #1
    ora tmp+6
@hi:
    pha
    rep #$20
.a16
    txa
    lsr a
    tay
    sep #$20
.a8
    pla
    sta ohi+2,y
    inx
    inx
    cpx #24
    beq :+
    jmp @disc
:   ; pack the ninth x bits and size bits, four sprites a byte
    ldx #0
    ldy #0
:   lda ohi+3,x
    asl a
    asl a
    ora ohi+2,x
    asl a
    asl a
    ora ohi+1,x
    asl a
    asl a
    ora ohi,x
    sta oam+512,y
    inx
    inx
    inx
    inx
    iny
    cpy #4
    bne :-
    rts

; --- sound ---
; Send the sound processor's own loader a program (it sits waiting with $AA, $BB in its ports), start
; it, and set the sound chip up through it.
spc_upload:
:   lda $2140
    cmp #$aa
    bne :-
:   lda $2141
    cmp #$bb
    bne :-
    lda #$01
    sta $2141
    stz $2142
    lda #$02
    sta $2143
    lda #$cc
    sta $2140
:   cmp $2140
    bne :-
    ldx #0
:   lda spc_image,x
    sta $2141
    txa
    sta $2140
:   cmp $2140
    bne :-
    inx
    cpx #spc_end-spc_image
    bne :--
    stz $2141               ; no more data: run from $0200
    stz $2142
    lda #$02
    sta $2143
    txa
    inc a
    sta $2140
:   cmp $2140
    bne :-
    sta spcctr
    lda #$a5                ; the program says it is listening
:   cmp $2141
    bne :-
    ldx #0
:   lda dsp_init+1,x
    xba
    lda dsp_init,x
    jsr dsp
    inx
    inx
    cpx #dsp_end-dsp_init
    bne :-
    rts

; a = register of the sound chip, b (the other half of a) = value
dsp:
    sta $2141
    xba
    sta $2142
    lda spcctr
    inc a
    sta spcctr
    sta $2140
:   cmp $2140
    bne :-
    rts

; a melody step every eight frames on voice 0, the bar's bass note on voice 1; a rising run on
; voice 2 when a disc is gathered
music:
    lda sfx
    beq @tune
    dec sfx
    lda sfx
    and #3
    bne @tune
    lda #24
    sec
    sbc sfx
    lsr a
    and #$0e
    clc
    adc #8
    rep #$20
.a16
    and #$00ff
    tax
    lda notes,x
    asl a                   ; an octave up
    sta tmp
    sep #$20
.a8
    lda tmp
    xba
    lda #$22
    jsr dsp
    lda tmp+1
    xba
    lda #$23
    jsr dsp
    lda #$04
    xba
    lda #$4c
    jsr dsp
@tune:
    lda frame
    and #7
    bne @done
    rep #$20
.a16
    lda frame
    lsr a
    lsr a
    and #$001e
    tax
    sep #$20
.a8
    lda notes,x
    xba
    lda #$02
    jsr dsp
    lda notes+1,x
    xba
    lda #$03
    jsr dsp
    lda #$01
    xba
    lda #$4c
    jsr dsp
    txa
    and #6
    bne @done
    rep #$20
.a16
    txa
    lsr a
    lsr a
    clc
    adc #32
    tax
    sep #$20
.a8
    lda notes,x
    xba
    lda #$12
    jsr dsp
    lda notes+1,x
    xba
    lda #$13
    jsr dsp
    lda #$02
    xba
    lda #$4c
    jsr dsp
@done:
    rts

; --- data ---
regs:
    .word $2101
    .byte $63               ; sprites 16 and 32 wide, their tiles at $6000
    .word $2105
    .byte $09
    .word $2108
    .byte $54               ; the far mesas' map
    .word $2109
    .byte $58               ; the text's map
    .word $210b
    .byte $44
    .word $210c
    .byte $05
    .word $2110
    .byte $00
    .word $2110
    .byte $00
    .word $2111
    .byte $00
    .word $2111
    .byte $00
    .word $2112
    .byte $00
    .word $2112
    .byte $00
    .word $211a
    .byte $00
    .word $211b
    .byte $00
    .word $211b
    .byte $01
    .word $211c
    .byte $00
    .word $211c
    .byte $00
    .word $211d
    .byte $00
    .word $211d
    .byte $00
    .word $211e
    .byte $00
    .word $211e
    .byte $01
    .word $212c
    .byte $16
    .word $212d
    .byte $00
    .word $2130
    .byte $00
    .word $2131
    .byte $00
    .word $2133
    .byte $00
regs_end:
; five channels (3-7): the screen mode, the layers shown, the floor's two scalings, the backdrop colour
hdma:
    .byte $00, $05
    .word h_mode
    .byte $00
    .res 11, 0
    .byte $00, $2c
    .word h_tm
    .byte $00
    .res 11, 0
    .byte $02, $1b
    .word h_m7a
    .byte $00
    .res 11, 0
    .byte $02, $1e
    .word h_m7d
    .byte $00
    .res 11, 0
    .byte $03, $21
    .word h_sky
    .byte $00
    .res 11, 0
bits:
    .word 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048
; the sound chip: volumes, echo, the samples' table, three voices
dsp_init:
    .byte $6c, $20, $0c, $58, $1c, $58, $2c, $1c, $3c, $1c, $0d, $48, $6d, $40, $7d, $03
    .byte $0f, $7f, $1f, $00, $2f, $00, $3f, $00, $4f, $00, $5f, $00, $6f, $00, $7f, $00
    .byte $5d, $03, $2d, $00, $3d, $00, $4d, $03, $5c, $00
    .byte $00, $58, $01, $38, $04, $00, $05, $df, $06, $72
    .byte $10, $40, $11, $60, $14, $00, $15, $df, $16, $6e
    .byte $20, $48, $21, $48, $24, $00, $25, $ff, $26, $f6
    .byte $6c, $00
dsp_end:
t_count: .asciiz "DISCS 00/12"
t_won:   .asciiz "ALL TWELVE SUN DISCS"
t_again: .asciiz "PRESS START"
t_blank: .asciiz "                    "
notes:     .incbin "notes.bin"
spots:     .incbin "spots.bin"
recip:     .incbin "recip.bin"
h_mode:    .incbin "h_mode.bin"
h_tm:      .incbin "h_tm.bin"
h_m7a:     .incbin "h_m7a.bin"
h_m7d:     .incbin "h_m7d.bin"
h_sky:     .incbin "h_sky.bin"
spc_image: .incbin "spc.bin"
spc_end:
palette:   .incbin "pal.bin"
font:      .incbin "font.bin"
sky_map:   .incbin "sky_map.bin"
sky_tiles: .incbin "sky_tiles.bin"
sky_tiles_end:
objtiles:  .incbin "obj.bin"

.segment "HEADER"
    .byte "MESA GLIDE           "       ; 21 characters
    .byte $20, $00, $06, $00, $01, $00, $00
    .word $ffff, $0000                  ; checksum complement and checksum (set by the build)
.segment "VECTORS"
    .word 0, 0, 0, 0, 0, nmi, 0, 0
    .word 0, 0, 0, 0, 0, 0, reset, 0
.segment "BANK1"
    .incbin "m7map.bin"
    .incbin "m7tiles.bin"
