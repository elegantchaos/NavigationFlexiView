// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 14/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

extension EnvironmentValues {
  /// Whether the enclosing `NavigationFlexiView` has collapsed its columns into one navigation
  /// stack, as it does in compact width; false outside one.
  ///
  /// Columns should read this, not `horizontalSizeClass`: on iPadOS each column reports its own
  /// width class, so a narrow sidebar reads compact even when the split is showing every column.
  @Entry public var isNavigationFlexiCollapsed = false
}
