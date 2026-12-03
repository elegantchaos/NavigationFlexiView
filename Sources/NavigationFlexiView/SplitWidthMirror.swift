// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Inserts the native view that records and restores a split's column widths.
///
/// On macOS it hosts a `SplitWidthMirrorView`, which mirrors the sidebar and middle column. On
/// iPadOS it hosts a `SplitViewControllerWidthMirror`, which mirrors the sidebar.
struct SplitWidthMirror {
  /// The widths shared by both splits.
  let widths: FlexiColumnWidths

  /// Whether the hosting split has a middle column.
  let hasContentColumn: Bool
}

#if os(macOS)
  extension SplitWidthMirror: NSViewRepresentable {
    /// Creates the inert view that locates its enclosing split.
    func makeNSView(context: Context) -> SplitWidthMirrorView {
      SplitWidthMirrorView(widths: widths, hasContentColumn: hasContentColumn)
    }

    /// Keeps the view's layout flag current; the shared widths keep their identity.
    func updateNSView(_ nsView: SplitWidthMirrorView, context: Context) {
      nsView.hasContentColumn = hasContentColumn
    }
  }
#elseif os(iOS)
  extension SplitWidthMirror: UIViewRepresentable {
    /// Creates the inert view that locates its hosting split view controller.
    func makeUIView(context: Context) -> SplitViewControllerWidthMirror {
      SplitViewControllerWidthMirror(widths: widths)
    }

    /// Nothing to update: the shared widths keep their identity.
    func updateUIView(_ uiView: SplitViewControllerWidthMirror, context: Context) {}
  }
#endif
