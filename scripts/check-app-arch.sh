#!/bin/bash
# A release archive and its update feed must contain the native Apple silicon app.
set -euo pipefail
app="${1:?usage: check-app-arch.sh path/to/weft.app}"
exe=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$app/Contents/Info.plist")
archs=$(lipo -archs "$app/Contents/MacOS/$exe")
[[ "$archs" == arm64 ]] || { echo "$app contains $archs; weft requires arm64." >&2; exit 1; }
