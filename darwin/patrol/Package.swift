// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "patrol",
    defaultLocalization: "en",
    platforms: [
        .iOS("13.0"),
        .macOS("10.15")
    ],
    products: [
        .library(name: "patrol", targets: ["patrol"])
    ],
    dependencies: [
        .package(url: "https://github.com/robbiehanson/CocoaAsyncSocket.git", exact: "7.6.5")
    ],
    targets: [
        .target(
            name: "patrol",
            dependencies: [
                "patrol_http_parser",
                .product(name: "CocoaAsyncSocket", package: "CocoaAsyncSocket")
            ],
            exclude: [
                "Telegraph/HTTPParserC"
            ],
            resources: [
                .process("Resources")
            ],
            publicHeadersPath: "."
        ),
        .target(
            name: "patrol_http_parser",
            path: "Sources/patrol/Telegraph/HTTPParserC",
            publicHeadersPath: "."
        )
    ]
)
