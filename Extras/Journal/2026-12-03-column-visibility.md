# Column Visibility

Testing on iPad found three problems with the native-collapse version. Each split kept its own sidebar visibility, so the sidebar could be hidden in one destination and shown in another. Sidebar widths were mirrored only on macOS. And at compact widths the example pushed straight from an index to its remembered item.

The splits now share one visibility choice, which a caller can own through an optional `columnVisibility` binding read in three-column terms, as for `NavigationSplitView`. Two things in SwiftUI shaped it:

- `NavigationSplitViewVisibility.automatic == .doubleColumn` is true, and a `switch` matches `.automatic` against `.doubleColumn`. The choice is therefore kept as the view's own enumeration. A split's toggle that hides the sidebar is recorded as hidden, while a caller value equal to `.automatic` is recorded as leaving the platform to decide. A caller cannot start with the sidebar hidden through `.doubleColumn`.
- As a window narrows, the split writes `.doubleColumn` and then `.detailOnly` into its binding while it hides columns to fit, exactly as a user toggle would. Those writes arrive after the update that changed the width, so they cannot be caught in the same update. Instead, a write that hides columns while the view is narrower than when the choice was made is treated as the platform adapting, and the choice is re-applied as the view widens. The view also re-applies the choice when it becomes regular width. A split that has not seen its value change can ignore it, so re-applying shows `.automatic` for one turn and then the choice.

On iPad, a UIKit view in the sidebar finds the hosting `UISplitViewController`, records `primaryColumnWidth` as the sidebar lays out, and sets `preferredPrimaryColumnWidth` in a replacement split.

The example now restores a remembered item only when not compact, because a collapsed split pushes the detail for any middle-column selection.

On macOS, re-testing found that the first divider drag after launch was not recorded: the observer had attached to its split before the sidebar pane was in place. The observer now listens for every split's resize notification and finds its enclosing split each time, restoring remembered widths in any split it has newly joined.

Checks: on the iPhone simulator, Capture and each index push and pop, and an index with a remembered item opens unselected. On the iPad simulator, a full-screen launch shows all three columns; shrinking the window to compact and enlarging it brings the sidebar back; hiding the sidebar in Capture and showing it again carries into Books. On macOS in a tart clone, from a fresh launch, sidebar and middle-column drags carry across destinations, and the sidebar toggle works. Not checked: dragging the iPad divider, which the simulator does not accept by touch, and iPad portrait.
