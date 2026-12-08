#!/usr/bin/env bash
set -euo pipefail
# Local AOSP 11 build helper for OnomiumROM (willow/ginkgo).
# Expects a synced AOSP tree with Onomium local manifests.
# Usage: scripts/build-local.sh [willow|ginkgo] [userdebug|eng|user]

DEVICE="${1:-willow}"
VARIANT="${2:-userdebug}"
ROOT="${AOSP_ROOT:-$HOME/aosp/onomium-11}"
JOBS="${JOBS:-$(nproc)}"

echo "== OnomiumROM local build =="
echo "AOSP_ROOT=$ROOT DEVICE=$DEVICE VARIANT=$VARIANT JOBS=$JOBS"
[ -d "$ROOT" ] || { echo "Missing AOSP root. Sync first."; exit 1; }

cd "$ROOT"
# shellcheck disable=SC1091
source build/envsetup.sh
lunch "onomium_${DEVICE}-${VARIANT}" || lunch "aosp_${DEVICE}-${VARIANT}"
mka bacon -j"$JOBS"
