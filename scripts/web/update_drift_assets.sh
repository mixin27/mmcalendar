#!/usr/bin/env bash
# Keeps the web app's drift_worker.js and sqlite3.wasm in step with the drift
# and sqlite3 versions in pubspec.lock. The web build serves these two files
# as they are, so after a drift or sqlite3 upgrade they must be replaced too:
# an old sqlite3.wasm can't be loaded by a newer sqlite3 package.
#
#   ./scripts/web/update_drift_assets.sh          download the matching files
#   ./scripts/web/update_drift_assets.sh --check  fail if they're out of date
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
WEB_DIR="$ROOT_DIR/apps/myanmar_calendar/web"
LOCK_FILE="$WEB_DIR/drift_assets.lock"

locked_version() {
  awk -v pkg="  $1:" '
    $0 == pkg { found = 1; next }
    found && /^    version:/ { gsub(/[" ]/, "", $2); print $2; exit }
    found && /^  [^ ]/ { exit }
  ' "$ROOT_DIR/pubspec.lock"
}

DRIFT_VERSION="$(locked_version drift)"
SQLITE3_VERSION="$(locked_version sqlite3)"
if [[ -z "$DRIFT_VERSION" || -z "$SQLITE3_VERSION" ]]; then
  echo "Couldn't read the drift and sqlite3 versions from pubspec.lock." >&2
  exit 1
fi

expected="drift=$DRIFT_VERSION
sqlite3=$SQLITE3_VERSION"

if [[ "${1:-}" == "--check" ]]; then
  if [[ "$(cat "$LOCK_FILE" 2>/dev/null)" != "$expected" ]]; then
    echo "apps/myanmar_calendar/web/drift_worker.js and sqlite3.wasm don't match" >&2
    echo "pubspec.lock (drift $DRIFT_VERSION, sqlite3 $SQLITE3_VERSION)." >&2
    echo "Run ./scripts/web/update_drift_assets.sh and commit the result." >&2
    exit 1
  fi
  echo "Web drift assets match drift $DRIFT_VERSION and sqlite3 $SQLITE3_VERSION."
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL -o "$tmp/drift_worker.js" \
  "https://github.com/simolus3/drift/releases/download/drift-$DRIFT_VERSION/drift_worker.js"
curl -fsSL -o "$tmp/sqlite3.wasm" \
  "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-$SQLITE3_VERSION/sqlite3.wasm"

# A wasm module starts with "\0asm".
if [[ "$(head -c 4 "$tmp/sqlite3.wasm" | od -An -tx1 | tr -d ' \n')" != "0061736d" ]]; then
  echo "The downloaded sqlite3.wasm isn't a wasm file." >&2
  exit 1
fi

mv "$tmp/drift_worker.js" "$WEB_DIR/drift_worker.js"
mv "$tmp/sqlite3.wasm" "$WEB_DIR/sqlite3.wasm"
printf '%s\n' "$expected" > "$LOCK_FILE"
echo "Updated drift_worker.js (drift $DRIFT_VERSION) and sqlite3.wasm (sqlite3 $SQLITE3_VERSION)."
