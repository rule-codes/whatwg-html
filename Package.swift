// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "whatwg-html",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "WHATWG HTML",
            targets: ["WHATWG HTML"]
        ),
        .library(
            name: "WHATWG HTML Form Data",
            targets: ["WHATWG HTML Form Data"]
        ),
        .library(
            name: "WHATWG HTML Server Sent Events",
            targets: ["WHATWG HTML Server Sent Events"]
        ),
        .library(
            name: "WHATWG HTML Cross Origin Opener Policy",
            targets: ["WHATWG HTML Cross Origin Opener Policy"]
        ),
        .library(
            name: "WHATWG HTML Named Character References",
            targets: ["WHATWG HTML Named Character References"]
        ),
        .library(
            name: "WHATWG HTML Tokenizer",
            targets: ["WHATWG HTML Tokenizer"]
        ),
        .library(
            name: "WHATWG HTML Tree",
            targets: ["WHATWG HTML Tree"]
        ),
        .library(
            name: "WHATWG HTML Test Support",
            targets: ["WHATWG HTML Test Support"]
        ),
    ],
    traits: [
        .trait(
            name: "Tree",
            description: "WHATWG HTML Tree: a document or fragment parsed into nodes, and nodes written as HTML"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/whatwg-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-dom", branch: "main", traits: ["Forest"]),
        .package(url: "https://github.com/rule-codes/whatwg-encoding", branch: "main", traits: ["Multibyte"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2045", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6531", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6838", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/geometry",
            branch: "main",
            traits: ["Affine"]
        ),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main",
            traits: ["Parser", "Serializer"]
        ),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Radix"]),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/stream", branch: "main"),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "WHATWG HTML",
            dependencies: [
                .product(name: "WHATWG", package: "whatwg-publications"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "WHATWG HTML Form Data",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .product(name: "Cardinal", package: "cardinal"),
            ]
        ),
        .target(
            name: "WHATWG HTML Server Sent Events",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Serializer", package: "serializer"),
                .product(name: "Stream", package: "stream"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "WHATWG HTML Cross Origin Opener Policy",
            dependencies: [
                .target(name: "WHATWG HTML")
            ]
        ),
        .target(
            name: "WHATWG HTML Named Character References",
            dependencies: [
                .target(name: "WHATWG HTML")
            ]
        ),
        .target(
            name: "WHATWG HTML Tokenizer",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Named Character References"),
            ]
        ),
        .target(
            name: "WHATWG HTML Tree",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Tokenizer"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Tree"])),
                .product(
                    name: "Byte",
                    package: "byte",
                    condition: .when(traits: ["Tree"])
                ),
                .product(
                    name: "WHATWG DOM",
                    package: "whatwg-dom",
                    condition: .when(traits: ["Tree"])
                ),
                .product(
                    name: "WHATWG DOM Forest",
                    package: "whatwg-dom",
                    condition: .when(traits: ["Tree"])
                ),
                .product(
                    name: "WHATWG Encoding",
                    package: "whatwg-encoding",
                    condition: .when(traits: ["Tree"])
                ),
            ]
        ),
        .target(
            name: "WHATWG HTML Test Support",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Tokenizer"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "WHATWG HTML Tree Tests",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Tokenizer"),
                .target(name: "WHATWG HTML Tree"),
                .product(
                    name: "WHATWG DOM",
                    package: "whatwg-dom",
                    condition: .when(traits: ["Tree"])
                ),
                .product(
                    name: "WHATWG DOM Forest",
                    package: "whatwg-dom",
                    condition: .when(traits: ["Tree"])
                ),
                .product(
                    name: "WHATWG Encoding",
                    package: "whatwg-encoding",
                    condition: .when(traits: ["Tree"])
                ),
            ],
            resources: [.copy("Fixtures")]
        ),
        .testTarget(
            name: "WHATWG HTML Named Character References Tests",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Named Character References"),
            ]
        ),
        .testTarget(
            name: "WHATWG HTML Tests",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Form Data"),
                .target(name: "WHATWG HTML Server Sent Events"),
                .target(name: "WHATWG HTML Cross Origin Opener Policy"),
                .target(name: "WHATWG HTML Tokenizer"),
                .target(name: "WHATWG HTML Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
                .product(name: "Stream Test Support", package: "stream"),
            ],
            resources: [.copy("Fixtures")]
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
