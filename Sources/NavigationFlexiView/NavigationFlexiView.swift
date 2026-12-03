// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Presents either a two- or three-column split for the current sidebar selection.
///
/// Use it in place of `NavigationSplitView` when some sidebar destinations have no middle column.
/// The caller owns its selection, may own the column visibility, and sets column widths with
/// `navigationSplitViewColumnWidth`, as for `NavigationSplitView`. On macOS the view carries the user's divider drags across split
/// replacements for its lifetime. At compact widths it always mounts the three-column split, so the
/// collapsed navigation stack survives selection changes; a two-column destination's detail is
/// pushed in place of the middle column there. Use `navigationFlexiSidebarFocus()` on the
/// sidebar's focusable list to transfer Mac keyboard focus when the split is replaced.
public struct NavigationFlexiView<Sidebar: View, Content: View, Detail: View>: View {
  /// The layout for the current selection; nil when nothing is selected.
  private let layout: NavigationFlexiLayout?

  /// The sidebar shared by both splits.
  private let sidebar: Sidebar

  /// The middle column for three-column destinations.
  private let content: Content

  /// The detail shown in either split.
  private let detail: Detail

  /// The caller's column visibility, in three-column terms, if it supplied one.
  private let columnVisibility: Binding<NavigationSplitViewVisibility>?

  /// Indicates when the split collapses into a navigation stack.
  @Environment(\.horizontalSizeClass) private var horizontalSizeClass

  /// Both splits' column visibility, agreeing about whether the sidebar is shown.
  @State private var visibility = FlexiColumnVisibility()

  /// The widths the user last gave the columns, restored in a replacement split.
  @State private var widths = FlexiColumnWidths()

  /// Creates a view whose column count follows the accepted sidebar selection.
  ///
  /// With no selection the layout uses three columns. Pass `columnVisibility` to choose which
  /// columns are shown, in three-column terms: `.doubleColumn` hides the sidebar, and a two-column
  /// destination shows its sidebar for `.all` and `.automatic`. The view re-applies the value
  /// whenever it becomes regular width, so `.all` keeps the sidebar visible where the platform
  /// would otherwise hide it. Without a binding the platform decides, as for `.automatic`.
  public init<Selection: Hashable>(
    columnVisibility: Binding<NavigationSplitViewVisibility>? = nil,
    selection: Selection?,
    layout: (Selection) -> NavigationFlexiLayout,
    @ViewBuilder sidebar: () -> Sidebar,
    @ViewBuilder content: () -> Content,
    @ViewBuilder detail: () -> Detail
  ) {
    self.columnVisibility = columnVisibility
    self.layout = selection.map(layout)
    self.sidebar = sidebar()
    self.content = content()
    self.detail = detail()
  }

  /// Whether the current selection asks for two columns.
  private var isTwoColumn: Bool {
    layout == .twoColumn
  }

  /// Shows the native split for the current size class and selection.
  public var body: some View {
    Group {
      if isTwoColumn && horizontalSizeClass != .compact {
        NavigationSplitView(columnVisibility: $visibility.twoColumn) {
          sidebar
            .modifier(FlexiSidebar(widths: widths, hasContentColumn: false, hasSelection: true))
        } detail: {
          detail
        }
      } else {
        NavigationSplitView(columnVisibility: $visibility.threeColumn) {
          sidebar
            .modifier(
              FlexiSidebar(widths: widths, hasContentColumn: true, hasSelection: layout != nil))
        } content: {
          if isTwoColumn {
            detail
          } else {
            content
          }
        } detail: {
          if !isTwoColumn {
            detail
          }
        }
      }
    }
    .navigationSplitViewStyle(.balanced)
    .modifier(
      FlexiVisibilitySync(
        columnVisibility: columnVisibility, visibility: visibility,
        isRegular: horizontalSizeClass != .compact, isTwoColumn: isTwoColumn))
  }
}
