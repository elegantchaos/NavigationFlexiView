// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Prepares the caller's sidebar for a split that may have replaced another.
///
/// Requests Mac keyboard focus for a replacement split's sidebar, and on macOS mirrors the user's
/// divider drags between the splits. It sets no width preference of its own, so the caller's
/// `navigationSplitViewColumnWidth` modifiers decide the initial widths and limits.
struct FlexiSidebar: ViewModifier {
  /// The widths shared by both splits.
  let widths: FlexiColumnWidths

  /// Whether the hosting split has a middle column.
  let hasContentColumn: Bool

  /// Whether the sidebar has a selection, so a replacement split should take focus.
  let hasSelection: Bool

  /// Applies the focus request and, on macOS, the native divider mirror.
  func body(content: Content) -> some View {
    content
      #if os(macOS)
        .background {
          SplitWidthMirror(widths: widths, hasContentColumn: hasContentColumn)
        }
      #endif
      .environment(\.navigationFlexiRequestsSidebarFocus, hasSelection)
  }
}
