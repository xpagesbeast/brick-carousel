#!/usr/bin/env bash
# Export all printable parts to stl/. Requires the OpenSCAD CLI.
set -euo pipefail
cd "$(dirname "$0")"

command -v openscad >/dev/null 2>&1 || {
  echo "openscad CLI not found — install it first (brew install --cask openscad)" >&2
  exit 1
}

mkdir -p ../stl
for part in base platform rail top_cap; do
  echo "exporting ${part}.stl"
  openscad -o "../stl/${part}.stl" -D "part=\"${part}\"" assembly.scad
done
echo "done: $(ls ../stl/*.stl | wc -l | tr -d ' ') STL files in stl/"
