// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "dprint-swift",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "dprint-plugin-swift", targets: ["dprint-plugin-swift"]),
        .library(name: "DprintSwiftPlugin", targets: ["DprintSwiftPlugin"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/swiftlang/swift-format.git",
            branch: "release/6.4.x"
        ),
    ],
    targets: [
        .target(
            name: "DprintSwiftPlugin",
            dependencies: [
                .product(name: "SwiftFormat", package: "swift-format"),
            ],
            path: "Sources/DprintSwiftPlugin"
        ),
        .executableTarget(
            name: "dprint-plugin-swift",
            dependencies: ["DprintSwiftPlugin"],
            path: "Sources/dprint-plugin-swift",
            swiftSettings: [
                .unsafeFlags(
                    ["-Xfrontend", "-entry-point-function-name", "-Xfrontend", "plugin_entry"],
                    .when(platforms: [.wasi])
                ),
            ],
            linkerSettings: [
                .unsafeFlags(["-Xclang-linker", "-mexec-model=reactor", "-Xlinker", "-z", "-Xlinker", "stack-size=8388608"], .when(platforms: [.wasi])),
            ]
        ),
        .testTarget(
            name: "DprintSwiftPluginTests",
            dependencies: ["DprintSwiftPlugin"],
            path: "Tests/DprintSwiftPluginTests"
        ),
    ]
)
