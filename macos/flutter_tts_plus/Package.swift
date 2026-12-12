// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "flutter_tts_plus",
    platforms: [.macOS(.v10_15)],
    products: [
        .library(name: "flutter-tts-plus", targets: ["flutter_tts_plus"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "flutter_tts_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        )
    ]
)
