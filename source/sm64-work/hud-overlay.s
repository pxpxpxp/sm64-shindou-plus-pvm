.set noreorder
.text
.globl overlay_input
.globl overlay_draw
.globl hud_state

# Controller state is updated once per game frame, before Mario can act.
overlay_input:
    addiu   $sp, $sp, -24
    sw      $ra, 20($sp)
    lui     $t0, %hi(hud_state)
    lbu     $t1, %lo(hud_state+8)($t0)
    beqz    $t1, read_inputs
     lui    $t2, %hi(player1_controller)
    lw      $t2, %lo(player1_controller)($t2)
    lhu     $t3, 0x10($t2)
    ori     $t3, $t3, 0x2200
    sh      $t3, 0x10($t2)
read_inputs:
    jal     native_read_inputs
     nop
    lui     $t0, %hi(hud_state)
    addiu   $t0, $t0, %lo(hud_state)
    lui     $t2, %hi(player1_controller)
    lw      $t2, %lo(player1_controller)($t2)
    lhu     $t3, 0x10($t2)
    andi    $t4, $t3, 0x2200
    ori     $t5, $zero, 0x2200
    bne     $t4, $t5, release_chord
     andi   $t4, $t3, 0x0030
    ori     $t5, $zero, 0x0030
    beq     $t4, $t5, release_chord
     lui    $t5, %hi(hud_display)
    lhu     $t4, %lo(hud_display+10)($t5)
    beqz    $t4, release_chord
     lui    $t5, %hi(menu_mode)
    lh      $t4, %lo(menu_mode)($t5)
    addiu   $t5, $zero, -1
    bne     $t4, $t5, release_chord
     lui    $t4, %hi(dialog_id)
    lh      $t4, %lo(dialog_id)($t4)
    bne     $t4, $t5, release_chord
     lbu    $t1, 8($t0)
    bnez    $t1, consume_chord
     lbu    $t4, 2($t0)
    xori    $t4, $t4, 1
    sb      $t4, 2($t0)
consume_chord:
    ori     $t1, $zero, 1
    sb      $t1, 8($t0)
    lhu     $t4, 0x12($t2)
    andi    $t3, $t3, 0xddff
    andi    $t4, $t4, 0xddff
    sh      $t3, 0x10($t2)
    b       input_done
     sh     $t4, 0x12($t2)
release_chord:
    sb      $zero, 8($t0)
input_done:
    lw      $ra, 20($sp)
    jr      $ra
     addiu  $sp, $sp, 24

overlay_draw:
    lui     $t0, %hi(hud_state)
    addiu   $t0, $t0, %lo(hud_state)
    lui     $t1, %hi(hud_display)
    lhu     $t2, %lo(hud_display+10)($t1)
    andi    $t2, $t2, 8
    beqz    $t2, reset_damage
     lui    $t3, %hi(mario_state)
    lw      $t3, %lo(mario_state)($t3)
    beqz    $t3, reset_damage
     lui    $t4, %hi(vi_count)
    lhu     $t3, 0xae($t3)
    lhu     $t2, 0($t0)
    lw      $t4, %lo(vi_count)($t4)
    sh      $t3, 0($t0)
    sltu    $t3, $t3, $t2
    beqz    $t3, check_deadline
     lbu    $t5, 3($t0)
    sw      $t4, 4($t0)
    ori     $t5, $zero, 1
    sb      $t5, 3($t0)
check_deadline:
    beqz    $t5, select_hud
     lw     $t6, 4($t0)
    subu    $t6, $t4, $t6
    sltiu   $t5, $t6, 180
    b       select_hud
     sb     $t5, 3($t0)
reset_damage:
    sh      $zero, 0($t0)
    sb      $zero, 3($t0)
    move    $t5, $zero
select_hud:
    lbu     $t2, 2($t0)
    bnez    $t2, native_hud
     lui    $t1, %hi(power_layout)

    # Run the same animation resets as the original hidden-HUD branch.
    sb      $zero, %lo(power_layout)($t1)
    lui     $t3, %hi(power_previous)
    ori     $t2, $zero, 8
    sh      $t2, %lo(power_previous)($t3)
    lui     $t3, %hi(power_timer)
    sw      $zero, %lo(power_timer)($t3)
    bnez    $t5, draw_power_only
     nop
    jr      $ra
     nop

draw_power_only:
    addiu   $sp, $sp, -24
    sw      $ra, 20($sp)
    ori     $t2, $zero, 200
    jal     ortho_matrix
     sh     $t2, %lo(power_layout+4)($t1)
    lui     $t1, %hi(hud_display)
    lhu     $a0, %lo(hud_display+6)($t1)
    sltiu   $t0, $a0, 9
    bnez    $t0, draw_wedges
     nop
    ori     $a0, $zero, 8
draw_wedges:
    jal     draw_power
     nop
    lw      $ra, 20($sp)
    jr      $ra
     addiu  $sp, $sp, 24

.balign 16
native_hud:
.incbin "native-hud.bin"

.balign 16
hud_state:
.space 16, 0

