// kernel.c - Prism's first C code.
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

#include <stdint.h>

#define UART0_BASE  0x3F201000UL
#define UART0_DR    (UART0_BASE + 0x00)
#define UART0_FR    (UART0_BASE + 0x18)
#define UART_FR_TXFF (1u << 5)

volatile uint32_t *dr = (volatile uint32_t *)UART0_DR;
volatile uint32_t *tr = (volatile uint32_t *)UART0_FR;

void uart_putc(char c) {
    while (*tr & UART_FR_TXFF) {}
    *dr = c;
}

void uart_puts(const char *s) {
    while (*s != '\0') {
        if (*s == '\n') {
            uart_putc('\r');
        }
        uart_putc(*s);
        s++;
    }
}

void kernel_main(void)
{
    uart_puts("Prism booting...\n");
}
