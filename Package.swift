// swift-tools-version:5.9
// Swift Package for the HiTechCloud Legal Docs SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudLegaldocs",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudLegaldocs", targets: ["HiTechCloudLegaldocs"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudLegaldocs",
            path: "swift/Sources/HiTechCloudLegaldocs"
        ),
        .testTarget(
            name: "HiTechCloudLegaldocsTests",
            dependencies: ["HiTechCloudLegaldocs"],
            path: "swift/Tests/HiTechCloudLegaldocsTests"
        ),
        .executableTarget(
            name: "HiTechCloudLegaldocsExample",
            dependencies: ["HiTechCloudLegaldocs"],
            path: "swift/Examples/Basic"
        ),
    ]
)
