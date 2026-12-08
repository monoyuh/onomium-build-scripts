#!/usr/bin/env bash
set -euo pipefail
# Remove bloat from AOSP/bringup tree. Run from AOSP root after sync.
# Conservative: remove apps/packages we don't ship; keep telephony/core deps.
ROOT="${1:-.}"
cd "$ROOT"

# Remove obvious app dirs if present (local_manifest remove-project handles AOSP ones;
# this catches device/vendor tree additions)
for p in \
  packages/apps/Camera2 packages/apps/Gallery2 packages/apps/Music \
  packages/apps/QuickSearchBox packages/apps/Calendar packages/apps/DeskClock \
  packages/apps/Email packages/apps/Exchange packages/apps/ExactCalculator \
  packages/apps/Browser2 packages/apps/WallpaperPicker2 packages/apps/ThemePicker \
  vendor/*/prebuilt/common/apps/*Gms* vendor/*/prebuilt/common/apps/*gms*; do
  if [ -e "$p" ]; then rm -rf "$p" && echo "removed $p"; fi
done

# Strip GMS/GApps inherit lines from common makefiles
find device vendor -name '*.mk' -type f 2>/dev/null | while read -r f; do
  if grep -qE 'gms|GMS|google|GApps|gapps' "$f" 2>/dev/null; then
    sed -i '/gms\|GMS\|google\|GApps\|gapps\|PixelExperience\|common_full_phone/Id' "$f" || true
  fi
done
echo "bloat strip pass done"
