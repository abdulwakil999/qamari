#!/usr/bin/env bash
# Installs a self-contained Android SDK (cmdline-tools + platform-tools +
# platform 34 + build-tools 34.0.0) under ./android-sdk, the same versions
# this project was built and tested against. Requires a JDK 17+ on PATH.
set -euo pipefail

SDK_DIR="${1:-$(pwd)/android-sdk}"
CMDLINE_TOOLS_URL="https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"

mkdir -p "$SDK_DIR/cmdline-tools"
curl -sS -L -o /tmp/cmdline-tools.zip "$CMDLINE_TOOLS_URL"
unzip -q /tmp/cmdline-tools.zip -d "$SDK_DIR/cmdline-tools"
mv "$SDK_DIR/cmdline-tools/cmdline-tools" "$SDK_DIR/cmdline-tools/latest"
rm /tmp/cmdline-tools.zip

export ANDROID_HOME="$SDK_DIR"
yes | "$SDK_DIR/cmdline-tools/latest/bin/sdkmanager" --sdk_root="$SDK_DIR" \
  "platform-tools" "platforms;android-34" "build-tools;34.0.0"

echo ""
echo "Android SDK installed at: $SDK_DIR"
echo "Add this to your shell profile (or android/local.properties):"
echo "  export ANDROID_HOME=\"$SDK_DIR\""
echo "  echo \"sdk.dir=$SDK_DIR\" > android/local.properties"
