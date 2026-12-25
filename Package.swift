// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bluesky-at-protocol",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Bluesky AT Protocol", targets: ["Bluesky AT Protocol"]),
        .library(name: "Bluesky AT Protocol JSON", targets: ["Bluesky AT Protocol JSON"]),
        .library(name: "Bluesky AT Protocol Form", targets: ["Bluesky AT Protocol Form"]),
    ],
    traits: [
        .trait(name: "JSON", description: "Bluesky AT Protocol JSON: each identifier as a JSON string, over json"),
        .trait(name: "Form", description: "Bluesky AT Protocol Form: each identifier as a form value, over form"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bluesky-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/form", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-did", branch: "main"),
    ],
    targets: [
        .target(
            name: "Bluesky AT Protocol",
            dependencies: [
                .product(name: "Bluesky", package: "bluesky-publications"),
                .product(name: "W3C DID", package: "w3c-did"),
            ]
        ),
        .target(
            name: "Bluesky AT Protocol JSON",
            dependencies: [
                .target(name: "Bluesky AT Protocol"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["JSON"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ]
        ),
        .target(
            name: "Bluesky AT Protocol Form",
            dependencies: [
                .target(name: "Bluesky AT Protocol"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Form"])),
                .product(name: "Form", package: "form", condition: .when(traits: ["Form"])),
            ]
        ),
        .testTarget(
            name: "Bluesky AT Protocol Tests",
            dependencies: [
                .target(name: "Bluesky AT Protocol")
            ]
        ),
        .testTarget(
            name: "Bluesky AT Protocol JSON Tests",
            dependencies: [
                .target(name: "Bluesky AT Protocol"),
                .target(name: "Bluesky AT Protocol JSON"),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ]
        ),
        .testTarget(
            name: "Bluesky AT Protocol Form Tests",
            dependencies: [
                .target(name: "Bluesky AT Protocol"),
                .target(name: "Bluesky AT Protocol Form"),
                .product(name: "Form", package: "form", condition: .when(traits: ["Form"])),
            ]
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
