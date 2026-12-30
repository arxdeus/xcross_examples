# Flutter pub workspace with native iOS features

The app is a member of a pub workspace, so its `package_config.json` and `pubspec.lock` live one directory up. It has no `Podfile`.

## What it covers

| Case | Where | Issue |
| --- | --- | --- |
| Dependencies resolved by a pub workspace | `pubspec.yaml` | [#12](https://github.com/arxdeus/xcross/issues/12) |
| A share extension beside the app. The app must be installed, not the extension | `app/ios/ShareExtension` | [#23](https://github.com/arxdeus/xcross/issues/23) |
| A plugin that ships only a podspec | `packages/podspec_plugin` | [#145](https://github.com/arxdeus/xcross/issues/145) |
| Push, associated domain and app group entitlements, app icon and launch storyboard | `app/ios/Runner` | [#149](https://github.com/arxdeus/xcross/issues/149) |
| A SwiftPM graph with `swift-log`, whose manifest clang-only hosts failed to compile | `cupertino_native_better` | [#162](https://github.com/arxdeus/xcross/issues/162) |
| An SVG image set with vector data | `app/ios/Runner/Assets.xcassets/Logo.imageset` | [#218](https://github.com/arxdeus/xcross/issues/218) |
| An asset catalog in a plugin's SwiftPM resources | `packages/asset_catalog_plugin` | [#338](https://github.com/arxdeus/xcross/issues/338) |
| An escaped string macro in a podspec | `PLUGIN_NAME` in `podspec_plugin.podspec` | [#357](https://github.com/arxdeus/xcross/issues/357) |

## Build

```sh
flutter pub get
cd app
xcross flutter build
```

The app shows whether both local plugins answered.
