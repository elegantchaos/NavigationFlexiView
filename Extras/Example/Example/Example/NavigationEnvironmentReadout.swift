// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 14/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import NavigationFlexiView
import SwiftUI

/// Shows what the enclosing split reports alongside the width class of this pane.
struct NavigationEnvironmentReadout: View {
  /// The collapse flag supplied by the package, or its default outside the package.
  @Environment(\.isNavigationFlexiCollapsed) private var isCollapsed

  /// The width class SwiftUI supplies to the current pane.
  @Environment(\.horizontalSizeClass) private var horizontalSizeClass

  /// Uses Swift case names so the readout can be compared directly against the environment.
  private var widthClassName: String {
    switch horizontalSizeClass {
    case .compact: "compact"
    case .regular: "regular"
    case nil: "nil"
    @unknown default: "unknown"
    }
  }

  /// Keeps both values visible during navigation and window resizing.
  var body: some View {
    VStack(alignment: .leading) {
      LabeledContent {
        Text(verbatim: String(isCollapsed))
      } label: {
        Text(.diagnosticsFlexiCollapsed)
      }
      LabeledContent {
        Text(verbatim: widthClassName)
      } label: {
        Text(.diagnosticsPaneWidthClass)
      }
    }
    .font(.footnote)
    .padding()
    .background(.bar)
  }
}

#Preview {
  VStack {
    NavigationEnvironmentReadout()
    NavigationEnvironmentReadout()
      .environment(\.horizontalSizeClass, .compact)
      .environment(\.isNavigationFlexiCollapsed, true)
  }
}
