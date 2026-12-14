# Prism

A from-scratch hobby operating system for the **Raspberry Pi 3 Model B+**, inspired by TempleOS.

The idea: a *glass box* OS — a terminal-first system that shows its own internals live
(memory map, scheduler, interrupts, hardware registers) and is scripted in its own language.

## Status

Nothing boots yet. Toolchain set up.

## Toolchain (Windows, native)

- LLVM/Clang — cross-compiles C and AArch64 assembly (`--target=aarch64-none-elf`)
- QEMU — emulates the Pi 3 (`qemu-system-aarch64 -M raspi3b`)
- GNU Make
