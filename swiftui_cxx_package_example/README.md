# SwiftUI + C++ Swift package Xcode project example (`SwiftUICxx.xcodeproj`)

A SwiftUI app in an Xcode project that uses Xcode's current Swift settings, an ExtensionKit extension and a local Swift package mixing C++ and Swift. Asked for in [arxdeus/xcross#307](https://github.com/arxdeus/xcross/issues/307).

## What it covers

| Piece | Where | xcross |
| --- | --- | --- |
| Xcode project with a local Swift package | `project.yml` → `packages: Lib` | [#301](https://github.com/arxdeus/xcross/pull/301) |
| Swift 6 with `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` and approachable concurrency: a mutable global only compiles main-actor isolated | `App/App.swift` | [#303](https://github.com/arxdeus/xcross/pull/303) |
| `SWIFT_OBJC_INTEROP_MODE = objcxx`, importing a Swift module built with C++ interop | app target, `Lib/Sources/Greeting` | [#303](https://github.com/arxdeus/xcross/pull/303) |
| `SWIFT_NAME` from `<swift/bridging>` in a C++ header | `Lib/Sources/CxxCore/include/CxxCore.h` | [#304](https://github.com/arxdeus/xcross/pull/304) |
| A license file inside a folder listed in `sources:` | `Lib/Sources/CxxCore/vendor/LICENSE.vendored` | [#315](https://github.com/arxdeus/xcross/pull/315) |
| C++20 target including a header of a target that ships a module map | `Lib/Sources/Engine`, `cxxLanguageStandard: .cxx20` | [#307](https://github.com/arxdeus/xcross/issues/307) |
| A function defined both in a package target and in a static `.xcframework`, stripped before duplicates are reported | `Checksum.cpp`, `Lib/Vendored` | [#308](https://github.com/arxdeus/xcross/issues/308) |
| String catalog in format version 1.1 | `App/Localizable.xcstrings` | [#300](https://github.com/arxdeus/xcross/pull/300) |
| `@Entry` on an optional without a default value | `App/App.swift` | [xtool-org/OpenAppleMacros#9](https://github.com/xtool-org/OpenAppleMacros/pull/9) |
| ExtensionKit extension (DeviceActivity report), embedded in `Extensions/` | `Report/` | [#305](https://github.com/arxdeus/xcross/pull/305) |

## Build

```sh
xcross swift build --project SwiftUICxx.xcodeproj --scheme SwiftUICxx --target-platform simulator
```

`Lib/Vendored/Vendored.xcframework` is committed prebuilt. `Lib/Vendored/build.sh` rebuilds it on macOS.

`SwiftUICxx.xcodeproj` is generated from `project.yml` with [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`xcodegen generate`); edit `project.yml` and regenerate rather than editing the project by hand.
