// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Keeps a caller's column visibility binding and the splits' visibility in step.
///
/// The caller's value is read in three-column terms. Changes flow both ways: the caller can show
/// or hide columns, and sees the user's own toggles. Whenever a regular-width split is mounted,
/// when the view first appears, becomes regular width or switches between two and three columns,
/// the current choice is re-applied so the native split acts on it, and the values a new split
/// writes while it sets itself up are ignored. Without a binding the splits share their own
/// visibility, starting at `.automatic`.
struct FlexiVisibilitySync: ViewModifier {
  /// The caller's visibility, if it supplied one.
  let columnVisibility: Binding<NavigationSplitViewVisibility>?

  /// Both splits' visibility.
  let visibility: FlexiColumnVisibility

  /// Whether the splits are at regular width rather than collapsed.
  let isRegular: Bool

  /// Whether the two-column split is the one mounted.
  let isTwoColumn: Bool

  /// The value last handed to the caller, so its echo is not mistaken for a new choice.
  @State private var reportedValue: NavigationSplitViewVisibility?

  /// Copies the caller's value in, the user's toggles out, and re-applies at regular width.
  func body(content: Content) -> some View {
    content
      .onChange(of: columnVisibility?.wrappedValue, initial: true, adoptCallerValue)
      .onChange(of: visibility.choice, reportChoice)
      .onGeometryChange(for: CGFloat.self, of: \.size.width, action: noteWidthChange)
      .task(id: Mount(isRegular: isRegular, isTwoColumn: isTwoColumn), reapplyIfRegular)
  }

  /// Shows the caller's latest value, unless it is the value just reported to it.
  private func adoptCallerValue() {
    if let value = columnVisibility?.wrappedValue, value != reportedValue {
      visibility.adopt(value)
    }
  }

  /// Hands a changed choice back to the caller.
  private func reportChoice() {
    if let columnVisibility {
      let value = visibility.choice.threeColumn
      reportedValue = value
      columnVisibility.wrappedValue = value
    }
  }

  /// Passes the view's width on, so adapting writes can be told from the user's toggles.
  private func noteWidthChange(_ width: CGFloat) {
    visibility.widthDidChange(width)
  }

  /// Re-applies the current choice to a newly mounted split at regular width.
  private func reapplyIfRegular() async {
    visibility.isRegular = isRegular
    if isRegular {
      await visibility.reapply()
    }
  }
}

extension FlexiVisibilitySync {
  /// Identifies which native split is mounted, so each new one is given the choice.
  struct Mount: Hashable {
    /// Whether the splits are at regular width.
    let isRegular: Bool

    /// Whether the two-column split is the one mounted.
    let isTwoColumn: Bool
  }
}
