# 3D Prints

Personal collection of parametric 3D-printable designs (OpenSCAD source, print-ready `.3mf` plates, and renders), primarily targeting a **256 × 256 × 256 mm** build volume.

## Projects

| Project | Preview | Summary |
| --- | :---: | --- |
| [**bread-bell**](bread-bell/) | <img src="bread-bell/renders/assembly.png" alt="Artisan Round Bread Bell" width="220"> | 100% support-free round artisan bread bell (246 mm ID × 190 mm interior height) with 45°-slanted easy-clean airflow base, adjustable twist vent, M6×30 stainless knob screw + 24-tooth Hirth lock, and 45°-diagonal Dutch-oven side handles. |
| [**cevapcici-extruder**](cevapcici-extruder/) | <img src="cevapcici-extruder/renders/assembly.png" alt="7-Hole Cevapcici Meat Extruder" width="220"> | 100% support-free, easy-clean 7-hole ćevapčići meat extruder (7 × 20 mm holes, 75 mm ID × 42 mm inner height for ~80–84 mm raw ćevapi) with 0.30 mm radial piston seal, exact 0.0 mm flush stop, 45° inner meat funnels, smooth ergonomic fillets, and a 45° thumb/palm grip recess. |

## Conventions

- **Print format:** Ready-to-slice `.3mf` files are tracked in each project's `3mf/` folder (`.stl` files are excluded via `.gitignore`).
- **Source & Dependencies:** Parametric `.scad` files use **[BOSL2](https://github.com/BelfrySCAD/BOSL2)** (`include <BOSL2/std.scad>`). To edit or regenerate `.3mf` files in OpenSCAD, clone BOSL2 into your OpenSCAD `libraries/BOSL2` folder (see each project's `README.md` for OS paths and build commands).
