// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

#if os(macOS)
  import AppKit
  import SwiftUI

  /// Observes the native split that hosts a column without taking over its delegate.
  struct SplitColumnResizeObserver: NSViewRepresentable {
    /// Receives the width after a user moves a divider.
    let onResize: (CGFloat) -> Void

    /// Inserts an inert view so it can locate its enclosing column.
    func makeNSView(context: Context) -> SplitColumnResizeView {
      SplitColumnResizeView()
    }

    /// Keeps the observer's callback connected to the current column state.
    func updateNSView(_ nsView: SplitColumnResizeView, context: Context) {
      nsView.onResize = onResize
    }
  }
#endif
