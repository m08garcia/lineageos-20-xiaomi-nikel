#!/usr/bin/env python3
"""Patch AOSP Android 13 boot.img header so Xiaomi Redmi Note 4 MTK (nikel) stock lk boots it.
Sets second_addr = 0x40f00000 and clears os_version = 0x00000000.
"""
import struct, sys

if len(sys.argv) != 3:
    print(f"Usage: {sys.argv[0]} <input_boot.img> <output_boot_fixed.img>")
    sys.exit(1)

data = bytearray(open(sys.argv[1], "rb").read())
assert data[:8] == b"ANDROID!", "Input is not an Android boot image"
struct.pack_into("<I", data, 28, 0x40F00000)  # second_addr
struct.pack_into("<I", data, 44, 0x00000000)  # os_version
open(sys.argv[2], "wb").write(data)
print(f"Patched boot header written to {sys.argv[2]} ({len(data)} bytes)")
