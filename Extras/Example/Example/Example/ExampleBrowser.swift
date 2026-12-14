// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import NavigationFlexiView
import SwiftUI

/// Demonstrates two- and three-column destinations with one shared sidebar.
struct ExampleBrowser: View {
  /// The selected destination and remembered library entries for this window.
  @State private var selection = ExampleSelection()

  /// Keeps the sidebar visible, including in iPad portrait.
  @State private var columnVisibility = NavigationSplitViewVisibility.all

  /// Whether the split is collapsed into a navigation stack.
  @Environment(\.horizontalSizeClass) private var horizontalSizeClass

  /// Supplies the native columns and their widths to the package.
  var body: some View {
    @Bindable var selection = selection
    NavigationFlexiView(
      columnVisibility: $columnVisibility,
      selection: selection.destination,
      layout: { $0.hasIndex ? .threeColumn : .twoColumn }
    ) {
      ExampleSidebar(destination: $selection.destination)
        .safeAreaInset(edge: .bottom) {
          NavigationEnvironmentReadout()
        }
        #if os(macOS)
          .navigationSplitViewColumnWidth(min: 180, ideal: 240)
        #endif
    } content: {
      ExampleMiddleColumn(selection: selection)
        #if os(macOS)
          .navigationSplitViewColumnWidth(min: 160, ideal: 260)
        #endif
    } detail: {
      ExampleDetail(
        destination: selection.destination,
        item: selection.destination.flatMap { selection[$0] }
      )
      .safeAreaInset(edge: .bottom) {
        NavigationEnvironmentReadout()
      }
    }
    .onChange(of: selection.destination, initial: true, restoreRememberedItem)
  }

  /// Shows the new destination's last item beside its index.
  ///
  /// A collapsed split pushes the detail for any selected item, so at compact widths the index
  /// opens with nothing selected instead, clearing any item left active by an earlier visit while
  /// keeping it remembered.
  private func restoreRememberedItem() {
    if horizontalSizeClass != .compact {
      selection.restoreIndex(for: selection.destination)
    } else if let destination = selection.destination {
      selection[destination] = nil
    }
  }
}

#Preview {
  ExampleBrowser()
}
