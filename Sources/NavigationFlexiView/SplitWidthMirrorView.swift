// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 03/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

#if os(macOS)
  import AppKit

  /// Records user divider drags in a native split and restores them in its replacement.
  ///
  /// It lives in the sidebar pane and finds the enclosing `NSSplitView` by ancestry, again whenever
  /// a split reports a resize, because SwiftUI can rebuild the native split around it. It positions
  /// dividers directly. SwiftUI applies the caller's width preferences to a new split shortly after
  /// it appears, so the remembered widths are put back after each resize the split makes on its own,
  /// until the user drags a divider or the window changes size. Nothing is moved while a mouse
  /// button is down, so a drag in progress is never fought.
  final class SplitWidthMirrorView: NSView {
    /// The widths shared by both splits.
    private let widths: FlexiColumnWidths

    /// Whether the enclosing split has a middle column.
    var hasContentColumn: Bool

    /// The ancestor that owns the divider positions.
    private weak var splitView: NSSplitView?

    /// The window size while the remembered widths are kept in a newly joined split; nil once the
    /// user drags a divider or the window changes size.
    private var restoringWindowSize: CGSize?

    /// Whether this view is moving a divider, so the resulting notifications are its own.
    private var isMovingDivider = false

    /// Creates a view that mirrors into and out of the given widths.
    init(widths: FlexiColumnWidths, hasContentColumn: Bool) {
      self.widths = widths
      self.hasContentColumn = hasContentColumn
      super.init(frame: .zero)
    }

    /// Not supported: the view is only created by its representable.
    @available(*, unavailable)
    required init?(coder: NSCoder) {
      fatalError("init(coder:) is not supported")
    }

    /// Starts or stops listening when the view joins or leaves a window, and finds its split.
    override func viewDidMoveToWindow() {
      super.viewDidMoveToWindow()
      NotificationCenter.default.removeObserver(
        self, name: NSSplitView.didResizeSubviewsNotification, object: nil)
      splitView = nil
      guard window != nil else { return }
      NotificationCenter.default.addObserver(
        self, selector: #selector(splitDidResize(_:)),
        name: NSSplitView.didResizeSubviewsNotification, object: nil)
      Task { [weak self] in self?.adoptEnclosingSplit() }
    }

    /// Records user drags in this view's split, and restores widths in a split it has just joined.
    ///
    /// Any split's notification is considered, because SwiftUI can rebuild the native split while
    /// this view stays in place; the enclosing split is found again each time.
    @objc private func splitDidResize(_ notification: Notification) {
      guard !isMovingDivider, let split = notification.object as? NSSplitView,
        let sidebar = split.arrangedSubviews.first, isDescendant(of: sidebar)
      else { return }
      if split !== splitView {
        join(split)
      }
      if notification.userInfo?["NSSplitViewUserResizeKey"] as? NSNumber == 1 {
        restoringWindowSize = nil
        recordWidths()
      } else {
        restoreIfNeeded()
      }
    }

    /// Finds the split whose sidebar contains this view, and restores widths once it has a size.
    private func adoptEnclosingSplit() {
      var view = superview
      while let current = view {
        if let split = current as? NSSplitView, let sidebar = split.arrangedSubviews.first,
          isDescendant(of: sidebar)
        {
          if split !== splitView {
            join(split)
          }
          restoreIfNeeded()
          return
        }
        view = current.superview
      }
    }

    /// Starts keeping the remembered widths in a newly joined split.
    private func join(_ split: NSSplitView) {
      splitView = split
      restoringWindowSize = window?.frame.size
    }

    /// Copies the visible sidebar and middle-column widths into the shared widths.
    private func recordWidths() {
      guard let splitView else { return }
      let panes = splitView.arrangedSubviews
      if let sidebar = panes.first, !splitView.isSubviewCollapsed(sidebar) {
        widths.sidebar = sidebar.frame.width
      }
      if hasContentColumn, panes.count > 2, !splitView.isSubviewCollapsed(panes[1]) {
        widths.content = panes[1].frame.maxX - visibleMinX(of: 1, in: panes)
      }
    }

    /// Moves the dividers back to the remembered widths while the split is still being set up.
    private func restoreIfNeeded() {
      guard let size = restoringWindowSize, let window, let splitView else { return }
      guard window.frame.size == size else {
        restoringWindowSize = nil
        return
      }
      guard NSEvent.pressedMouseButtons == 0 else { return }
      isMovingDivider = true
      defer { isMovingDivider = false }
      guard splitView.bounds.width > 0, let sidebar = splitView.arrangedSubviews.first,
        sidebar.frame.width > 0
      else { return }

      if let width = widths.sidebar, !splitView.isSubviewCollapsed(sidebar),
        abs(sidebar.frame.width - width) >= 0.5
      {
        splitView.setPosition(width, ofDividerAt: 0)
      }
      let panes = splitView.arrangedSubviews
      if hasContentColumn, let width = widths.content, panes.count > 2,
        !splitView.isSubviewCollapsed(panes[1])
      {
        let start = visibleMinX(of: 1, in: panes)
        if abs(panes[1].frame.maxX - start - width) >= 0.5 {
          splitView.setPosition(start + width, ofDividerAt: 1)
        }
      }
    }

    /// The leading edge of a pane's visible part.
    ///
    /// AppKit can extend the middle pane under the glass sidebar, so a pane's visible part starts
    /// after the trailing edge of any pane before it.
    private func visibleMinX(of index: Int, in panes: [NSView]) -> CGFloat {
      panes[..<index].map(\.frame.maxX).reduce(panes[index].frame.minX, max)
    }
  }
#endif
