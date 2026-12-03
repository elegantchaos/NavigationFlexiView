// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Shows the current library index in a native split's middle column.
struct ExampleMiddleColumn: View {
  /// The shared sidebar selection and index state.
  @Bindable var selection: ExampleSelection

  /// Provides an index only for library destinations.
  var body: some View {
    if let destination = selection.destination, destination.hasIndex {
      ExampleIndex(destination: destination, item: $selection[destination])
        .id(destination)
    } else if selection.destination == nil {
      Color.clear
        .navigationTitle(Text(.sidebarLibrary))
    }
  }
}
