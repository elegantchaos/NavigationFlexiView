// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Presents either a two- or three-column split for the current sidebar selection.
///
/// The caller owns its selections and supplies compact navigation. The view carries user-resized
/// column widths across split replacements for its lifetime. Use `navigationFlexiSidebarFocus()`
/// on the sidebar's focusable list to transfer Mac keyboard focus when the split is replaced.
public struct NavigationFlexiView<
  Selection: Hashable, Sidebar: View, Content: View, Detail: View, Compact: View
>: View {
  /// The sidebar selection accepted by the caller.
  private let selection: Selection?

  /// The layout to use when the sidebar has a selection.
  private let layout: (Selection) -> NavigationFlexiLayout

  /// Builds the sidebar shared by both regular-width splits.
  private let sidebar: () -> Sidebar

  /// Builds the middle column only for the three-column split.
  private let content: () -> Content

  /// Builds the detail shown in either regular-width split.
  private let detail: () -> Detail

  /// Builds the caller's compact navigation.
  private let compact: () -> Compact

  /// Indicates when the caller's compact navigation should replace the split.
  @Environment(\.horizontalSizeClass) private var horizontalSizeClass

  /// The two-column split's leading-column visibility.
  @State private var twoColumnVisibility: NavigationSplitViewVisibility = .all

  /// The three-column split's leading-column visibility.
  @State private var threeColumnVisibility: NavigationSplitViewVisibility = .all

  /// The width to carry from one sidebar to the other.
  @State private var sidebarWidth: CGFloat = 215

  /// The middle width to restore after showing a two-column destination.
  @State private var contentWidth: CGFloat = 220

  /// Creates a view whose regular-width column count follows the accepted sidebar selection.
  ///
  /// With no selection the regular layout uses three columns. At compact widths the compact builder
  /// stays mounted across selection changes and is responsible for its own pushes and Back behaviour.
  public init(
    selection: Selection?,
    layout: @escaping (Selection) -> NavigationFlexiLayout,
    @ViewBuilder sidebar: @escaping () -> Sidebar,
    @ViewBuilder content: @escaping () -> Content,
    @ViewBuilder detail: @escaping () -> Detail,
    @ViewBuilder compact: @escaping () -> Compact
  ) {
    self.selection = selection
    self.layout = layout
    self.sidebar = sidebar
    self.content = content
    self.detail = detail
    self.compact = compact
  }

  /// Shows the relevant native navigation container for the current size class and selection.
  public var body: some View {
    Group {
      if horizontalSizeClass == .compact {
        compact()
      } else if selection.map(layout) == .twoColumn {
        NavigationSplitView(columnVisibility: $twoColumnVisibility) {
          sidebar().modifier(
            FlexiColumnWidth(minimum: 180, preferred: $sidebarWidth)
          )
          .environment(\.navigationFlexiRequestsSidebarFocus, selection != nil)
        } detail: {
          detail()
        }
      } else {
        NavigationSplitView(columnVisibility: $threeColumnVisibility) {
          sidebar().modifier(
            FlexiColumnWidth(minimum: 180, preferred: $sidebarWidth)
          )
          .environment(\.navigationFlexiRequestsSidebarFocus, selection != nil)
        } content: {
          content().modifier(
            FlexiColumnWidth(minimum: 155, preferred: $contentWidth)
          )
        } detail: {
          detail()
        }
      }
    }
    .navigationSplitViewStyle(.balanced)
  }
}
