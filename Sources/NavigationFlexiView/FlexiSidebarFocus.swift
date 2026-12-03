// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

extension EnvironmentValues {
  /// Requests focus from the sidebar list after a split replacement.
  @Entry var navigationFlexiRequestsSidebarFocus = false
}

extension View {
  /// Lets a focusable sidebar list receive keyboard focus after its split view is replaced.
  public func navigationFlexiSidebarFocus() -> some View {
    modifier(FlexiSidebarFocus())
  }
}

/// Focuses the actual Mac sidebar list so its selected row is highlighted on the first click.
private struct FlexiSidebarFocus: ViewModifier {
  #if os(macOS)
    /// Whether this list is appearing in a replacement split.
    @Environment(\.navigationFlexiRequestsSidebarFocus) private var requestsFocus

    /// The list's keyboard focus.
    @FocusState private var isFocused: Bool
  #endif

  /// Applies the Mac focus handoff to the view that owns the native list.
  func body(content: Content) -> some View {
    #if os(macOS)
      content
        .focused($isFocused)
        .onAppear(perform: restoreFocus)
    #else
      content
    #endif
  }

  #if os(macOS)
    /// Transfers focus when the replacement sidebar appears with a selection.
    private func restoreFocus() {
      if requestsFocus {
        isFocused = true
      }
    }
  #endif
}
