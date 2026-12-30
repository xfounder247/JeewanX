#!/usr/bin/env bash
set -euo pipefail
VERSION="9.6.0"
ROOT="${GRADLE_USER_HOME:-$HOME/.gradle}/jeevanx-gradle"
GRADLE_HOME="$ROOT/gradle-$VERSION"
if [ ! -x "$GRADLE_HOME/bin/gradle" ]; then
  mkdir -p "$ROOT"
  ZIP="$ROOT/gradle-$VERSION-bin.zip"
  echo "Downloading Gradle $VERSION (first run only)..."
  curl -fL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$ZIP"
  unzip -q -o "$ZIP" -d "$ROOT"
fi
exec "$GRADLE_HOME/bin/gradle" "$@"
