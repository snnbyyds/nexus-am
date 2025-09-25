# include $(AM_HOME)/am/arch/isa/riscv64.mk
include $(AM_HOME)/am/arch/platform/uemu.mk

CROSS_COMPILE := riscv64-unknown-elf-
COMMON_FLAGS  := -fno-pic -march=rv64im_zicsr -mabi=lp64  -mcmodel=medany
CFLAGS        += $(COMMON_FLAGS) -static
ASFLAGS       += $(COMMON_FLAGS) -O0
LDFLAGS       += -melf64lriscv

AM_SRCS += uemu/isa/riscv/trm.c \
           uemu/isa/riscv/cte.c \
           uemu/isa/riscv/trap.S \
           uemu/isa/riscv/cte64.c \
           uemu/isa/riscv/mtime.S \
           uemu/isa/riscv/vme.c \
           uemu/isa/riscv/boot/start.S \
           uemu/isa/riscv/serial-16550.c

CFLAGS  += -DISA_H=\"riscv.h\"
LDFLAGS += -T $(AM_HOME)/am/src/uemu/isa/riscv/boot/loader64.ld
