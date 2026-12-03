// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Renders one sample index with links appropriate to its navigation container.
struct ExampleIndex: View {
  /// The index being shown.
  let destination: SidebarDestination

  /// The local selection when rows control a neighboring detail pane.
  @Binding var item: Item?

  /// Whether links push a route that includes its library section.
  var usesCompactRoutes = false

  /// Uses the same ordering and row labels in both navigation layouts.
  var body: some View {
    List(destination.items, selection: $item) { item in
      if usesCompactRoutes {
        NavigationLink(value: CompactRoute.item(destination, item)) {
          Text(verbatim: item.value)
        }
        .tag(item)
      } else {
        NavigationLink(value: item) {
          Text(verbatim: item.value)
        }
      }
    }
    .navigationTitle(Text(destination.title))
  }
}
