#!/bin/bash

APP_NAME="WattageMonitor"
APP_DIR="$APP_NAME.app"
EXECUTABLE_NAME="WattageMonitor"

# 1. Compile
echo "Compiling..."
swiftc Sources/WattageMonitor/main.swift Sources/WattageMonitor/PowerChecker.swift -o $EXECUTABLE_NAME -framework IOKit
if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

# 2. Create Icon
echo "Creating Icon..."
chmod +x create_icon.sh
./create_icon.sh

# 3. Create App Structure
echo "Creating App Bundle..."
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR/Contents/MacOS"
mkdir -p "$APP_DIR/Contents/Resources"

# 4. Copy Executable and Icon
cp "$EXECUTABLE_NAME" "$APP_DIR/Contents/MacOS/"
if [ -f "AppIcon.icns" ]; then
    cp "AppIcon.icns" "$APP_DIR/Contents/Resources/"
else
    echo "Warning: AppIcon.icns not found."
fi

# 5. Create Info.plist
echo "Creating Info.plist..."
cat > "$APP_DIR/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>$EXECUTABLE_NAME</string>
    <key>CFBundleIdentifier</key>
    <string>com.user.$APP_NAME</string>
    <key>CFBundleName</key>
    <string>$APP_NAME</string>
    <key>CFBundleIconFile</key>
    <string>AppIcon</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>0.1</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

echo "Done! $APP_DIR created."
