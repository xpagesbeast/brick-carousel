# Bill of materials — LC-2 carousel

Printed parts (see `cad/README.md` for export/print notes):

| Part | Qty | Material |
|------|-----|----------|
| `base` | 1 | PLA/PETG |
| `platform` | 1 | PLA/PETG |
| `rail` | 12 | PETG/ASA, black |
| `top_cap` | 1 | PLA/PETG |

Hardware:

| Item | Qty | Notes |
|------|-----|-------|
| Steel rod Ø8mm | 1 | stationary spindle, ~75mm; smooth rod or M8 threaded + nut for cap |
| Bearing 608zz (Ø22×8×7mm) | 2 | press-fit into platform + top_cap pockets |
| M3 screws | 6 | cap perimeter holes (optional retention; primary hold is spindle nut) |
| Adhesive rubber feet | 3–4 | under base plate |

Future motorization (provisions already in the model — nothing modeled):

| Item | Qty | Notes |
|------|-----|-------|
| NEMA 17 stepper | 1 | mounts on base ear, 4×M3 at 31mm grid |
| GT2 belt (closed loop) + 20T pulley | 1 | belt runs in platform rim groove |
| Stepper driver (TMC2209 or A4988) | 1 | Raspberry Pi GPIO control |
| Magnet Ø~4mm or flag | 1 | press into platform rim slot |
| Hall / optical sensor | 1 | mounts on base post, homing reference |
