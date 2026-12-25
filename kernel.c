#include "special/kernel_print.h"

void kernel_main(void) {
    print("hello user!\n");
    print("welcome to minimal kernel\n");
    print("kernel made in one day!\n");
    print("x86 architecture\n");
    print("made by me\n");
    print("0x1icdx01x1\n");

    for (;;) {
        __asm__ volatile ("cli; hlt");
    }
}
