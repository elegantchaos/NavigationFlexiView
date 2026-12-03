// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Opens the same sidebar destination in either a split view or the compact stack.
struct ExampleSidebarRow: View {
  /// The destination represented by this row.
  let destination: SidebarDestination

  /// Whether the row pushes a compact route.
  let usesCompactRoutes: Bool

  /// Shows the row label and passes the route type expected by its container.
  var body: some View {
    let label = Label {
      Text(destination.title)
    } icon: {
      Image(systemName: destination.symbol)
    }

    if usesCompactRoutes {
      NavigationLink(value: CompactRoute.section(destination)) { label }
    } else {
      NavigationLink(value: destination) { label }
    }
  }
}
