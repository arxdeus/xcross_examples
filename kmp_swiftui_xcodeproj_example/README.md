# KMP + SwiftUI Xcode Project Example (`iosApp/iosApp.xcodeproj`)

Minimal example matching a standard Kotlin Multiplatform + native SwiftUI project structure (Jetpack Compose on Android, SwiftUI `.xcodeproj` on iOS, shared Kotlin logic in `shared/` — no Compose Multiplatform on iOS).

## Structure
- `shared/` — KMP shared module (`baseName = "shared"`, `isStatic = true`, `iosArm64` / `iosSimulatorArm64` / `iosX64`)
- `androidApp/` — Android app module
- `iosApp/iosApp.xcodeproj` + `iosApp/iosApp/` — Native SwiftUI app (`iOSApp.swift`, `Info.plist`)

## Current `xcross` behavior (v2.1.3)
- `xcross compose build` succeeds and outputs `build/xcross-ios/shared.framework`
- `xcross compose build --ipa` fails with:
  `error: This KMP project produces a framework only.`
