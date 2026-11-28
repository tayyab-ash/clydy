#!/bin/sh
# Regenerates AppIcon.icns from the mascot art (Sources/Mascot.swift).
# Run from anywhere: tools/makeicon.sh
set -e
cd "$(dirname "$0")/.."
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# swiftc only allows top-level code in a file literally named main.swift.
cp tools/makeicon.swift "$WORK/main.swift"
swiftc -O -o "$WORK/makeicon" Sources/Mascot.swift "$WORK/main.swift" -framework Cocoa
"$WORK/makeicon" "$WORK"

IS="$WORK/AppIcon.iconset"
mkdir -p "$IS"
cp "$WORK/ic_16.png"   "$IS/icon_16x16.png"
cp "$WORK/ic_32.png"   "$IS/icon_16x16@2x.png"
cp "$WORK/ic_32.png"   "$IS/icon_32x32.png"
cp "$WORK/ic_64.png"   "$IS/icon_32x32@2x.png"
cp "$WORK/ic_128.png"  "$IS/icon_128x128.png"
cp "$WORK/ic_256.png"  "$IS/icon_128x128@2x.png"
cp "$WORK/ic_256.png"  "$IS/icon_256x256.png"
cp "$WORK/ic_512.png"  "$IS/icon_256x256@2x.png"
cp "$WORK/ic_512.png"  "$IS/icon_512x512.png"
cp "$WORK/ic_1024.png" "$IS/icon_512x512@2x.png"

iconutil -c icns -o AppIcon.icns "$IS"
echo "Wrote AppIcon.icns"
