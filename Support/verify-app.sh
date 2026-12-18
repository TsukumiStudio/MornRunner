#!/bin/bash
# Check an app made by build.sh: Support/verify-app.sh dist/MornRunner.app [version]
set -euo pipefail
app=$1
test "$(lipo -archs "$app/Contents/MacOS/MornRunner" | tr ' ' '\n' | sort | xargs)" = "arm64 x86_64"
codesign --verify --strict -vv "$app"
test -s "$app/Contents/Resources/AppIcon.icns"
test "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$app/Contents/Info.plist")" = studio.tsukumi.MornRunner
if [ -n "${2:-}" ]; then
  test "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$app/Contents/Info.plist")" = "$2"
fi
echo "ok: $app"
