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
            name: "WHATWG HTML Tokenizer",
            targets: ["WHATWG HTML Tokenizer"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/whatwg", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2045", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/iso-8601", branch: "main"),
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
    ],
    targets: [
        .target(
            name: "WHATWG HTML",
            dependencies: [
                .product(name: "WHATWG", package: "whatwg"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838"),
                .product(name: "ISO 8601", package: "iso-8601"),
                .product(name: "Formatter", package: "formatter"),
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
                .product(name: "Stream", package: "stream"),
            ]
        ),
        .target(
            name: "WHATWG HTML Cross Origin Opener Policy",
            dependencies: [
                .target(name: "WHATWG HTML")
            ]
        ),
        .target(
            name: "WHATWG HTML Tokenizer",
            dependencies: [
                .target(name: "WHATWG HTML")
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
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "ISO 8601", package: "iso-8601"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "Stream Test Support", package: "stream"),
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
