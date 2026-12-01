// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "checkpoint",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Checkpoint", targets: ["Checkpoint"]),

        .library(
            name: "Checkpoint Foundation Integration",
            targets: ["Checkpoint Foundation Integration"]
        ),
        .library(name: "Checkpoint Test Support", targets: ["Checkpoint Test Support"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Checkpoint",
            dependencies: [],
            path: "Sources/Checkpoint"
        ),

        .target(
            name: "Checkpoint Foundation Integration",
            dependencies: [
                .target(name: "Checkpoint")
            ],
            path: "Sources/Checkpoint Foundation Integration"
        ),
        .target(
            name: "Checkpoint Test Support",
            dependencies: [
                .target(name: "Checkpoint")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Checkpoint Tests",
            dependencies: [
                .target(name: "Checkpoint"),
                .target(name: "Checkpoint Test Support"),
            ],
            path: "Tests/Checkpoint Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
