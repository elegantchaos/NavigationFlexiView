# Local Package

Extracted the working Switch Split Views experiment into an independent SwiftUI package. The package owns the native split containers and optional sidebar focus handoff. The consuming view owns the selected destination, columns, and the compact navigation stack.

The package records Mac divider drags through the native split view’s resize notification. Each mounted column keeps its initial width preference while a drag changes its frame. The next split uses the measured width as its preference.

The lab's Mac debugger check used the real native pane frames and supplied the user-resize notification. A 361-point sidebar survived the switch to two columns. A 284-point sidebar then survived the switch back, and the visible middle column returned to its 258-point width. The package built on its own and through the Mac and iOS lab targets.
