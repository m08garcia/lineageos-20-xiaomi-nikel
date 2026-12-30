# LineageOS 20.0 (Android 13) — Xiaomi Redmi Note 4 MTK (`nikel`) — 2026-12-30

**Build ID:** `lineage_nikel-userdebug 13 TQ3A.230901.001 eng.M08g.20261230.033030 test-keys`  
**Maintainer:** M08g ([@m08garcia](https://github.com/m08garcia))  
**Target Device:** Xiaomi Redmi Note 4 MediaTek (`nikel` / MT6797M Helio X20) — **NOT Snapdragon `mido`!**

## Downloads & Checksums
- **Flashable TWRP ZIP:** `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip` (~1.01 GiB)
  - **SHA-256:** `a42a2556207c794fdb52cb16194ee2770d69e691f2d1e91b49ee9afe2ec64b59`
- **Tested TWRP Recovery (`nikel`):** `twrp-nikel.img` (16 MiB)
  - **SHA-256:** `177dbe3d2c7da0230bf0367fff2ae15dbfed527e40e8e635493bca46c5c9a46b`
- **Google Apps (Optional):** [MindTheGapps 13.0 ARM64](https://github.com/MindTheGapps/13.0.0-arm64/releases/download/MindTheGapps-13.0.0-arm64-20231025_200931/MindTheGapps-13.0.0-arm64-20231025_200931.zip) ([LineageOS Wiki](https://wiki.lineageos.org/gapps/))
- **Root (Optional):** [Magisk Releases](https://github.com/topjohnwu/Magisk/releases)

## Highlights
- Full **Android 13 / LineageOS 20.0** running on the stock Linux 3.18 MT6797M kernel
- **Rear (13 MP) & Front (5 MP) cameras** working (photos, video recording, camera switch)
- **Voice calls, SIM/LTE, Wi-Fi, Bluetooth, Audio, GPS, IR Blaster** working
- **Sensors** working: Auto-Rotation / Accelerometer, Gyroscope, Compass (Bosch BMI160), Auto-Brightness & Call Proximity (LTR579)
- **RGB LED & capacitive key backlights** working with proper Recents/Home/Back mapping
- **Hardware OMX video decoding** (up to 4K + portrait video support) & smooth animations
- **Widevine L3 DRM** (Android 13 AIDL, CDM `v17.0.0`, OEMCrypto `17.1`) verified working (Spotify, DRM Info, etc.)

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
