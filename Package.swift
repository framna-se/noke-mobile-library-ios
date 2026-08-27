// swift-tools-version:5.9
import PackageDescription

// The 0.10.0 restructure moved the library into NokeMobileLibrary/NokeMobileLibrary/ and split the
// CBPeripheralDelegate + encryption logic into NokeMobileLibrary/Extensions/. Upstream only updated the
// podspec for this layout; this manifest mirrors the podspec's source list so the package builds via SPM.
let package = Package(
    name: "NokeMobileLibrary",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "NokeMobileLibrary",
            targets: ["NokeMobileLibraryC", "NokeMobileLibrary"])
    ],
    dependencies: [
        .package(url: "https://github.com/framna-se/PhoneKeyCore.git", branch: "storex/1.1.2")
    ],
    targets: [
        .target(
            name: "NokeMobileLibraryC",
            dependencies: [],
            path: "NokeMobileLibrary/NokeMobileLibrary/C"
        ),
        .target(
            name: "NokeMobileLibrary",
            dependencies: [
                "NokeMobileLibraryC",
                .product(name: "PhoneKeyCore", package: "PhoneKeyCore"),
            ],
            path: "NokeMobileLibrary",
            sources: [
                "NokeMobileLibrary/Classes",
                "Extensions",
            ]),
    ],
    swiftLanguageVersions: [.v5]
)
