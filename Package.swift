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
            .exact("15.19.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Smaato/releases/download/15.19.0/TPSmaatoAdapter-15.19.0.xcframework.zip",
            checksum: "f28f57031956aa02f0f514d0905a9d0ac32affd5e1d079121624e971819ee8d6"
        ),
    ]
)
