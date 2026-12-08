# Carousel CAD model

Parametric OpenSCAD model of the LC-2 LEGO minifig-head storage carousel:
12 columns × 6 stacked heads = 72-head capacity, open rail cage rotating on
608 bearings around a stationary 8mm steel spindle.

## Parameters

`params.json` is the single source of truth for all dimensions — edit it, then
regenerate the OpenSCAD include:

```bash
python3 cad/gen_params.py
```

This rewrites `params.scad` (generated file — do not edit by hand).

## Exporting STLs

Requires the OpenSCAD CLI (`brew install --cask openscad` or download from
openscad.org).

```bash
./cad/export_stls.sh        # writes stl/{base,platform,rail,top_cap}.stl
```

Or export a single part directly — every part file renders standalone:

```bash
openscad -o stl/platform.stl cad/platform.scad
```

Preview the assembled model (with an exploded view):

```bash
openscad cad/assembly.scad
openscad -D explode=40 cad/assembly.scad
```

## Print notes (Bambu Lab H2D)

| Part | Orientation | Supports | Notes |
|------|-------------|----------|-------|
| `base` | flat, plate side down | none | ~Ø122mm + motor ear — fits 350mm bed easily |
| `platform` | flat, disc down | none | bearing pocket faces up in print = underside of drum |
| `rail` ×12 | flat on its side | none | thin plate — print in black; PETG/ASA recommended over PLA (creep) |
| `top_cap` | flat, pocket down | none | dodecagon plate |

- All parts print flat with **zero supports** — this is a design constraint.
- Rails are separate parts specifically so they print in a contrasting color
  without needing AMS.
- Hardware is **not** modeled — see `docs/bom.md` (spindle, 2× 608zz, M3
  screws, optional NEMA 17 / GT2 belt / homing magnet).

## Layout

```
cad/
  params.json      single source of truth (edit this)
  gen_params.py    JSON -> params.scad generator
  params.scad      GENERATED — do not edit
  common.scad      shared derived geometry + rail profile (include, don't edit unless design changes)
  base.scad        stationary footed base + spindle socket + motor/sensor provisions
  platform.scad    rotating disc + core wall + rail slots + belt groove + flag slot
  rail.scad        divider rail with T-head lip (×12)
  top_cap.scad     dodecagon cap + bearing pocket + key grooves + spindle access
  assembly.scad    full assembly preview (explode param) + -D part=... dispatcher
  export_stls.sh   batch STL export
docs/bom.md        hardware bill of materials
```
