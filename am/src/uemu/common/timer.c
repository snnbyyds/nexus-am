#include <am.h>
#include <amdev.h>
#include <uemu.h>

#define CLINT_MTIME_ADDR 0x0200BFF8

static unsigned long boot_time = 0;

size_t __am_timer_read(uintptr_t reg, void *buf, size_t size) {
  _DEV_TIMER_UPTIME_t *uptime = (_DEV_TIMER_UPTIME_t *)buf;
  uptime->hi = 0;
  uptime->lo = inl(CLINT_MTIME_ADDR) / 1000 - boot_time;
  return sizeof(_DEV_TIMER_UPTIME_t);
}

void __am_timer_init() {
  boot_time = inl(CLINT_MTIME_ADDR) / 1000;
}
