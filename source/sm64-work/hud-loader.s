.set noreorder
.text
.globl load_hud_overlay

load_hud_overlay:
    lui     $t0, 0x8080
    beq     $a1, $t0, expansion_pool
     nop
    j       native_pool_init
     nop

expansion_pool:
    addiu   $sp, $sp, -24
    sw      $ra, 20($sp)
    jal     native_pool_init
     addiu  $a1, $t0, -4096

    lui     $a0, 0x8080
    addiu   $a0, $a0, -4096
    lui     $a1, 0x0080
    addiu   $a1, $a1, -4096
    jal     native_dma_read
     lui    $a2, 0x0080

    lui     $a0, 0x8080
    addiu   $a0, $a0, -4096
    jal     invalidate_icache
     ori    $a1, $zero, 4096

    lw      $ra, 20($sp)
    jr      $ra
     addiu  $sp, $sp, 24
