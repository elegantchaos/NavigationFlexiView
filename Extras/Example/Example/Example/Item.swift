// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

/// A sample section or index entry, identified by its unique display value.
struct Item: Identifiable, ExpressibleByStringLiteral, Hashable {
  /// The label shown in a list row or in the detail pane.
  let value: String

  /// Creates a fixture entry from its label.
  init(stringLiteral value: StringLiteralType) {
    self.value = value
  }

  /// The identity used by the selection lists.
  var id: String { value }
}
