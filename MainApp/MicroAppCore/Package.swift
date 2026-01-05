// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MicroAppCore",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "MicroAppCore",
            targets: ["MicroAppCore"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "MicroAppCore",
            dependencies: []
        ),
    ]
)

