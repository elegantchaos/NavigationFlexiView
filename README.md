# NavigationFlexiView

A SwiftUI container for apps whose sidebar destinations use different column counts. Requires macOS 26.7 or iOS/iPadOS 26.7, and Swift 6.4.

## Motivation

An app I'm working on uses a standard 3-column layout for most of its content, with categories, indexes for each category, and then a detail view for the selected item.

However, it also has a few tool panels that I wanted to be selectable via the sidebar, but which only have a detail view, and not an index.


| ![The macOS example with Books selected in the sidebar, a book index in the middle and The Lantern Archive in the detail pane.](Extras/Example/Screenshots/books.png) | ![The same macOS window with Capture selected in the sidebar and the tool filling the detail pane.](Extras/Example/Screenshots/capture.png) |
| :---: | :---: |
| `main ui uses three columns` | `tools use two columns` |


SwiftUI’s `NavigationSplitView` supports modes that let you hide the sidebar, or not have it at all, but not one that lets you selectively hide the middle content column.

You can work around this by quietly switching between two different split views, depending on which sidebar item the user has selected. This works ok, but there are a few fiddly details needed to keep the two in sync, keep the selection appearance consistent, and keep the transition animations working properly in compact mode.

NavigationFlexiView aims to do all the fiddly bits for you, and provide a drop-in replacement for NavigationSplitView, with minimal code changes required to adopt it.

## Usage

In Xcode, add the [GitHub package](https://github.com/elegantchaos/NavigationFlexiView) and link the `NavigationFlexiView` library product. You can also add a local checkout as a package dependency.

```swift
import NavigationFlexiView

NavigationFlexiView(
  columnVisibility: $columnVisibility,
  selection: selectedDestination,
  layout: { $0.hasIndex ? .threeColumn : .twoColumn }
) {
  Sidebar(selection: $selectedDestination)
    .navigationSplitViewColumnWidth(min: 180, ideal: 240)
} content: {
  Index(destination: selectedDestination)
    .navigationSplitViewColumnWidth(min: 160, ideal: 260)
} detail: {
  Detail(destination: selectedDestination)
}
```

The caller owns the selection. With no selection, the view uses three columns. The middle column is only shown for three-column destinations. Switching between two and three columns replaces the native split, so the sidebar and detail are rebuilt: keep their state, such as selections, outside them. The view uses the balanced split style, which a caller's own `navigationSplitViewStyle` cannot override.

### Column visibility

`columnVisibility` is optional and works as it does for `NavigationSplitView`, read in three-column terms: `.all` shows every column, `.doubleColumn` hides the sidebar, and `.detailOnly` shows only the detail. Both splits follow the same value, so hiding the sidebar in one destination hides it in the others, and the binding sees the user's own toggles. Without a binding the platform decides.

On iPad the view re-applies the value whenever a split is mounted, so `.all` keeps the sidebar visible where the platform would otherwise hide it. When the window narrows and the platform hides columns to fit, the value is left alone, and the columns come back as the window widens. In iPad portrait, iPadOS shows a three-column destination's sidebar as an overlay rather than beside the other columns.

SwiftUI treats `.doubleColumn` and `.automatic` as equal, so a caller cannot start with the sidebar hidden using `.doubleColumn`: it leaves the platform to decide. For the same reason, once the user hides the sidebar the binding reads `.doubleColumn`, and assigning `.automatic` then is no change; assign `.all` to show the sidebar again.

### Column widths

Set column widths with `navigationSplitViewColumnWidth`, as you would for `NavigationSplitView`. When the user drags a divider, the view carries the new widths across to the other split: on macOS the sidebar and middle column, on iPad the sidebar. Widths belong to the mounted view.

### Compact widths

At compact widths, such as on iPhone, the view collapses into a navigation stack just as `NavigationSplitView` does. It keeps the same split mounted as the selection changes, so pushes and Back behave normally. A two-column destination's detail is pushed directly from the sidebar.

Columns that behave differently when collapsed should read `isNavigationFlexiCollapsed` from the environment, not `horizontalSizeClass`. On iPad each column reports its own width class, so the narrow sidebar reads compact even while every column is showing:

```swift
@Environment(\.isNavigationFlexiCollapsed) private var isCollapsed
```

### Sidebar focus on macOS

Clicking a sidebar row that changes between two and three columns replaces the split, so on macOS the sidebar list is a new view without keyboard focus. The row the user just clicked is then drawn with the inactive selection highlight, as if the sidebar had lost focus. Apply `.navigationFlexiSidebarFocus()` to the sidebar's `List` to give the new list focus when it appears with a selection:

```swift
struct Sidebar: View {
  @Binding var selection: Destination?

  var body: some View {
    List(selection: $selection) {
      ForEach(Destination.allCases) { destination in
        NavigationLink(value: destination) {
          Label(destination.title, systemImage: destination.symbol)
        }
      }
    }
    .navigationFlexiSidebarFocus()
  }
}
```

The modifier does nothing on other platforms, so it can be applied unconditionally.

## Routing

Routing works as it does for a `NavigationSplitView` driven by list selections. The sidebar's selection chooses the destination, and with it the layout; each index's selection chooses the detail. The columns show them, so the split itself needs no `navigationDestination`.

Keep the selections in a model outside the columns, since switching layouts rebuilds the sidebar and detail. Give each index its own selection, so a destination's item survives a visit elsewhere, and remember the last item separately from the one currently selected: when the user goes Back at compact widths, the split sets the index's selection to nil.

```swift
@Observable
final class Router {
  /// The sidebar selection.
  var destination: Destination?

  /// The item currently selected in each index.
  private var activeItems: [Destination: Item] = [:]

  /// The last item selected in each index.
  private var rememberedItems: [Destination: Item] = [:]

  /// Binds one index to its own selection.
  subscript(destination: Destination) -> Item? {
    get { activeItems[destination] }
    set {
      activeItems[destination] = newValue
      if let newValue {
        rememberedItems[destination] = newValue
      }
    }
  }

  /// Shows a destination's last item beside its index.
  func restoreItem(for destination: Destination) {
    activeItems[destination] = rememberedItems[destination]
  }
}
```

Bind the sidebar to `$router.destination` and each index to `$router[destination]`, using `NavigationLink(value:)` rows inside `List(selection:)` as in the sidebar example above. Build the detail from the current destination and its item.

A collapsed split pushes the detail whenever the middle column has a selection. Restore a remembered item at regular widths. At compact widths, clear the active item so the destination opens on its index.

Put this code in the view that hosts `NavigationFlexiView`. There, `horizontalSizeClass` describes the whole split. A callback inside a column reads `isNavigationFlexiCollapsed`.

```swift
@Environment(\.horizontalSizeClass) private var horizontalSizeClass

NavigationFlexiView(selection: router.destination, layout: layout) { ... }
  .onChange(of: router.destination, initial: true) {
    guard let destination = router.destination else { return }
    if horizontalSizeClass == .compact {
      router[destination] = nil
    } else {
      router.restoreItem(for: destination)
    }
  }
```

To navigate from code, set the destination and then its item, as you would set a split view's selections.

## Example

Open the [example workspace](Extras/Example/Example.xcworkspace) to run the sample browser on Mac, iPhone, or iPad. It shows library destinations with three columns and a direct Capture destination. The [example README](Extras/Example/README.md) lists the interactions to try.

## License

[MIT License](LICENSE.md)
