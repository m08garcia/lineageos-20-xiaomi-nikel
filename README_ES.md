# LineageOS 20.0 (Android 13) para Xiaomi Redmi Note 4 MTK (`nikel`)

*[Read in English](README.md)*

Port no oficial de **LineageOS 20.0 (Android 13)** para el **Xiaomi Redmi Note 4 MediaTek (MT6797M / Helio X20)** — nombre en clave **`nikel`**, compilado por **M08g** ([@m08garcia](https://github.com/m08garcia)).

> **AVISO IMPORTANTE:** Esta ROM es **SOLO** para la variante **MediaTek Helio X20 (`nikel`)** del Redmi Note 4.
> **NO** la instales en la variante Qualcomm Snapdragon 625 (`mido`). El instalador TWRP comprueba automáticamente el dispositivo y el tamaño de las particiones antes de escribir nada.

---

## Capturas de pantalla

| Pantalla de inicio | Ajustes rápidos | Android 13 / LineageOS 20 | Helio X20 (MT6797M) | Widevine L3 (CDM v17) |
|:---:|:---:|:---:|:---:|:---:|
| ![Pantalla de inicio](screenshots/01_homescreen.png) | ![Ajustes rápidos](screenshots/02_quicksettings.png) | ![Versión de Android](screenshots/03_android_version.png) | ![MediaTek Helio X20](screenshots/05_hardware_cpu.png) | ![Widevine L3](screenshots/04_drm_widevine_l3.png) |

---

## Qué funciona
- **Pantalla y GPU:** Aceleración completa Mali-T880 a 60 FPS, animaciones fluidas (`HWC2On1Adapter`), composición 100% por overlay hardware en la pantalla de inicio y corrección en el driver del kernel Mali-T880 `r12p1` (mapeo MMU de buffers UMM para eliminar fallos gráficos en Chrome/WebView con aceleración hardware completa)
- **Batería y rendimiento:** Perfil real de batería de 4100 mAh, ajuste de HPS / governor `interactive` / PPM en el Helio X20, backport de `tcp_info` (Linux 4.2), corrección de `/proc/uid_cputime` y eliminación de spam de logs de MobiCore
- **Seguridad / Bloqueo de pantalla:** Gatekeeper por hardware Trustonic TEE (`android.hardware.gatekeeper@1.0-service.nikel`)
- **Red móvil y llamadas:** Dual-SIM, 4G/3G/2G, llamadas entrantes/salientes y SMS (incluye fix de `__sys_recvmmsg` que corrige cierres inesperados de Chrome por QUIC)
- **Wi-Fi y Bluetooth:** Totalmente operativos
- **Audio:** Altavoz, auricular, micrófono, jack 3.5 mm y audio en llamadas
- **Cámaras (trasera 13 MP y frontal 5 MP):** Fotos, vídeo (~30 FPS) y cambio entre cámaras (CMDQ V5 32-bit + remapeo de eventos Marshmallow en kernel + corrección de `GraphicBuffer`)
- **Reproducción de vídeo por hardware:** Decodificador OMX MTK (H.264, HEVC, VP9, incluyendo vídeos verticales y hasta 4K) + fallback por software (`media.swcodec`)
- **Sensores:** Giro automático / acelerómetro, giroscopio, brújula (Bosch BMI160), brillo automático y sensor de proximidad en llamadas (LTR579)
- **Infrarrojos (IR-Blaster):** Emisor IR funcional (`/dev/irtx`)
- **LEDs y botones capacitivos:** LED RGB de notificaciones/carga, retroiluminación de botones y mapeo correcto de Multitarea/Inicio/Atrás
- **DRM:** **Widevine L3** moderno de Android 13 (AIDL, CDM `v17.0.0`, OEMCrypto `17.1`) + ClearKey — verificado con DRM Info y Spotify

## Limitaciones conocidas
- **Lector de huellas:** No funcional (los controladores SPI en TrustZone para los sensores de `nikel` dependen de la integración cerrada del kernel stock de MIUI; el servicio queda desactivado de forma limpia para no retrasar el arranque ni consumir batería).
- **Widevine L1:** No es posible en `nikel` (sin claves L1 de fábrica en TEE y bootloader desbloqueado); incluye **Widevine L3**.
- **SELinux:** Permissive (necesario por los blobs antiguos del kernel 3.18 de MediaTek).

---

## Instalación desde TWRP

### Requisitos previos y descargas
1. **Xiaomi Redmi Note 4 MTK (`nikel`)** con **bootloader desbloqueado**.
2. **TWRP Recovery para `nikel`:**
   - Descarga el [`twrp-nikel.img`](https://github.com/m08garcia/lineageos-20-xiaomi-nikel/releases/download/lineage-20.0-20261230-nikel/twrp-nikel.img) probado en la sección de Releases (o desde el [hilo de TWRP para `nikel` en XDA](https://xdaforums.com/t/port-twrp-recovery-for-nikel.3823132/)).
   - Si todavía no tienes TWRP instalado, entra en modo fastboot (`Vol Abajo + Encendido`) y ejecuta:
     ```bash
     fastboot flash recovery twrp-nikel.img
     ```
     Después entra directamente en TWRP (`Vol Arriba + Encendido`).
3. **ZIP de la ROM:** Descarga `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip` desde **[Releases](https://github.com/m08garcia/lineageos-20-xiaomi-nikel/releases)** y comprueba su SHA-256.
4. *(Opcional)* **Google Apps (GApps):** Descarga **[MindTheGapps 13.0 ARM64](https://github.com/MindTheGapps/13.0.0-arm64/releases/download/MindTheGapps-13.0.0-arm64-20231025_200931/MindTheGapps-13.0.0-arm64-20231025_200931.zip)** (GApps oficiales recomendadas por LineageOS 20 — [Wiki de LineageOS](https://wiki.lineageos.org/gapps/)).
5. *(Opcional)* **Root:** Descarga **[Magisk](https://github.com/topjohnwu/Magisk/releases)**.

### Pasos de instalación
1. Haz copia de seguridad de tus datos (recomendable hacer backup en TWRP de `NVRAM` antes de cualquier flasheo).
2. Entra en **TWRP**.
3. Si vienes de MIUI u otra ROM (**instalación limpia**):
   - Ve a **Wipe -> Advanced Wipe** y marca **Dalvik / ART Cache**, **Cache** y **Data**.
   - Si `/data` estaba cifrado por MIUI, entra en **Wipe -> Format Data**, escribe `yes` y reinicia de nuevo en TWRP.
4. Ve a **Install**, selecciona `lineage-20.0-20261230-UNOFFICIAL-nikel-M08g.zip` y desliza para flashear (también funciona con `adb sideload`).
   - El script flashea en streaming `boot`, `cust` (`/vendor`) y `system` (~2 minutos) y **nunca toca** `recovery`, `nvram`, `preloader`, `lk` ni `tee`.
5. *(Opcional)* Flashea **MindTheGapps 13.0 ARM64** y/o **Magisk**.
6. Reinicia a **System** (el primer arranque tarda unos 2–3 minutos).
   - *Nota (SIM en primer arranque):* Tras una instalación limpia, si no detecta la tarjeta SIM durante el primer arranque / asistente inicial, basta con **reiniciar una vez** al terminar — en el segundo arranque el módem queda inicializado y la SIM funciona con normalidad.
   - *Nota (actualización sucia sobre builds anteriores):* Esta compilación cambia de Gatekeeper por software a Gatekeeper hardware Trustonic TEE. Si actualizas sin borrar datos desde una versión anterior, **quita tu PIN/patrón antes de flashear** (o borra `/data/system/locksettings.db*` y `/data/system_de/0/spblob/*` desde TWRP). En instalaciones limpias funciona directamente.

---

## Repositorios de código fuente
- **Device tree:** [`m08garcia/android_device_xiaomi_nikel`](https://github.com/m08garcia/android_device_xiaomi_nikel) (`lineage-20.0`)
- **Kernel (Linux 3.18):** [`m08garcia/android_kernel_xiaomi_nikel`](https://github.com/m08garcia/android_kernel_xiaomi_nikel) (`lineage-20.0`)
- **Vendor overrides y Widevine L3:** [`m08garcia/proprietary_vendor_xiaomi_nikel`](https://github.com/m08garcia/proprietary_vendor_xiaomi_nikel) (`lineage-20.0`)
- **Base MT6797:** [ReMeizu](https://github.com/ReMeizu) (`android_device_meizu_common`, `android_vendor_meizu_m95`, `android_hardware_ril`)

## Créditos y Agradecimientos
Este port no habría sido posible sin el enorme trabajo previo de los siguientes proyectos y desarrolladores:

- **[ReMeizu](https://github.com/ReMeizu)** y **[@nomorecoolnicknames](https://github.com/nomorecoolnicknames)** — La base fundamental de todo este port de Android 13 en MT6797. Gran parte de la plataforma MediaTek Helio X20, los backports del kernel 3.18 (`binder_alloc`, `sdcardfs`, soporte HWC de pantalla), los parches de compatibilidad de LineageOS 20.0 para kernel/HAL antiguos y los blobs base MT6797 provienen de su port para el Meizu MX6 (`m95`):
  - [`ReMeizu/android_device_meizu_m95`](https://github.com/ReMeizu/android_device_meizu_m95)
  - [`ReMeizu/android_device_meizu_common`](https://github.com/ReMeizu/android_device_meizu_common)
  - [`ReMeizu/android_vendor_meizu_m95`](https://github.com/ReMeizu/android_vendor_meizu_m95)
  - [`ReMeizu/android_hardware_ril`](https://github.com/ReMeizu/android_hardware_ril)
  - [`ReMeizu/android_kernel_meizu_m95`](https://github.com/ReMeizu/android_kernel_meizu_m95)
- **[@xzyylx00](https://github.com/xzyylx00)** — Kernel Linux 3.18 base para Xiaomi Redmi Note 4 MTK (`nikel`) con backports de seguridad 3.18.23–3.18.140 / post-EOL y soporte del medidor de batería CW2015:
  - [`xzyylx00/android_kernel_xiaomi_nikel`](https://github.com/xzyylx00/android_kernel_xiaomi_nikel)
- **[LineageOS](https://github.com/LineageOS)** — LineageOS 20.0 (Android 13), sistema de compilación y cámara Aperture.
- **[TheMuppets](https://github.com/TheMuppets)** — Binarios precompilados de Widevine L3 AIDL de Android 13 (`android.hardware.drm-service.widevine` + `libwvaidl.so`, CDM v17.0.0) procedentes de [`proprietary_vendor_google_redfin`](https://github.com/TheMuppets/proprietary_vendor_google_redfin) (`lineage-20`).
- **Xiaomi / MiCode (MIUI stock `nikel`)** — Código base del kernel original y binarios propietarios stock de cámara, firmware de módem, sensores Bosch BMI160 e infrarrojos (IR).
- **[TWRP 3.3.1 para `nikel` (XDA Forums)](https://xdaforums.com/t/port-twrp-recovery-for-nikel.3823132/)** — Imagen de recovery TWRP 3.3.1 (`twrp-nikel.img`) incluida en la sección de Releases.
