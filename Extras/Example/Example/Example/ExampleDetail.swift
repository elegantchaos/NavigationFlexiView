// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// Shows a fake item or the Capture tool in the final pane.
struct ExampleDetail: View {
  /// The sidebar selection that determines the kind of detail.
  let destination: SidebarDestination?

  /// The selected library item, when there is one.
  let item: Item?

  /// Gives each route an identifiable detail in the example.
  var body: some View {
    if destination == .capture {
      ContentUnavailableView {
        Label(.sidebarCapture, systemImage: "viewfinder")
      } description: {
        Text(.detailCaptureDescription)
      }
      .navigationTitle(Text(.sidebarCapture))
    } else if let item {
      ContentUnavailableView {
        Label {
          Text(verbatim: item.value)
        } icon: {
          Image(systemName: destination?.symbol ?? "book")
        }
      } description: {
        Text(.detailSampleDescription)
      }
      .navigationTitle(Text(verbatim: item.value))
    } else if destination != nil {
      ContentUnavailableView {
        Label(.detailSelectItem, systemImage: "book")
      }
      .navigationTitle(Text(.detailSelectItem))
    } else {
      ContentUnavailableView {
        Label(.detailSelectSection, systemImage: "sidebar.left")
      }
      .navigationTitle(Text(.sidebarTitle))
    }
  }
}
