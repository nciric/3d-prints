# Parametric 7-Hole Ćevapčići Meat Extruder

A **100% support-free**, easy-clean, two-piece 3D-printable meat extruder for classic Balkan ćevapčići (**7 × Ø20 mm holes**, **75 mm ID × 42 mm inner height**, producing **~80–84 mm raw ćevapi**, ~26–28 g each, ~185–195 g total per fill). Fits both parts together on a single **256 × 256 mm** build plate (Bambu Lab X1C / P1S / A1 and similar).

| Assembled View | Quarter-Section Cutaway | Exploded View |
| :---: | :---: | :---: |
| ![Assembled Extruder](renders/assembly.png) | ![Quarter-Section Cutaway](renders/section.png) | ![Exploded View](renders/exploded.png) |

## Key Features

- **Zero-leftover flush piston stroke:** The piston body (`44.0 mm`) is `2.0 mm` taller than the barrel's inner cavity (`42.0 mm`). At full press, the flat piston face makes exact **0.0 mm positive contact** against the underside of the 7-hole die plate while **`2.0 mm` of clearance remains between the two flanges** — preventing premature flange or root-fillet collision (and pinched fingers).
- **Tight 0.30 mm radial seal (no meat blow-by):** `74.40 mm` piston OD inside a `75.00 mm` barrel ID (`0.30 mm` radial clearance per side) eliminates backward meat squeeze-out while sliding smoothly without binding. A `2.5 mm` 45° internal lead-in chamfer at the barrel mouth self-centers the piston on insertion.
- **Optimal 7-hole hex grid + 45° inner meat funnels:** 1 center + 6 outer `Ø20.0 mm` holes on a `23.75 mm` ring radius equalize every inter-hole web and outer wall margin to an exact **`3.75 mm`**. Each hole opens on the inside with a **`1.5 mm` × 45° conical funnel** (boosting open entry area from 50% to 66%), guiding meat cleanly off the bridges while leaving sturdy `0.75 mm` ridges that wipe clean with a sponge or bottle brush.
- **Smooth, wipe-clean ergonomic fillets:** Sweeping `8.0 mm` concave barrel-to-flange flare fillet, `2.5 mm` rounded outer shoulder, `1.5 mm` smooth inner die-plate cove fillet (matched by a `1.8 mm` piston crown fillet), `2.0 mm` piston flange bullnose, and `2.0 mm` concave piston root fillet — zero sharp 90° meat-trapping corners anywhere.
- **45° support-free thumb/palm grip recess:** A **`Ø44 mm` → `Ø16 mm` (13.4 mm deep)** conical recess on the underside of the piston locks two thumbs or the heel of your palm dead-center when pressing handheld, while leaving a **`32.5 mm` wide flat outer ring** so the piston still stands rock-solid on a cutting board for table-press use. (Toggleable via `enable_piston_recess`.)
- **100% support-free printing:** The barrel prints **upside-down** (7-hole die plate flat on the bed) using a **45° flared grip skirt**, and the piston prints **flange-down** as a completely sealed solid-exterior body (no open hollow underside to trap raw meat juices or dishwater).

| Barrel Interior (45° Funnels) | Piston Underside (Thumb/Palm Recess) | Single-Plate Print Layout |
| :---: | :---: | :---: |
| ![Barrel Interior Funnels](renders/barrel_inside.png) | ![Piston Underside Recess](renders/piston_bottom.png) | ![Single-Plate Print Layout](renders/full_plate.png) |

## Dependencies (for Editing / Regenerating from `.scad`)

Pre-exported print-ready `.3mf` files in `3mf/` require **no dependencies** — slice and print directly.

To open or customize `cevapcici_extruder.scad` in OpenSCAD (or run `scripts/export_3mf.ps1`), install **[BOSL2](https://github.com/BelfrySCAD/BOSL2)** into your OpenSCAD libraries directory:

- **Windows:** `Documents\OpenSCAD\libraries\BOSL2`
- **macOS:** `~/Documents/OpenSCAD/libraries/BOSL2`
- **Linux:** `~/.local/share/OpenSCAD/libraries/BOSL2`

Quick install (Windows PowerShell):

```powershell
git clone --depth 1 https://github.com/BelfrySCAD/BOSL2.git "$HOME\Documents\OpenSCAD\libraries\BOSL2"
```

## Files

| File | Print Size (mm) | Orientation | Notes |
| --- | --- | --- | --- |
| `cevapcici_extruder.scad` | Parametric source | — | Open in OpenSCAD Customizer to tune hole diameter, chamber height, clearance (`0.20–0.45 mm`), or thumb recess |
| `3mf/01_extruder_barrel.3mf` | 109.0 × 109.0 × 48.0 | **Upside-down** (die plate on bed) | 7 × Ø20 mm holes, 45° inner meat funnels, 1.5 mm inner cove, 45° flared grip skirt |
| `3mf/02_extruder_piston.3mf` | 109.0 × 109.0 × 49.0 | Flat flange on bed | Ø74.40 mm solid-exterior piston, 2.0 mm root fillet, Ø44 mm 45° thumb/palm recess |
| `3mf/03_full_plate.3mf` | 230.0 × 109.0 × 49.0 | Flat on bed | Combined single-plate print (`01_extruder_barrel` + `02_extruder_piston`) |
| `scripts/export_3mf.ps1` | Build script | — | Regenerates all `.3mf` files via OpenSCAD CLI (`powershell -ExecutionPolicy Bypass -File scripts/export_3mf.ps1`) |

## Recommended Print Settings

- **Material:** Food-contact certified **PETG** (recommended for warmer hand-washing & toughness) or **PLA**.
- **Layer height:** `0.20 mm`.
- **Walls / Perimeters:** `4 walls` (0.4 mm nozzle) + `5 top / 5 bottom layers` so the 4.0 mm barrel wall, die-plate webs, and sealed piston shell print rigid and watertight.
- **Wall order:** **Inner/Outer** (default in Bambu Studio / OrcaSlicer) — keeps the softened `~50°` thumb-recess entry lip crisp in both PLA and PETG. *(If printing a particularly stringy PETG, you can also set `piston_recess_lip_h = 0` in OpenSCAD for a strict 45° cone.)*
- **Infill:** `15–20% Gyroid` (keeps the solid piston light yet rock-solid under heavy pressing).
- **Seam position:** Aligned (back) or Scarf seam to keep the inner bore and piston wall extra smooth.
- **Supports:** **None (disabled)** on all plates.
- **Brim:** None needed (large flat bed contact areas on both parts).

## Usage & Care

1. Lightly dampen the inside of the barrel and piston with cold water or a drop of neutral oil before loading minced meat.
2. Pack seasoned ćevapčići meat into the barrel (roughly **185–195 g** per full chamber).
3. Press smoothly either:
   - **Table-press style:** Set the piston flat on a cutting board and push the barrel's flared flange straight down with both hands; slice the 7 extruded ćevapi flush across the top die face with a knife or bench scraper.
   - **Handheld / syringe style:** Hook fingers around the barrel's flared skirt and press the piston's conical thumb/palm recess until the piston seats dead-flush against the die plate.
4. **Care:** Wash immediately after use with warm soapy water and a soft sponge or bottle brush (avoid hot dishwashers for PLA/PETG; consider food-safe epoxy sealing for long-term raw-meat hygiene).
