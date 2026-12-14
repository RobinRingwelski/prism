# Prism build
#   make        build build/kernel8.img
#   make run    boot it in QEMU (emulated Pi 3). Quit: Ctrl+A, then X
#   make clean  delete build output

CC      := clang
LD      := ld.lld
OBJCOPY := llvm-objcopy

TARGET  := --target=aarch64-none-elf -mcpu=cortex-a53

# -ffreestanding     no OS below us: no printf, no malloc, no standard library
# -mgeneral-regs-only don't use floating-point/SIMD registers (not enabled yet)
# -mstrict-align     the MMU is off, and then unaligned memory access crashes
CFLAGS  := $(TARGET) -ffreestanding -nostdlib -mgeneral-regs-only -mstrict-align \
           -fno-stack-protector -O2 -g -Wall -Wextra -std=c11 -Iinclude
ASFLAGS := $(TARGET) -g
LDFLAGS := -T linker.ld --image-base=0x80000 -nostdlib

# Creating/deleting the build folder differs between Windows and Linux (CI).
ifeq ($(OS),Windows_NT)
MKDIR_BUILD := powershell -NoProfile -Command "New-Item -ItemType Directory -Force build | Out-Null"
RM_BUILD    := powershell -NoProfile -Command "Remove-Item -Recurse -Force -ErrorAction SilentlyContinue build"
else
MKDIR_BUILD := mkdir -p build
RM_BUILD    := rm -rf build
endif

SRC_C   :=$(wildcard src/*.c)
SRC_S   := $(wildcard src/*.S)
OBJS    := $(patsubst src/%.S,build/%.S.o,$(SRC_S)) \
           $(patsubst src/%.c,build/%.c.o,$(SRC_C))

all: build/kernel8.img

build/kernel8.img: build/kernel.elf
	$(OBJCOPY) -O binary $< $@

build/kernel.elf: $(OBJS) linker.ld
	$(LD) $(LDFLAGS) $(OBJS) -o $@

build/%.S.o: src/%.S | build
	$(CC) $(ASFLAGS) -c $< -o $@

build/%.c.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build:
	$(MKDIR_BUILD)

run: build/kernel8.img
	qemu-system-aarch64 -M raspi3b -kernel build/kernel8.img -serial mon:stdio -display none

clean:
	$(RM_BUILD)

.PHONY: all run clean
