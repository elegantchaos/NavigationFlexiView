# Collapse Environment Example

The bundled [Example](../Example/README.md#check-the-collapse-environment) displays `isNavigationFlexiCollapsed` and SwiftUI's pane-local `horizontalSizeClass` in each visible column. The readout stays with the pane when SwiftUI collapses the split. The example resolves NavigationFlexiView from the root of the same checkout.

The iPad case that motivated [PR #2](https://github.com/elegantchaos/NavigationFlexiView/pull/2) is a compact sidebar within an expanded split. The sidebar reports a compact pane class and a false collapse flag. The earlier standalone lab reproduced this on iPadOS 27.3 and verified the true compact value on iPhone. The bundled Example is the maintained test app.

`agt validate --full --workspace Extras/Example/Example.xcworkspace --schemes Example` built commit `3235c9d` for macOS and iOS. A disposable copy with a UI test passed on the iPhone 18 Pro Max simulator on iOS 27.3, confirming true in Browse, Books, an item, and Capture. The bundled Example reported false in the detail pane on a wide iPad at launch. The iPad live resize and destination round trip remain manual checks.

The review follow-up uses a single collapse predicate for split selection, visibility sync, and the public environment key. The README identifies the hosting view as the owner of the routing snippet's container size class.

The committed Example validation passed on macOS and iOS again at `e2fd55e` after the review follow-up. Formatting, Swift lint, and link checks also passed.
