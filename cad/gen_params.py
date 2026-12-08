#!/usr/bin/env python3
"""Generate cad/params.scad from cad/params.json.

params.json is the single source of truth for carousel dimensions.
This script emits an OpenSCAD-compatible params.scad so .scad modules can
`include <params.scad>`. Stdlib only; run: python3 cad/gen_params.py
"""

import json
import sys
from pathlib import Path

CAD_DIR = Path(__file__).resolve().parent
SRC = CAD_DIR / "params.json"
OUT = CAD_DIR / "params.scad"

HEADER = """// GENERATED FILE — DO NOT EDIT.
// Source of truth: params.json. Regenerate with: python3 cad/gen_params.py
"""


def to_scad(value):
    """Render a JSON scalar/array as an OpenSCAD literal."""
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (int, float)):
        return repr(value)
    if isinstance(value, str):
        return json.dumps(value)  # JSON string escaping is SCAD-compatible
    if isinstance(value, list):
        return "[" + ", ".join(to_scad(v) for v in value) + "]"
    raise TypeError(f"unsupported type for OpenSCAD: {type(value).__name__}")


def main():
    params = json.loads(SRC.read_text())
    if not isinstance(params, dict):
        sys.exit("params.json must contain a flat JSON object")

    lines = [HEADER]
    for key, value in params.items():
        if not key.isidentifier():
            sys.exit(f"key {key!r} is not a valid OpenSCAD identifier")
        lines.append(f"{key} = {to_scad(value)};")

    OUT.write_text("\n".join(lines) + "\n")
    print(f"wrote {OUT} ({len(params)} variables)")


if __name__ == "__main__":
    main()
