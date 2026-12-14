// boot.S - the very first code Prism runs.

.section .text.boot
.global _start

_start:
    // 1: Which CPU core are we? The Pi 3 has 4 (numbered 0-3),
    //         and the number is in the low 2 bits of MPIDR_EL1.
    //         Only core 0 should boot Prism: send the others to `park`.
    mrs  x0, MPIDR_EL1
    and  x0, x0, #3
    cbnz x0, park

    // 2: Set up the stack. The stack grows DOWNWARD in memory, and
    //         everything below 0x80000 is free, so the top of our stack
    //         can be the address of _start itself.
    ldr  x1, =_start
    mov  sp, x1

    // 3: Zero the .bss section: write zeros from __bss_start up to
    //         (not including) __bss_end. The linker script defines both
    //         symbols and keeps them 16-byte aligned, so 8 bytes per
    //         store is safe. Write it as a loop.
    ldr x1, =__bss_start
    ldr x2, =__bss_end
1:  cmp  x1, x2
    b.hs 2f
    str  xzr, [x1], #8
    b    1b
2:

    // 4: Call kernel_main. If it ever returns, fall through to park.
    bl   kernel_main
park:
    wfe             // "wait for event": sleep until something happens
    b park          // ...and if woken, sleep again. Forever.
