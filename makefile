CC = i686-elf-gcc
AS = nasm
LD = i686-elf-ld
CFLAGS = -m32 -std=gnu11 -ffreestanding -fno-pic -fno-pie \
         -fno-stack-protector -fno-builtin -O2 -Wall -Wextra -I.
ASFLAGS = -f elf32
LDFLAGS = -m elf_i386 -T linker.ld
C_SOURCES = kernel.c
OBJ = $(C_SOURCES:.c=.o) start.o
.PHONY: all clean
all: kernel-001
kernel-001: $(OBJ) linker.ld
	$(LD) $(LDFLAGS) -o $@ $(OBJ)
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@
start.o: start.asm
	$(AS) $(ASFLAGS) $< -o $@
clean:
	rm -f kernel-001 start.o kernel.o
	find . -name "*.o" -type f -delete
