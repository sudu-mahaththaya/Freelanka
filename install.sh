#!/usr/bin/env bash
set -euo pipefail
REPO="sudu-mahaththaya/Freelanka"
ASSET="throne-for-blood-android-arm64.apk"
OUT="${HOME}/Downloads/throne-for-blood.apk"
mkdir -p "$(dirname "$OUT")"
URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"
echo "Downloading Freelanka APK..."
curl -fsSL "$URL" -o "$OUT"
echo "Saved to $OUT"
echo "Open the file on your phone to install it."
