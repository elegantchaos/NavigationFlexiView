// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 02/12/2026.
//  Copyright © 2026 Elegant Chaos Limited. All rights reserved.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import SwiftUI

/// A Bookish-style sidebar destination and its sample index, if it has one.
enum SidebarDestination: String, Hashable {
  /// All sample books.
  case books

  /// Sample book series.
  case series

  /// The mock capture tool.
  case capture

  /// The destinations grouped under Library.
  static let library: [Self] = [.books, .series]

  /// The destinations grouped under Tools.
  static let tools: [Self] = [.capture]

  /// The sidebar row or navigation title.
  var title: LocalizedStringResource {
    switch self {
    case .books: .sidebarBooks
    case .series: .sidebarSeries
    case .capture: .sidebarCapture
    }
  }

  /// The symbol shown beside the destination.
  var symbol: String {
    switch self {
    case .books: "books.vertical"
    case .series: "square.stack"
    case .capture: "viewfinder"
    }
  }

  /// Whether the destination uses an index between the sidebar and detail.
  var hasIndex: Bool { self != .capture }

  /// Fictional entries used by the example.
  var items: [Item] {
    switch self {
    case .books: ["The Lantern Archive", "A Map of Small Islands", "North of the Orchard"]
    case .series: ["The Harbour Letters", "The Glasshouse Cycle", "The Winter Quays"]
    case .capture: []
    }
  }
}
