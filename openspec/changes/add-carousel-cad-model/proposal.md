# Proposal

## Why

Jira story LC-2 requires a manufacturable 3D model of a rotating LEGO minifig-head storage carousel (72-head capacity) to be printed on a Bambu Lab H2D. No model exists today; the repository currently only contains a Spring Boot skeleton. A parametric, version-controlled CAD source is needed so geometry stays in sync with the physical build and future motorization provisions.

## What Changes

- Add a parametric OpenSCAD model of the carousel under `cad/`, producing printable STL parts: stationary base, rotating bottom platform, divider rails, and top stabilizer cap.
- Add `cad/params.json` as the single source of truth for shared dimensions (12 columns × 6 heads, slot geometry, bearing/spindle sizes) so future control software and the model consume the same constants.
- Add `docs/bom.md` listing off-the-shelf hardware: 8mm steel spindle, 2× 608zz bearings, fasteners, and provision for a NEMA 17 + GT2 belt drive.
- Mechanical provisions for later motorization: GT2 belt groove in the platform rim, NEMA 17 mount boss on the base, and a homing-flag slot + sensor mount point. No motor parts modeled.

## Capabilities

### New Capabilities

- `carousel-model`: Parametric 3D model of the rotating minifig-head storage carousel — geometry, capacity, assembly structure, print-suitability, and motorization provisions.

### Modified Capabilities

<!-- None — no existing specs. -->

## Impact

- **New directories**: `cad/` (OpenSCAD sources + params), `docs/` (BOM). No changes to existing Java sources or `build.gradle`.
- **Toolchain**: OpenSCAD required to render/export STLs; not required for the Gradle build.
- **Downstream**: LC-2 deliverable only. The future control/inventory software (NEMA 17 drive, inventory schema) is explicitly out of scope but informed by `params.json`.
- **Reference**: `.openspec/jira/LC-2.md` is the source story.
