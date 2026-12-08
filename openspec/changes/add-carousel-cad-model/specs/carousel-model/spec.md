# Spec Delta

## Purpose

Parametric 3D-printable model of a rotating LEGO minifig-head storage carousel: an open-rail column cage that spins on bearings around a stationary spindle, sized for a Bambu Lab H2D printer.

## ADDED Requirements

### Requirement: Parametric geometry source

The model SHALL derive all dimensions from a single shared parameter source so that column count, stack depth, and hardware sizes can be changed in one place and the model regenerates consistently.

#### Scenario: Regenerate with different capacity

- **WHEN** the column count or heads-per-column parameters are changed in the parameter source
- **THEN** all part geometry regenerates with no manual edits to model code

#### Scenario: Parameter source readable by downstream software

- **WHEN** the future control application needs carousel constants
- **THEN** the same parameter values are available in a machine-readable format (JSON)

### Requirement: Storage capacity and layout

The model SHALL provide 12 evenly spaced vertical storage columns arranged radially, each holding 6 stacked minifig heads, for a total capacity of 72 heads.

#### Scenario: Column spacing

- **WHEN** the assembled model is viewed from above
- **THEN** 12 storage columns are arranged at uniform 30° angular spacing around the spindle axis

#### Scenario: Per-column depth

- **WHEN** 6 minifig heads (~10mm diameter, ~9mm tall each) are dropped into one column
- **THEN** all 6 stack vertically within the column without overlapping the column above the top cap

### Requirement: Visible retention slots

Each storage column SHALL present a vertical slot on its outward face spanning the full column height and approximately 60% of the cell width, so stacked heads' faces are visible while the slot remains narrower than a head diameter and heads cannot exit radially.

#### Scenario: Face visibility

- **WHEN** a column is fully loaded and viewed straight-on from outside the carousel
- **THEN** the faces of all stacked heads are visible through the open slot

#### Scenario: Radial retention

- **WHEN** the carousel is rotated by hand
- **THEN** heads cannot pass through the slot because the slot width is less than a head's diameter

### Requirement: Rotating assembly on stationary spindle

The rotating assembly (bottom platform, divider rails, top cap) SHALL rotate together on bearings around a stationary central steel spindle retained by the base.

#### Scenario: Manual rotation

- **WHEN** a user spins the drum by hand
- **THEN** the drum rotates smoothly on bearing support around the fixed spindle without wobble at the top cap

### Requirement: Removable top cap for loading

The top cap SHALL be a separately fastened part whose removal exposes the top of every column so heads can be dropped in or lifted out from the top.

#### Scenario: Top-load a head

- **WHEN** the top cap is removed
- **THEN** a minifig head can be dropped vertically into any column, landing on top of that column's existing stack

### Requirement: Print-suitable parts for Bambu Lab H2D

Every part SHALL print flat on a Bambu Lab H2D (350×320×325mm volume) without support structures, and divider rails SHALL be separate parts so they can be printed in a contrasting color without multi-material hardware.

#### Scenario: Support-free slicing

- **WHEN** each exported STL is sliced with default support settings disabled
- **THEN** no part requires support material for its intended print orientation

#### Scenario: Single-part dimensions

- **WHEN** the largest part (base or platform) is exported
- **THEN** it fits within a 350×320mm footprint with margin for skirt/brim

### Requirement: Motorization provisions

The model SHALL include physical provisions for future NEMA 17 stepper drive — a GT2 belt groove in the platform rim, a motor mounting provision on the base, and a homing-flag slot — without modeling the motor or belt themselves.

#### Scenario: Belt drive interface

- **WHEN** the platform STL is inspected at its rim
- **THEN** a continuous GT2-compatible belt groove is present around the perimeter

#### Scenario: Motor mount provision

- **WHEN** the base STL is inspected
- **THEN** a NEMA 17 mounting face/boss with clearance for a motor shaft and pulley is present adjacent to the platform rim

#### Scenario: Homing flag provision

- **WHEN** the drum rim and base edge are inspected together
- **THEN** a slot exists in the drum rim for a homing flag/magnet with a corresponding sensor mounting point on the base
