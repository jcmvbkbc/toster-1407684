QEMU := qemu-system-riscv64
CC := riscv64-unknown-elf-gcc
CFLAGS := -Wl,-Ttest.ld -nostartfiles

all: test.elf
run: test.elf
	$(QEMU) -machine virt -bios none -kernel $< -nographic -serial stdio -monitor none -d in_asm,exec -D log
clean:
	rm -f test.elf

test.elf: test.c
	$(CC) $(CFLAGS) $< -o $@
