# xcross examples

Projects that [xcross](https://github.com/arxdeus/xcross) builds on Linux and Windows. They double as regression cases for fixed issues. Each README lists what its project covers.

| Example | Stack | Fixed issues it covers |
| --- | --- | --- |
| [`flutter_example`](flutter_example) | Flutter, SwiftPM plugins, share extension | [#13](https://github.com/arxdeus/xcross/issues/13), [#23](https://github.com/arxdeus/xcross/issues/23), [#43](https://github.com/arxdeus/xcross/issues/43), [#45](https://github.com/arxdeus/xcross/issues/45), [#66](https://github.com/arxdeus/xcross/issues/66), [#90](https://github.com/arxdeus/xcross/issues/90), [#97](https://github.com/arxdeus/xcross/issues/97), [#110](https://github.com/arxdeus/xcross/issues/110), [#118](https://github.com/arxdeus/xcross/issues/118), [#149](https://github.com/arxdeus/xcross/issues/149), [#162](https://github.com/arxdeus/xcross/issues/162), [#218](https://github.com/arxdeus/xcross/issues/218), [#338](https://github.com/arxdeus/xcross/issues/338), [#339](https://github.com/arxdeus/xcross/issues/339) |
| [`flutter_workspace_example`](flutter_workspace_example) | Minimal Flutter pub workspace, podspec-only plugin | [#12](https://github.com/arxdeus/xcross/issues/12), [#145](https://github.com/arxdeus/xcross/issues/145), [#357](https://github.com/arxdeus/xcross/issues/357) |
| [`flutter_cocoapods_example`](flutter_cocoapods_example) | Flutter, FlutterFire through CocoaPods | [#345](https://github.com/arxdeus/xcross/issues/345), [#357](https://github.com/arxdeus/xcross/issues/357) |
| [`compose_app`](compose_app) | Compose Multiplatform without an Xcode project | |
| [`compose_swiftui_example`](compose_swiftui_example) | Compose in a nested SwiftUI app | [#180](https://github.com/arxdeus/xcross/issues/180), [#183](https://github.com/arxdeus/xcross/issues/183), [#216](https://github.com/arxdeus/xcross/issues/216), [#217](https://github.com/arxdeus/xcross/issues/217), [#275](https://github.com/arxdeus/xcross/issues/275), [#321](https://github.com/arxdeus/xcross/issues/321), [#335](https://github.com/arxdeus/xcross/issues/335) |
| [`kmp_swift_app`](kmp_swift_app) | Kotlin Multiplatform, Swift | |
| [`kmp_swiftui_xcodeproj_example`](kmp_swiftui_xcodeproj_example) | Kotlin Multiplatform, SwiftUI Xcode project | [#189](https://github.com/arxdeus/xcross/issues/189) |
| [`swiftui_cxx_package_example`](swiftui_cxx_package_example) | SwiftUI, C++ Swift package | [#307](https://github.com/arxdeus/xcross/issues/307), [#308](https://github.com/arxdeus/xcross/issues/308) |

Building an example shows that a build issue is fixed. Runtime issues, such as [#97](https://github.com/arxdeus/xcross/issues/97) and [#339](https://github.com/arxdeus/xcross/issues/339), also need the app to be started on a device.

## Issues that depend on the host

These come from the machine or tool versions, so no project here can reproduce them:

- [#25](https://github.com/arxdeus/xcross/issues/25), [#160](https://github.com/arxdeus/xcross/issues/160): a specific Flutter version
- [#148](https://github.com/arxdeus/xcross/issues/148): `flutter run --release` on WSL2
- [#179](https://github.com/arxdeus/xcross/issues/179): Kotlin release checksums
- [#185](https://github.com/arxdeus/xcross/issues/185): the swiftly proxy on `PATH`
- [#213](https://github.com/arxdeus/xcross/issues/213): a shared Kotlin/Native directory
- [#261](https://github.com/arxdeus/xcross/issues/261): a space in the Windows profile path
