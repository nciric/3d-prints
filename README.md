# 3D Prints

Personal collection of parametric 3D-printable designs (OpenSCAD source, print-ready `.3mf` plates, and renders), primarily targeting a **256 × 256 × 256 mm** build volume.

## Projects

| Project | Preview | Summary |
| --- | :---: | --- |
| [**bread-bell**](bread-bell/) | <img src="bread-bell/renders/assembly.png" alt="Artisan Round Bread Bell" width="220"> | 100% support-free round artisan bread bell (246 mm ID × 190 mm interior height) with 45°-slanted easy-clean airflow base, adjustable twist vent, M6×30 stainless knob screw + 24-tooth Hirth lock, and 45°-diagonal Dutch-oven side handles. |
| [**cevapcici-extruder**](cevapcici-extruder/) | <img src="cevapcici-extruder/renders/assembly.png" alt="7-Hole Cevapcici Meat Extruder" width="220"> | 100% support-free, easy-clean 7-hole ćevapčići meat extruder (7 × 20 mm holes, 75 mm ID × 42 mm inner height for ~80–84 mm raw ćevapi) with 0.30 mm radial piston seal, exact 0.0 mm flush stop, 45° inner meat funnels, smooth ergonomic fillets, and a 45° thumb/palm grip recess. |
| [**elongated-banneton**](elongated-banneton/) | <img src="elongated-banneton/renders/assembly.png" alt="Elongated Banneton (2-Piece)" width="220"> | 2-piece interlocking elongated proofing basket (280 × 170 × 100 mm ID, ~3.55 L for ~1.45 kg dough) sized for a 31 × 24 cm cloche, with smooth hole-free easy-clean interior, 16 mm rounded bottom corners, and balanced one-handed side-grip flanges. |
| [**m6-bolt-organizer**](m6-bolt-organizer/) | <img src="m6-bolt-organizer/renders/assembly.png" alt="M6 Hex Socket Bolt Organizer Box" width="220"> | 100% support-free 11-compartment organizer box (209 × 132 × 29.8 mm) for the 185-pc M6×8–35 bolt/nut/washer kit, with 45° sliding dovetail translucent PETG lid, finger-scoop bottoms, and dual compartment labels. |
| [**oblong-bread-bell**](oblong-bread-bell/) | <img src="oblong-bread-bell/renders/exploded.png" alt="Oblong Artisan Bread Bell" width="220"> | 100% support-free 2-piece oblong bread bell (304 × 194 mm ID × 170 mm height) for ~1.45 kg elongated loaves, with 45° easy-clean airflow base, Dutch-oven end handles, 45° V-groove seam + 2× M4 clamping lugs, and M6×30 twist-vent + 24-tooth Hirth knob. |

## Conventions

- **Print format:** Ready-to-slice `.3mf` files are tracked in each project's `3mf/` folder (`.stl` files are excluded via `.gitignore`).
- **Source & Dependencies:** Parametric `.scad` files use **[BOSL2](https://github.com/BelfrySCAD/BOSL2)** (`include <BOSL2/std.scad>`). To edit or regenerate `.3mf` files in OpenSCAD, clone BOSL2 into your OpenSCAD `libraries/BOSL2` folder (see each project's `README.md` for OS paths and build commands).
