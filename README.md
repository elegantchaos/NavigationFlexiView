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
  selection: selectedDestination,
  layout: { $0.hasIndex ? .threeColumn : .twoColumn }
) {
  Sidebar(selection: $selectedDestination)
} content: {
  Index(destination: selectedDestination)
} detail: {
  Detail(destination: selectedDestination)
} compact: {
  CompactBrowser()
}
```

The caller owns selection and compact routes. With no selection, the view starts in three columns at regular widths. In a two-column split, the index builder is skipped. At compact widths, the compact builder stays mounted as the selection changes.

On macOS, apply `.navigationFlexiSidebarFocus()` to the sidebar's focusable list to transfer keyboard focus after replacing a split. The container carries user-resized sidebar widths between the two native split views and restores the middle-column width when returning to three columns. Widths belong to the mounted container. SwiftUI uses preferred widths on iPadOS, where its native split does not expose the Mac divider-resize notification.

## Example

Open the [example workspace](Extras/Example/Example.xcworkspace) to run the sample browser on Mac, iPhone, or iPad. It shows library destinations with three columns, a direct Capture destination, and the compact stack. The [example README](Extras/Example/README.md) lists the interactions to try.

## License

[MIT License](LICENSE.md)
