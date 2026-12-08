#!/usr/bin/env bash
set -euo pipefail
# Apply an OnomiumROM profile. Intended for device-side / init integration.
# Usage: apply-profile.sh [performance|balanced|battery]
PROFILE="${1:-balanced}"
BASE="$(cd "$(dirname "$0")/.." && pwd)"
CONF="$BASE/profiles/$PROFILE.conf"
[ -f "$CONF" ] || { echo "Unknown profile: $PROFILE"; exit 1; }
# shellcheck source=/dev/null
. "$CONF"
echo "Applying OnomiumROM profile: $PROFILE"
# Actual sysfs writes are device-specific; this script is the source of truth
# for profile values and will be wired into init.rc/vendor init in ROM build.
export PROFILE
