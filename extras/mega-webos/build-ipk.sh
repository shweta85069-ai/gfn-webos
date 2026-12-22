#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
APP_ID=com.shweta85069.mega
OUT_DIR="$ROOT/dist"
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT HUP INT TERM

for tool in ar tar gzip; do
  command -v "$tool" >/dev/null 2>&1 || {
    printf 'Missing required tool: %s\n' "$tool" >&2
    exit 1
  }
done

APP_DIR="$WORK_DIR/data/usr/palm/applications/$APP_ID"
mkdir -p "$APP_DIR" "$WORK_DIR/control"
cp "$ROOT/appinfo.json" "$ROOT/index.html" "$ROOT/icon.png" "$APP_DIR/"
cp "$ROOT/control" "$WORK_DIR/control/control"
printf '2.0\n' > "$WORK_DIR/debian-binary"

tar -C "$WORK_DIR/control" -czf "$WORK_DIR/control.tar.gz" .
tar -C "$WORK_DIR/data" -czf "$WORK_DIR/data.tar.gz" .

mkdir -p "$OUT_DIR"
PACKAGE="$OUT_DIR/${APP_ID}_1.0.0_all.ipk"
(
  cd "$WORK_DIR"
  ar cr "$PACKAGE" debian-binary control.tar.gz data.tar.gz
)

SIZE=$(wc -c < "$PACKAGE" | tr -d ' ')
MAX_SIZE=$((5 * 1024 * 1024))
if [ "$SIZE" -ge "$MAX_SIZE" ]; then
  rm -f "$PACKAGE"
  printf 'Package is %s bytes; must be smaller than 5 MiB.\n' "$SIZE" >&2
  exit 1
fi

printf 'Built %s (%s bytes; limit %s bytes).\n' "$PACKAGE" "$SIZE" "$MAX_SIZE"
