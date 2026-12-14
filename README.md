[![Discord](https://img.shields.io/badge/Discord-Join%20Server-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://discord.gg/x8NHWen6gy)
[![PayPal](https://img.shields.io/badge/PayPal-Donate%20Me-00457C?style=for-the-badge&logo=paypal&logoColor=white)](https://www.paypal.com/paypalme/ModukaMondal)
# System Cleaner Pro v5.2.2 🚀

**System Cleaner Pro** is a powerful, cross-platform system optimization and maintenance utility built with Python and a modern CustomTkinter dark navy sidebar graphical user interface. Designed for both Windows 11 and Linux/Ubuntu/WSL2 environments, it provides deep system cleaning, advanced hardware monitoring, live speed tests, privacy tools, and storage management.

---

## 🌟 What's New in v5.2.2 (Key Features & Upgrades)

Version 5.2.2 builds upon the v5.2.x series with refined stability, faster startup performance, enhanced updater verification, advanced hardware telemetry, live speed testing, instant theme switching, and expanded internationalization:

- **🛡️ v5.2.2 Stability, Cleanup Safety & Performance Refinements**: Improved cross-platform file-lock handling, faster lazy-loaded module transitions, tighter symlink/path validation during deep temp & cache sweeps, and polished Windows/Linux binary packaging reliability.
- **📊 Advanced Hardware & Network Monitoring (`Hardware & Network`)**: Real-time telemetry tracking CPU models, core counts, RAM total/speed, GPU model/VRAM (with `nvidia-smi` support), per-mounted-volume metrics, and best-effort physical disk lookups.
- **⚡ Built-in Speed Test Engine (`Speed Test`)**: Client-side throughput and latency measurements using Cloudflare public endpoints (`speed.cloudflare.com`), optional `speedtest-cli` Ookla integration, and TRAI MySpeed service limitation awareness.
- **🔄 Secure Smart Online Updater (`version.json` & GitHub)**: Non-blocking HTTPS startup checks querying GitHub releases, manifests, and README metadata. Downloads verified updates exclusively from trusted GitHub hosts using SHA-256 digests with rollback support.
- **🌐 Expanded Multi-Language Localization (`locales/`)**: Enhanced translation support across English, Hindi, Sanskrit, Bengali, Urdu, Arabic, Japanese, Chinese, South Korean, and North Korean variants with a shared runtime translator and dynamic widget-tree updates.
- **🎨 Custom UI & Dark/Light Theme Switch**: CustomTkinter dark navy sidebar UI (`#1e1e1e` dark base, `#f0f0f0` light base) with instant theme switching across 19 lazy-loaded workspace pages. Custom app branding via `assets/logo.ico` (Windows) and `assets/logo.png` (Linux).
- **⚙️ Advanced Startup & Service Manager**: Safe management of Windows Run/RunOnce registry entries (with automated backups to `HKCU\Software\SystemCleanerPro\DisabledStartup`) and Linux XDG `.desktop` files & user systemd services (`systemctl --user`).
- **🧹 Granular Temp/Cache Cleanup & Safety Controls**: User-profile restricted temporary file, log, and cache cleaners with age limits, symlink rejection, activity-history clearing, and TXT/HTML export tools.
- **📦 Platform-Separated Standalone Packaging**: Compiled using PyInstaller `--onefile --noconsole --clean` into single standalone packages (`SystemCleanerPro.exe` for Windows and `SystemCleanerPro` for Linux) without an `_internal` distribution folder.

---

## 🛠️ Core Workspace & Features

The application features an independent scrollable sidebar containing 19 lazy-loaded modules:

1. **Dashboard & Hardware Telemetry**
2. **Speed Test (Cloudflare & Ookla)**
3. **System Cleaner & Storage Tools** (Duplicate Finder, Large File Analyzer, Disk Space Visualizer)
4. **Privacy & Security** (Browser Extensions Manager, Secure Drive Wiper)
5. **App & Software Management** (App Cleaner, Bulk Software Uninstaller, Startup Manager)
6. **System Health & Repair** (Disk Health, SFC/DISM/CHKDSK/fsck integrations)
7. **Advanced Tools & Utilities** (Clipboard Manager, Execution Logs, Advanced System Optimizer)
8. **Settings & Smart Updater** (Theme switcher, localization catalogs, exclusions)

---

## 🛡️ Why System Cleaner Pro is Better Than Commercial Competitors

Most popular commercial system cleaners use a **double-dipping business model** that exploits users:
1. **The Free Tier Trap**: Flooding your screen with non-stop, frustrating advertisements that ruin user experience to generate ad-revenue.
2. **The Paid Subscription Illusion**: Even after paying a subscription fee, they track and harvest telemetry on your app usage, cache deletions, and browsing habits, monetizing your private data.

### Our 100% Privacy & Offline Guarantee:
- **Zero Ads, Zero Headaches**: No non-stop popups or ad tracking.
- **100% Offline & Local**: Standalone offline utility with zero external telemetry or background data transmission.
- **Zero Data Selling**: We never collect, store, or sell your personal or system data.
- **No Forced Payments**: Enjoy complete system optimization without subscription fees.

---

## 🚀 Installation & Setup

### Linux / Ubuntu / WSL2
```bash
sudo apt update
sudo apt install python3-tk python3-venv
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python main.py
```

### Windows 11
```powershell
py -3 -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python main.py
```

---

## 📂 Project Directory Structure

```text
SystemCleanerPro-v5.2.2/
├── main.py                      # Application Entry Point & Core Shell
├── system_cleaner_pro.py        # Main GUI & Workspace Logic
├── advanced_tools.py            # Advanced System Optimization Modules
├── bulk_uninstaller.py          # Bulk Application Uninstaller
├── clipboard_monitor.py         # Clipboard Activity Tracker
├── browser_extensions.py        # Browser Extension & Plugin Manager
├── drive_wiper.py               # Secure Drive & Free Space Wiper
├── filmora_cleaner.py           # Media Cache & Filmora Cleaner
├── storage_explorer.py          # Deep Storage & Disk Space Explorer
├── locales/                     # Multi-language JSON Translation Catalogs
├── assets/                      # Application Logos (logo.ico, logo.png)
├── modules/                     # Modular System Components & UI Extensions
├── tests/                       # Automated Regression & QA Test Suites
├── build_linux.sh               # Linux PyInstaller Automation Script
├── build_windows.bat            # Windows PyInstaller Compilation & Signing Script
└── README.md                    # Project Documentation
```