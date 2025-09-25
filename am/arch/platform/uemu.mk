AM_SRCS += uemu/common/mainargs.S \
           uemu/common/ioe.c \
           uemu/common/input.c \
           uemu/common/timer.c \
           uemu/common/video.c \
           uemu/common/audio.c \
           dummy/mpe.c \

CFLAGS  += -I$(AM_HOME)/am/src/uemu/include
ASFLAGS += -DMAINARGS=\"$(mainargs)\"
.PHONY: $(AM_HOME)/am/src/uemu/common/mainargs.S

LDFLAGS += -L $(AM_HOME)/am/src/uemu/ldscript

UEMU_ARGS = --batch --log=$(shell dirname $(BINARY))/uemu-log.txt $(BINARY).bin

image:
	@echo + LD "->" $(BINARY_REL).elf
	@$(LD) $(LDFLAGS) --gc-sections -o $(BINARY).elf $(LINK_FILES)
	@$(OBJDUMP) -d $(BINARY).elf > $(BINARY).txt
	@echo + OBJCOPY "->" $(BINARY_REL).bin
	@$(OBJCOPY) -S --set-section-flags .bss=alloc,contents -O binary $(BINARY).elf $(BINARY).bin

run:
	$(MAKE) -C $(UEMU_HOME) ISA=$(ISA) run ARGS="$(UEMU_ARGS)"

gdb: image
	$(MAKE) -C $(UEMU_HOME) ISA=$(ISA) gdb ARGS="$(UEMU_ARGS)"
