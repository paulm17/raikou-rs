#import <AppKit/AppKit.h>
#include <stdint.h>

uint32_t raikou_system_reduce_motion(void) {
    return NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion ? 1u : 0u;
}
