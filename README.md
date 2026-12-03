# NavigationFlexiView

A SwiftUI container for apps whose sidebar destinations use different column counts. Requires macOS 26.7 or iOS/iPadOS 26.7, and Swift 6.4.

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
