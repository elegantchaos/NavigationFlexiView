// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import NavigationFlexiView
import SwiftUI

/// Shows the same grouped sidebar in both navigation layouts.
struct ExampleSidebar: View {
  /// The currently selected destination.
  @Binding var destination: SidebarDestination?

  /// Whether rows push onto a compact navigation stack.
  var usesCompactRoutes = false

  /// Displays library indexes and tools as sibling navigation destinations.
  var body: some View {
    List(selection: $destination) {
      Section {
        ForEach(SidebarDestination.library, id: \.self) { destination in
          ExampleSidebarRow(destination: destination, usesCompactRoutes: usesCompactRoutes)
        }
      } header: {
        Text(.sidebarLibrary)
      }

      Section {
        ForEach(SidebarDestination.tools, id: \.self) { destination in
          ExampleSidebarRow(destination: destination, usesCompactRoutes: usesCompactRoutes)
        }
      } header: {
        Text(.sidebarTools)
      }
    }
    .listStyle(.sidebar)
    .navigationTitle(Text(.sidebarTitle))
    .navigationFlexiSidebarFocus()
  }
}
