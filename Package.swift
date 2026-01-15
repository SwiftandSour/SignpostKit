// swift-tools-version: 6.0
import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "SignpostKit",
    platforms: [
        .macOS(.v13),
        .iOS(.v15),
        .tvOS(.v13),
        .watchOS(.v8)
    ],
    products: [
        .library(name: "SignpostKit", targets: ["SignpostKit"]),
        .library(name: "SignpostRuntime", targets: ["SignpostRuntime"]),
        .library(name: "SignpostMacros", targets: ["SignpostMacros"])
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "602.0.0"),
    ],
    targets: [
        .target(
            name: "SignpostRuntime"
        ),
        .target(
            name: "SignpostMacros",
            dependencies: [
                "SignpostRuntime",
                "SignpostMacrosImpl"
            ]
        ),
        .macro(
            name: "SignpostMacrosImpl",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax")
            ]
        ),
        .target(
            name: "SignpostKit",
            dependencies: [
                "SignpostRuntime",
                "SignpostMacros"
            ]
        )
    ]
)

