// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Renders one sample index whose selection drives the neighbouring detail.
struct ExampleIndex: View {
  /// The index being shown.
  let destination: SidebarDestination

  /// The selection shown in the detail column.
  @Binding var item: Item?

  /// Lists the index's items in order.
  var body: some View {
    List(destination.items, selection: $item) { item in
      NavigationLink(value: item) {
        Text(verbatim: item.value)
      }
    }
    .navigationTitle(Text(destination.title))
    .safeAreaInset(edge: .bottom) {
      NavigationEnvironmentReadout()
    }
  }
}
