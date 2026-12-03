// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import Observation
import SwiftUI

/// Which columns both splits show, kept as one choice so the splits always agree.
///
/// Each native split needs its own visibility value, because the same value means different
/// columns in a two- and a three-column split. The view keeps a single choice and gives each split
/// the value that means the same thing there. A user's toggle in either split changes the choice.
///
/// SwiftUI's `.automatic` compares equal to `.doubleColumn`, so a value alone cannot say whether
/// the sidebar was hidden or left to the platform. The choice records which one happened: a
/// split's own toggle hides the sidebar, while a value given by the caller that equals
/// `.automatic` leaves the platform to decide.
///
/// A split also writes its value when it hides columns to fit a narrower view. Those writes are the
/// platform adapting, not the user choosing: a toggle never changes the width. So a write that
/// hides columns while the view is narrower than when the choice was made leaves the choice alone,
/// and the choice is re-applied as the view widens again.
@MainActor
@Observable
final class FlexiColumnVisibility {
  /// The columns to show.
  private(set) var choice = Choice.automatic

  /// Whether both splits are briefly shown `.automatic` so a re-applied choice is a change.
  private var isReapplying = false

  /// Whether the splits are at regular width; collapsed splits report nothing worth keeping.
  @ObservationIgnored var isRegular = true

  /// The view's current width.
  @ObservationIgnored private var width: CGFloat = 0

  /// The view's width when the choice was last made.
  @ObservationIgnored private var widthAtChoice: CGFloat = 0

  /// Whether the splits may be showing less than the choice, after the platform adapted.
  @ObservationIgnored private var hasAdapted = false

  /// The two-column split's value; setting it records the user's toggle.
  var twoColumn: NavigationSplitViewVisibility {
    get { isReapplying ? .automatic : choice.twoColumn }
    set {
      record(Choice(twoColumn: newValue, current: choice))
    }
  }

  /// The three-column split's value; setting it records the user's toggle.
  var threeColumn: NavigationSplitViewVisibility {
    get { isReapplying ? .automatic : choice.threeColumn }
    set {
      record(Choice(threeColumn: newValue))
    }
  }

  /// Adopts a value given by the caller, in three-column terms.
  func adopt(_ value: NavigationSplitViewVisibility) {
    choose(Choice(caller: value))
  }

  /// Notes the view's new width, re-applying the choice as it widens after the platform adapted.
  func widthDidChange(_ newWidth: CGFloat) {
    let isWider = newWidth > width
    width = newWidth
    if widthAtChoice == 0 {
      widthAtChoice = newWidth
    }
    if isWider && hasAdapted && isRegular {
      Task { await reapply() }
    }
  }

  /// Makes a newly mounted split act on the current choice.
  ///
  /// On iPadOS a split that is newly mounted or expands from compact width can ignore a value that
  /// has not changed, and writes interim values while it sets itself up. Showing `.automatic` for a
  /// moment and then the choice gives it a change to act on, and its interim writes are ignored.
  /// A macOS split acts on its value, and changing the value rebuilds its column layout, which
  /// would undo restored widths, so the choice is not re-applied there.
  func reapply() async {
    hasAdapted = false
    #if os(iOS)
      guard choice != .automatic else { return }
      isReapplying = true
      await Task.yield()
      isReapplying = false
    #endif
  }

  /// Keeps a split's write as the new choice, unless it is the platform adapting to the width.
  private func record(_ newChoice: Choice) {
    guard !isReapplying && isRegular else { return }
    if newChoice.shows < choice.shows && width < widthAtChoice {
      hasAdapted = true
    } else {
      choose(newChoice)
    }
  }

  /// Records a new choice, leaving an unchanged one alone.
  private func choose(_ newChoice: Choice) {
    widthAtChoice = width
    if newChoice != choice {
      choice = newChoice
    }
  }
}

extension FlexiColumnVisibility {
  /// The columns to show, independent of how many columns the current split has.
  enum Choice: Equatable {
    /// The platform decides.
    case automatic

    /// Every column is shown.
    case all

    /// The sidebar is hidden; the three-column split still shows its middle column.
    case sidebarHidden

    /// Only the detail is shown.
    case detailOnly

    /// The choice a caller's three-column value stands for.
    init(caller value: NavigationSplitViewVisibility) {
      self =
        switch value {
        case .all: .all
        case .detailOnly: .detailOnly
        default: .automatic
        }
    }

    /// The choice a three-column split's own toggle stands for.
    init(threeColumn value: NavigationSplitViewVisibility) {
      self =
        switch value {
        case .all: .all
        case .detailOnly: .detailOnly
        default: .sidebarHidden
        }
    }

    /// The choice a two-column split's own toggle stands for, keeping a hidden middle column.
    init(twoColumn value: NavigationSplitViewVisibility, current: Choice) {
      self =
        switch value {
        case .detailOnly: current == .detailOnly ? .detailOnly : .sidebarHidden
        default: .all
        }
    }

    /// How many kinds of column the choice shows; the platform decides as if it showed all.
    var shows: Int {
      switch self {
      case .automatic, .all: 2
      case .sidebarHidden: 1
      case .detailOnly: 0
      }
    }

    /// The value that shows this choice in a two-column split.
    var twoColumn: NavigationSplitViewVisibility {
      switch self {
      case .automatic: .automatic
      case .all: .all
      case .sidebarHidden, .detailOnly: .detailOnly
      }
    }

    /// The value that shows this choice in a three-column split, and that callers see.
    var threeColumn: NavigationSplitViewVisibility {
      switch self {
      case .automatic: .automatic
      case .all: .all
      case .sidebarHidden: .doubleColumn
      case .detailOnly: .detailOnly
      }
    }
  }
}
