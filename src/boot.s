.section ".text.boot"

.global _start

_start:
    //read CPU core ID from mpidr_el1
    //only core 0 should run the kernel
    mrs     x0, mpidr_el1
    and     x0, x0, #0xFF
    cbnz    x0, halt

    //set up the stack. grows downward from _start (0x80000)
    //aka stack lives in the memory below our kernel
    ldr     x0, =_start
    mov     sp, x0

    //zero the BSS section (rust requires uninitialized statics to be zero)
    ldr     x0, =__bss_start
    ldr     x1, =__bss_end
zero_bss:
    cmp     x0, x1
    b.ge    bss_done
    str     xzr, [x0], #8
    b       zero_bss
bss_done:
    //jump into rust. should never return
    bl      kmain

    //if kmain ever returns, fall through to halt
halt:
    wfe
    b       halt
