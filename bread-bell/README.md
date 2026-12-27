# Parametric Round Artisan Bread Bell (Cloche)

A **100% support-free**, 3D-printable bread bell with a **246 mm ID × 190 mm interior height** (183 mm clear under the central retainer flange), sized for ~230 mm round boules including tall, high-spring white loaves on a **256 × 256 mm** printer (Bambu Lab X1C / P1S / A1 and similar).

| Assembled View | Quarter-Section Cutaway | Exploded View |
| :---: | :---: | :---: |
| ![Assembled Bread Bell](renders/assembly.png) | ![Quarter-Section Cutaway](renders/section.png) | ![Exploded View](renders/exploded.png) |

## Key Features

- **Single-piece 256 × 256 mm fit — even with side handles:** Both the bell (including its two Dutch-oven side handles!) and base fit inside an exact **252.0 × 252.0 mm** square footprint. The two side handles align along the **back-left / front-right 45° diagonal**, staying 100% clear of the Bambu front-left filament-cutter exclusion zone.
- **Tall boule interior:** **246 mm** inner bell diameter (**239 mm** inside the 6.5 mm self-centering spigot) and **190 mm** clear interior height above the airflow ribs (183 mm under the central retainer flange) — clears tall white boules and dramatic sourdough ears effortlessly.
- **Support-free Dutch-oven side handles:** Two 20 mm-deep × 50 mm-wide curved side handles positioned near the bell's vertical balance point. Because `02_bell_dome.3mf` prints **upside-down**, the handles' 45° top shoulders grow outward at an exact 45° overhang (**zero supports**), while the flat finger-pocket undersides and 3 mm hooked grip lips print facing **up**!
- **Easy-clean anti-soggy-crust airflow base:** **3.5 mm** tall **45°-slanted** concentric ribs intersected by **8 primary + 8 staggered outer 45° V-flared radial channels** (16 exits into a 45°-coved perimeter crumb moat). Eliminates 90° flour/crumb-trapping corners so a sponge or cloth wipes the tray clean in seconds while keeping wide airflow beneath the bottom crust.
- **Adjustable twist-vent + stainless-bolt captive knob:**
  - Twists smoothly over a hard-stopped **30° arc** between **OPEN** (dot mark, ~12.7 cm² vent area for crisp crust) and **CLOSED** (dash mark, ≥6° solid overlap per slot for softer crumb).
  - Reinforced with a standard **stainless steel M6 × 30 mm socket-head cap screw + M6 hex nut** (lead-free, zero soldering iron, zero Z-layer pull-out weakness — puts the entire knob/dial/retainer stack in pure compression).
  - The retainer's extended hex drive keys **both** the shutter dial **and** the knob together, and an interlocking **24-tooth radial Hirth face-gear coupling** between the top of `03_vent_dial` and the underside of `05_bell_knob` eliminates rotational backlash when clamped — so daily twisting never walks the M6 screw loose.
  - A **0.30 mm** axial shoulder clearance on the retainer collar prevents binding even when the M6 screw is tightened down, and it unscrews in seconds for hand-washing.
- **100% support-free across all parts:** Every overhang is ≤ 45°, and both internal hex pockets use a 2-layer orthogonal bridge transition (zero mid-air circles, zero cleanup).

| Airflow Base Tray | Upside-Down Bell Dome (Print Orientation) | Plate 3: Vent & Knob Hardware | Knob Underside (24-Tooth Hirth Lock) |
| :---: | :---: | :---: | :---: |
| ![Airflow Base Tray](renders/base_tray.png) | ![Upside-Down Bell Dome](renders/bell_dome_print.png) | ![Hardware Plate](renders/hardware_plate.png) | ![Hirth Coupling Underside](renders/hirth_knob_underside.png) |

## Dependencies (for Editing / Regenerating from `.scad`)

Pre-exported print-ready `.3mf` files in `3mf/` require **no dependencies** — slice and print directly.

To open or customize `bread_bell.scad` in OpenSCAD (or run `scripts/export_3mf.ps1`), install **[BOSL2](https://github.com/BelfrySCAD/BOSL2)** into your OpenSCAD libraries directory:

- **Windows:** `Documents\OpenSCAD\libraries\BOSL2`
- **macOS:** `~/Documents/OpenSCAD/libraries/BOSL2`
- **Linux:** `~/.local/share/OpenSCAD/libraries/BOSL2`

Quick install (Windows PowerShell):

```powershell
git clone --depth 1 https://github.com/BelfrySCAD/BOSL2.git "$HOME\Documents\OpenSCAD\libraries\BOSL2"
```

## Hardware Needed

- **1× M6 × 30 mm stainless steel socket-head cap screw** (ISO 4762 / DIN 912, 304 or 316 stainless)
- **1× M6 stainless steel hex nut** (ISO 4032 / DIN 934)
- *(Optional: `fastener_mode` and `screw_length` can be switched to `m5_nut` or `25`/`35 mm` in OpenSCAD Customizer.)*

## Files

| File | Print Size (mm) | Orientation | Notes |
| --- | --- | --- | --- |
| `bread_bell.scad` | Parametric source | — | Open in OpenSCAD Customizer to tweak height, diameter, handles, or M5/M6 screw size |
| `3mf/01_base_tray.3mf` | 252.0 × 252.0 × 16.5 | Flat bottom on bed | 45°-slanted easy-clean airflow ribs (16 moat exits), coved crumb moat, 45° lift under-bevel |
| `3mf/02_bell_dome.3mf` | 252.0 × 252.0 × 191.1 | **Upside-down** (crown on bed) | Pre-oriented with 45°-diagonal handles clear of front-left cutter zone |
| `3mf/03_vent_dial.3mf` | 94.2 × 91.3 × 4.7 | Flat bottom on bed | 6-slot shutter disc with knurled rim, pointer & 24-tooth Hirth lock ring |
| `3mf/04_vent_retainer.3mf` | 43.0 × 43.0 × 16.5 | Flat flange on bed | Flush M6 hex nut pocket, journal collar, stop pin, extended hex drive |
| `3mf/05_bell_knob.3mf` | 47.9 × 47.9 × 27.7 | Flat base on bed | Fluted knob with hex recess, matching 24-tooth Hirth grooves & top M6 counterbore |
| `3mf/06_hardware_plate.3mf` | 147.6 × 127.6 × 27.7 | Flat on bed | Combined Plate 3 (`03_vent_dial` + `04_vent_retainer` + `05_bell_knob`) |
| `scripts/export_3mf.ps1` | Build script | — | Regenerates all `.3mf` files via OpenSCAD CLI (`powershell -ExecutionPolicy Bypass -File scripts/export_3mf.ps1`) |

## Recommended Print Settings

- **Material:** Food-contact certified **PETG** (recommended for warmer hand-washing & toughness) or **PLA** (matte ceramic cream/white for the bell & base + terracotta/wood-tone accent for the vent dial & knob looks great!).
- **Layer height:** `0.20 mm`.
- **Walls / Perimeters:** `3–4 walls` (0.4 mm nozzle) so the 3.0 mm bell shell and side handles print solid and stiff.
- **Infill:** `15–20% Gyroid` (`25–30%` on Plate 3 knob & retainer for rock-solid screw clamping).
- **Supports:** **None (disabled)** on all plates — including the side handles!
- **Brim:** None needed (base has a 242 mm footprint; upside-down bell has a 196 mm flat crown). If printing PETG on a cool plate, a light 3 mm outer brim prevents edge lift.
- **Suggested Plate Layout (256 × 256 mm):**
  - **Plate 1:** `3mf/02_bell_dome.3mf` (~560–620 g)
  - **Plate 2:** `3mf/01_base_tray.3mf` (~200–240 g)
  - **Plate 3:** `3mf/06_hardware_plate.3mf` (~55 g)

## Assembly & Care

1. Press the **M6 stainless hex nut** into the flush hex pocket on the underside of `04_vent_retainer`.
2. Insert `04_vent_retainer` up through the inside ceiling of `02_bell_dome` so the stop pin drops into the 30° arcuate slot.
3. Drop `03_vent_dial` onto the hex boss on top of the bell (any of the 6 hex positions aligns identically, with the pointer tab pointing to the OPEN dot at 0° and the CLOSED dash at 30°).
4. Seat `05_bell_knob` over the top of the hex boss so **both** the bottom hex recess **and** the 24-tooth radial Hirth face-gear teeth interlock cleanly with `03_vent_dial`.
5. Drop the **M6 × 30 mm stainless screw** into the top of `05_bell_knob` and tighten firmly with a 5 mm hex key. The vent dial will still twist smoothly across its 30° arc thanks to the retainer collar's 0.30 mm axial clearance.
6. **Care:** Unscrew to hand-wash with warm soapy water (avoid hot dishwashers for PLA).
