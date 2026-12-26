#!/usr/bin/env bash
# Build universal Linux x86_64 releases for Sh.M Control:
#   1. ShM-Control-x86_64.AppImage        (preferred: one file, all distros)
#   2. ShM-Control-linux-x86_64.tar.gz    (fallback: binary + .desktop + icon)
# No Python needed on the target machine; both contain the same
# single-file PyInstaller binary.
#
# Universality notes:
#   - Build on the OLDEST supported base (CI: ubuntu-22.04, glibc 2.35) so
#     the binary also runs on newer distros. Building on a newer distro
#     breaks older ones (Debian 12, Ubuntu 22.04, Mint 21, ...).
#   - x86_64 only. ARM64 (Raspberry Pi, Asahi, ARM laptops) needs a
#     separate build on an ARM runner; it cannot run this binary.
#   - AppImage needs FUSE on most distros; without FUSE run it with
#     ./ShM-Control-x86_64.AppImage --appimage-extract-and-run
#     or use the tar.gz instead.
# Usage (from the project root):  bash installer/build-linux.sh
#   REUSE_BINARY=1  skip PyInstaller if dist/ShMControl already exists
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .cache/tmp && export TMPDIR="$PWD/.cache/tmp"

ARCH="$(uname -m)"
if [ "$ARCH" != "x86_64" ]; then
  echo "This script builds x86_64; you are on $ARCH." >&2
  echo "ARM64 needs its own build on an ARM machine/runner." >&2
  exit 1
fi

VERSION="$(python3 -c "import re;print(re.search(r'__version__ = \"([^\"]+)\"',open('shmcontrol/__init__.py').read()).group(1))")"
echo "Building Sh.M Control v$VERSION for Linux x86_64 (AppImage + tar.gz)"

# --- 1. Single-file binary -------------------------------------------------
# Build in a venv (Ubuntu's system Python is externally managed).
# Qt runtime libs must exist on the build machine (CI installs them).
if [ "${REUSE_BINARY:-0}" = "1" ] && [ -x dist/ShMControl ]; then
  echo "Reusing existing dist/ShMControl"
else
  python3 -m venv .venv-linux
  .venv-linux/bin/python -m pip install --upgrade pip --no-cache-dir pyinstaller PySide6-Essentials psutil nvidia-ml-py httpx python-telegram-bot python-dotenv pydantic  # Essentials: app uses QtWidgets/Core/Gui only
  .venv-linux/bin/python -m PyInstaller --noconfirm installer/control.spec
fi
test -x dist/ShMControl

# --- 2. tar.gz fallback ----------------------------------------------------
STAGE="dist/ShM-Control-linux-x86_64"
rm -rf "$STAGE"
mkdir -p "$STAGE"
cp dist/ShMControl "$STAGE/shm-control"
chmod +x "$STAGE/shm-control"
cp installer/shm-control.desktop "$STAGE/"
cp resources/icons/app_icon_256.png "$STAGE/shm-control.png"
cp README.md LICENSE "$STAGE/" 2>/dev/null || true

cat > "$STAGE/install.sh" <<'EOF'
#!/usr/bin/env bash
# Per-user install (no root): binary, icon and launcher under ~/.local
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications" \
         "$HOME/.local/share/icons/hicolor/256x256/apps"
install -m 755 shm-control "$HOME/.local/bin/shm-control"
install -m 644 shm-control.png \
  "$HOME/.local/share/icons/hicolor/256x256/apps/shm-control.png"
sed "s|^Exec=.*|Exec=$HOME/.local/bin/shm-control|" shm-control.desktop \
  > "$HOME/.local/share/applications/shm-control.desktop"
echo "Installed. Launch Sh.M Control from your app menu, or run: shm-control"
EOF
chmod +x "$STAGE/install.sh"

cat > "$STAGE/README-linux.txt" <<EOF
Sh.M Control v$VERSION — Linux x86_64 (all distros)
Preferred download: ShM-Control-x86_64.AppImage — one file, just run it:
  chmod +x ShM-Control-x86_64.AppImage && ./ShM-Control-x86_64.AppImage
  (No FUSE? add --appimage-extract-and-run, or use this tar.gz.)
This tar.gz: run without installing:  ./shm-control
Install for your user:   bash install.sh
Version check:           ./shm-control --version
Data: ~/.local/share/ShMControl/
Note: Sh.M Control is Windows-first; on Linux the Windows-only
system/gaming features stay unavailable.
Requires: x86_64 CPU, glibc 2.35+ (Ubuntu 22.04 / Debian 12 or newer,
or any rolling distro). ARM64 machines need a separate ARM build.
GUI needs system Qt runtime libs (libEGL/libGL/libxkbcommon/fontconfig);
on Debian/Ubuntu: sudo apt install libegl1 libgl1 libxkbcommon0 libfontconfig1
EOF

tar -C dist -czf "dist/ShM-Control-linux-x86_64.tar.gz" \
  "ShM-Control-linux-x86_64"
echo "Done: dist/ShM-Control-linux-x86_64.tar.gz"

# --- 3. AppImage (preferred, universal) ------------------------------------
APPDIR="dist/ShM-Control.AppDir"
rm -rf "$APPDIR"
mkdir -p "$APPDIR/usr/bin" \
         "$APPDIR/usr/share/applications" \
         "$APPDIR/usr/share/icons/hicolor/256x256/apps"
cp dist/ShMControl "$APPDIR/usr/bin/shm-control"
chmod +x "$APPDIR/usr/bin/shm-control"
cp installer/shm-control.desktop "$APPDIR/usr/share/applications/"
cp installer/shm-control.desktop "$APPDIR/shm-control.desktop"
cp resources/icons/app_icon_256.png \
   "$APPDIR/usr/share/icons/hicolor/256x256/apps/shm-control.png"
cp resources/icons/app_icon_256.png "$APPDIR/shm-control.png"
ln -sf shm-control.png "$APPDIR/.DirIcon"
cat > "$APPDIR/AppRun" <<'EOF'
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
exec "$HERE/usr/bin/shm-control" "$@"
EOF
chmod +x "$APPDIR/AppRun"
chmod -R a+rX "$APPDIR"  # AppImages run as other users: world-readable

# appimagetool: use PATH if present, else download the official build.
APPIMAGETOOL="$(command -v appimagetool || true)"
if [ -z "$APPIMAGETOOL" ]; then
  mkdir -p .cache
  APPIMAGETOOL=".cache/appimagetool-x86_64.AppImage"
  if [ ! -x "$APPIMAGETOOL" ]; then
    echo "Downloading appimagetool..."
    curl -fL --retry 3 -o "$APPIMAGETOOL" \
      "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
    chmod +x "$APPIMAGETOOL"
  fi
fi

# --appimage-extract-and-run: CI runners have no FUSE.
ARCH=x86_64 "$APPIMAGETOOL" --appimage-extract-and-run \
  "$APPDIR" "dist/ShM-Control-x86_64.AppImage"
chmod +x "dist/ShM-Control-x86_64.AppImage"
echo "Done: dist/ShM-Control-x86_64.AppImage"
ls -lh dist/ShM-Control-x86_64.AppImage dist/ShM-Control-linux-x86_64.tar.gz
