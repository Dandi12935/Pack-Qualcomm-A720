#!/usr/bin/env bash
# Kemas isi blobs/ menjadi zip AdrenoTools
set -euo pipefail
cd "$(dirname "$0")"
[ -f blobs/vulkan.adreno.so ] || { echo "ERROR: blobs/vulkan.adreno.so belum ada"; exit 1; }
rm -rf out && mkdir -p out/pkg
cp blobs/*.so out/pkg/
cd out/pkg
# libgsl diganti nama agar tidak bentrok dengan libgsl milik sistem
if [ -f libgsl.so ]; then
  mv libgsl.so notgsl.so
  patchelf --set-soname notgsl.so notgsl.so
  for f in *.so; do patchelf --replace-needed libgsl.so notgsl.so "$f"; done
fi
cat > meta.json <<META
{
  "schemaVersion": 1,
  "name": "Qualcomm Adreno 720 (${LABEL:-iQOO Z9})",
  "description": "Driver proprietary Qualcomm, dikemas ulang untuk pemakaian pribadi",
  "author": "custom",
  "packageVersion": "1",
  "vendor": "Qualcomm",
  "driverVersion": "${DRIVER_VERSION:-unknown}",
  "minApi": 29,
  "libraryName": "vulkan.adreno.so"
}
META
zip -9 -q ../qcom-a720.zip ./*
echo "Selesai: out/qcom-a720.zip"
