#include <stddef.h>
#include <stdint.h>

/* Not read on this system yet. */
uint32_t raikou_system_reduce_motion(void) { return 0u; }

void raikou_system_take_keyboard(void) {}

/* Files can't be dropped on this system yet. */
uint32_t raikou_system_drop_news(void) { return 0u; }

uint64_t raikou_system_drop_size(void) { return 0u; }

void raikou_system_drop_take(uint8_t *out, size_t size) { (void)out; (void)size; }
