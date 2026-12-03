// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Sets a column's initial preference and remembers user divider drags for the next split.
struct FlexiColumnWidth: ViewModifier {
  /// The smallest usable width for the column.
  let minimum: CGFloat

  /// The preferred width shared by the split variants.
  @Binding var preferred: CGFloat

  /// The preference used for this mounted column, kept stable while the user drags.
  @State private var initialWidth: CGFloat?

  /// Applies the width preference and records eligible native divider changes.
  func body(content: Content) -> some View {
    content
      .navigationSplitViewColumnWidth(min: minimum, ideal: initialWidth ?? preferred)
      .onAppear(perform: rememberInitialWidth)
      #if os(macOS)
        .background {
          SplitColumnResizeObserver(onResize: rememberResizedWidth)
        }
      #endif
  }

  /// Freezes the preference for this split so a drag never feeds back into its constraints.
  private func rememberInitialWidth() {
    if initialWidth == nil {
      initialWidth = preferred
    }
  }

  /// Hands the user's actual column width to the next split without changing this split's ideal.
  private func rememberResizedWidth(_ width: CGFloat) {
    if width.isFinite, width >= minimum, abs(width - preferred) >= 0.5 {
      preferred = width
    }
  }
}
