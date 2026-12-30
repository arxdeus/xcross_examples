// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "asset_catalog_plugin",
    platforms: [.iOS("15.0")],
    products: [
        .library(name: "asset-catalog-plugin", targets: ["asset_catalog_plugin"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "asset_catalog_plugin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [.process("Resources")]
        )
    ]
)
