#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
./gradlew --no-daemon assembleDebug
echo
echo "APK: app/build/outputs/apk/debug/app-debug.apk"
