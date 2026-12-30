# Flutter pub workspace

A minimal app that is a member of a pub workspace, so its `package_config.json` and `pubspec.lock` live one directory up.

| Case | Where | Issue |
| --- | --- | --- |
| Dependencies resolved by a pub workspace | `pubspec.yaml` | [#12](https://github.com/arxdeus/xcross/issues/12) |
| A plugin that ships only a podspec | `packages/podspec_plugin` | [#145](https://github.com/arxdeus/xcross/issues/145) |
| An escaped string macro in a podspec | `PLUGIN_NAME` in `podspec_plugin.podspec` | [#357](https://github.com/arxdeus/xcross/issues/357) |

The plugin is here and not in `flutter_example` because `flutter pub get` on macOS generates a `Podfile` for it, which would move that app from SwiftPM to CocoaPods.

## Build

```sh
flutter pub get
cd app
xcross flutter build
```
