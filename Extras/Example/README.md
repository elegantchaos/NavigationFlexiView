# Example

Open `Example.xcworkspace` in Xcode and run the shared **Example** scheme on Mac, iPhone, or iPad. The Xcode project links to the package at the root of this checkout.

Books and Series have an index and an item detail. Capture opens directly from the sidebar. The sidebar and index set their widths with `navigationSplitViewColumnWidth`, and the browser keeps the sidebar visible with a `columnVisibility` of `.all`. The app uses fictional sample data.

1. Open Books and select **The Lantern Archive**. Open Series and select **The Harbour Letters**.
2. Open **Capture**. At regular widths there should be two columns. On iPhone, the Capture screen should push directly from Browse.
3. At regular widths, return to Books and Series to check their remembered selections. On iPhone, each index opens with nothing selected, and Back returns to Browse from Capture and from each index.
4. On Mac, resize the sidebar and index in Books. Switch to Capture, resize the sidebar again, then return to Books. Check that the sidebar follows the last resize and the index returns to its previous width.
5. Hide the sidebar in Capture, show it again, then open Books. Both destinations should agree about the sidebar.
6. On iPad, shrink the window until it collapses, then enlarge it again. The sidebar should return.

## Check the collapse environment

Each populated pane's footer shows **Flexi collapsed** (`isNavigationFlexiCollapsed`) and **Pane size class** (`horizontalSizeClass`).

- On a wide iPad, open Books and select an item. The sidebar can report `compact` while all three panes report `false` for **Flexi collapsed**. Switch to Capture and back. The flag stays false.
- On iPhone in portrait, check Browse, the Books index, an item, and Capture. Every visible screen reports `true`. Capture opens in one step from Browse.
- On iPad, shrink the window until navigation becomes a single stack, then widen it again. The visible pane should switch to `true` and the panes should return to `false` when the split expands.
- On Mac, Books and Capture report `false`, including when the sidebar is hidden.

From the package root, build the example on macOS and iOS with `agt validate --full --workspace Extras/Example/Example.xcworkspace --schemes Example`.
