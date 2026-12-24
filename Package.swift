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
            .upToNextMinor(from: "15.21.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Smaato/releases/download/15.21.0/TPSmaatoAdapter-15.21.0.xcframework.zip",
            checksum: "6d68c32098195de106249710fe065b7ce38be6d6f16b0b859d6e6947e0454ee6"
        ),
    ]
)
