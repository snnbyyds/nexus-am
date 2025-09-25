#include <uemu.h>

extern void __am_16550_putchar(char ch);
extern void __am_init_16550();

void _putc(char ch) {
  __am_16550_putchar(ch);
}

#define POWER_OFF_ADDR 0x100000

void _halt(int code) {
  volatile uint32_t *const power_off_reg = (uint32_t *)POWER_OFF_ADDR;
  *power_off_reg = ((uint32_t)code << 16) | 0x5555;

  // should not reach here
  while (1);
}

extern char _heap_start;
int main(const char *args);

_Area _heap = RANGE(&_heap_start, &_pmem_end);

void _trm_init() {
  __am_init_16550();
  extern const char __am_mainargs;
  int ret = main(&__am_mainargs);
  _halt(ret);
}

// these APIs are defined under the isa-dependent directory

void _putc(char ch);
void _halt(int code);
