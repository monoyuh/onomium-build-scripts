#!/usr/bin/env bash
set -euo pipefail
echo "== OnomiumROM envcheck =="
for c in git repo python3 curl rsync ssh; do command -v "$c" >/dev/null && echo "ok $c" || echo "MISS $c"; done
echo "RAM: $(free -h | awk '/Mem:/{print $2}')"
echo "Disk /run/media/mono/G: $(df -h /run/media/mono/G | awk 'NR==2{print $4}') free"
echo "CPU: $(nproc) cores"
