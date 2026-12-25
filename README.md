# Minimalistic Kernel

A small experimental 32-bit x86 operating system kernel written in C and Assembly.

The project is intended for learning the basics of kernel development, low-level programming, and operating system architecture.

## Features

- 32-bit x86 architecture
- Multiboot v1 compatible boot entry
- Custom kernel entry point
- VGA text-mode output
- Basic character and string printing
- Freestanding C environment
- Linker script for kernel memory layout

## Project Structure

```text
Minimalistic-kernel/
├── drivers/
│   ├── keyboard/
│   └── i8254/
├── special/
│   └── kernel_print.h
├── kernel.c
├── start.asm
├── linker.ld
├── makefile
└── README.md
```

Some drivers are experimental and are not currently included in the kernel build.

## Requirements

To build the kernel, you need:

- GCC cross-compiler ("i686-elf-gcc")
- GNU linker ("i686-elf-ld")
- NASM
- GNU Make
- QEMU (optional, for emulation)

## Building

Clone the repository:
```Bash
git clone https://github.com/SpawnC/Minimalistic-kernel-.git
cd Minimalistic-kernel-
```
Build the kernel:

```Bash
make clean
make
```

The build produces an ELF32 kernel executable:

kernel-001

## Running

The kernel is designed to be loaded by a Multiboot v1-compatible bootloader.

You can use GRUB and QEMU to test it in a virtual machine.

Do not run experimental kernel builds on physical hardware.

## Text Output

The project includes a small custom VGA text output implementation in:

special/kernel_print.h

## Example:
```radix
#include "special/kernel_print.h"

void kernel_main(void) {
    print("Hello, world!\n");
    print("Welcome to Minimalistic Kernel!\n");

    for (;;) {
        __asm__ volatile ("cli; hlt");
    }
}
```

The implementation writes directly to VGA text memory at "0xB8000".

## Development Status

This is an experimental hobby operating system project.

Current limitations:

- No memory management system
- No multitasking or process scheduler
- No filesystem
- No userspace
- No complete interrupt-handling infrastructure
- Keyboard and PIT drivers are unfinished experiments
- VGA text output does not currently support screen scrolling

Features and interfaces may change as development continues.

## Disclaimer

This project is provided for educational purposes only.

It is incomplete and may contain bugs. Use an emulator or virtual machine when testing it.
