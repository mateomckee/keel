TARGET := aarch64-unknown-none-softfloat
KERNEL_NAME := keel
KERNEL_ELF := target/$(TARGET)/release/$(KERNEL_NAME)
KERNEL_IMG := kernel8.img

#QEMU config
QEMU := qemu-system-aarch64
QEMU_MACHINE := raspi4b
QEMU_FLAGS := -M $(QEMU_MACHINE) \
			  -kernel $(KERNEL_IMG) \
			  -serial null -serial stdio \
			  -display none

.PHONY: all build image qemu qemu-gdb objdump clean

all: image

build:
	cargo build --release

$(KERNEL_IMG): build
	rust-objcopy --strip-all -O binary $(KERNEL_ELF) $(KERNEL_IMG)

image: $(KERNEL_IMG)

qemu: $(KERNEL_IMG)
	$(QEMU) $(QEMU_FLAGS)

qemu-gdb: $(KERNEL_IMG)
	$(QEMU) $(QEMU_FLAGS) -S -s

objdump: build
	rust-objdump -d $(KERNEL_ELF) | less

nm: build
	rust-nm $(KERNEL_ELF) | sort

clean:
	cargo clean
	rm -f $(KERNEL_IMG)
