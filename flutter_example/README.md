# Flutter app with Swift Package Manager plugins

One app with many plugins and native iOS features. It has no `Podfile`, so xcross builds every plugin through SwiftPM.

## What it covers

| Case | Where | Issue |
| --- | --- | --- |
| Firebase, which needs a newer deployment target than Flutter's default | `firebase_*` | [#13](https://github.com/arxdeus/xcross/issues/13) |
| A share extension beside the app. The app must be installed, not the extension | `ios/ShareExtension` | [#23](https://github.com/arxdeus/xcross/issues/23) |
| Rust through native assets | `rust`, `hook/build.dart` | [#43](https://github.com/arxdeus/xcross/issues/43) |
| Icon fonts from packages | `cupertino_icons`, `flutter_vector_icons` | [#45](https://github.com/arxdeus/xcross/issues/45) |
| Swift packages that depend on each other by URL | `flutter_image_compress` | [#66](https://github.com/arxdeus/xcross/issues/66) |
| Vendored Chrome Cast plugin with nested resource bundles | `packages/flutter_chrome_cast` | [#97](https://github.com/arxdeus/xcross/issues/97), [#118](https://github.com/arxdeus/xcross/issues/118) |
| Push, associated domain and app group entitlements, app icon and launch storyboard | `ios/Runner` | [#149](https://github.com/arxdeus/xcross/issues/149) |
| `swift-log` in the package graph | `cupertino_native_better` | [#162](https://github.com/arxdeus/xcross/issues/162) |
| An SVG image set with vector data | `ios/Runner/Assets.xcassets/Logo.imageset` | [#218](https://github.com/arxdeus/xcross/issues/218) |
| An asset catalog in a plugin's SwiftPM resources | `packages/asset_catalog_plugin` | [#338](https://github.com/arxdeus/xcross/issues/338) |
| Sentry's native SDK | `sentry_flutter` | [#339](https://github.com/arxdeus/xcross/issues/339) |

## Build

Rust with the `aarch64-apple-ios` target is required.

```sh
xcross flutter build
```
