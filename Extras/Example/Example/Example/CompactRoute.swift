// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

/// A destination presented in the compact navigation stack.
enum CompactRoute: Hashable {
  /// Shows a library index or opens a tool directly.
  case section(SidebarDestination)

  /// Shows an entry from its library index.
  case item(SidebarDestination, Item)
}
