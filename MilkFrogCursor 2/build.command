#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
APP="MilkFrogCursor.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp Info.plist "$APP/Contents/Info.plist"
cp milk-frog.png "$APP/Contents/Resources/milk-frog.png"
swiftc main.swift -o "$APP/Contents/MacOS/MilkFrogCursor" -framework AppKit -framework QuartzCore -O
chmod +x "$APP/Contents/MacOS/MilkFrogCursor"
echo "Built $APP"
