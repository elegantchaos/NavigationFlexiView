# Collapse Environment Example

The bundled [Example](../Example/README.md#check-the-collapse-environment) displays `isNavigationFlexiCollapsed` and SwiftUI's pane-local `horizontalSizeClass` in each visible column. The readout stays with the pane when SwiftUI collapses the split. The example resolves NavigationFlexiView from the root of the same checkout.

The iPad case that motivated [PR #2](https://github.com/elegantchaos/NavigationFlexiView/pull/2) is a compact sidebar within an expanded split. The sidebar reports a compact pane class and a false collapse flag. The earlier standalone lab reproduced this on iPadOS 27.3 and verified the true compact value on iPhone. The bundled Example is the maintained test app.
