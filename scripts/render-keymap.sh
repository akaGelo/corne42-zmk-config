#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

out_dir="${1:-render}"
keymap="${2:-config/corne.keymap}"

mkdir -p "$out_dir"
yaml="$out_dir/keymap.yaml"
svg="$out_dir/keymap.svg"

uvx --from keymap-drawer keymap parse -c 12 -z "$keymap" -o "$yaml"
uvx --from keymap-drawer keymap draw "$yaml" -o "$svg"

if command -v rsvg-convert >/dev/null 2>&1; then
  rsvg-convert -w 900 "$svg" -o "$out_dir/keymap.png"
  echo "PNG: $out_dir/keymap.png"
fi

echo "SVG: $svg"
