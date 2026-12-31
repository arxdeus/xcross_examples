// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Lib",
    platforms: [.iOS(.v17)],
    // SwiftPM before 6.3 (Xcode 26.3 and older) links a static library from an
    // .xcframework only if the product lists it.
    products: [.library(name: "Greeting", targets: ["Greeting", "Vendored"])],
    targets: [
        // A C++ target with its own module map, as prebuilt engines ship (Hermes, Yoga).
        .target(name: "Engine"),
        // A vendored folder listed in `sources:` that also holds its license file.
        .target(name: "CxxCore", dependencies: ["Engine", "Vendored"], sources: ["CxxCore.cpp", "Checksum.cpp", "vendor"]),
        // A static library that contains a second copy of a CxxCore function.
        .binaryTarget(name: "Vendored", path: "Vendored/Vendored.xcframework"),
        // Swift that imports the C++ target.
        .target(name: "Greeting", dependencies: ["CxxCore"], swiftSettings: [.interoperabilityMode(.Cxx)]),
    ],
    cxxLanguageStandard: .cxx20
)
