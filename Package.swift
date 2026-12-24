// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-8200",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 8200", targets: ["IETF RFC 8200"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4291", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5952", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "IETF RFC 8200",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 4291", package: "ietf-rfc-4291"),
                .product(name: "IETF RFC 5952", package: "ietf-rfc-5952"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 8200 Tests",
            dependencies: [
                .target(name: "IETF RFC 8200")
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
