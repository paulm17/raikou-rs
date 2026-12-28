#import <AppKit/AppKit.h>
#include <stdint.h>

uint32_t raikou_system_reduce_motion(void) {
    return NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceMotion ? 1u : 0u;
}

// AppKit leaves no window with the keyboard after a modal panel closes over a `ui` window.
void raikou_system_take_keyboard(void) {
    if (NSApp == nil || NSApp.keyWindow != nil) return;
    for (NSWindow *window in NSApp.orderedWindows) {
        if (window.isVisible && window.canBecomeKeyWindow && ![window isKindOfClass:NSPanel.class]) {
            [window makeKeyAndOrderFront:nil];
            return;
        }
    }
}
