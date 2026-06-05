CC        = gcc
CFLAGS    = -m32 -ffreestanding -fno-stack-protector -fno-builtin \
            -nostdlib -nostdinc -Wall -Wextra -O2 -Iinclude
NASM      = nasm
NASMFLAGS = -f elf32
LD        = ld
LDFLAGS   = -m elf_i386 -T linker.ld
QEMU      = qemu-system-x86_64
TARGET    = sleos.elf

OBJS = boot/boot.o        \
       kernel/kernel.o    \
       kernel/scheduler.o \
       kernel/memory.o    \
       drivers/vga.o      \
       drivers/keyboard.o \
       fs/fs.o            \
       shell/shell.o      \
       gui/gui.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(LD) $(LDFLAGS) $(OBJS) -o $@

boot/boot.o: boot/boot.asm
	$(NASM) $(NASMFLAGS) $< -o $@

kernel/kernel.o: kernel/kernel.c
	$(CC) $(CFLAGS) -c $< -o $@

kernel/scheduler.o: kernel/scheduler.c
	$(CC) $(CFLAGS) -c $< -o $@

kernel/memory.o: kernel/memory.c
	$(CC) $(CFLAGS) -c $< -o $@

drivers/vga.o: drivers/vga.c
	$(CC) $(CFLAGS) -c $< -o $@

drivers/keyboard.o: drivers/keyboard.c
	$(CC) $(CFLAGS) -c $< -o $@

fs/fs.o: fs/fs.c
	$(CC) $(CFLAGS) -c $< -o $@

shell/shell.o: shell/shell.c
	$(CC) $(CFLAGS) -c $< -o $@

gui/gui.o: gui/gui.c
	$(CC) $(CFLAGS) -c $< -o $@

run: $(TARGET)
	$(QEMU) -kernel $(TARGET) -m 32M

clean:
	rm -f $(OBJS) $(TARGET)
