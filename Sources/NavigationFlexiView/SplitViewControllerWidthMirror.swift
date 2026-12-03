// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

#if os(iOS)
  import UIKit

  /// Records the sidebar width of a native split on iPadOS and restores it in its replacement.
  ///
  /// It lives in the sidebar column and finds the hosting `UISplitViewController` through the
  /// responder chain. The column lays it out again whenever the sidebar changes width, so each
  /// layout records the controller's actual sidebar width. The first layout in a new split applies
  /// the remembered width as the controller's preferred width instead. A collapsed split is left
  /// alone, since it has no columns.
  final class SplitViewControllerWidthMirror: UIView {
    /// The widths shared by both splits.
    private let widths: FlexiColumnWidths

    /// The controller whose sidebar this view sits in.
    private weak var splitViewController: UISplitViewController?

    /// Whether the remembered width still needs to be applied to this split.
    private var needsRestore = true

    /// Creates a view that mirrors into and out of the given widths.
    init(widths: FlexiColumnWidths) {
      self.widths = widths
      super.init(frame: .zero)
      isUserInteractionEnabled = false
    }

    /// Not supported: the view is only created by its representable.
    @available(*, unavailable)
    required init?(coder: NSCoder) {
      fatalError("init(coder:) is not supported")
    }

    /// Finds the hosting controller when the view joins a window.
    override func didMoveToWindow() {
      super.didMoveToWindow()
      splitViewController = window.flatMap { _ in enclosingSplitViewController() }
      needsRestore = true
      setNeedsLayout()
    }

    /// Restores the remembered width once, then records each later sidebar width.
    override func layoutSubviews() {
      super.layoutSubviews()
      guard let splitViewController, !splitViewController.isCollapsed else { return }
      if needsRestore {
        needsRestore = false
        if let width = widths.sidebar {
          splitViewController.preferredPrimaryColumnWidth = width
        }
      } else {
        widths.sidebar = splitViewController.primaryColumnWidth
      }
    }

    /// The split view controller of the nearest view controller above this view.
    private func enclosingSplitViewController() -> UISplitViewController? {
      var responder = next
      while let current = responder {
        if let controller = current as? UIViewController {
          return controller.splitViewController
        }
        responder = current.next
      }
      return nil
    }
  }
#endif
