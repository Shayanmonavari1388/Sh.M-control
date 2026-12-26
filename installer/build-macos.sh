#!/usr/bin/env bash
# Build the macOS release zip: ShM-Control-macos.zip containing
# ShM-Control.app (unsigned — see the note below) and a short readme.
# Usage (from the project root, on a Mac):  bash installer/build-macos.sh
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .cache/tmp && export TMPDIR="$PWD/.cache/tmp"
VERSION="$(python3 -c "import re;print(re.search(r'__version__ = \"([^\"]+)\"',open('shmcontrol/__init__.py').read()).group(1))")"
echo "Building Sh.M Control v$VERSION for macOS ($(uname -m))"

# Generate the .icns app icon from the bundled PNG.
ICONSET="$(mktemp -d)/control.iconset"
mkdir -p "$ICONSET"
for size in 16 32 64 128 256 512; do
  sips -z "$size" "$size" resources/icons/app_icon_256.png \
    --out "$ICONSET/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  sips -z "$double" "$double" resources/icons/app_icon_256.png \
    --out "$ICONSET/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o installer/control.icns

python3 -m venv .venv-macos
.venv-macos/bin/python -m pip install --upgrade pip --no-cache-dir pyinstaller PySide6-Essentials psutil nvidia-ml-py httpx python-telegram-bot python-dotenv pydantic  # Essentials: app uses QtWidgets/Core/Gui only
.venv-macos/bin/python -m PyInstaller --noconfirm installer/control.spec
test -d "dist/ShM-Control.app"

cat > dist/README-macos.txt <<EOF
Sh.M Control v$VERSION — macOS
1. Unzip and drag ShM-Control.app to Applications.
2. The app is not code-signed/notarized yet, so the first launch needs:
   right-click the app -> Open -> Open. (Or: System Settings -> Privacy
   & Security -> Open Anyway.)
Data: ~/.local/share/ShMControl/
Note: Sh.M Control is Windows-first; on macOS the Windows-only
system/gaming features stay unavailable.
EOF

STAGE="dist/ShM-Control-macos"
rm -rf "$STAGE" && mkdir -p "$STAGE"
cp -R "dist/ShM-Control.app" "$STAGE/"
cp dist/README-macos.txt "$STAGE/"
ditto -c -k --keepParent "$STAGE" "dist/ShM-Control-macos.zip"
echo "Done: dist/ShM-Control-macos.zip"
