#!/usr/bin/env bash
set -euo pipefail
# Apply OnomiumROM patches/overrides to synced AOSP tree.
ROOT="${1:-.}"
ONOMIUM="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

# Ensure Onomium product is discoverable
mkdir -p vendor/onomium
rsync -a --delete "$ONOMIUM/vendor/onomium/" vendor/onomium/
rsync -a --delete "$ONOMIUM/profiles/" vendor/onomium/profiles/

# Patch device tree to avoid Arrow/LOS inheritance leaking in
if [ -f device/xiaomi/ginkgo/arrow_ginkgo.mk ]; then
  echo "Found arrow_ginkgo.mk - Onomium uses onomium_willow.mk product"
fi

# Remove GMS/GApps from device/vendor mk files
find device/xiaomi vendor/xiaomi -name '*.mk' -type f 2>/dev/null | xargs -r sed -i \
  -e '/vendor\/arrow\/config\/common.mk/d' \
  -e '/vendor\/lineage\/config/d' \
  -e '/vendor\/aosp\/config/d' \
  -e '/WITH_GMS/d' \
  -e '/TARGET_INCLUDE_PIXEL_CHARGER/d' \
  -e '/TARGET_BOOT_ANIMATION_RES/d'

# Keep NFC for willow, but don't force MIUI camera blobs unless present
# Onomium is minimal - MIUI camera is optional/bloat for us
sed -i '/vendor\/miuicamera\/config.mk/d' device/xiaomi/ginkgo/device.mk 2>/dev/null || true
sed -i '/GinkgoMiuiCamera/d' device/xiaomi/ginkgo/device.mk 2>/dev/null || true

echo "Onomium patches applied"
