# Changelog

All notable changes to Sh.M Control are documented here.

## Unreleased

## v1.2.1

- Fixed the Windows taskbar/shortcut icon: the app now sets its own
  AppUserModelID (`ShM.Control`), installer shortcuts carry the same ID,
  and the window icon loads from the bundled PNG so it no longer falls
  back to the generic host icon.

## v1.2.0

- Windows installer (Inno Setup) with FA/EN license-accept and welcome/info
  pages, app icon, and a GUI build with no console window.
- Linux universal x86_64 builds: AppImage + tar.gz (ubuntu-22.04 / glibc 2.35 base).
- macOS `.app` zip (unsigned; first launch via right-click → Open).
- GitHub Actions workflow building all three platforms on `v*` tags, with
  tests and smoke tests; `--version`/`--smoke` headless flags.
- Repository documentation, issue/PR templates.

## Earlier releases

Ready-to-use builds are published on the [Releases page](https://github.com/Shayanmonavari1388/Sh.M-control/releases).
