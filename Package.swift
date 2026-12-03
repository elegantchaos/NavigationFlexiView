// swift-tools-version:6.4

import PackageDescription

let package = Package(
  name: "NavigationFlexiView",
  platforms: [.macOS("26.7"), .iOS("26.7")],
  products: [.library(name: "NavigationFlexiView", targets: ["NavigationFlexiView"])],
  targets: [.target(name: "NavigationFlexiView")]
)
