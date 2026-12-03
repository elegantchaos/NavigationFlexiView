// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import CoreGraphics

/// The column widths the user last chose, carried from one native split to its replacement.
///
/// Both splits share one instance for the lifetime of the flexi view. A width is nil until the
/// user drags that column's divider, so the caller's own width preferences apply until then.
final class FlexiColumnWidths {
  /// The sidebar width, shared by both splits.
  var sidebar: CGFloat?

  /// The visible width of the three-column split's middle column.
  var content: CGFloat?
}
