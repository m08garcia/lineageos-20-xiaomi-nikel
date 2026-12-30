# LineageOS 20.0 (Android 13) — Xiaomi Redmi Note 4 MTK (`nikel`) — 2026-12-30

**Build ID:** `lineage_nikel-userdebug 13 TQ3A.230901.001 eng.M08g.20261230.033030 test-keys`  
**Maintainer:** M08g ([@m08garcia](https://github.com/m08garcia))  
**Target Device:** Xiaomi Redmi Note 4 MediaTek (`nikel` / MT6797M Helio X20) — **NOT Snapdragon `mido`!**

## Downloads & Checksums
- **Flashable TWRP ZIP:** `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip` (~1.01 GiB)
  - **SHA-256:** `62b316142d0148386d714c1ad2c061604b60e0893f9db739983417854999ae5f`
- **TWRP 3.3.1 Recovery (`nikel`):** `twrp-nikel.img` (14.2 MiB)
  - **SHA-256:** `e0c5b0fe656844f24708f2fd820ddadaa6e486bce723e7763f25851715cb3d3a`
- **Google Apps (Optional):** [MindTheGapps 13.0 ARM64](https://github.com/MindTheGapps/13.0.0-arm64/releases/download/MindTheGapps-13.0.0-arm64-20231025_200931/MindTheGapps-13.0.0-arm64-20231025_200931.zip) ([LineageOS Wiki](https://wiki.lineageos.org/gapps/))
- **Root (Optional):** [Magisk Releases](https://github.com/topjohnwu/Magisk/releases)

## Highlights
- Full **Android 13 / LineageOS 20.0** running on the stock Linux 3.18 MT6797M kernel
- **Chrome & GPU Stability Fixes:** Backported `__sys_recvmmsg` (fixes Chrome QUIC crashes) and patched Mali-T880 `r12p1` MMU on-fault UMM mapping (fixes disappearing text/UI in Chrome with full hardware acceleration & `AndroidSurfaceControl`)
- **Battery Optimizations:** Real 4100 mAh `power_profile.xml`, 100% zero-copy OVL home screen (`config_wallpaperMaxScale = 1.0`), tuned MT6797 HPS + interactive CPU governor + PPM boosts, Linux 4.2 `tcp_info`, `/proc/uid_cputime` fix, and silenced MobiCore hotplug log spam
- **Hardware Trustonic TEE Gatekeeper** (`android.hardware.gatekeeper@1.0-service.nikel`)
- **Rear (13 MP) & Front (5 MP) cameras** working (photos, video recording, camera switch)
- **Voice calls, SIM/LTE, Wi-Fi, Bluetooth, Audio, GPS, IR Blaster** working
- **Sensors** working: Auto-Rotation / Accelerometer, Gyroscope, Compass (Bosch BMI160), Auto-Brightness & Call Proximity (LTR579)
- **RGB LED & capacitive key backlights** working with proper Recents/Home/Back mapping
- **Hardware OMX video decoding** (up to 4K + portrait video support) & smooth animations
- **Widevine L3 DRM** (Android 13 AIDL, CDM `v17.0.0`, OEMCrypto `17.1`) verified working (Spotify, DRM Info, etc.)

> **Dirty-flash note:** If upgrading over an earlier build that used software Gatekeeper, remove your PIN/pattern before flashing (or remove `/data/system/locksettings.db*` and `/data/system_de/0/spblob/*` in TWRP). Clean installs work out of the box.
> **Known limitation:** Fingerprint sensor is disabled (depends on closed-source MIUI kernel TrustZone SPI integration).

## Quick TWRP Install
1. Boot into TWRP (unlocked bootloader required).
2. Clean flash: **Wipe Dalvik/Cache/Data** (and **Format Data** if coming from MIUI).
3. **Install** `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip` (or `adb sideload`).
4. *(Optional)* Flash **MindTheGapps 13.0 ARM64** and/or **Magisk**.
5. Reboot to System (first boot takes 2–3 minutes).

## Credits
- **[ReMeizu](https://github.com/ReMeizu)** / **[@nomorecoolnicknames](https://github.com/nomorecoolnicknames)** — MT6797 (`m95` / Meizu MX6) LineageOS 20.0 base platform, RIL, vendor blobs, kernel 3.18 backports & Android 13 legacy patches
- **[@xzyylx00](https://github.com/xzyylx00)** — Base `nikel` Linux 3.18 kernel ([`xzyylx00/android_kernel_xiaomi_nikel`](https://github.com/xzyylx00/android_kernel_xiaomi_nikel))
- **[LineageOS](https://github.com/LineageOS)** — LineageOS 20.0 (Android 13)
- **[TheMuppets](https://github.com/TheMuppets)** — Android 13 AIDL Widevine L3 (`proprietary_vendor_google_redfin`)
- **Xiaomi / MiCode** — Stock `nikel` MIUI kernel base & hardware blobs
- **[TWRP 3.3.1 for `nikel` (XDA Forums)](https://xdaforums.com/t/port-twrp-recovery-for-nikel.3823132/)** — TWRP 3.3.1 recovery image (`twrp-nikel.img`)
