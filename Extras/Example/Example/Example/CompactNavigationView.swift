// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Keeps the compact Browse, index and detail screens in a single navigation stack.
struct CompactNavigationView: View {
  /// The window selection shared with the regular-width split.
  @Bindable var selection: ExampleSelection

  /// The screens currently pushed onto Browse.
  @State private var path: [CompactRoute] = []

  /// Whether this stack has already adopted the route from the previous layout.
  @State private var hasRestoredPath = false

  /// Builds the stack once and lets sidebar and index links push onto it.
  var body: some View {
    NavigationStack(path: $path) {
      ExampleSidebar(
        destination: .constant(nil), usesCompactRoutes: true
      )
      .navigationDestination(for: CompactRoute.self) { route in
        switch route {
        case .section(let destination):
          if destination.hasIndex {
            ExampleIndex(
              destination: destination, item: $selection[destination],
              usesCompactRoutes: true
            )
          } else {
            ExampleDetail(destination: destination, item: nil)
          }
        case .item(let destination, let item):
          ExampleDetail(destination: destination, item: item)
        }
      }
    }
    .onAppear(perform: restorePath)
    .onChange(of: path) { updateSelection() }
  }

  /// Restores the visible route when a resize replaces the native split.
  private func restorePath() {
    guard !hasRestoredPath else { return }
    hasRestoredPath = true
    guard let destination = selection.destination else { return }
    path = [.section(destination)]
    if destination.hasIndex, let item = selection[destination] {
      path.append(.item(destination, item))
    }
  }

  /// Copies the visible route to the shared state while remembering items after Back.
  private func updateSelection() {
    switch path.last {
    case .section(let destination):
      selection.destination = destination
    case .item(let destination, let item):
      selection.destination = destination
      selection[destination] = item
    case nil:
      selection.destination = nil
    }
  }
}
