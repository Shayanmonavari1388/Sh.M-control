<div align="center">

# Sh.M Control

<img src="resources/icons/app_icon_256.png" alt="Sh.M Control icon" width="140">

**A Windows system, gaming, and network utility.**

[Download for Windows](https://github.com/Shayanmonavari1388/Sh.M-control/releases/latest) · [All releases](https://github.com/Shayanmonavari1388/Sh.M-control/releases) · [Website](https://shayanmonavari.ir)

| Latest release | Platform | Stack | License |
| --- | --- | --- | --- |
| v1.2.0 | Windows | Python 3.12+ · PySide6 | MIT |

</div>

<div dir="rtl" align="right">

**Sh.M Control** ابزار ویندوزی مدیریت سیستم، بازی و شبکه است؛ ساخته‌شده با Python و PySide6 توسط **شایان منوری (Shayan Monavari)** از **Sh.M**. وضعیت سیستم و منابع سخت‌افزاری، اتصال و DNS، بخش‌های مخصوص بازی و لانچرها و هشدارها و رویدادها را در یک رابط دسکتاپ کنار هم می‌گذارد و داده و تنظیمات را محلی نگه می‌دارد.

</div>

## Contents

- [Features](#features) · [قابلیت‌ها](#قابلیت‌ها)
- [Download](#download) · [دانلود](#دانلود)
- [Install and run](#install-and-run) · [نصب و اجرا](#نصب-و-اجرا)
- [Configuration](#configuration) · [تنظیمات](#تنظیمات)
- [Troubleshooting](#troubleshooting) · [عیب‌یابی](#عیب‌یابی)
- [Security and privacy](#security-and-privacy) · [امنیت و حریم خصوصی](#امنیت-و-حریم-خصوصی)
- [Limitations](#limitations) · [محدودیت‌ها](#محدودیت‌ها)
- [Documentation](#documentation) · [مستندات](#مستندات)

## Features

- System and hardware resource monitoring
- Network, connectivity, and DNS tools
- Gaming section with launcher support
- Alerts and activity logging
- Local data and settings storage — nothing needs an account
- PySide6 desktop interface

<div dir="rtl" align="right">

## قابلیت‌ها

- پایش وضعیت سیستم و منابع سخت‌افزاری
- ابزارهای شبکه، اتصال و DNS
- بخش مخصوص بازی و پشتیبانی از لانچرها
- هشدارها و ثبت رویدادها
- ذخیره محلی داده و تنظیمات، بدون نیاز به حساب کاربری
- رابط کاربری دسکتاپ با PySide6

</div>

## Download

| Option | Link |
| --- | --- |
| Ready-to-use Windows build (recommended) | [Latest release v1.2.0](https://github.com/Shayanmonavari1388/Sh.M-control/releases/latest) — `ShM-Control-Setup.exe` |
| Linux x86_64 (all distros) | `ShM-Control-x86_64.AppImage` (preferred) or `ShM-Control-linux-x86_64.tar.gz` on the same release |
| macOS (unsigned) | `ShM-Control-macos.zip` on the same release — first launch: right-click → Open → Open |
| All versions | [Releases](https://github.com/Shayanmonavari1388/Sh.M-control/releases) |
| Source ZIP | [main.zip](https://github.com/Shayanmonavari1388/Sh.M-control/archive/refs/heads/main.zip) |

<div dir="rtl" align="right">

## دانلود

| گزینه | لینک |
| --- | --- |
| نسخه آماده ویندوز (پیشنهادی) | [آخرین Release نسخه v1.2.0](https://github.com/Shayanmonavari1388/Sh.M-control/releases/latest) |
| همه نسخه‌ها | [Releases](https://github.com/Shayanmonavari1388/Sh.M-control/releases) |
| ZIP کد منبع | [main.zip](https://github.com/Shayanmonavari1388/Sh.M-control/archive/refs/heads/main.zip) |

</div>

## Install and run

### Windows — ready build

1. Download the Setup file from [Releases](https://github.com/Shayanmonavari1388/Sh.M-control/releases/latest).
2. Run it and launch **Sh.M Control**.

### Windows — from source

Requirements: Windows and Python 3.12 or newer, with **Add python.exe to PATH** enabled.

```powershell
git clone https://github.com/Shayanmonavari1388/Sh.M-control.git
cd Sh.M-control
py -3 -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python main.py
```

Some system and network features may require running the app as administrator (**Run as administrator**).

<div dir="rtl" align="right">

## نصب و اجرا

### ویندوز — نسخه آماده

۱. فایل Setup را از [Releases](https://github.com/Shayanmonavari1388/Sh.M-control/releases/latest) دانلود کنید.
۲. آن را اجرا و **Sh.M Control** را باز کنید.

### ویندوز — از کد منبع

پیش‌نیاز: ویندوز و Python نسخه 3.12 یا بالاتر با گزینه **Add python.exe to PATH**. دستورهای بخش Windows بالا را اجرا کنید. برخی قابلیت‌های سیستمی و شبکه‌ای ممکن است به اجرای برنامه با دسترسی مدیر نیاز داشته باشند.

</div>

## Configuration

Settings and activity data are stored locally by the app (`data/` in a source checkout). There is no account and no cloud sync; back up that folder if you want to keep your settings.

<div dir="rtl" align="right">

## تنظیمات

تنظیمات و داده رویدادها به‌صورت محلی ذخیره می‌شوند (در نسخه کد منبع، پوشه `data/`). حساب کاربری و همگام‌سازی ابری وجود ندارد؛ برای نگه‌داشتن تنظیمات از همان پوشه پشتیبان بگیرید.

</div>

## Troubleshooting

| Problem | Fix |
| --- | --- |
| A system/network action does nothing | Restart the app with **Run as administrator** |
| `python` not found | Reinstall Python with **Add python.exe to PATH** and reopen PowerShell |
| Dependency install fails | Activate `.venv`, upgrade pip, and rerun `python -m pip install -r requirements.txt` |
| DNS or connectivity results look stale | Re-run the check after reconnecting; Windows may cache resolver state |

<div dir="rtl" align="right">

## عیب‌یابی

| مشکل | راه‌حل |
| --- | --- |
| انجام‌نشدن یک عمل سیستمی یا شبکه‌ای | برنامه را با **Run as administrator** دوباره اجرا کنید |
| پیدا نشدن `python` | Python را با گزینه **Add python.exe to PATH** نصب و PowerShell را دوباره باز کنید |
| خطای نصب وابستگی‌ها | محیط مجازی را فعال، pip را به‌روز و نصب را تکرار کنید |
| قدیمی‌بودن نتیجه DNS یا اتصال | بعد از اتصال دوباره، بررسی را تکرار کنید؛ ویندوز ممکن است وضعیت resolver را نگه داشته باشد |

</div>

## Security and privacy

Data stays on your machine. Only use network features on connections and systems you own or are authorized to manage. See [`SECURITY.md`](SECURITY.md) for reporting vulnerabilities.

<div dir="rtl" align="right">

## امنیت و حریم خصوصی

داده‌ها روی دستگاه خودتان می‌مانند. قابلیت‌های شبکه‌ای را فقط روی اتصال‌ها و سامانه‌هایی به کار ببرید که مالکشان هستید یا اجازه مدیریتشان را دارید. برای گزارش آسیب‌پذیری [`SECURITY.md`](SECURITY.md) را ببینید.

</div>

## Limitations

- Windows-first: system, gaming, and network features use Windows facilities; Linux/macOS builds are provided, but Windows-only features stay unavailable there.
- Some actions need administrator rights; without them those features stay unavailable instead of failing silently.

<div dir="rtl" align="right">

## محدودیت‌ها

- ویندوز در اولویت است: قابلیت‌های سیستم، بازی و شبکه از امکانات ویندوز استفاده می‌کنند؛ نسخه لینوکس و macOS هم ارائه می‌شود، اما قابلیت‌های مخصوص ویندوز آنجا در دسترس نیستند.
- بعضی عمل‌ها دسترسی مدیر می‌خواهند؛ بدون آن، همان قابلیت‌ها در دسترس نیستند.

</div>

## Documentation

- [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [LICENSE](LICENSE)
- CI: [Actions](https://github.com/Shayanmonavari1388/Sh.M-control/actions)
- Author: **Shayan Monavari — Sh.M** · [shayanmonavari.ir](https://shayanmonavari.ir)

## License

MIT — see [`LICENSE`](LICENSE).
