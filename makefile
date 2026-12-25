CC = i686-elf-gcc
AS = nasm
LD = i686-elf-ld
CFLAGS = -m32 -ffreestanding -O2 -Wall -Wextra -I.
ASFLAGS = -f elf32
LDFLAGS = -m elf_i386 -T linker.ld
C_SOURCES = $(shell find . -name "*.c")
OBJ = ${C_SOURCES:.c=.o} boot.o
all: kernel-001
kernel-001: ${OBJ}
	${LD} ${LDFLAGS} -o $@ $^
%.o: %.c
	${CC} ${CFLAGS} -c $< -o $@
boot.o: boot.asm
	${AS} ${ASFLAGS} boot.asm -o boot.o
clean:
	rm -rf *.o kernel-001
	find . -name "*.o" -type f -delete
  
