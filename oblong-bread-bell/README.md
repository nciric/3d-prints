# Parametric Oblong Artisan Bread Bell (Cloche)

A **100% support-free**, 2-piece interlocking oblong bread bell with **304 × 194 mm ID × 170 mm interior height**, sized for **~1.45 kg elongated loaves** (such as those proofed in [`elongated-banneton`](../elongated-banneton/)) on a **256 × 256 × 256 mm** printer (Bambu Lab X1C).

Forked from [`bread-bell`](../bread-bell/) with identical Dutch-oven end handles, 45°-slanted easy-clean airflow base ribs, and the M6 × 30 mm stainless-bolt twist-vent + 24-tooth Hirth face-gear knob.

## Key Features
- **2-piece split for 256 × 256 mm beds:** Both the base tray and the upside-down dome split at `X = 0` so each half fits comfortably on an X1C plate without sacrificing loaf length.
- **Mechanical + glued dome seam:** **45° V-tongue & V-groove** (`0.40 mm` clearance) along the walls and crown for zero-stringing horizontal push-fit, reinforced by **2× M4 × 14 mm horizontal clamping lugs** at `Y = ±52 mm` on the inside ceiling and the central **M6 × 30 mm** vent retainer clamp.
- **Base tray seam:** **2× 18 × 8 mm floor dovetails** + 6 mm rim lap (`0.35 mm` clearance), with 45°-slanted concentric airflow ribs, 45° V-channels, and a coved crumb moat.
- **100% support-free:** Dome halves print upside-down; Dutch-oven end handles grow at 45°.

## Hardware Needed
- **1× M6 × 30 mm** stainless steel socket-head cap screw + **1× M6** hex nut (central twist-vent knob)
- **2× M4 × 14 mm** stainless steel screws + **2× M4** hex nuts (horizontal crown clamping lugs)

## Plates (5 total on X1C)
| File | Print Orientation | Notes |
| --- | --- | --- |
| `3mf/01_base_tray_a.3mf` | Flat bottom on bed | Base tray left half (male floor dovetails) |
| `3mf/02_base_tray_b.3mf` | Flat bottom on bed | Base tray right half (female dovetail pockets) |
| `3mf/03_bell_dome_a.3mf` | **Upside-down** (crown on bed) | Dome left half (45° V-tongue + M4 bolt lugs + end handle) |
| `3mf/04_bell_dome_b.3mf` | **Upside-down** (crown on bed) | Dome right half (45° V-groove + M4 nut lugs + end handle) |
| `3mf/05_hardware_plate.3mf` | Flat on bed | Vent dial + captive retainer + Hirth knob |

## Dependencies
`oblong_bread_bell.scad` uses pure standard OpenSCAD (no external library dependencies required).
