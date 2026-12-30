// swift-tools-version: 6.4

// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
//  Created by Sam Deane on 21/02/2022.
//  All code (c) 2022 - present day, Sam Deane.
// -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-

import PackageDescription

let package = Package(
    name: "BinaryCoding",
    platforms: [
        .macOS(.v27), .iOS(.v15), .tvOS(.v15), .watchOS(.v8),
    ],
    products: [
        .library(
            name: "BinaryCoding",
            targets: ["BinaryCoding"])
    ],
    dependencies: [
        .package(url: "https://github.com/elegantchaos/Bytes.git", from: "0.3.3"),
    ],
    targets: [
        .target(
            name: "BinaryCoding",
            dependencies: ["Bytes"]),
        .testTarget(
            name: "BinaryCodingTests",
            dependencies: ["BinaryCoding"]),
    ]
)
