# Vertex Halo - PlayStation. An original demonstration program for Mercury Drive.
# A flyer threads twelve spinning rings. Every point is put through the geometry processor
# (rotation, translation and perspective in one command); the rings are Gouraud-shaded four-point
# polygons, additive where they have passed the flyer, the sky is one shaded polygon, the stars are
# single dots and the count is drawn from a 16-colour texture. Two frame buffers are swapped at the
# vertical blank, the pad is read through the controller port itself, and the tune is played by
# three voices of the sound chip on one looping ADPCM block.
    .equ FRAME, 0
    .equ BUF, 4
    .equ PAD, 8
    .equ SHX, 12
    .equ SHY, 16
    .equ BANK, 20
    .equ COUNT, 24
    .equ STATE, 28
    .equ SFX, 32
    .equ SEED, 36
    .equ FIRST, 40
    .equ FLASH, 44
    .equ TRAVEL, 48
    .equ SHIPDONE, 52
    .equ RINGS, 64                      # six of x, y, z, spin
    .equ TEXT, 160
    .equ SCRATCH, 192                   # screen points of the thing being drawn
    .equ SHIPZ, 320
    .equ VARS, 0x80100000
    .text
    .globl _start
_start:
    li      $sp, 0x801ffff0
    li      $t0, 0x40000000             # the geometry processor usable, interrupts off: everything is polled
    mtc0    $t0, $12
    lui     $s6, 0x1f80
    li      $s7, VARS                   # the program's variables, cleared
    move    $t0, $s7
    li      $t1, 128
0:  sw      $zero, 0($t0)
    addiu   $t0, 4
    addiu   $t1, -1
    bnez    $t1, 0b
    la      $a0, gp1_init
    li      $a1, (gp1_init_end-gp1_init)/4
1:  lw      $t0, 0($a0)
    addiu   $a0, 4
    sw      $t0, 0x1814($s6)
    addiu   $a1, -1
    bnez    $a1, 1b
    la      $a0, gp0_init               # drawing settings, then the letters and their colours
    li      $a1, (gp0_init_end-gp0_init)/4
    jal     gp0_list
    li      $t0, 160<<16                # the screen's centre and the distance of the picture plane
    ctc2    $t0, $24
    li      $t0, 120<<16
    ctc2    $t0, $25
    li      $t0, 160
    ctc2    $t0, $26
    ctc2    $zero, $27
    ctc2    $zero, $28
    jal     spu_init
    li      $t0, 0x2545f491
    sw      $t0, SEED($s7)
    jal     new_game
main:
1:  lw      $t0, 0x1070($s6)            # wait for the vertical blank
    andi    $t0, 1
    beqz    $t0, 1b
    li      $t0, -2
    sw      $t0, 0x1070($s6)
    lw      $t0, BUF($s7)               # show the buffer just drawn, draw into the other
    li      $t2, 0
    beqz    $t0, 2f
    li      $t2, 240
2:  sll     $t3, $t2, 10
    lui     $t4, 0x0500
    or      $t3, $t4
    sw      $t3, 0x1814($s6)
    xori    $t0, 1
    sw      $t0, BUF($s7)
    li      $t2, 0
    beqz    $t0, 3f
    li      $t2, 240
3:  sll     $t3, $t2, 10
    lui     $t4, 0xe300
    or      $t4, $t3
    sw      $t4, 0x1810($s6)
    addiu   $t3, $t2, 239
    sll     $t3, 10
    ori     $t3, 319
    lui     $t4, 0xe400
    or      $t4, $t3
    sw      $t4, 0x1810($s6)
    sll     $t3, $t2, 11
    lui     $t4, 0xe500
    or      $t4, $t3
    sw      $t4, 0x1810($s6)
    jal     read_pad
    jal     game
    jal     draw
    jal     music
    lw      $t0, FRAME($s7)
    addiu   $t0, 1
    sw      $t0, FRAME($s7)
    j       main

# a0 = words, a1 = how many: send them to the GPU's command port
gp0_list:
1:  lw      $t0, 0($a0)
    addiu   $a0, 4
    sw      $t0, 0x1810($s6)
    addiu   $a1, -1
    bnez    $a1, 1b
    jr      $ra

# a0 = angle (256 to the circle): v0 = sine, v1 = cosine, 4096 = one
sincos:
    la      $t0, sintab
    andi    $t1, $a0, 255
    sll     $t1, 1
    addu    $t1, $t0
    lh      $v0, 0($t1)
    addiu   $t1, $a0, 64
    andi    $t1, 255
    sll     $t1, 1
    addu    $t1, $t0
    lh      $v1, 0($t1)
    jr      $ra

# a0 = angle: the geometry processor's rotation becomes a turn about the line of sight
set_rot:
    addiu   $sp, -8
    sw      $ra, 0($sp)
    jal     sincos
    andi    $t0, $v1, 0xffff
    negu    $t1, $v0
    sll     $t1, 16
    or      $t0, $t1
    ctc2    $t0, $0
    sll     $t0, $v0, 16
    ctc2    $t0, $1
    andi    $t0, $v1, 0xffff
    ctc2    $t0, $2
    ctc2    $zero, $3
    li      $t0, 0x1000
    ctc2    $t0, $4
    lw      $ra, 0($sp)
    addiu   $sp, 8
    jr      $ra

# a0 = points (two words each), a1 = where their screen places go, a2 = how many
xform:
1:  lw      $t0, 0($a0)
    lw      $t1, 4($a0)
    mtc2    $t0, $0
    mtc2    $t1, $1
    addiu   $a0, 8
    nop
    .word   0x4a180001                  # rotate, translate, project
    nop
    mfc2    $t0, $14
    addiu   $a2, -1
    sw      $t0, 0($a1)
    addiu   $a1, 4
    bnez    $a2, 1b
    jr      $ra

# the pad, through the controller port: five bytes exchanged, the last two hold the buttons (0 = down)
read_pad:
    li      $t0, 0x40
    sh      $t0, 0x104a($s6)
    sh      $zero, 0x104a($s6)
    li      $t0, 0x0d
    sh      $t0, 0x1048($s6)
    li      $t0, 0x88
    sh      $t0, 0x104e($s6)
    li      $t0, 0x1003
    sh      $t0, 0x104a($s6)
    li      $t4, 0
    la      $a1, pad_seq
    addiu   $a3, $s7, SCRATCH
2:  li      $t0, -129
    sw      $t0, 0x1070($s6)
    lhu     $t0, 0x104a($s6)
    ori     $t0, 0x10
    sh      $t0, 0x104a($s6)
    addu    $t1, $a1, $t4
    lbu     $t1, 0($t1)
    sb      $t1, 0x1040($s6)
3:  lhu     $t0, 0x1044($s6)
    andi    $t0, 2
    beqz    $t0, 3b
    lbu     $t0, 0x1040($s6)
    addu    $t1, $a3, $t4
    sb      $t0, 0($t1)
    li      $t2, 4000                   # the pad's acknowledge, or a time-out
4:  lw      $t0, 0x1070($s6)
    andi    $t0, 0x80
    bnez    $t0, 5f
    addiu   $t2, -1
    bnez    $t2, 4b
5:  addiu   $t4, 1
    li      $t0, 5
    bne     $t4, $t0, 2b
    sh      $zero, 0x104a($s6)
    lbu     $t0, 3($a3)
    lbu     $t1, 4($a3)
    sll     $t1, 8
    or      $t0, $t1
    nor     $t0, $t0, $zero
    andi    $t0, 0xffff
    lbu     $t1, 1($a3)                 # no pad answering: nothing held
    li      $t2, 0x41
    beq     $t1, $t2, 6f
    li      $t0, 0
6:  sw      $t0, PAD($s7)
    jr      $ra

# a pseudo-random number in v0
random:
    lw      $v0, SEED($s7)
    li      $t0, 1103515245
    multu   $v0, $t0
    mflo    $v0
    addiu   $v0, 12345
    sw      $v0, SEED($s7)
    srl     $v0, 8
    jr      $ra

# a0 = ring: a new place for it
place:
    addiu   $sp, -8
    sw      $ra, 0($sp)
    jal     random
    andi    $t0, $v0, 0xff
    addiu   $t0, -128
    sw      $t0, 0($a0)
    srl     $t0, $v0, 9
    andi    $t0, 0x7f
    addiu   $t0, -64
    sw      $t0, 4($a0)
    lw      $ra, 0($sp)
    addiu   $sp, 8
    jr      $ra

new_game:
    addiu   $sp, -8
    sw      $ra, 0($sp)
    sw      $zero, SHX($s7)
    sw      $zero, SHY($s7)
    sw      $zero, BANK($s7)
    sw      $zero, COUNT($s7)
    sw      $zero, STATE($s7)
    sw      $zero, SFX($s7)
    sw      $zero, FIRST($s7)
    sw      $zero, FLASH($s7)
    addiu   $a0, $s7, RINGS
    li      $s0, 0
1:  jal     place
    sll     $t0, $s0, 8                 # 256 apart, the first well ahead
    addiu   $t0, 700
    sw      $t0, 8($a0)
    sll     $t0, $s0, 5
    sw      $t0, 12($a0)
    addiu   $a0, 16
    addiu   $s0, 1
    li      $t0, 6
    bne     $s0, $t0, 1b
    lw      $ra, 0($sp)
    addiu   $sp, 8
    jr      $ra

# One step of the game.
game:
    addiu   $sp, -8
    sw      $ra, 0($sp)
    lw      $s1, PAD($s7)
    lw      $t0, STATE($s7)
    beqz    $t0, 1f
    andi    $t0, $s1, 0x0008            # all twelve: Start begins again
    beqz    $t0, 1f
    jal     new_game
1:  lw      $t0, SHX($s7)
    li      $t3, 0                      # the lean wanted
    andi    $t1, $s1, 0x0080
    beqz    $t1, 2f
    addiu   $t0, -4
    li      $t3, -28
2:  andi    $t1, $s1, 0x0020
    beqz    $t1, 2f
    addiu   $t0, 4
    li      $t3, 28
2:  slti    $t1, $t0, -130
    beqz    $t1, 2f
    li      $t0, -130
2:  slti    $t1, $t0, 131
    bnez    $t1, 2f
    li      $t0, 130
2:  sw      $t0, SHX($s7)
    lw      $t0, BANK($s7)              # lean a quarter of the way there
    subu    $t3, $t0
    sra     $t3, 2
    addu    $t0, $t3
    sw      $t0, BANK($s7)
    lw      $t0, SHY($s7)
    andi    $t1, $s1, 0x0010
    beqz    $t1, 2f
    addiu   $t0, -4
2:  andi    $t1, $s1, 0x0040
    beqz    $t1, 2f
    addiu   $t0, 4
2:  slti    $t1, $t0, -84
    beqz    $t1, 2f
    li      $t0, -84
2:  slti    $t1, $t0, 85
    bnez    $t1, 2f
    li      $t0, 84
2:  sw      $t0, SHY($s7)
    li      $s2, 8                      # speed; Cross hurries
    andi    $t1, $s1, 0x4000
    beqz    $t1, 2f
    li      $s2, 14
2:  lw      $t0, TRAVEL($s7)
    addu    $t0, $s2
    sw      $t0, TRAVEL($s7)
    lw      $t0, FLASH($s7)
    beqz    $t0, 2f
    addiu   $t0, -1
    sw      $t0, FLASH($s7)
2:  addiu   $a0, $s7, RINGS
    li      $s0, 0
3:  lw      $t0, 8($a0)                 # each ring comes nearer and turns
    subu    $t1, $t0, $s2
    sw      $t1, 8($a0)
    lw      $t2, 12($a0)
    addiu   $t2, 2
    sw      $t2, 12($a0)
    slti    $t2, $t0, SHIPZ             # did it pass the flyer on this step?
    bnez    $t2, 4f
    slti    $t2, $t1, SHIPZ
    beqz    $t2, 4f
    lw      $t2, STATE($s7)
    bnez    $t2, 4f
    lw      $t2, 0($a0)
    lw      $t3, SHX($s7)
    subu    $t2, $t3
    bgez    $t2, 5f
    negu    $t2, $t2
5:  slti    $t2, $t2, 46
    beqz    $t2, 4f
    lw      $t2, 4($a0)
    lw      $t3, SHY($s7)
    subu    $t2, $t3
    bgez    $t2, 5f
    negu    $t2, $t2
5:  slti    $t2, $t2, 46
    beqz    $t2, 4f
    lw      $t2, COUNT($s7)             # through the ring
    addiu   $t2, 1
    sw      $t2, COUNT($s7)
    li      $t3, 16
    sw      $t3, SFX($s7)
    li      $t3, 10
    sw      $t3, FLASH($s7)
    li      $t3, 12
    bne     $t2, $t3, 4f
    li      $t3, 1
    sw      $t3, STATE($s7)
4:  slti    $t2, $t1, 64                # behind the eye: it goes to the back of the line
    beqz    $t2, 6f
    addiu   $t1, 1536
    sw      $t1, 8($a0)
    jal     place
    lw      $t2, FIRST($s7)
    addiu   $t2, 1
    li      $t3, 6
    bne     $t2, $t3, 7f
    li      $t2, 0
7:  sw      $t2, FIRST($s7)
6:  addiu   $a0, 16
    addiu   $s0, 1
    li      $t0, 6
    bne     $s0, $t0, 3b
    lw      $ra, 0($sp)
    addiu   $sp, 8
    jr      $ra

# The picture: sky, stars, the rings from the farthest to the nearest with the flyer in its place
# among them, and the writing.
draw:
    addiu   $sp, -24
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    sw      $s2, 12($sp)
    sw      $s3, 16($sp)
    la      $a0, sky
    li      $a1, 8
    jal     gp0_list
    li      $a0, 0                      # the stars: no rotation, no translation
    jal     set_rot
    ctc2    $zero, $5
    ctc2    $zero, $6
    ctc2    $zero, $7
    la      $s0, stars
    li      $s1, 40
    lw      $s2, TRAVEL($s7)
1:  lw      $t0, 0($s0)
    lw      $t1, 4($s0)
    subu    $t1, $s2
    andi    $t1, 0x7ff
    addiu   $t1, 40
    mtc2    $t0, $0
    mtc2    $t1, $1
    srl     $t2, $t1, 4                 # the nearer the brighter
    li      $t3, 255
    subu    $t2, $t3, $t2
    .word   0x4a180001
    nop
    mfc2    $t0, $14
    sll     $t3, $t2, 8
    or      $t3, $t2
    sll     $t3, 8
    or      $t3, $t2
    lui     $t4, 0x6800
    or      $t3, $t4
    sw      $t3, 0x1810($s6)
    sw      $t0, 0x1810($s6)
    addiu   $s0, 8
    addiu   $s1, -1
    bnez    $s1, 1b
    sw      $zero, SHIPDONE($s7)
    li      $s1, 5
2:  lw      $t0, FIRST($s7)             # ring FIRST is the nearest
    addu    $t0, $s1
    li      $t1, 6
    slt     $t2, $t0, $t1
    bnez    $t2, 3f
    subu    $t0, $t1
3:  sll     $t0, 4
    addiu   $s0, $s7, RINGS
    addu    $s0, $t0
    lw      $t0, 8($s0)
    slti    $s3, $t0, SHIPZ             # nearer than the flyer: drawn after it, adding its light
    beqz    $s3, 4f
    jal     ship
4:  move    $a0, $s0
    move    $a1, $s3
    jal     ring
    addiu   $s1, -1
    bgez    $s1, 2b
    jal     ship
    # the count
    addiu   $a0, $s7, TEXT
    la      $t0, t_count
5:  lbu     $t1, 0($t0)
    addiu   $t0, 1
    sb      $t1, 0($a0)
    addiu   $a0, 1
    bnez    $t1, 5b
    lw      $t0, COUNT($s7)
    li      $t1, 0x30
    slti    $t2, $t0, 10
    bnez    $t2, 6f
    addiu   $t0, -10
    li      $t1, 0x31
6:  sb      $t1, TEXT+6($s7)
    addiu   $t0, 0x30
    sb      $t0, TEXT+7($s7)
    addiu   $a0, $s7, TEXT
    li      $a1, 16
    li      $a2, 12
    jal     text
    lw      $t0, STATE($s7)
    beqz    $t0, 7f
    la      $a0, t_won
    li      $a1, 96
    li      $a2, 96
    jal     text
    la      $a0, t_again
    li      $a1, 116
    li      $a2, 112
    jal     text
7:  lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    lw      $s2, 12($sp)
    lw      $s3, 16($sp)
    addiu   $sp, 24
    jr      $ra

# a0 = ring, a1 = 1 to add its light to what is behind it
ring:
    addiu   $sp, -16
    sw      $ra, 0($sp)
    sw      $s0, 4($sp)
    sw      $s1, 8($sp)
    move    $s0, $a0
    move    $s1, $a1
    lw      $a0, 12($s0)
    jal     set_rot
    lw      $t0, 0($s0)
    ctc2    $t0, $5
    lw      $t0, 4($s0)
    ctc2    $t0, $6
    lw      $t0, 8($s0)
    ctc2    $t0, $7
    la      $a0, ringpts
    addiu   $a1, $s7, SCRATCH
    li      $a2, 24
    jal     xform
    lui     $t9, 0x3800                 # a shaded four-point polygon
    beqz    $s1, 1f
    lui     $t9, 0x3a00                 # the same, blended
1:  lw      $t8, 12($s0)                # the colours go round with time
    srl     $t8, 3
    li      $t7, 0                      # the flash of a ring just threaded
    lw      $t0, FLASH($s7)
    beqz    $t0, 2f
    beqz    $s1, 2f
    li      $t7, 0x808080
2:  addiu   $a3, $s7, SCRATCH
    li      $t6, 0
3:  addiu   $t5, $t6, 1                 # this point and the next round the rim
    li      $t0, 12
    bne     $t5, $t0, 4f
    li      $t5, 0
4:  addu    $t0, $t6, $t8
    li      $t1, 12
    divu    $t0, $t1
    mfhi    $t0
    sll     $t0, 2
    la      $t1, ringcols
    addu    $t0, $t1
    lw      $t2, 0($t0)                 # colour here
    addu    $t0, $t5, $t8
    li      $t1, 12
    divu    $t0, $t1
    mfhi    $t0
    sll     $t0, 2
    la      $t1, ringcols
    addu    $t0, $t1
    lw      $t3, 0($t0)                 # colour at the next point
    or      $t2, $t7
    or      $t3, $t7
    sll     $t0, $t6, 2
    addu    $t0, $a3
    sll     $t1, $t5, 2
    addu    $t1, $a3
    or      $t4, $t2, $t9
    sw      $t4, 0x1810($s6)
    lw      $t4, 0($t0)
    sw      $t4, 0x1810($s6)
    sw      $t3, 0x1810($s6)
    lw      $t4, 0($t1)
    sw      $t4, 0x1810($s6)
    srl     $t2, 2                      # the inner rim a quarter as bright
    li      $t4, 0x3f3f3f
    and     $t2, $t4
    srl     $t3, 2
    and     $t3, $t4
    sw      $t2, 0x1810($s6)
    lw      $t4, 48($t0)
    sw      $t4, 0x1810($s6)
    sw      $t3, 0x1810($s6)
    lw      $t4, 48($t1)
    sw      $t4, 0x1810($s6)
    addiu   $t6, 1
    li      $t0, 12
    bne     $t6, $t0, 3b
    lw      $ra, 0($sp)
    lw      $s0, 4($sp)
    lw      $s1, 8($sp)
    addiu   $sp, 16
    jr      $ra

# the flyer, once a frame
ship:
    lw      $t0, SHIPDONE($s7)
    bnez    $t0, 9f
    li      $t0, 1
    sw      $t0, SHIPDONE($s7)
    addiu   $sp, -8
    sw      $ra, 0($sp)
    lw      $a0, BANK($s7)
    jal     set_rot
    lw      $t0, SHX($s7)
    ctc2    $t0, $5
    lw      $t0, SHY($s7)
    ctc2    $t0, $6
    li      $t0, SHIPZ
    ctc2    $t0, $7
    la      $a0, shippts
    addiu   $a1, $s7, SCRATCH
    li      $a2, 8
    jal     xform
    la      $t0, shiptris
    li      $t1, 15
    addiu   $a3, $s7, SCRATCH
    lw      $t5, FRAME($s7)             # the exhaust flickers: left out every fourth frame
    andi    $t5, 3
    bnez    $t5, 1f
    li      $t1, 12
1:  lw      $t2, 0($t0)
    lw      $t3, 4($t0)
    sw      $t2, 0x1810($s6)
    addu    $t3, $a3
    lw      $t4, 0($t3)
    sw      $t4, 0x1810($s6)
    addiu   $t0, 8
    addiu   $t1, -1
    bnez    $t1, 1b
    lw      $ra, 0($sp)
    addiu   $sp, 8
9:  jr      $ra

# a0 = text (ends with 0), a1 = x, a2 = y: letters as 8 by 8 textured rectangles
text:
1:  lbu     $t0, 0($a0)
    addiu   $a0, 1
    beqz    $t0, 2f
    addiu   $t0, -32
    andi    $t1, $t0, 15
    sll     $t1, 3                      # across the texture
    srl     $t2, $t0, 4
    sll     $t2, 11                     # down it
    or      $t1, $t2
    lui     $t2, 0x0c28                 # the colour table at (640,48)
    or      $t1, $t2
    lui     $t2, 0x7500
    sw      $t2, 0x1810($s6)
    sll     $t2, $a2, 16
    or      $t2, $a1
    sw      $t2, 0x1810($s6)
    sw      $t1, 0x1810($s6)
    addiu   $a1, 8
    j       1b
2:  jr      $ra

# The sound chip: on, the wave sent to its memory by hand, three voices set up.
spu_init:
    li      $t0, 0x8000
    sh      $t0, 0x1daa($s6)
    li      $t0, 0x3fff
    sh      $t0, 0x1d80($s6)
    sh      $t0, 0x1d82($s6)
    li      $t0, 0x0200                 # to address $1000 of sound memory
    sh      $t0, 0x1da6($s6)
    la      $a0, sample
    li      $a1, 8
1:  lhu     $t0, 0($a0)
    addiu   $a0, 2
    sh      $t0, 0x1da8($s6)
    addiu   $a1, -1
    bnez    $a1, 1b
    li      $t0, 0x8010                 # write what was queued
    sh      $t0, 0x1daa($s6)
    li      $t1, 3000
2:  addiu   $t1, -1
    bnez    $t1, 2b
    li      $t0, 0xc000
    sh      $t0, 0x1daa($s6)
    la      $a0, voices
    li      $a1, 3
    addiu   $t1, $s6, 0x1c00
3:  lhu     $t0, 0($a0)
    sh      $t0, 0($t1)
    lhu     $t0, 2($a0)
    sh      $t0, 2($t1)
    li      $t0, 0x0200
    sh      $t0, 6($t1)
    li      $t0, 0x00a6                 # sharp attack, then dying away
    sh      $t0, 8($t1)
    li      $t0, 0xd22c
    sh      $t0, 10($t1)
    addiu   $a0, 4
    addiu   $t1, 16
    addiu   $a1, -1
    bnez    $a1, 3b
    sh      $zero, 0x1d8a($s6)
    jr      $ra

# a melody step every eight frames on voice 0, the bar's bass note on voice 1; a rising note on
# voice 2 while a ring's flash lasts
music:
    lw      $t0, FRAME($s7)
    andi    $t1, $t0, 7
    bnez    $t1, 2f
    srl     $t1, $t0, 3
    andi    $t1, 15
    sll     $t2, $t1, 1
    la      $t3, notes
    addu    $t2, $t3
    lhu     $t4, 0($t2)
    sh      $t4, 0x1c04($s6)
    li      $t4, 1
    sh      $t4, 0x1d88($s6)
    andi    $t4, $t1, 3
    bnez    $t4, 2f
    srl     $t1, 1
    addu    $t2, $t3, $t1
    lhu     $t4, 32($t2)
    sh      $t4, 0x1c14($s6)
    li      $t4, 2
    sh      $t4, 0x1d88($s6)
2:  lw      $t0, SFX($s7)
    beqz    $t0, 3f
    addiu   $t0, -1
    sw      $t0, SFX($s7)
    andi    $t1, $t0, 3
    bnez    $t1, 3f
    li      $t1, 16
    subu    $t1, $t0
    sll     $t1, 8
    addiu   $t1, 0x0800
    sh      $t1, 0x1c24($s6)
    li      $t4, 4
    sh      $t4, 0x1d88($s6)
3:  jr      $ra

    .balign 4
gp1_init:
    .word 0x00000000                    # reset
    .word 0x04000000                    # no DMA
    .word 0x08000001                    # 320 by 240, 15-bit colour
    .word 0x06c60260                    # the picture's place on the screen
    .word 0x07040010
    .word 0x05000000                    # shown from (0,0)
    .word 0x03000000                    # picture on
gp1_init_end:
gp0_init:
    .word 0xe100062a                    # textures from (640,0), 16 colours; blending adds; dither
    .word 0xe2000000
    .word 0xe3000000
    .word 0xe403bd3f
    .word 0xe5000000
    .word 0xe6000000
    .incbin "font_cmds.bin"
gp0_init_end:
sky:                                    # one polygon shaded from top to bottom
    .word 0x38200408, 0x00000000, 0x00200408, 0x00000140, 0x00602010, 0x00f00000, 0x00602010, 0x00f00140
voices:
    .hword 0x2800, 0x1800, 0x1800, 0x2800, 0x2000, 0x2000
pad_seq: .byte 0x01, 0x42, 0x00, 0x00, 0x00
t_count: .asciz "RINGS 00/12"
t_won:   .asciz "ALL TWELVE RINGS"
t_again: .asciz "PRESS START"
    .balign 4
sintab:   .incbin "sintab.bin"
notes:    .incbin "notes.bin"
    .balign 4
ringpts:  .incbin "ring.bin"
ringcols: .incbin "ringcols.bin"
stars:    .incbin "stars.bin"
shippts:  .incbin "ship.bin"
shiptris: .incbin "ship_tris.bin"
sample:   .incbin "sample.bin"
    .balign 4
