// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusSmaatoAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusSmaatoAdapter",
            targets: ["TradPlusSmaatoAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.20.0")
        ),
        .package(
            url: "https://github.com/vervegroup/Smaato-ios-sdk-standalone.git",
            .exact("23.2.3")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusSmaatoAdapter",
            dependencies: [
                .target(name: "TPSmaatoAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "SmaatoSDK", package: "Smaato-ios-sdk-standalone"),
            ],
            path: ".",
            sources: ["Sources/TradPlusSmaatoAdapter/TradPlusSmaatoAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPSmaatoAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Smaato/releases/download/15.20.0/TPSmaatoAdapter-15.20.0.xcframework.zip",
            checksum: "7d09de437b5e67385086326e3c05fa4fead4f1a2059fce938ade8c8b74a5716e"
        ),
    ]
)
