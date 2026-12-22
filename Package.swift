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
            .exact("15.20.1")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Smaato/releases/download/15.20.1/TPSmaatoAdapter-15.20.1.xcframework.zip",
            checksum: "c41ad26f89971da167d19ac49d57d333b9ab1e7163e21c230d8d13ae07a42126"
        ),
    ]
)
