#![no_std]
#![no_main]

mod panic;

core::arch::global_asm!(include_str!("boot.s"));

#[unsafe(no_mangle)]
pub extern "C" fn kmain() -> ! {
    //TODO:
    //UART init
    //hello print

    loop {
        unsafe { core::arch::asm!("wfe") }
    }
}

