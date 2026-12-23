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
        .library(
            name: "WHATWG HTML Render",
            targets: ["WHATWG HTML Render"]
        ),
        .library(
            name: "WHATWG HTML Render SwiftUI WebKit",
            targets: ["WHATWG HTML Render SwiftUI WebKit"]
        ),
        .library(
            name: "WHATWG HTML Render Test Support",
            targets: ["WHATWG HTML Render Test Support"]
        ),
    ],
    traits: [
        .trait(
            name: "Render",
            description: "WHATWG HTML Render: HTML views, and documents written as bytes and text"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/whatwg", branch: "main"),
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
            traits: ["Parser", "Serializer", .trait(name: "Coder", condition: .when(traits: ["Render"]))]
        ),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Radix"]),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/stream", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/optic", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-dom", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-wai-aria", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/dictionary", branch: "main"),
        .package(url: "https://github.com/rule-codes/hash-table", branch: "main"),
        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main", traits: ["Linear", "Ring", "Sharing"]),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Lock", "Map", "Shared", "Cursor"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
    ],
    targets: [
        .target(
            name: "WHATWG HTML",
            dependencies: [
                .product(name: "WHATWG", package: "whatwg"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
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
        .target(
            name: "WHATWG HTML Render",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Render"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Render"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["Render"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["Render"])),
                .product(name: "ASCII", package: "ascii", condition: .when(traits: ["Render"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["Render"])),
                .product(name: "W3C CSS Media Queries", package: "w3c-css", condition: .when(traits: ["Render"])),
                .product(name: "Dictionary", package: "dictionary", condition: .when(traits: ["Render"])),
                .product(name: "Dictionary Ordered", package: "dictionary", condition: .when(traits: ["Render"])),
                .product(name: "Buffer Sharing", package: "buffer", condition: .when(traits: ["Render"])),
                .product(name: "Hash Table Indexed", package: "hash-table", condition: .when(traits: ["Render"])),
                .product(name: "Hash Table", package: "hash-table", condition: .when(traits: ["Render"])),
                .product(name: "Buffer Linear", package: "buffer", condition: .when(traits: ["Render"])),
                .product(name: "Ownership", package: "ownership", condition: .when(traits: ["Render"])),
                .product(name: "Buffer", package: "buffer", condition: .when(traits: ["Render"])),
                .product(name: "Memory", package: "memory", condition: .when(traits: ["Render"])),
                .product(name: "Storage", package: "storage", condition: .when(traits: ["Render"])),
                .product(name: "Optic", package: "optic", condition: .when(traits: ["Render"])),
                .product(name: "WHATWG DOM", package: "whatwg-dom", condition: .when(traits: ["Render"])),
                .product(name: "W3C WAI ARIA", package: "w3c-wai-aria", condition: .when(traits: ["Render"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["Render"])),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259", condition: .when(traits: ["Render"])),
            ]
        ),
        .target(
            name: "WHATWG HTML Render SwiftUI WebKit",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Render"),
            ]
        ),
        .target(
            name: "WHATWG HTML Render Test Support",
            dependencies: [
                .target(name: "WHATWG HTML Render")
            ],
            path: "Tests/Support"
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
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "Stream Test Support", package: "stream"),
            ]
        ),
        .testTarget(
            name: "WHATWG HTML Render Tests",
            dependencies: [
                .target(name: "WHATWG HTML"),
                .target(name: "WHATWG HTML Render"),
                .target(name: "WHATWG HTML Render Test Support"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Render"])),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045", condition: .when(traits: ["Render"])),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531", condition: .when(traits: ["Render"])),
                .product(name: "ISO 8601-1", package: "iso-8601-1", condition: .when(traits: ["Render"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["Render"])),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259", condition: .when(traits: ["Render"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["Render"])),
                .product(name: "W3C CSS Media Queries", package: "w3c-css", condition: .when(traits: ["Render"])),
                .product(name: "WHATWG DOM", package: "whatwg-dom", condition: .when(traits: ["Render"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["Render"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["Render"])),
                .product(name: "Ownership", package: "ownership", condition: .when(traits: ["Render"])),
                .product(name: "Optic", package: "optic", condition: .when(traits: ["Render"])),
                .product(name: "ASCII", package: "ascii", condition: .when(traits: ["Render"])),
                .product(name: "Dictionary Ordered", package: "dictionary", condition: .when(traits: ["Render"])),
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
