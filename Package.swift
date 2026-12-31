// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "EdgeSlide",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(name: "EdgeSlide", path: "Sources/EdgeSlide")
    ]
)
