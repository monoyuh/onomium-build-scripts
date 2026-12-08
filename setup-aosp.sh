#!/usr/bin/env bash
set -euo pipefail
# Bootstrap AOSP 11 tree for OnomiumROM. Disk-heavy (~200GB+).
ROOT="${AOSP_ROOT:-$HOME/aosp/onomium-11}"
BRANCH="${AOSP_BRANCH:-android-11.0.0_r48}"
MANIFEST_DIR="$(cd "$(dirname "$0")/.." && pwd)/manifest"

mkdir -p "$ROOT"
cd "$ROOT"
if [ ! -d .repo ]; then
  repo init -u https://android.googlesource.com/platform/manifest -b "$BRANCH" --depth=1
fi
mkdir -p .repo/local_manifests
cp "$MANIFEST_DIR/onomium-willow.xml" .repo/local_manifests/
repo sync -c --no-clone-bundle --no-tags --optimized-fetch -j"${JOBS:-8}"
echo "Synced. Next: fill local manifest device/vendor repos, then build-local.sh"
