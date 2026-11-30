; Kelp Drift - Game Gear. An original demonstration program for Mercury Drive.
; A small submarine drifts along a sea bed and gathers twelve pearls. The background is one tile map
; shown as three bands moving at different speeds: a line interrupt every forty lines gives the
; next band its own scroll value. The submarine, the pearls and its bubbles are sprites, the count
; is drawn in tiles in front of them, and the tune uses the three tone channels with the stereo port.
        .equ VDPD, 0xbe
        .equ VDPC, 0xbf
        .equ PSG, 0x7f
        .equ frame, 0xc000
        .equ vbl, 0xc002
        .equ split, 0xc003
        .equ sfar, 0xc004               ; the three bands' scroll values, in the order they are used
        .equ smid, 0xc005
        .equ sflr, 0xc006
        .equ px, 0xc007
        .equ py, 0xc008
        .equ count, 0xc009
        .equ state, 0xc00a
        .equ sfx, 0xc00b
        .equ seed, 0xc00c
        .equ spawn, 0xc00e
        .equ keys, 0xc00f
        .equ pearls, 0xc010             ; six of x, y (y = 0: none)
        .equ bubbles, 0xc020            ; three of x, y
        .equ mvol, 0xc02e
        .equ nspr, 0xc02f
        .equ sat_y, 0xc040
        .equ sat_xn, 0xc060

        .org 0
        di
        im 1
        ld sp, 0xdff0
        jp start

        .org 0x38
        jp irq

        .org 0x66
        retn

; Both interrupts come here. A line interrupt gives the next band its scroll value; the frame
; interrupt puts the top strip back at rest and wakes the main loop.
irq:    push af
        in a, (VDPC)
        rlca
        jr c, 2f
        push hl
        ld a, (split)
        cp 3
        jr nc, 1f
        ld hl, sfar
        add a, l
        ld l, a
        ld a, (hl)
        out (VDPC), a
        ld a, 0x88
        out (VDPC), a
1:      ld hl, split
        inc (hl)
        pop hl
        pop af
        ei
        ret
2:      xor a
        out (VDPC), a
        ld a, 0x88
        out (VDPC), a
        xor a
        ld (split), a
        inc a
        ld (vbl), a
        pop af
        ei
        ret

start:  ld hl, vdpregs
        ld b, vdpregs_end-vdpregs
        ld c, VDPC
        otir
        xor a                           ; video memory cleared
        out (VDPC), a
        ld a, 0x40
        out (VDPC), a
        ld bc, 0x4000
1:      xor a
        out (VDPD), a
        dec bc
        ld a, b
        or c
        jr nz, 1b
        ld hl, bgtiles
        ld de, 0x4000
        ld bc, bgtiles_end-bgtiles
        call load
        ld hl, sprtiles
        ld de, 0x6000
        ld bc, sprtiles_end-sprtiles
        call load
        ld hl, fonttiles
        ld de, 0x7000
        ld bc, 2048
        call load
        ld hl, nametable
        ld de, 0x7800
        ld bc, 1792
        call load
        ld hl, palette
        ld de, 0xc000
        ld bc, 64
        call load
        ld a, 0x9f                      ; the sound chip quiet, then every channel to its side
        out (PSG), a
        ld a, 0xbf
        out (PSG), a
        ld a, 0xdf
        out (PSG), a
        ld a, 0xff
        out (PSG), a
        ld a, 0xbd                      ; melody both sides, bass left, effects right
        out (0x06), a
        ld hl, 0x1357
        ld (seed), hl
        xor a
        ld (sfar), a
        ld (smid), a
        ld (sflr), a
        call newgame
        call sprites
        ld a, 0xe0                      ; picture on, frame interrupts on
        out (VDPC), a
        ld a, 0x81
        out (VDPC), a
        ei
mainloop:
        halt
        ld a, (vbl)
        or a
        jr z, mainloop
        xor a
        ld (vbl), a
        call draw
        in a, (0xdc)                    ; the pad, and Start on its own port
        cpl
        and 0x3f
        ld b, a
        in a, (0x00)
        cpl
        and 0x80
        or b
        ld (keys), a
        call game
        call sprites
        call music
        jr mainloop

; hl = source, de = place in video memory with the write bits, bc = bytes
load:   ld a, e
        out (VDPC), a
        ld a, d
        out (VDPC), a
1:      ld a, (hl)
        out (VDPD), a
        inc hl
        dec bc
        ld a, b
        or c
        jr nz, 1b
        ret

newgame:
        ld a, 104
        ld (px), a
        ld a, 88
        ld (py), a
        xor a
        ld (count), a
        ld (state), a
        ld (sfx), a
        ld hl, pearls
        ld b, 18
1:      ld (hl), a
        inc hl
        djnz 1b
        ld a, 20
        ld (spawn), a
        ret

; The sprite table, the count and the message line go to the video chip. This runs straight after
; the frame interrupt, long before the first line interrupt, so the two never meet at the port.
draw:   xor a
        out (VDPC), a
        ld a, 0x7f
        out (VDPC), a
        ld hl, sat_y
        ld a, (nspr)
        or a
        jr z, 2f
        ld b, a
1:      ld a, (hl)
        out (VDPD), a
        inc hl
        djnz 1b
2:      ld a, 0xd0                      ; the end of the list
        out (VDPD), a
        ld a, 0x80
        out (VDPC), a
        ld a, 0x7f
        out (VDPC), a
        ld hl, sat_xn
        ld a, (nspr)
        add a, a
        jr z, 2f
        ld b, a
1:      ld a, (hl)
        out (VDPD), a
        inc hl
        djnz 1b
2:      ld a, 0xdc                      ; the count: row 3, columns 14 and 15
        out (VDPC), a
        ld a, 0x78
        out (VDPC), a
        ld a, (count)
        ld c, 0x90
        cp 10
        jr c, 1f
        sub 10
        inc c
1:      ld b, a
        ld a, c
        out (VDPD), a
        ld a, 0x11
        out (VDPD), a
        ld a, b
        add a, 0x90
        out (VDPD), a
        ld a, 0x11
        out (VDPD), a
        ld a, 0x0e                      ; the message: row 4 from column 7
        out (VDPC), a
        ld a, 0x79
        out (VDPC), a
        ld hl, t_blank
        ld a, (state)
        or a
        jr z, 1f
        ld hl, t_again
1:      ld b, 12
1:      ld a, (hl)
        add a, 0x60                     ; letter to tile: 384 + code - 32
        out (VDPD), a
        ld a, 0x11
        out (VDPD), a
        inc hl
        djnz 1b
        ret

random: ld hl, (seed)
        ld a, h
        rra
        ld a, l
        rra
        xor h
        ld h, a
        ld a, l
        rra
        ld a, h
        rra
        xor l
        ld l, a
        xor h
        ld h, a
        ld (seed), hl
        ret

; One step of the game.
game:   ld hl, (frame)
        inc hl
        ld (frame), hl
        ld a, (keys)
        ld c, a
        ld a, (state)
        or a
        jr z, play
        bit 7, c                        ; all gathered: Start begins again
        ret z
        jp newgame
play:   ld a, (px)
        bit 2, c
        jr z, 1f
        sub 2
1:      bit 3, c
        jr z, 1f
        add a, 2
1:      cp 48
        jr nc, 1f
        ld a, 48
1:      cp 193
        jr c, 1f
        ld a, 192
1:      ld (px), a
        ld a, (py)
        bit 0, c
        jr z, 1f
        sub 2
1:      bit 1, c
        jr z, 1f
        add a, 2
1:      cp 42
        jr nc, 1f
        ld a, 42
1:      cp 151
        jr c, 1f
        ld a, 150
1:      ld (py), a
        ; the three bands move left at their own speeds; button 1 hurries
        ld a, (sflr)
        sub 2
        bit 4, c
        jr z, 1f
        dec a
1:      ld (sflr), a
        ld a, (smid)
        dec a
        ld (smid), a
        ld a, (frame)
        rra
        jr c, 1f
        ld a, (sfar)
        dec a
        ld (sfar), a
1:      ; the pearls drift with the water; one within reach is gathered
        ld ix, pearls
        ld b, 6
pearl:  ld a, (ix+1)
        or a
        jr z, 4f
        ld a, (ix+0)
        dec a
        bit 4, c
        jr z, 1f
        dec a
1:      ld (ix+0), a
        cp 40
        jr nc, 2f
        ld (ix+1), 0
        jr 4f
2:      ld a, (px)
        add a, 4
        sub (ix+0)
        jr nc, 3f
        neg
3:      cp 10
        jr nc, 4f
        ld a, (py)
        add a, 4
        sub (ix+1)
        jr nc, 3f
        neg
3:      cp 10
        jr nc, 4f
        ld (ix+1), 0
        ld a, 16
        ld (sfx), a
        ld hl, count
        inc (hl)
        ld a, (hl)
        cp 12
        jr nz, 4f
        ld a, 1
        ld (state), a
4:      inc ix
        inc ix
        djnz pearl
        ; a new pearl now and then, at the right edge
        ld hl, spawn
        dec (hl)
        jr nz, 4f
        ld (hl), 36
        call random
        ld d, a
        ld ix, pearls
        ld b, 6
1:      ld a, (ix+1)
        or a
        jr z, 2f
        inc ix
        inc ix
        djnz 1b
        jr 4f
2:      ld a, d
        and 0x7f
        cp 92
        jr c, 3f
        sub 40
3:      add a, 50
        ld (ix+1), a
        ld (ix+0), 212
4:      ; bubbles rise from the submarine and are left behind
        ld ix, bubbles
        ld b, 3
bubble: ld a, (ix+1)
        or a
        jr nz, 2f
        ld a, (frame)
        add a, b
        add a, b
        add a, b
        add a, b
        add a, b
        and 15
        jr nz, 4f
        ld a, (px)
        ld (ix+0), a
        ld a, (py)
        ld (ix+1), a
        jr 4f
2:      dec a
        cp 42
        jr nc, 3f
        xor a
3:      ld (ix+1), a
        ld a, (ix+0)
        dec a
        ld (ix+0), a
        cp 44
        jr nc, 4f
        ld (ix+1), 0
4:      inc ix
        inc ix
        djnz bubble
        ret

; The sprite list for the next picture: the submarine (four sprites), pearls, bubbles.
sprites:
        xor a
        ld (nspr), a
        ld hl, sat_y
        ld de, sat_xn
        ld a, (frame)
        and 4
        ld (ix_t), a                    ; which of the two submarine pictures
        ld a, (px)
        ld b, a
        ld a, (py)
        dec a
        ld c, a
        ld a, (ix_t)
        call addspr
        ld a, b
        add a, 8
        ld b, a
        ld a, (ix_t)
        inc a
        call addspr
        ld a, c
        add a, 8
        ld c, a
        ld a, (ix_t)
        add a, 3
        call addspr
        ld a, b
        sub 8
        ld b, a
        ld a, (ix_t)
        add a, 2
        call addspr
        ld ix, pearls
        ld a, 6
1:      push af
        ld a, (ix+1)
        or a
        jr z, 2f
        dec a
        ld c, a
        ld b, (ix+0)
        ld a, (frame)
        rrca
        rrca
        rrca
        and 1
        add a, 8
        call addspr
2:      inc ix
        inc ix
        pop af
        dec a
        jr nz, 1b
        ld a, 3
1:      push af
        ld a, (ix+1)
        or a
        jr z, 2f
        dec a
        ld c, a
        ld b, (ix+0)
        pop af
        push af
        and 1
        add a, 10
        call addspr
2:      inc ix
        inc ix
        pop af
        dec a
        jr nz, 1b
        ret
; a = picture, b = x, c = y - 1: one more sprite
addspr: ld (hl), c
        inc hl
        ex de, hl
        ld (hl), b
        inc hl
        ld (hl), a
        inc hl
        ex de, hl
        push hl
        ld hl, nspr
        inc (hl)
        pop hl
        ret
        .equ ix_t, 0xc03e

; A melody step every eight frames on channel 0, fading; the bar's bass note on channel 1; a rising
; chirp on channel 2 when a pearl is gathered.
music:  ld a, (frame)
        and 7
        jr nz, 2f
        ld a, (frame)
        rrca
        rrca
        rrca
        and 15
        ld e, a
        ld d, 0
        ld hl, notes
        add hl, de
        add hl, de
        ld a, (hl)
        out (PSG), a
        inc hl
        ld a, (hl)
        out (PSG), a
        ld a, 0x92
        out (PSG), a
        ld a, 2
        ld (mvol), a
        ld a, e
        and 3
        jr nz, 3f
        ld a, e
        rrca
        and 6
        add a, 32
        ld e, a
        ld hl, notes
        add hl, de
        ld a, (hl)
        out (PSG), a
        inc hl
        ld a, (hl)
        out (PSG), a
        ld a, 0xb5
        out (PSG), a
        jr 3f
2:      rra
        jr c, 3f
        ld a, (mvol)
        cp 13
        jr nc, 3f
        inc a
        ld (mvol), a
        or 0x90
        out (PSG), a
3:      ld a, (sfx)
        or a
        ret z
        dec a
        ld (sfx), a
        jr nz, 1f
        ld a, 0xdf
        out (PSG), a
        ret
1:      add a, a
        add a, a
        add a, 20
        ld b, a
        and 15
        or 0xc0
        out (PSG), a
        ld a, b
        rrca
        rrca
        rrca
        rrca
        and 15
        out (PSG), a
        ld a, 0xd3
        out (PSG), a
        ret

; mode 4, line interrupts every 40 lines; the picture is switched on when everything is loaded
vdpregs: .db 0x16, 0x80, 0xa0, 0x81, 0xff, 0x82, 0xff, 0x83, 0xff, 0x84, 0xff, 0x85, 0xff, 0x86
         .db 0x00, 0x87, 0x00, 0x88, 0x00, 0x89, 39, 0x8a
vdpregs_end:
t_blank: .ascii "            "
t_again: .ascii "PRESS START "
notes:   .incbin "notes.bin"
palette: .incbin "pal.bin"
nametable: .incbin "map.bin"
fonttiles: .incbin "font.bin"
sprtiles: .incbin "spr.bin"
sprtiles_end:
bgtiles: .incbin "bg.bin"
bgtiles_end:
