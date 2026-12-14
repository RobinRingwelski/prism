// kernel.c - Prism's first C code.
//
// Goal: print "Prism booting..." on the serial port (UART0).
//
// On the Pi 3, hardware is controlled through MMIO (memory-mapped I/O):
// certain addresses are not RAM but wires into a device. Writing a byte
// to UART0's data register SENDS that byte out of the serial port.
//
// UART0 is an ARM "PL011" UART at physical address 0x3F201000.
// Two of its registers matter today (offsets from the base address):
//   DR  (offset 0x00)  Data Register: write a character here to send it
//   FR  (offset 0x18)  Flag Register: bit 5 (TXFF) = 1 means the transmit
//                      buffer is FULL, so wait before writing to DR
//
// YOUR TASK:
//   1. uart_putc(c): wait while TXFF is set, then write c to DR.
//   2. uart_puts(s): send each character of the string s.
//      Bonus: real terminals want "\r\n" for a new line, so when you
//      see '\n', send '\r' first.
//   3. kernel_main(): print "Prism booting...\n", then return.
//
// HINT: access a register through a pointer to `volatile uint32_t`.
// Ask yourself why it MUST be volatile (what could the compiler do
// with repeated reads of FR otherwise?).

#include <stdint.h>

#define UART0_BASE  0x3F201000UL
#define UART0_DR    (UART0_BASE + 0x00)
#define UART0_FR    (UART0_BASE + 0x18)
#define UART_FR_TXFF (1u << 5)

// TODO: void uart_putc(char c) { ... }

// TODO: void uart_puts(const char *s) { ... }

void kernel_main(void)
{
    // TODO: print "Prism booting...\n"
}
