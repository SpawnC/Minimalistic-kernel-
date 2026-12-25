bits 32
section .multiboot
align 4
    dd 0x1BADB002
    dd 0x00000003
    dd -(0x1BADB002 + 0x00000003)
section .text
global start
extern kernel_main
start:
    cli
    mov esp, stack_top
    cld
    call kernel_main
.hang:
    cli
    hlt
    jmp .hang
section .bss
align 16
stack_bottom:
    resb 16384
stack_top:
