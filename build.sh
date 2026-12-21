#!/bin/zsh
# 编译并打包成 镜子.app（输出到本文件夹）
set -e
cd "$(dirname "$0")"
APP="镜子.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
swiftc -O main.swift -o "$APP/Contents/MacOS/Mirror"
cat > "$APP/Contents/Info.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>镜子</string>
  <key>CFBundleDisplayName</key><string>镜子</string>
  <key>CFBundleIdentifier</key><string>local.sakabio.mirror</string>
  <key>CFBundleExecutable</key><string>Mirror</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>LSMinimumSystemVersion</key><string>12.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSCameraUsageDescription</key><string>镜子需要使用摄像头来显示你的画面。</string>
</dict>
</plist>
EOF
codesign --force --deep -s - "$APP"
echo "完成：$(pwd)/$APP"
