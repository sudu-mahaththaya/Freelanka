#!/usr/bin/env bash
set -euo pipefail
INSTALL_DIR="${HOME}/.local/bin"
APPS_DIR="${HOME}/.local/share/applications"
mkdir -p "$INSTALL_DIR" "$APPS_DIR"

echo "Downloading Scout..."
curl -fsSL https://github.com/sudu-mahaththaya/Scout/releases/latest/download/scout-linux-x64 -o "$INSTALL_DIR/scout"
chmod +x "$INSTALL_DIR/scout"

echo "Downloading TBlood..."
curl -fsSL https://github.com/sudu-mahaththaya/TBlood/releases/latest/download/throne-blood-linux-x64 -o "$INSTALL_DIR/tblood"
chmod +x "$INSTALL_DIR/tblood"

cat > "$APPS_DIR/scout.desktop" <<EOF
[Desktop Entry]
Name=Scout
Exec=$INSTALL_DIR/scout
Type=Application
Terminal=false
Categories=Network;
EOF

cat > "$APPS_DIR/tblood.desktop" <<EOF
[Desktop Entry]
Name=TBlood
Exec=$INSTALL_DIR/tblood
Type=Application
Terminal=false
Categories=Network;
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$APPS_DIR" 2>/dev/null || true
fi

echo "Done. Scout and TBlood installed to $INSTALL_DIR."
echo "Make sure $INSTALL_DIR is in your PATH."