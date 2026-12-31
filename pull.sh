#!/usr/bin/env bash
# Salin driver Vulkan Qualcomm dari HP (USB debugging aktif) ke folder blobs/
set -uo pipefail
cd "$(dirname "$0")" && mkdir -p blobs
adb pull /vendor/lib64/hw/vulkan.adreno.so blobs/ || { echo "GAGAL: driver utama tidak bisa dibaca"; exit 1; }
for f in libgsl.so libllvm-glnext.so libllvm-qgl.so libadreno_utils.so libllvm-qcom.so; do
  adb pull "/vendor/lib64/$f" blobs/ 2>/dev/null || echo "lewati: $f (tidak ada / tidak bisa dibaca)"
done
