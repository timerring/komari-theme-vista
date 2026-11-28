#!/usr/bin/env bash
# Build the installable theme zip: komari-theme-vista-v<version>.zip (komari-theme.json at the zip root).
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION=$(python3 -c "import json;print(json.load(open('komari-theme.json'))['version'])")
OUT="komari-theme-vista-v${VERSION}.zip"
rm -f "$OUT"
zip -qr "$OUT" komari-theme.json preview.png dist LICENSE THIRD_PARTY_NOTICES.md -x '*.DS_Store'
echo "$OUT"
