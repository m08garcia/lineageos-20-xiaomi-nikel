#!/usr/bin/env bash
set -euo pipefail

# Build a universal TWRP flashable ZIP for Xiaomi Redmi Note 4 MTK (nikel)
# Usage: ./scripts/build_twrp_zip.sh <boot_fixed.img> <vendor.img> <system.img> <output.zip>

if [ "$#" -ne 4 ]; then
  echo "Usage: $0 <boot_fixed.img> <vendor.img> <system.img> <output.zip>"
  exit 1
fi

BOOT_IMG="$1"
VENDOR_IMG="$2"
SYSTEM_IMG="$3"
OUT_ZIP="$(realpath -m "$4")"

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/META-INF/com/google/android" "$STAGE/images"

cp "$BOOT_IMG" "$STAGE/images/boot.img"

echo "==> Converting vendor.img -> vendor.img.gz"
simg2img "$VENDOR_IMG" "$STAGE/vendor_raw.img"
gzip -6 -c "$STAGE/vendor_raw.img" > "$STAGE/images/vendor.img.gz"
rm -f "$STAGE/vendor_raw.img"

echo "==> Converting system.img -> system.img.gz"
simg2img "$SYSTEM_IMG" "$STAGE/system_raw.img"
if command -v pigz >/dev/null 2>&1; then
  pigz -6 -c "$STAGE/system_raw.img" > "$STAGE/images/system.img.gz"
else
  gzip -6 -c "$STAGE/system_raw.img" > "$STAGE/images/system.img.gz"
fi
rm -f "$STAGE/system_raw.img"

cat << 'EOS' > "$STAGE/META-INF/com/google/android/updater-script"
# Dummy updater-script (installation handled by update-binary)
EOS

cat << 'EOB' > "$STAGE/META-INF/com/google/android/update-binary"
#!/sbin/sh
OUTFD="$2"
ZIPFILE="$3"

ui_print() { echo "ui_print $1" > "/proc/self/fd/$OUTFD"; echo "ui_print" > "/proc/self/fd/$OUTFD"; }
set_progress() { echo "set_progress $1" > "/proc/self/fd/$OUTFD"; }
abort() { ui_print "ERROR: $1"; ui_print "Installation aborted."; exit 1; }

ui_print "================================================"
ui_print "  LineageOS 20.0 (Android 13) - UNOFFICIAL"
ui_print "  Xiaomi Redmi Note 4 MTK (nikel / Helio X20)"
ui_print "  Maintainer / Build: M08g"
ui_print "================================================"
set_progress 0.02

DEV_PROP="$(getprop ro.product.device 2>/dev/null)"
PROD_PROP="$(getprop ro.build.product 2>/dev/null)"
PLAT_PROP="$(getprop ro.board.platform 2>/dev/null)"
HW_PROP="$(getprop ro.hardware 2>/dev/null)"

case "${DEV_PROP}${PROD_PROP}${PLAT_PROP}${HW_PROP}" in
  *mido*|*qcom*|*msm*) abort "This ROM is ONLY for Redmi Note 4 MTK (nikel), NOT Snapdragon (mido)!" ;;
esac
case "${DEV_PROP}:${PROD_PROP}:${PLAT_PROP}:${HW_PROP}" in
  *nikel*|*mt6797*) ;;
  *) abort "Unsupported device (${DEV_PROP}/${PLAT_PROP}). Expected nikel (mt6797)." ;;
esac

BYNAME="/dev/block/platform/mtk-msdc.0/11230000.msdc0/by-name"
BOOT_DEV="$BYNAME/boot"
CUST_DEV="$BYNAME/cust"
SYSTEM_DEV="$BYNAME/system"
[ -e "$BOOT_DEV" ] || abort "Boot partition not found"
[ -e "$CUST_DEV" ] || abort "Cust (vendor) partition not found"
[ -e "$SYSTEM_DEV" ] || abort "System partition not found"

get_sectors() {
  real="$(readlink -f "$1" 2>/dev/null || echo "$1")"
  cat "/sys/class/block/$(basename "$real")/size" 2>/dev/null || echo 0
}
[ "$(get_sectors "$BOOT_DEV")" -ge 19000 ] || abort "Boot partition too small"
[ "$(get_sectors "$CUST_DEV")" -ge 1060864 ] || abort "Cust/vendor partition too small"
[ "$(get_sectors "$SYSTEM_DEV")" -ge 6291456 ] || abort "System partition too small"

UNZIP_BIN="$(command -v unzip 2>/dev/null || echo /sbin/unzip)"
GZIP_BIN="$(command -v gzip 2>/dev/null || echo /sbin/gzip)"
[ -x "$UNZIP_BIN" ] || abort "unzip not found"
[ -x "$GZIP_BIN" ] || abort "gzip not found"

set_progress 0.05
ui_print "- Unmounting system and vendor/cust..."
umount /system /system_root /vendor /cust 2>/dev/null || true

ui_print "- Flashing boot image..."
set_progress 0.10
"$UNZIP_BIN" -p "$ZIPFILE" images/boot.img > "$BOOT_DEV" || abort "Failed to flash boot.img"
sync

ui_print "- Flashing vendor image (cust / 518 MiB)..."
set_progress 0.25
"$UNZIP_BIN" -p "$ZIPFILE" images/vendor.img.gz | "$GZIP_BIN" -dc > "$CUST_DEV" || abort "Failed to flash vendor.img"
sync

ui_print "- Flashing system image (system / 3072 MiB)..."
ui_print "  This takes 1-2 minutes, please wait..."
set_progress 0.40
"$UNZIP_BIN" -p "$ZIPFILE" images/system.img.gz | "$GZIP_BIN" -dc > "$SYSTEM_DEV" || abort "Failed to flash system.img"
sync

set_progress 1.00
ui_print "Installation complete! Wipe Dalvik/Cache (and Format Data on clean install)."
exit 0
EOB
chmod 755 "$STAGE/META-INF/com/google/android/update-binary"

rm -f "$OUT_ZIP" "$OUT_ZIP.sha256"
(cd "$STAGE" && zip -r -0 "$OUT_ZIP" images/ && zip -r -9 "$OUT_ZIP" META-INF/)
(cd "$(dirname "$OUT_ZIP")" && sha256sum "$(basename "$OUT_ZIP")" > "$(basename "$OUT_ZIP").sha256")
echo "==> Built $OUT_ZIP"
