// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

#if os(macOS)
  import SwiftUI

  /// Inserts the AppKit view that records and restores a split's divider positions.
  struct SplitWidthMirror: NSViewRepresentable {
    /// The widths shared by both splits.
    let widths: FlexiColumnWidths

    /// Whether the hosting split has a middle column.
    let hasContentColumn: Bool

    /// Creates the inert view that locates its enclosing split.
    func makeNSView(context: Context) -> SplitWidthMirrorView {
      SplitWidthMirrorView(widths: widths, hasContentColumn: hasContentColumn)
    }

    /// Keeps the view's layout flag current; the shared widths keep their identity.
    func updateNSView(_ nsView: SplitWidthMirrorView, context: Context) {
      nsView.hasContentColumn = hasContentColumn
    }
  }
#endif
