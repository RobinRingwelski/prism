/*
 * linker.ld - tells the linker where each part of Prism goes in memory.
 *
 * The Pi 3 firmware loads kernel8.img at address 0x80000 and jumps to its
 * first byte, so _start (in .text.boot) must be placed first, at 0x80000.
 */
ENTRY(_start)

SECTIONS
{
    . = 0x80000;

    .text : {
        KEEP(*(.text.boot))     /* boot.S - must be the very first code */
        *(.text .text.*)
    }

    .rodata : { *(.rodata .rodata.*) }  /* constants, string literals */
    .data   : { *(.data .data.*) }      /* initialised globals */

    /*
     * .bss = globals that start as zero. It takes no space in the image
     * file, so nobody zeroes it for us: boot.S must clear it before C runs.
     */
    .bss (NOLOAD) : {
        . = ALIGN(16);
        __bss_start = .;
        *(.bss .bss.*)
        *(COMMON)
        . = ALIGN(16);
        __bss_end = .;
    }

    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
