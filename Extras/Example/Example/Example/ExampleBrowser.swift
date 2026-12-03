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

  /// Supplies the native columns and their widths to the package.
  var body: some View {
    @Bindable var selection = selection
    NavigationFlexiView(
      selection: selection.destination,
      layout: { $0.hasIndex ? .threeColumn : .twoColumn }
    ) {
      ExampleSidebar(destination: $selection.destination)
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
    }
    .onChange(of: selection.destination, initial: true) {
      selection.restoreIndex(for: selection.destination)
    }
  }
}

#Preview {
  ExampleBrowser()
}
