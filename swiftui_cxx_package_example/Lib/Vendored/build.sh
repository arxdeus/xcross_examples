#!/bin/sh
# Rebuilds Vendored.xcframework. Needs macOS with Xcode.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
build() { # sdk target-suffix name archs...
  sdk=$1 suffix=$2 name=$3
  shift 3
  mkdir -p "$out/$name"
  objects=
  for arch in "$@"; do
    xcrun --sdk "$sdk" clang++ -Os -target "$arch-apple-ios17.0$suffix" \
      -c src/vendored.cpp -o "$out/$name/$arch.o"
    xcrun --sdk "$sdk" ar rcs "$out/$name/$arch.a" "$out/$name/$arch.o"
    objects="$objects $out/$name/$arch.a"
  done
  # shellcheck disable=SC2086
  xcrun lipo -create $objects -output "$out/$name/libVendored.a"
}
build iphoneos '' device arm64
build iphonesimulator -simulator simulator arm64 x86_64
[ ! -e Vendored.xcframework ] || rm -r Vendored.xcframework
xcodebuild -create-xcframework \
  -library "$out/device/libVendored.a" -headers src/include \
  -library "$out/simulator/libVendored.a" -headers src/include \
  -output Vendored.xcframework
