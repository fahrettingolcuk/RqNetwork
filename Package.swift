// swift-tools-version:5.9
import PackageDescription

let package = Package(
  name: "RqNetwork",
  platforms: [
    .iOS("15.7")
  ],
  products: [
    .library(
      name: "RqNetwork",
      targets: ["RqNetwork"]
    )
  ],
  targets: [
    .target(name: "RqNetwork")
  ]
)
