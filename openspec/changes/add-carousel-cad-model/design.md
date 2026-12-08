# Design

## Context

Repo is a Spring Boot skeleton; no CAD assets exist. LC-2 (see `.openspec/jira/LC-2.md` and proposal.md) asks for a printable model of a 72-head minifig carousel. Reference image shows an **open rail cage** — full-height vertical slots between black divider rails, a bolted top plate, and a wider footed base — not a walled drum. Target printer: Bambu Lab H2D (350×320×325mm, dual nozzle + AMS). Minifig head ≈ Ø10mm × 9mm tall, faces printed on the cylinder.

## Goals / Non-Goals

**Goals:**
- Single OpenSCAD source producing per-part STLs: `base`, `platform`, `divider rail` (×12), `top cap`
- All geometry parameterized from `cad/params.json`
- Every part prints flat without supports; rails printable separately for color
- Physical provisions only (groove, boss, flag slot) for NEMA 17 + belt + homing

**Non-Goals:**
- No motor, belt, bearing, or spindle parts modeled — pockets/provisions only
- No control software, inventory schema, or Pi code (follow-on change)
- No slicing profiles or print settings (H2D defaults assumed)

## Decisions

### OpenSCAD over GUI CAD

Text-based, parametric, git-diffable — and constants (`COLUMNS=12`, `LEVELS=6`) live next to the Java constants the control app will use. Alternatives (Fusion 360, FreeCAD) produce binary/opaque files and don't fit a code repo.

**Flow:** `cad/params.json` is the human-edited source of truth → `cad/gen_params.py` (stdlib-only Python) emits `cad/params.scad` → all `.scad` modules `include <params.scad>`. OpenSCAD can't read JSON natively, so JSON→SCAD generation keeps one source without drift. The same JSON is what the future Java app reads.

### Split-part cage over monolithic drum

```
   ┌─ top cap (plate, bolted to rail tops, bearing pocket + center cap)
   ├─ 12× divider rails (flat plates, print in black)
   ├─ platform (disc: bearing pocket, rail slots, GT2 groove in rim,
   │           homing-flag slot)
   └─ base (polygon foot: spindle socket, NEMA 17 boss, sensor mount)
```

Every part prints flat with zero supports. A monolithic drum would need the divider color via AMS anyway; split rails reprint individually if one cracks. Rails key into slots in the platform and top cap — the cap's perimeter screws clamp the cage (matches the reference image).

### Channel geometry

Columns are open channels, not tubes: inner core wall (backs the heads), two radial rails per cell side, full-height outward slot ≈60% of cell width. Retention is purely geometric — slot width (~7mm) < head Ø (~10mm). Slot edges get a small chamfer so heads don't catch on insertion. Loading is top-only (cap off) → LIFO access, which matters for the future inventory schema.

### Spindle and bearings

8mm steel rod, stationary, seated in a base socket (epoxy or clamp screw). Two 608zz bearings (Ø22×8mm bore): one recessed in the platform underside, one in the top cap. 608zz is the cheapest bearing that fits an 8mm rod; pockets are printed Ø22.2mm for a press fit. Chosen over 625/6800-series: better wobble resistance at ~110mm drum height, near-zero cost.

### GT2 belt groove over printed ring gear

A GT2-profile groove printed in the platform rim drives the whole drum from a NEMA 17 + 20T pulley mounted on the base. Belt grooves print reliably with no post-machining; a printed ring gear would need accurate teeth and a matching pinion. Ratio ≈ drum Ø / pulley Ø ≈ 12:1 → ~200 full steps per column index. Provision is geometry-only: continuous rim groove + motor boss + flag slot.

## Risks / Trade-offs

- **[Slot too wide → heads escape during rotation]** → slot width parameterized, default 60% of cell width and <8mm absolute; verify against printed test rail before full run
- **[Head diameter variance across minifig prints]** → cell width = measured max head Ø + 1.5mm clearance, all in `params.json`; test-print one rail + platform slice first
- **[Tall thin rails (~90mm × ~15mm) may flex/warp]** → rails captured in platform and cap slots, 3mm thickness; ABS/ASA or PETG recommended over PLA for creep resistance
- **[Bearing pocket tolerance varies by filament]** → pocket Ø parameterized (default Ø22.2mm), one calibration print of the pocket before committing
- **[params.json ↔ params.scad drift if someone edits the .scad]** → generated file carries a DO-NOT-EDIT header; regeneration is one command and is listed as a task check

## Open Questions

- Fastener choice for cap-to-rail joints (M3×8 self-tap vs M3 inserts) — default M3 self-tap, confirm at assembly
- Whether a finger knob/handle on the top cap is wanted for manual rotation — easy add-on later, not blocking geometry
