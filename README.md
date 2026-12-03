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

`columnVisibility` is optional and works as it does for `NavigationSplitView`, read in three-column terms: `.all` shows every column, `.doubleColumn` hides the sidebar, and `.detailOnly` shows only the detail. Both splits follow the same value, so hiding the sidebar in one destination hides it in the others, and the binding sees the user's own toggles. On iPad the view re-applies the value whenever a split is mounted, so `.all` keeps the sidebar visible where the platform would otherwise hide it. When the window narrows and the platform hides columns to fit, the value is left alone, and the columns come back as the window widens. In iPad portrait, iPadOS shows a three-column destination's sidebar as an overlay rather than beside the other columns. SwiftUI treats `.doubleColumn` and `.automatic` as equal, so a caller cannot start with the sidebar hidden using `.doubleColumn`: it leaves the platform to decide. For the same reason, once the user hides the sidebar the binding reads `.doubleColumn`, and assigning `.automatic` then is no change; assign `.all` to show the sidebar again. Without a binding the platform decides.

Set column widths with `navigationSplitViewColumnWidth`, as you would for `NavigationSplitView`. When the user drags a divider, the view carries the new widths across to the other split: on macOS the sidebar and middle column, on iPad the sidebar. Widths belong to the mounted view.

At compact widths, such as on iPhone, the view collapses into a navigation stack just as `NavigationSplitView` does. It keeps the same split mounted as the selection changes, so pushes and Back behave normally. A two-column destination's detail is pushed directly from the sidebar. As with `NavigationSplitView`, a collapsed split pushes the detail whenever the middle column has a selection, so don't restore a remembered selection there when the sidebar selection changes.

On macOS, apply `.navigationFlexiSidebarFocus()` to the sidebar's focusable list to transfer keyboard focus after replacing a split.

## Example

Open the [example workspace](Extras/Example/Example.xcworkspace) to run the sample browser on Mac, iPhone, or iPad. It shows library destinations with three columns and a direct Capture destination. The [example README](Extras/Example/README.md) lists the interactions to try.

## License

[MIT License](LICENSE.md)
