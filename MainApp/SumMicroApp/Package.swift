// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SumMicroApp",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "SumMicroApp",
            targets: ["SumMicroApp"]
        ),
    ],
    dependencies: [
        .package(path: "../MicroAppCore")
    ],
    targets: [
        .target(
            name: "SumMicroApp",
            dependencies: [
                .product(name: "MicroAppCore", package: "MicroAppCore")
            ]
        ),
    ]
)

