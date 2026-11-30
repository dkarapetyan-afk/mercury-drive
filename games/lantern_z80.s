; Lantern Tide - the Neo Geo's sound processor. It sets the YM2610 up and then waits; the 68000
; sends a byte for each event, which arrives as a non-maskable interrupt:
;   $20-$2F  step n of the tune: a square-wave note that dies away with an FM note an octave
;            under it, and the bar's bass note
;   $40      a lantern lit: one FM bell note
        .org 0
        di
        jp main
        .org 0x38
        ei
        reti
        .org 0x66
nmi:    push af
        push bc
        push de
        push hl
        in a, (0x00)
        ld b, a
        cp 0x40
        jr z, bell
        and 0xf0
        cp 0x20
        jr nz, done
        ld a, b
        and 15
        ld c, a
        add a, a
        ld e, a
        ld d, 0
        ld hl, notes
        add hl, de
        ld d, 0x00                      ; channel A: period, then the envelope starts again
        ld e, (hl)
        call ym
        inc hl
        ld d, 0x01
        ld e, (hl)
        call ym
        ld de, 0x0d00
        call ym
        ld a, c                         ; the same step on FM channel 2: pitch, key off, key on
        add a, a
        add a, 40
        ld e, a
        ld d, 0
        ld hl, notes
        add hl, de
        ld d, 0xa6
        ld e, (hl)
        call ym
        inc hl
        ld d, 0xa2
        ld e, (hl)
        call ym
        ld de, 0x2802
        call ym
        ld de, 0x28f2
        call ym
        ld a, c
        and 3
        jr nz, done
        ld a, c                         ; first step of a bar: the bass on channel B
        rrca
        and 6
        add a, 32
        ld e, a
        ld d, 0
        ld hl, notes
        add hl, de
        ld d, 0x02
        ld e, (hl)
        call ym
        inc hl
        ld d, 0x03
        ld e, (hl)
        call ym
        jr done
bell:   ld de, 0x2801                   ; key off, then on: channel 1, all four operators
        call ym
        ld de, 0x28f1
        call ym
done:   ld a, b
        out (0x0c), a                   ; the reply
        pop hl
        pop de
        pop bc
        pop af
        retn

; d = register, e = value, once the chip is free
ym:     in a, (0x04)
        rlca
        jr c, ym
        ld a, d
        out (0x04), a
        ld a, e
        out (0x05), a
        ret

main:   ld sp, 0xffff
        im 1
        ld hl, setup
        ld b, (setup_end-setup)/2
1:      ld d, (hl)
        inc hl
        ld e, (hl)
        inc hl
        call ym
        djnz 1b
        ld a, 1
        out (0x08), a                   ; commands may now interrupt
2:      jr 2b

; square waves: A and B on, B at a steady level, A following the envelope (about a quarter second);
; FM channel 1 (the bell): one operator sounding, struck and dying away; FM channel 2 (the tune):
; one operator shaping another, the brightness fading faster than the note
setup:  .db 0x07, 0x3c, 0x08, 0x10, 0x09, 0x0c, 0x0a, 0x00, 0x0b, 0xa1, 0x0c, 0x07
        .db 0x22, 0x00, 0x27, 0x00, 0x28, 0x01
        .db 0x31, 0x01, 0x35, 0x01, 0x39, 0x01, 0x3d, 0x01, 0x41, 0x08, 0x45, 0x7f, 0x49, 0x7f, 0x4d, 0x7f
        .db 0x51, 0x1f, 0x55, 0x1f, 0x59, 0x1f, 0x5d, 0x1f, 0x61, 0x0c, 0x65, 0x00, 0x69, 0x00, 0x6d, 0x00
        .db 0x71, 0x04, 0x75, 0x00, 0x79, 0x00, 0x7d, 0x00, 0x81, 0x28, 0x85, 0x0f, 0x89, 0x0f, 0x8d, 0x0f
        .db 0xb1, 0x07, 0xb5, 0xc0, 0xa5, 0x2e, 0xa1, 0x69
        .db 0x32, 0x02, 0x36, 0x01, 0x3a, 0x01, 0x3e, 0x01, 0x42, 0x26, 0x46, 0x7f, 0x4a, 0x0a, 0x4e, 0x7f
        .db 0x52, 0x1f, 0x56, 0x1f, 0x5a, 0x1f, 0x5e, 0x1f, 0x62, 0x0b, 0x66, 0x00, 0x6a, 0x08, 0x6e, 0x00
        .db 0x72, 0x02, 0x76, 0x00, 0x7a, 0x04, 0x7e, 0x00, 0x82, 0x27, 0x86, 0x0f, 0x8a, 0x47, 0x8e, 0x0f
        .db 0xb2, 0x14, 0xb6, 0xc0
setup_end:
notes:  .incbin "notes.bin"
