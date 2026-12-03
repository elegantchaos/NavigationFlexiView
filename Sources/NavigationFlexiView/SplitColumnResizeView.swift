// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

#if os(macOS)
  import AppKit

  /// Identifies its AppKit split pane and observes user-driven divider resizing.
  final class SplitColumnResizeView: NSView {
    /// Receives the live width of the pane hosting this view.
    var onResize: ((CGFloat) -> Void)?

    /// The ancestor that owns the divider positions.
    private weak var splitView: NSSplitView?

    /// The direct split child that contains this column.
    private weak var pane: NSView?

    /// Connects or disconnects the observer when the host changes windows.
    override func viewDidMoveToWindow() {
      super.viewDidMoveToWindow()
      observeEnclosingSplit()
    }

    /// Connects or disconnects the observer when SwiftUI reparents the view.
    override func viewDidMoveToSuperview() {
      super.viewDidMoveToSuperview()
      observeEnclosingSplit()
    }

    /// Locates the native pane by ancestry so column order and overlays do not matter.
    private func observeEnclosingSplit() {
      NotificationCenter.default.removeObserver(
        self, name: NSSplitView.didResizeSubviewsNotification, object: splitView)
      splitView = nil
      pane = nil
      guard window != nil else { return }

      var child: NSView = self
      while let parent = child.superview {
        if let split = parent as? NSSplitView {
          splitView = split
          pane = child
          NotificationCenter.default.addObserver(
            self, selector: #selector(splitDidResize(_:)),
            name: NSSplitView.didResizeSubviewsNotification, object: split)
          return
        }
        child = parent
      }
    }

    /// Records user drags and ignores layout, collapse and window-size changes.
    @objc private func splitDidResize(_ notification: Notification) {
      guard notification.userInfo?["NSSplitViewUserResizeKey"] as? NSNumber == 1,
        let splitView, let pane, !splitView.isSubviewCollapsed(pane),
        let paneIndex = splitView.arrangedSubviews.firstIndex(where: { $0 === pane })
      else { return }

      // AppKit can extend the middle pane under the glass sidebar. Its preferred width
      // applies to the visible part, to the right of the overlapping sidebar.
      let overlap =
        splitView.arrangedSubviews[..<paneIndex]
        .map { pane.frame.intersection($0.frame).width }
        .max() ?? 0
      onResize?(pane.frame.width - overlap)
    }
  }
#endif
