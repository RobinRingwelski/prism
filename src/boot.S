// boot.S - the very first code Prism runs.
//
// The firmware has loaded us at 0x80000 and jumped to _start.
// The CPU is running, but there is no stack and .bss is garbage,
// so C code cannot run yet. Our job: make the world safe for C.
//
// YOUR TASK - fill in the 4 TODOs. Useful instructions:
//   mrs  x0, MPIDR_EL1       read a system register into x0
//   and  x0, x0, #3          keep only the lowest 2 bits
//   cbnz x0, label           jump to label if x0 is not zero
//   ldr  x1, =symbol         load the ADDRESS of a symbol into x1
//   mov  sp, x1              set the stack pointer
//   str  xzr, [x1], #8       store 8 zero bytes at x1, then x1 += 8
//   cmp  x1, x2              compare (sets flags)
//   b.lo label               jump if x1 < x2 (unsigned), after cmp
//   bl   function            call a function (C or assembly)

.section .text.boot
.global _start

_start:
    // TODO 1: Which CPU core are we? The Pi 3 has 4 (numbered 0-3),
    //         and the number is in the low 2 bits of MPIDR_EL1.
    //         Only core 0 should boot Prism: send the others to `park`.

    // TODO 2: Set up the stack. The stack grows DOWNWARD in memory, and
    //         everything below 0x80000 is free, so the top of our stack
    //         can be the address of _start itself.

    // TODO 3: Zero the .bss section: write zeros from __bss_start up to
    //         (not including) __bss_end. The linker script defines both
    //         symbols and keeps them 16-byte aligned, so 8 bytes per
    //         store is safe. Write it as a loop.

    // TODO 4: Call kernel_main. If it ever returns, fall through to park.

park:
    wfe             // "wait for event": sleep until something happens
    b park          // ...and if woken, sleep again. Forever.
