# LineageOS 20.0 (Android 13) for Xiaomi Redmi Note 4 MTK (`nikel`)

*[Leer en Español](README_ES.md)*

Unofficial **LineageOS 20.0 (Android 13)** port for the **Xiaomi Redmi Note 4 MediaTek (MT6797M / Helio X20)** — codename **`nikel`**, maintained by **M08g** ([@m08garcia](https://github.com/m08garcia)).

> **WARNING:** This ROM is **ONLY** for the **MediaTek Helio X20 (`nikel`)** variant of the Redmi Note 4.
> **DO NOT** flash this on the Qualcomm Snapdragon 625 (`mido`) variant! The TWRP installer verifies the device and partition layout before flashing.

---

## Screenshots

| Home Screen | Quick Settings | Android 13 / LineageOS 20 | Helio X20 (MT6797M) | Widevine L3 (CDM v17) |
|:---:|:---:|:---:|:---:|:---:|
| ![Home Screen](screenshots/01_homescreen.png) | ![Quick Settings](screenshots/02_quicksettings.png) | ![Android Version](screenshots/03_android_version.png) | ![MediaTek Helio X20](screenshots/05_hardware_cpu.png) | ![Widevine L3](screenshots/04_drm_widevine_l3.png) |

---

## Device Specifications
| Component | Specification |
|---|---|
| Device | Xiaomi Redmi Note 4 (MTK / Chinese variant) |
| Codename | `nikel` |
| SoC | MediaTek MT6797M (Helio X20, 10-core ARM64) |
| GPU | ARM Mali-T880 MP4 |
| Kernel | Linux 3.18.22 (stock `nikel` kernel backported for Android 13) |
| Vendor partition | Repurposed stock `cust` partition (`mmcblk0p26`, 518 MiB) |
| Android / ROM | LineageOS 20.0 (Android 13, `TQ3A.230901.001`) |

---

## What Works
- **Boot & Display:** Smooth 60 FPS Mali-T880 GPU acceleration, HWC2On1Adapter scaled/fading layer composition fix (no wallpaper blackouts or transition flicker), 100% zero-copy hardware overlay on Home screen, and Mali-T880 `r12p1` UMM on-fault mapping fix (Chrome & WebView render cleanly with full hardware acceleration and `AndroidSurfaceControl`)
- **Battery & Performance:** Accurate 4100 mAh `nikel` power profile, tuned MT6797 HPS + interactive CPU governor & PPM boost, Linux 4.2 `tcp_info` and `/proc/uid_cputime` fixes, plus silenced MobiCore hotplug spam
- **Security / Lockscreen:** Hardware Trustonic TEE Gatekeeper (`android.hardware.gatekeeper@1.0-service.nikel`)
- **RIL / Mobile Data / Calls:** Dual-SIM, LTE/3G/2G, incoming/outgoing voice calls, SMS (including Linux 4.6 `__sys_recvmmsg` backport fixing Chrome QUIC crashes)
- **Wi-Fi & Bluetooth:** Full functionality (2.4/5 GHz Wi-Fi, BT audio & pairing)
- **Audio:** Speaker, earpiece, microphone, 3.5 mm jack, in-call audio
- **Cameras (Rear 13 MP & Front 5 MP):** Photo capture, video recording (~30 FPS), camera switching (CMDQ V5 32-bit ioctl & Marshmallow event remap + `GraphicBuffer` allocation fix)
- **Hardware Video Playback:** MediaTek OMX H.264/HEVC/VP9 hardware decoding (including portrait & up to 4K) + `media.swcodec` software fallback
- **Sensors:** Accelerometer / Auto-Rotation, Gyroscope, Magnetometer (Bosch BMI160), Ambient Light / Auto-Brightness, Proximity sensor (LTR579, screen-off during calls)
- **IR Blaster:** Consumer IR (`/dev/irtx`) works out of the box
- **LEDs & Capacitive Keys:** RGB notification/charging LED, capacitive key backlights, proper Recents/Home/Back key mapping
- **DRM:** Modern Android 13 **Widevine L3** (AIDL `IDrmFactory/widevine`, CDM `v17.0.0`, OEMCrypto `17.1`) + ClearKey — works with Spotify, Netflix/Prime SD, DRM Info, etc.
- **USB:** MTP, ADB (`ro.adb.secure=1`), USB OTG

## Known Limitations
- **Fingerprint Sensor:** Not working (the FPC/Goodix/FPSensor TrustZone SPI drivers on `nikel` depend on closed-source MIUI kernel integration not present in Xiaomi's open-source kernel drop; disabled cleanly so it causes no boot delay or battery drain).
- **Widevine L1:** Not possible on `nikel` (no factory L1 TEE keys & unlocked bootloader); **Widevine L3** is provided.
- **SELinux:** Permissive (required for legacy 3.18 MTK blobs).
- **LTE Band 20 (800 MHz):** Hardware limitation of the Chinese MTK Redmi Note 4 (`nikel` does not have B20 RF hardware).

---

## Installation Instructions (TWRP)

### Prerequisites & Downloads
1. **Xiaomi Redmi Note 4 MTK (`nikel`)** with an **unlocked bootloader**.
2. **TWRP Recovery for `nikel`:**
   - Download tested [`twrp-nikel.img`](https://github.com/m08garcia/lineageos-20-xiaomi-nikel/releases/download/lineage-20.0-20261230-nikel/twrp-nikel.img) from this repository's Releases (or from the [XDA TWRP for `nikel` thread](https://xdaforums.com/t/port-twrp-recovery-for-nikel.3823132/)).
   - If you don't have TWRP installed yet, boot into fastboot (`Vol Down + Power`) and run:
     ```bash
     fastboot flash recovery twrp-nikel.img
     ```
     Then boot straight into TWRP (`Vol Up + Power`).
3. **ROM ZIP:** Download `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip` from the **[Releases](https://github.com/m08garcia/lineageos-20-xiaomi-nikel/releases)** page and verify its SHA-256 checksum.
4. *(Optional)* **Google Apps (GApps):** Download **[MindTheGapps 13.0 ARM64](https://github.com/MindTheGapps/13.0.0-arm64/releases/download/MindTheGapps-13.0.0-arm64-20231025_200931/MindTheGapps-13.0.0-arm64-20231025_200931.zip)** (official LineageOS 20 GApps — see [LineageOS GApps Wiki](https://wiki.lineageos.org/gapps/)).
5. *(Optional)* **Root:** Download **[Magisk](https://github.com/topjohnwu/Magisk/releases)**.

### Flashing Steps
1. **Back up** your important data (and ideally a TWRP backup of `NVRAM` / `Boot` / `System`).
2. Boot into **TWRP**.
3. If coming from MIUI or another ROM (**Clean Flash**):
   - Go to **Wipe -> Advanced Wipe** -> select **Dalvik / ART Cache**, **Cache**, **Data** -> Swipe to Wipe.
   - If `/data` was encrypted by MIUI, go to **Wipe -> Format Data**, type `yes`, and reboot back into TWRP.
4. Go to **Install**, select `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip`, and swipe to flash.
   - *(You can also use `adb sideload lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip`.)*
   - The installer flashes `boot`, `cust` (`/vendor`), and `system` directly in streaming mode (~2 minutes) and **never touches** `recovery`, `nvram`, `preloader`, `lk`, or `tee`.
5. *(Optional)* Flash **MindTheGapps 13.0 ARM64** and/or **Magisk**.
6. Reboot to **System** (first boot takes ~2–3 minutes).
   - *Note (SIM on first boot):* After a clean wipe, if your SIM card is not detected during the very first boot / Setup Wizard, simply **reboot once** after setup — the modem finishes initializing on the second boot and SIM/LTE will work normally.
   - *Note (Dirty flash from earlier builds):* This build switches from software Gatekeeper to hardware Trustonic TEE Gatekeeper. If dirty-flashing over an earlier build, **remove your PIN/pattern before flashing** (or delete `/data/system/locksettings.db*` and `/data/system_de/0/spblob/*` in TWRP). Clean installs work out of the box.

---

## Building from Source

### 1. Initialize LineageOS 20.0
```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-20.0 --git-lfs
mkdir -p .repo/local_manifests
cp local_manifests/nikel_mt6797.xml .repo/local_manifests/
repo sync -c --no-clone-bundle --no-tags -j$(nproc)
```

### 2. Apply Required Patches
```bash
./patches/apply_patches.sh /path/to/lineage-20.0
```

### 3. Build Images
```bash
export BUILD_USERNAME=M08g
source build/envsetup.sh
lunch lineage_nikel-userdebug
m bootimage vendorimage systemimage -j$(nproc)
```

### 4. Patch Boot Header for Stock MTK `lk` & Package TWRP ZIP
`nikel`'s stock Marshmallow `lk` bootloader rejects non-zero `os_version` and requires `second_addr = 0x40f00000`:
```bash
python3 scripts/fix_boot_header.py \
  out/target/product/nikel/boot.img \
  out/target/product/nikel/boot_fixed.img

./scripts/build_twrp_zip.sh \
  out/target/product/nikel/boot_fixed.img \
  out/target/product/nikel/vendor.img \
  out/target/product/nikel/system.img \
  lineage-20.0-UNOFFICIAL-nikel-M08g.zip
```

---

## Source Repositories
- **Device tree:** [`m08garcia/android_device_xiaomi_nikel`](https://github.com/m08garcia/android_device_xiaomi_nikel) (`lineage-20.0`)
- **Kernel (Linux 3.18):** [`m08garcia/android_kernel_xiaomi_nikel`](https://github.com/m08garcia/android_kernel_xiaomi_nikel) (`lineage-20.0`)
- **Vendor overrides & Widevine L3:** [`m08garcia/proprietary_vendor_xiaomi_nikel`](https://github.com/m08garcia/proprietary_vendor_xiaomi_nikel) (`lineage-20.0`)
- **MT6797 base platform:** [ReMeizu](https://github.com/ReMeizu) (`android_device_meizu_common`, `android_vendor_meizu_m95`, `android_hardware_ril`)

## Credits & Acknowledgments
This port would not have been possible without the extraordinary work of the following projects and developers:

- **[ReMeizu](https://github.com/ReMeizu)** & **[@nomorecoolnicknames](https://github.com/nomorecoolnicknames)** — The foundation of this entire MT6797 Android 13 bring-up. Almost all MediaTek Helio X20 platform integration, legacy-kernel 3.18 backports (`binder_alloc`, `sdcardfs`, HWC display driver fixes), LineageOS 20.0 framework/HAL compatibility patches, and base MT6797 vendor blobs come from their Meizu MX6 (`m95`) port:
  - [`ReMeizu/android_device_meizu_m95`](https://github.com/ReMeizu/android_device_meizu_m95)
  - [`ReMeizu/android_device_meizu_common`](https://github.com/ReMeizu/android_device_meizu_common)
  - [`ReMeizu/android_vendor_meizu_m95`](https://github.com/ReMeizu/android_vendor_meizu_m95)
  - [`ReMeizu/android_hardware_ril`](https://github.com/ReMeizu/android_hardware_ril)
  - [`ReMeizu/android_kernel_meizu_m95`](https://github.com/ReMeizu/android_kernel_meizu_m95)
- **[@xzyylx00](https://github.com/xzyylx00)** — Base Xiaomi Redmi Note 4 MTK (`nikel`) Linux 3.18 kernel with backported 3.18.23–3.18.140 / post-EOL security fixes and CW2015 battery gauge support:
  - [`xzyylx00/android_kernel_xiaomi_nikel`](https://github.com/xzyylx00/android_kernel_xiaomi_nikel)
- **[LineageOS](https://github.com/LineageOS)** — LineageOS 20.0 (Android 13), build system, and Aperture camera.
- **[TheMuppets](https://github.com/TheMuppets)** — Android 13 AIDL Widevine L3 (`android.hardware.drm-service.widevine` + `libwvaidl.so`, CDM v17.0.0) prebuilt binaries from [`proprietary_vendor_google_redfin`](https://github.com/TheMuppets/proprietary_vendor_google_redfin) (`lineage-20`).
- **Xiaomi / MiCode (`nikel` stock MIUI)** — Original kernel source base and stock `nikel` proprietary camera, modem firmware, Bosch BMI160 sensor, and Consumer IR binaries.
- **[TWRP 3.3.1 for `nikel` (XDA Forums)](https://xdaforums.com/t/port-twrp-recovery-for-nikel.3823132/)** — Tested TWRP 3.3.1 recovery image (`twrp-nikel.img`) bundled in Releases.
