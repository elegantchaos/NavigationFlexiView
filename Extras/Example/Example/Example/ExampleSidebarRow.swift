// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Shows a sidebar destination as a split view navigation link.
struct ExampleSidebarRow: View {
  /// The destination represented by this row.
  let destination: SidebarDestination

  /// Shows the row label linked to its destination.
  var body: some View {
    NavigationLink(value: destination) {
      Label {
        Text(destination.title)
      } icon: {
        Image(systemName: destination.symbol)
      }
    }
  }
}
