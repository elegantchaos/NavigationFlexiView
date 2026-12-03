// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Observation

/// Owns the current sidebar and index selections for one window.
///
/// Remembers each destination's last item across layout changes and transient deselection
/// when a native navigation container collapses or a user goes back.
@Observable
final class ExampleSelection {
  /// The active sidebar destination.
  var destination: SidebarDestination?

  /// The selections currently bound to native lists or shown beside an index.
  private var activeItems: [SidebarDestination: Item] = [:]

  /// The last non-nil selection made in each index.
  private var rememberedItems: [SidebarDestination: Item] = [:]

  /// Binds one index to its destination so it cannot overwrite another index's selection.
  subscript(destination: SidebarDestination) -> Item? {
    get { activeItems[destination] }
    set {
      activeItems[destination] = newValue
      if let newValue {
        rememberedItems[destination] = newValue
      }
    }
  }

  /// Restores an index when a sidebar destination or experiment is selected.
  func restoreIndex(for destination: SidebarDestination?) {
    guard let destination else { return }
    activeItems[destination] = rememberedItems[destination]
  }
}
