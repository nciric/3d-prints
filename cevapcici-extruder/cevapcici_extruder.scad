// ============================================================================
// Parametric 7-Hole Cevapcici Meat Extruder (Easy-Clean, Zero-Leftover Fit)
// Classic cevapcici target: 7 x 20 mm holes, 75 mm ID x 42 mm inner height
// (~80-84 mm raw length, ~26-28 g each; ~185-195 g total batch per press)
// 100% support-free, tight 0.30 mm radial seal, exact 0.0 mm flush piston stop
// Dependency: BOSL2 (https://github.com/BelfrySCAD/BOSL2)
// ============================================================================

include <BOSL2/std.scad>

/* [View / Export Mode] */
// Select view or print-ready part to render/export
part = "assembly"; // ["assembly", "exploded", "section", "barrel_inside", "piston_bottom", "extruder_barrel", "extruder_piston", "full_plate"]
// Piston travel in assembly/section preview (0 = entry start, 100 = fully seated flush)
press_pct = 100; // [0:5:100]

/* [Cevapcici & Chamber Sizing (mm)] */
// Exit hole diameter (20 mm raw shrinks ~10-15% on the grill to classic ~17-18 mm)
hole_d = 20.0; // [16:0.5:24]
// Inner chamber diameter (75 mm gives equal 3.75 mm webs around all 7 x 20 mm holes)
chamber_id = 75.0; // [64:1:90]
// Usable inner chamber height from open mouth to inner die-plate face (42 mm -> ~84 mm raw cevapcici)
chamber_inner_h = 42.0; // [30:1:60]
// Barrel cylindrical wall thickness (4.0 mm = rigid, zero oval flex under hand press)
wall_t = 4.0; // [3.0:0.2:6.0]
// Die plate total thickness (includes inner meat funnels + straight exit bore + bed relief)
die_plate_t = 6.0; // [4.5:0.5:8.0]

/* [Fit & Zero-Leftover Clearances (mm)] */
// Radial piston-to-barrel clearance per side (0.30 mm = smooth FDM slide, stops meat blow-by)
piston_radial_clearance = 0.30; // [0.20:0.05:0.45]
// Remaining gap between barrel & piston flanges when piston face hits die plate at 0.0 mm
flange_stop_gap = 2.0; // [1.0:0.5:4.0]
// 45-deg inner conical funnel chamfer on each exit hole (guides meat in, cuts flat dead-zone)
inner_funnel_chamfer = 1.5; // [0.0:0.1:2.0]
// Subtle 45-deg chamfer on outer exit holes (prevents first-layer elephant's foot)
outer_hole_chamfer = 0.5; // [0.0:0.1:1.0]
// Smooth circular inner perimeter cove fillet where barrel wall meets die plate (eliminates 90-deg corner trap)
inner_corner_fillet = 1.5; // [0.0:0.1:2.4]
// Internal 45-deg lead-in chamfer at barrel open mouth (self-centers piston on insertion)
mouth_lead_in = 2.5; // [0.0:0.5:4.0]

/* [Flanges & Ergonomics (mm)] */
// Outer diameter of both barrel and piston grip flanges
flange_od = 109.0; // [96:1:124]
// Straight rim height of the barrel flange (above which a 45-deg flare meets the barrel wall)
barrel_flange_rim_t = 4.5; // [3.5:0.5:6.5]
// Smooth concave fillet radius where barrel wall flares into the grip skirt (<= 45 deg, support-free)
barrel_mid_fillet = 8.0; // [2.0:1.0:12.0]
// Smooth convex shoulder fillet where the 45-deg flare meets the barrel flange outer rim
barrel_shoulder_fillet = 2.5; // [1.0:0.5:4.0]
// Thickness of the flat piston base flange
piston_flange_t = 5.0; // [4.0:0.5:8.0]
// Concave root fillet where piston cylinder meets piston flange (<= flange_stop_gap -> zero collision)
piston_root_fillet = 2.0; // [1.0:0.5:3.0]
// Smooth rounded top edge fillet on piston face (clears inner_corner_fillet for 0.0 mm flush stop)
piston_top_fillet = 1.8; // [0.8:0.2:2.6]
// Add 45-deg support-free conical thumb/palm recess on bottom of piston for handheld grip
enable_piston_recess = true;
// Bottom opening diameter of piston thumb/palm recess (44 mm fits two thumbs or heel of palm)
piston_recess_od = 44.0; // [28:2:56]
// Flat bridged apex diameter at top of recess (16 mm bridges cleanly with 0 supports)
piston_recess_top_d = 16.0; // [10:2:22]
// Softened entry lead-in around the thumb recess lip (height mm at ~50 deg overhang; set 0 for pure 45 deg)
piston_recess_lip_h = 1.4; // [0.0:0.2:2.4]

/* [Mesh Resolution] */
$fn = 96;

// ============================================================================
// Derived Dimensions & Compile-Time Invariants
// ============================================================================
R_in = chamber_id / 2;
R_out = R_in + wall_t;
R_flange = flange_od / 2;
flange_radial_w = R_flange - R_out;

hole_r = hole_d / 2;
// Optimal hex-grid ring radius: equalizes center-to-outer, outer-to-outer, and outer-to-wall webs
ring_r = (R_in + hole_r) / 2;
hole_web = ring_r - hole_d;                    // 3.75 mm at default 75 mm ID / 20 mm holes
outer_wall_margin = R_in - (ring_r + hole_r);  // 3.75 mm (identical to hole_web)

barrel_total_h = chamber_inner_h + die_plate_t; // 48.0 mm
flange_flare_h = flange_radial_w;               // Exact 45 deg overhang -> 100% support-free

piston_od = chamber_id - 2 * piston_radial_clearance; // 74.40 mm
piston_r = piston_od / 2;
piston_body_h = chamber_inner_h + flange_stop_gap;    // 44.0 mm
piston_total_h = piston_flange_t + piston_body_h;     // 49.0 mm
piston_recess_bot_r = piston_recess_od / 2;
piston_recess_top_r = piston_recess_top_d / 2;
piston_recess_lip_r = piston_recess_lip_h * 1.19; // ~50 deg overhang (~0.24 mm/layer at 0.20 mm LH)
piston_recess_cone_r = piston_recess_bot_r - piston_recess_lip_r;
piston_recess_depth = enable_piston_recess ? (piston_recess_lip_h + max(0, piston_recess_cone_r - piston_recess_top_r)) : 0;

// Assembled frame: barrel open mouth sits at z = 0; die plate top is at z = barrel_total_h.
// At press_pct = 100: piston top is at z = chamber_inner_h (exact 0.0 mm gap to die plate),
// and piston flange top sits at z = -flange_stop_gap (-2.0 mm below barrel mouth).
piston_seated_base_z = chamber_inner_h - piston_total_h; // -(piston_flange_t + flange_stop_gap)
piston_z_offset = piston_seated_base_z - (1 - press_pct / 100) * (chamber_inner_h - 6.0);

// Compile-time safety checks
assert(hole_web >= 2.0, "hole_d too large for chamber_id: inter-hole web < 2.0 mm");
assert(outer_wall_margin >= 2.0, "Outer holes too close to inner barrel wall");
assert(hole_web - 2 * inner_funnel_chamfer >= 0.5, "inner_funnel_chamfer too wide for inter-hole web");
assert(outer_wall_margin - inner_funnel_chamfer - inner_corner_fillet >= 0.4, "inner_funnel_chamfer + inner_corner_fillet overlaps outer holes and cove fillet");
assert(hole_web - 2 * outer_hole_chamfer >= 0.8, "outer_hole_chamfer too wide for inter-hole bed web");
assert(die_plate_t >= inner_funnel_chamfer + outer_hole_chamfer + 2.5, "die_plate_t too thin for funnels + straight bore");
assert(piston_radial_clearance >= 0.15, "piston_radial_clearance too tight for FDM sliding fit");
assert(flange_stop_gap >= piston_root_fillet, "flange_stop_gap must be >= piston_root_fillet so root fillet never collides");
assert(piston_top_fillet >= inner_corner_fillet + (inner_corner_fillet > 0 ? 0.2 : 0), "piston_top_fillet must exceed inner_corner_fillet by >= 0.2 mm for FDM flush stop");
assert(flange_radial_w >= 6.0, "flange_od too small for comfortable grip flange");
assert(mouth_lead_in >= 0, "mouth_lead_in must be >= 0");
assert(piston_flange_t >= 3.0, "piston_flange_t too thin for 2.0 mm top bullnose + bed chamfer");
assert(barrel_flange_rim_t >= 1.6 + barrel_shoulder_fillet * (sqrt(2) - 1) + 0.2, "barrel_flange_rim_t too thin for rim + shoulder fillets");
assert(barrel_shoulder_fillet + barrel_mid_fillet <= flange_radial_w * (2 + sqrt(2)) - 0.5, "Barrel flare fillets exceed 45-deg flange width");
assert(barrel_total_h - barrel_flange_rim_t - flange_flare_h - 0.8 >= barrel_mid_fillet * (sqrt(2) - 1) + 2.0, "Barrel too short for 45-deg support-free flange flare and mid fillet");
assert(!enable_piston_recess || piston_recess_cone_r >= piston_recess_top_r + 3.0, "piston_recess_od must exceed piston_recess_top_d + lip");
assert(!enable_piston_recess || piston_recess_od <= piston_od - 16.0, "piston_recess_od too wide for piston cylinder wall");
assert(!enable_piston_recess || piston_recess_depth <= piston_total_h - 15.0, "piston_recess_depth too deep for piston height");

// ============================================================================
// Main Dispatcher
// ============================================================================
if (part == "assembly") {
    assembly_view(explode = 0);
} else if (part == "exploded") {
    assembly_view(explode = 1);
} else if (part == "section") {
    section_view();
} else if (part == "barrel_inside") {
    // Showcase view: barrel flipped die-plate-down to show inner 45-deg funnels & lead-in
    color("#F5F2EB") barrel_print_oriented();
} else if (part == "piston_bottom") {
    // Showcase view: piston flipped upside-down to show 45-deg thumb/palm recess
    color("#9EB8CC") up(piston_total_h) xrot(180) extruder_piston();
} else if (part == "extruder_barrel") {
    // Print orientation: UPSIDE-DOWN (7-hole die plate flat on build plate -> 0 supports!)
    barrel_print_oriented();
} else if (part == "extruder_piston") {
    // Print orientation: FLANGE-DOWN (flat base on build plate -> 0 supports!)
    extruder_piston();
} else if (part == "full_plate") {
    // Both parts laid out side-by-side in print orientation (230 x 109 mm at defaults -> fits 256 x 256 mm bed)
    spacing = flange_od + 12.0;
    left(spacing / 2) barrel_print_oriented();
    right(spacing / 2) extruder_piston();
}

// ============================================================================
// Assembly & Section Views (Upright Use Frame: z = 0 is barrel open mouth)
// ============================================================================
module assembly_view(explode = 0) {
    color("#F5F2EB")
        up(explode * 30)
            extruder_barrel();

    color("#9EB8CC")
        up(piston_z_offset - explode * 45)
            extruder_piston();
}

module section_view() {
    // Quarter-cut removes front-right quadrant (+X, -Y) separately per part so
    // the barrel (warm cream) and piston (slate blue) stay visually distinct:
    //  1) Exact 0.0 mm flush contact between piston top and inner die plate
    //  2) Tight 0.30 mm radial seal along the entire cylinder wall
    //  3) 45-deg inner conical funnels feeding into the 7 exit holes
    //  4) 2.0 mm anti-collision gap between barrel & piston flanges
    cut_z = piston_z_offset - 15;
    cut_h = barrel_total_h - piston_z_offset + 40;
    cut_w = R_flange + 20;

    color("#F5F2EB")
        difference() {
            extruder_barrel();
            color("#D9C7AE")
                move([0, -cut_w, cut_z])
                    cuboid([cut_w, cut_w, cut_h], anchor = BOTTOM + LEFT + FRONT);
        }

    color("#9EB8CC")
        difference() {
            up(piston_z_offset)
                extruder_piston();
            color("#5D829E")
                move([0, -cut_w, cut_z])
                    cuboid([cut_w, cut_w, cut_h], anchor = BOTTOM + LEFT + FRONT);
        }
}

module barrel_print_oriented() {
    up(barrel_total_h) xrot(180) extruder_barrel();
}

// ============================================================================
// PART 1: 7-Hole Extruder Barrel (Use Frame: mouth at z = 0, die plate at top)
// ============================================================================
module extruder_barrel() {
    rim_top_z = barrel_flange_rim_t;
    flare_top_z = rim_top_z + flange_flare_h; // Exact 45 deg slope from R_flange -> R_out

    // Smoothly filleted outer silhouette (every curve stays <= 45 deg when printed upside-down!)
    // Top face (z = barrel_total_h) sits flat on build plate with a crisp 0.8 mm bed chamfer.
    outer_raw = [
        [0,             0],
        [R_flange,      0],
        [R_flange,      rim_top_z],
        [R_out,         flare_top_z],
        [R_out,         barrel_total_h - 0.8],
        [R_out - 0.8,   barrel_total_h],
        [0,             barrel_total_h]
    ];
    outer_pts = round_corners(
        outer_raw,
        radius = [0, 1.6, barrel_shoulder_fillet, barrel_mid_fillet, 0, 0, 0],
        closed = true,
        $fn = 64
    );

    // Inner cavity profile with smooth rounded mouth lead-in & inner die-plate cove fillet:
    // (Open mouth & inner cove both print upward with zero overhangs!)
    mouth_fillet = (mouth_lead_in > 0) ? min(2.5, mouth_lead_in * 1.2) : 0;
    inner_raw = (mouth_lead_in > 0) ? [
        [0,                          -0.2],
        [R_in + mouth_lead_in + 0.2, -0.2],
        [R_in,                        mouth_lead_in],
        [R_in,                        chamber_inner_h],
        [0,                           chamber_inner_h]
    ] : [
        [0,    -0.2],
        [R_in, -0.2],
        [R_in,  chamber_inner_h],
        [0,     chamber_inner_h]
    ];
    inner_radii = (mouth_lead_in > 0) ? [0, 0, mouth_fillet, inner_corner_fillet, 0] : [0, 0, inner_corner_fillet, 0];
    inner_pts = round_corners(
        inner_raw,
        radius = inner_radii,
        closed = true,
        $fn = 48
    );

    difference() {
        rotate_extrude(convexity = 6) polygon(outer_pts);
        rotate_extrude(convexity = 4) polygon(inner_pts);

        // 7-hole hex grid: 1 center + 6 at 60-deg intervals on ring_r
        die_hole_cutter();
        zrot_copies(n = 6)
            right(ring_r)
                die_hole_cutter();
    }
}

// Single die-plate hole cutter (unified rotate_extrude -> zero coincident boolean seams)
module die_hole_cutter() {
    z_in = chamber_inner_h;
    z_out = barrel_total_h;
    os = 0.2; // Boolean overshoot past inner & outer die faces

    inner_pts = (inner_funnel_chamfer > 0) ? [
        [hole_r + inner_funnel_chamfer + os, z_in - os],
        [hole_r,                             z_in + inner_funnel_chamfer]
    ] : [
        [hole_r, z_in - os]
    ];

    outer_pts = (outer_hole_chamfer > 0) ? [
        [hole_r,                             z_out - outer_hole_chamfer],
        [hole_r + outer_hole_chamfer + os,   z_out + os]
    ] : [
        [hole_r, z_out + os]
    ];

    hole_profile = concat(
        [[0, z_in - os]],
        inner_pts,
        outer_pts,
        [[0, z_out + os]]
    );

    rotate_extrude(convexity = 2) polygon(hole_profile);
}

// ============================================================================
// PART 2: Solid Easy-Clean Extruder Piston (Print Frame: flange base at z = 0)
// ============================================================================
module extruder_piston() {
    z_flange = piston_flange_t;
    z_top = piston_total_h;

    // Smoothly filleted bottom thumb/palm recess + rounded flange & piston top:
    // - Bed-contact outer rim keeps a clean 0.6 mm elephant's-foot chamfer
    // - Thumb recess enters with a softened ~50-deg lip blending into the 45-deg cone wall,
    //   terminating at a crisp anchor ledge (r = 0) so the flat Ø16 mm ceiling bridges cleanly
    // - Flange top, cylinder root, and piston crown all use true circular fillets
    lip_fillet = min(5.0, piston_recess_lip_h * 10.0);
    bottom_raw = enable_piston_recess ? (
        piston_recess_lip_h > 0 ? [
            [0,                    piston_recess_depth],
            [piston_recess_top_r,  piston_recess_depth],
            [piston_recess_cone_r, piston_recess_lip_h],
            [piston_recess_bot_r,  0]
        ] : [
            [0,                    piston_recess_depth],
            [piston_recess_top_r,  piston_recess_depth],
            [piston_recess_bot_r,  0]
        ]
    ) : [
        [0, 0]
    ];

    bottom_radii = enable_piston_recess ? (
        piston_recess_lip_h > 0 ? [0, 0, lip_fillet, 0] : [0, 0, 0]
    ) : [0];

    piston_raw = concat(
        bottom_raw,
        [
            [R_flange - 0.6, 0],
            [R_flange,       0.6],
            [R_flange,       z_flange],
            [piston_r,       z_flange],
            [piston_r,       z_top],
            [0,              z_top]
        ]
    );

    piston_radii = concat(
        bottom_radii,
        [0, 0, 2.0, piston_root_fillet, piston_top_fillet, 0]
    );

    piston_pts = round_corners(
        piston_raw,
        radius = piston_radii,
        closed = true,
        $fn = 64
    );

    rotate_extrude(convexity = 4) polygon(piston_pts);
}
