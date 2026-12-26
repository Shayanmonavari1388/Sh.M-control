# PyInstaller spec for Sh.M Control (GUI app, no console window).
# Windows:  py -3 -m PyInstaller installer\control.spec  -> dist\ShMControl.exe
#           then compile installer\control.iss (Inno Setup)
#           -> dist\ShM-Control-Setup.exe
# Linux:    bash installer/build-linux.sh   (AppImage + tar.gz)
# macOS:    bash installer/build-macos.sh   (.app zip, unsigned)
import os
import sys

ROOT = os.path.abspath(os.path.join(SPECPATH, ".."))

if sys.platform == "darwin":
    # macOS needs an .icns (installer/build-macos.sh generates it).
    _icns = os.path.join(ROOT, "installer", "control.icns")
    ICON = _icns if os.path.exists(_icns) else None
else:
    ICON = os.path.join(ROOT, "resources", "icons", "app_icon.ico")

_datas = [
    (os.path.join(ROOT, "data", "dns_servers.json"), "data"),
    (os.path.join(ROOT, "resources", "icons"), os.path.join("resources", "icons")),
]

a = Analysis(
    [os.path.join(ROOT, "main.py")],
    pathex=[ROOT],
    binaries=[],
    datas=_datas,
    hiddenimports=["pynvml"],
    hookspath=[],
    runtime_hooks=[],
    excludes=[],
    noarchive=False,
)
pyz = PYZ(a.pure)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.datas,
    [],
    name="ShMControl",
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=False,  # GUI app: no console window
    icon=ICON,
    manifest=os.path.join(ROOT, "resources", "app.manifest")
    if sys.platform == "win32"
    else None,
)

if sys.platform == "darwin":
    app = BUNDLE(
        exe,
        name="ShM-Control.app",
        icon=ICON,
        bundle_identifier="ir.shayanmonavari.shm-control",
    )
