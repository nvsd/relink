#!/bin/sh
# Builds Relink.app from the Blood source into ~/Applications and launches it.
# `./build.sh --no-install` leaves it in build/ instead.
set -e
cd "$(dirname "$0")"
OUT="build/Relink.app"
rm -rf "$OUT"
mkdir -p "$OUT/Contents/MacOS"
blood build relink.main --release -o "$OUT/Contents/MacOS/Relink"
rm -rf "$OUT/Contents/MacOS/Relink.dSYM"
cat > "$OUT/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>com.zacknovosad.relink</string>
<key>CFBundleName</key><string>Relink</string>
<key>CFBundleExecutable</key><string>Relink</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>LSUIElement</key><true/>
</dict></plist>
EOF
codesign -f -s - "$OUT"
[ "$1" = "--no-install" ] && exit 0
APP="$HOME/Applications/Relink.app"
pkill -x Relink || true
rm -rf "$APP"
ditto "$OUT" "$APP"
open "$APP"
