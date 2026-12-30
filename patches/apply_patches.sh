#!/usr/bin/env bash
set -euo pipefail

# Usage: ./patches/apply_patches.sh /path/to/lineage-20.0/src
TOP="${1:-$PWD}"
PATCH_ROOT="$(cd "$(dirname "$0")" && pwd)"

apply_dir() {
  local repo_rel="$1"
  local patch_sub="$2"
  local pdir="$PATCH_ROOT/$patch_sub"
  [ -d "$pdir" ] || return 0
  echo "==> Patching $repo_rel"
  for p in "$pdir"/*.patch; do
    [ -f "$p" ] || continue
    echo "    Applying $(basename "$p")"
    if grep -q "^From " "$p" && ! [[ "$(basename "$p")" == 9999-* ]]; then
      git -C "$TOP/$repo_rel" am --3way "$p" || { git -C "$TOP/$repo_rel" am --abort; git -C "$TOP/$repo_rel" apply --3way "$p"; }
    else
      git -C "$TOP/$repo_rel" apply --3way "$p"
    fi
  done
}

apply_dir "bionic" "bionic"
apply_dir "frameworks/av" "frameworks_av"
apply_dir "frameworks/base" "frameworks_base"
apply_dir "hardware/interfaces" "hardware_interfaces"
apply_dir "system/core" "system_core"
apply_dir "vendor/meizu/m95" "vendor_meizu_m95"

# Vendor binary fixes for Android 13 media.swcodec sphal namespace (remove unused DT_NEEDED: libbinder.so)
if command -v patchelf >/dev/null 2>&1; then
  echo "==> Patching libged.so (removing unused libbinder.so dependency)"
  patchelf --remove-needed libbinder.so "$TOP/vendor/meizu/m95/proprietary/vendor/lib/libged.so"
  patchelf --remove-needed libbinder.so "$TOP/vendor/meizu/m95/proprietary/vendor/lib64/libged.so"
else
  echo "WARNING: patchelf not found; run 'patchelf --remove-needed libbinder.so' on vendor/meizu/m95/proprietary/vendor/lib{,64}/libged.so manually."
fi

if [ -f "$PATCH_ROOT/vendor_meizu_m95/libMtkOmxVdecEx.so" ]; then
  cp -f "$PATCH_ROOT/vendor_meizu_m95/libMtkOmxVdecEx.so" "$TOP/vendor/meizu/m95/proprietary/vendor/lib/libMtkOmxVdecEx.so"
fi

echo "==> All patches applied successfully!"
