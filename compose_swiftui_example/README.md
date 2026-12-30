# Compose with a nested SwiftUI host

Compose Multiplatform UI shown by an existing SwiftUI app. The Gradle module and the Xcode project are nested under `app/`, and the module also has a Kotlin `MainViewController`.

## What it covers

| Case | Where | Issue |
| --- | --- | --- |
| The SwiftUI app is built although a Kotlin entry point exists | `iOSApp.swift`, `MainViewController.kt` | [#180](https://github.com/arxdeus/xcross/issues/180) |
| The iOS project is at `app/iosApp`, not `iosApp` | `app/iosApp` | [#183](https://github.com/arxdeus/xcross/issues/183) |
| `CFBundleDisplayName` wins over Gradle's `rootProject.name` ("My application") | `Info.plist`, `settings.gradle.kts` | [#216](https://github.com/arxdeus/xcross/issues/216) |
| `UILaunchScreen` with a named color and image | `Info.plist`, `Assets.xcassets` | [#217](https://github.com/arxdeus/xcross/issues/217) |
| Kotlin 2.5.0, published without an Intel macOS toolchain | `gradle/libs.versions.toml` | [#275](https://github.com/arxdeus/xcross/issues/275) |
| A Swift package with Objective-C headers | GoogleSignIn 7.1.0 | [#321](https://github.com/arxdeus/xcross/issues/321) |
| Dependency caches with Kotlin 2.5.0 | debug build | [#335](https://github.com/arxdeus/xcross/issues/335) |

## Build

```sh
xcross compose setup
xcross compose build
```

xcross builds Compose on x64 Linux, x64 Windows and macOS. ARM64 Linux and Windows have no Kotlin/Native compiler. JDK 21 or newer is required.
