# Flutter app with CocoaPods plugins

A small FlutterFire app with an `ios/Podfile`, so xcross runs `pod install` and compiles `Pods.xcodeproj` instead of using SwiftPM.

## What it covers

| Case | Where | Issue |
| --- | --- | --- |
| Pods that import each other's umbrella headers, such as `<FBLPromises/FBLPromises.h>` | FirebaseInstallations, FirebaseMessaging | [#357](https://github.com/arxdeus/xcross/issues/357) |
| String macros with escaped quotes in an `.xcconfig` | `LIBRARY_NAME` in `firebase_messaging` | [#357](https://github.com/arxdeus/xcross/issues/357) |
| Vendored frameworks with module names clang rejects, such as `gRPC-C++` | prebuilt Firestore | [#357](https://github.com/arxdeus/xcross/issues/357) |
| `.tar.gz` pods with macOS `._*` files | FirebaseAnalytics, GoogleAppMeasurement | [#357](https://github.com/arxdeus/xcross/issues/357) |
| Incompatible pointer types, an error in recent LLVM | `flutter_local_notifications` | [#357](https://github.com/arxdeus/xcross/issues/357) |
| BoringSSL's nested `.c.inc` headers and header names shared with the SDK | `FIRESTORE_FROM_SOURCE=1` | [#345](https://github.com/arxdeus/xcross/issues/345) |

## Build

Ruby and CocoaPods are required, see [xcross.sh requirements](https://github.com/arxdeus/xcross/blob/main/docs/requirements.md#cocoapods).

```sh
flutter pub get
xcross flutter build
FIRESTORE_FROM_SOURCE=1 xcross flutter build   # Firestore, gRPC and BoringSSL from source
```

Delete `ios/Pods` and `ios/Podfile.lock` when switching between the two.

The source build needs a clang that can read the SDK's `arm_neon.h` (LLVM 20 cannot read the one from Xcode 27, the clang in Swift 6.4 can) and, on Windows, `bash` on `PATH` for the pods' setup scripts.
