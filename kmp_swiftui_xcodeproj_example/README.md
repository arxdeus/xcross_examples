# KMP + SwiftUI Xcode Project Example (`iosApp/iosApp.xcodeproj`)

Minimal example matching a standard Kotlin Multiplatform + native SwiftUI project structure (Jetpack Compose on Android, SwiftUI `.xcodeproj` on iOS, shared Kotlin logic in `shared/` — no Compose Multiplatform on iOS). Reproduces [arxdeus/xcross#189](https://github.com/arxdeus/xcross/issues/189).

## Structure
- `shared/` — KMP shared module (`baseName = "shared"`, `isStatic = true`, `iosArm64` / `iosSimulatorArm64` / `iosX64`)
- `androidApp/` — Android app module
- `iosApp/iosApp.xcodeproj` + `iosApp/iosApp/` — Native SwiftUI app (`iOSApp.swift`, `Info.plist`, bundle resources)

The Xcode project keeps the shape of the original app: it references sources and resources that are not part of this example, a `lottie-spm` package, a `Compile Kotlin` script phase and `${APP_NAME}` / `${BUNDLE_ID}${TEAM_ID}` settings from an xcconfig that is not committed. `gradlew` is committed without the executable bit, as from Windows.

## Build

Gradle configures the Android modules too, so an Android SDK (`ANDROID_HOME`) is needed even for iOS builds.

```sh
xcross compose setup
xcross compose build --bundle-id com.example.kmp.ios
xcross compose build --ipa
```

The app is written to `build/xcross-ios/`.
