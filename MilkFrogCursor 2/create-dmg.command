#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
./build.command
STAGE="dmg-stage"
rm -rf "$STAGE" MilkFrogCursor.dmg
mkdir -p "$STAGE"
cp -R MilkFrogCursor.app "$STAGE/"
ln -s /Applications "$STAGE/Applications"
hdiutil create -volname "奶蛙鼠标" -srcfolder "$STAGE" -ov -format UDZO MilkFrogCursor.dmg
rm -rf "$STAGE"
echo "Created $(pwd)/MilkFrogCursor.dmg"
