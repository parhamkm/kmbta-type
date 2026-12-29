#!/usr/bin/env bash
set -euo pipefail

APP_NAME="KMBTA Type"
BUNDLE_DIR="build/${APP_NAME}.app"

mkdir -p "${BUNDLE_DIR}/Contents/MacOS"
mkdir -p "${BUNDLE_DIR}/Contents/Resources"

cat > "${BUNDLE_DIR}/Contents/Info.plist" << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>KMBTAType</string>
    <key>CFBundleIdentifier</key>
    <string>ir.kmbta.type</string>
    <key>CFBundleName</key>
    <string>KMBTA Type</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>0.1.0</string>
    <key>LSUIElement</key>
    <true/>
    <key>NSHighResolutionCapable</key>
    <true/>
</dict>
</plist>
PLIST

swiftc -O Sources/LayoutMapper.swift Sources/WordDict.swift Sources/main.swift -o "${BUNDLE_DIR}/Contents/MacOS/KMBTAType"
codesign --force --deep --sign - "${BUNDLE_DIR}" >/dev/null 2>&1 || true

echo "Built: ${BUNDLE_DIR}"
