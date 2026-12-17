// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "XYZVCX",
    platforms: [.iOS(.v18)],
    products: [.library(name: "XYZVCX", targets: ["XYZVCX"])],
    dependencies: [],
    targets: [
        .target(name: "XYZVCX", dependencies: [], path: "XYZVCX/Source")
    ],
    swiftLanguageModes: [.v6]
)
