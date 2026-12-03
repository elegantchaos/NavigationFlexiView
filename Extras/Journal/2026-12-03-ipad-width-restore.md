# iPad Width Restore

Adopting the view in Bookish found that the iPadOS sidebar width is not carried between the two- and three-column splits. The example does not show it.

`SplitViewControllerWidthMirror` restores the remembered width once, setting `preferredPrimaryColumnWidth` on the first layout in a new split. A later update of the `NavigationSplitView` re-applies SwiftUI's own sidebar width preference, putting the default back. The mirror records that next layout as the user's width, so the dragged width is lost. Logging from Bookish, switching from Capture to Books with a 390-point sidebar:

- first layout: restore, width 320, remembered 390;
- second layout: width 390;
- third layout: width 320, which the mirror then records.

The example escapes it because nothing updates its split after a switch. In Bookish, the selected index's query result arrives just after the switch and updates the split. Any app whose state changes as a destination opens will see the same.

Possible follow-up: keep restoring the remembered width until the user drags the divider, as the macOS mirror does, and record a width only when it differs from the one being restored. Bookish accepts the bug for now as cosmetic.
