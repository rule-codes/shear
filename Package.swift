// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "shear",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Shear", targets: ["Shear"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/axis", branch: "main"),
        .package(url: "https://github.com/rule-codes/scale", branch: "main"),
    ],
    targets: [
        .target(
            name: "Shear",
            dependencies: [
                .product(name: "Axis", package: "axis"),
                .product(name: "Scale", package: "scale"),
            ]
        ),
        .testTarget(
            name: "Shear Tests",
            dependencies: [
                .target(name: "Shear"),
                .product(name: "Scale", package: "scale"),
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
