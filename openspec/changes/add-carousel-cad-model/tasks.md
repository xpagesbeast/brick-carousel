# Tasks

## 1. Parameter pipeline

- [ ] 1.1 Create `cad/params.json` containing all dimensions (columns=12, levels=6, head Ø≈10mm/height≈9mm + clearance, cell width, slot width/pct, rail thickness=3mm, spindle Ø8mm, bearing pocket Ø22.2mm, M3 fastener holes, GT2 groove, NEMA 17 boss offsets) — verify `python3 -c "import json; json.load(open('cad/params.json'))"` parses cleanly
- [ ] 1.2 Write `cad/gen_params.py` (stdlib-only) emitting `cad/params.scad` with a DO-NOT-EDIT header — verify `python3 cad/gen_params.py` produces a `.scad` file containing one variable per JSON key
- [ ] 1.3 Document the regenerate step in `cad/README.md` — verify the documented command runs as written

## 2. Part models

- [ ] 2.1 Implement `cad/platform.scad` module: disc with rail key slots, 608 bearing pocket on underside, GT2 belt groove in rim, homing-flag slot — verify `openscad -o /tmp/platform.stl cad/platform.scad` renders without errors (or exports STL if CLI installed)
- [ ] 2.2 Implement `cad/rail.scad` divider-rail module: flat plate with chamfered slot edge and platform/cap key tabs — verify render without errors
- [ ] 2.3 Implement `cad/top_cap.scad`: polygon plate with 608 bearing pocket, rail key slots, M3 perimeter holes, center spindle access — verify render without errors
- [ ] 2.4 Implement `cad/base.scad`: polygon footed base with spindle socket, NEMA 17 mount boss, homing-sensor mount point — verify render without errors

## 3. Assembly and export

- [ ] 3.1 Implement `cad/assembly.scad` composing all parts in place, with an `explode` parameter for a separated preview — verify render produces the assembled drum with 12 rails at 30° spacing (PNG or interactive preview)
- [ ] 3.2 Write `cad/export_stls.sh` generating `stl/{base,platform,rail,top_cap}.stl` via `openscad -D part=...` — verify script produces 4 STL files when OpenSCAD CLI is available; document the prerequisite in `cad/README.md`

## 4. Documentation

- [ ] 4.1 Write `docs/bom.md` listing hardware: 8mm steel rod, 2× 608zz bearings, M3 screws, and optional future items (NEMA 17, GT2 belt/pulley, magnet + hall sensor) — verify every non-printed part referenced in design.md appears in the BOM
- [ ] 4.2 Update `cad/README.md` with print notes: orientation per part, recommended filament (PETG/ASA for rails), no supports needed — verify each part's stated orientation matches the model's zero-support design

## Workflow follow-up

- Print one rail + a platform slice as a fit check against real minifig heads before the full print run
- Archive the change after the project's review requirements are satisfied
