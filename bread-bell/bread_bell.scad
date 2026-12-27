// ============================================================================
// Parametric Round Artisan Bread Bell (Cloche) with Adjustable Twist Vent
// Default interior: 246 mm ID x 190 mm height (183 mm under central retainer); fits 256 x 256 mm printers
// 100% support-free, M6x30 stainless screw + captured hex nut + 24-tooth Hirth lock, side handles
// ============================================================================

/* [View / Export Mode] */
// Select part to render or export
part = "assembly"; // ["assembly", "exploded", "section", "bell_dome", "base_tray", "vent_dial", "vent_retainer", "bell_knob", "hardware_plate"]
// Vent opening percentage in assembly/section preview (0 = closed, 100 = open)
vent_open_pct = 100; // [0:5:100]
// Show translucent ghost boule (scaled to interior) in assembly preview
show_ghost_bread = false;

/* [Bread & Printer Envelope (mm)] */
// Nominal outer diameter of both base tray and bell (252 mm fits 256x256 mm beds cleanly)
outer_diameter = 252.0; // [220:2:300]
// Clear interior height above the base airflow ribs (190 mm clears tall high-spring white boules)
interior_height = 190.0; // [150:5:220]
// Bell wall thickness (3.0 mm = strong, rigid, great hoop stiffness)
wall_thickness = 3.0; // [2.4:0.2:4.4]
// Top crown thickness of the bell
crown_thickness = 3.6; // [3.0:0.2:5.0]

/* [Base Tray Dimensions (mm)] */
// Base solid floor thickness
base_floor_t = 4.0;
// Height of airflow / anti-soggy-crust ribs above the base floor
rib_height = 3.5;
// Height of seating shoulder above countertop
seat_z = 10.0;
// Height of centering spigot above seating shoulder
spigot_height = 6.5;
// Radial clearance between bell inner wall and base centering spigot
bell_spigot_clearance = 0.50;

/* [Dome Shoulder Profile (100% <= 45 deg overhang)] */
// Radius of tangent shoulder arc (from vertical wall to 45 deg tangent)
dome_arc_r = 68.0;
// Additional 45 deg chamfer height into flat top crown
dome_bevel_h = 8.0;

/* [Dutch-Oven Side Handles (45 deg diagonal -> fits inside 252x252 mm!)] */
// Enable two sculpted support-free side grip handles
enable_side_handles = true;
// Radial outward projection of each side handle from the bell outer wall
handle_protrusion = 20.0; // [14:1:24]
// Outer width of handle grip bar
handle_outer_width = 50.0; // [40:2:64]
// Height of handle bottom (finger-hook underside) above countertop
handle_bottom_z = 102.0; // [70:2:130]
// Diagonal azimuth angle (-45 deg = front-right / back-left, avoids Bambu front-left cutter zone)
handle_angle_deg = -45.0;

/* [Adjustable Twist-Vent & Stainless-Bolt Knob (mm)] */
// Fastener mode for the captive knob
fastener_mode = "m6_nut"; // ["m6_nut", "m5_nut"]
// Stainless socket-head cap screw length (M6x30 recommended)
screw_length = 30.0; // [25, 30, 35]
// Central journal bore diameter in bell crown
crown_bore_d = 24.0;
// Radial clearance for rotating journal collar
journal_clearance = 0.40;
// Axial running clearance so clamping knob never binds the twist vent
axial_clearance = 0.30;
// Vent slot inner and outer radii
vent_r_in = 23.5;
vent_r_out = 39.5;
// Number of vent slots (6 = 60 deg pitch, matches hex drive symmetry!)
vent_count = 6;
// Angular width of each vent slot in degrees (<= 24 deg guarantees >= 6 deg closed overlap)
vent_slot_deg = 24.0;
// Total twist travel from OPEN (0 deg) to CLOSED (30 deg)
vent_travel_deg = 30.0;
// Outer diameter of twist-vent shutter dial
dial_diameter = 90.0;
// Thickness of twist-vent shutter dial
dial_thickness = 3.2;
// Hex drive across-flats (keys retainer, dial, and knob together with exact 60 deg symmetry)
hex_af = 16.0;
hex_clearance = 0.20;
// Interlocking radial Hirth face-gear teeth between vent_dial and bell_knob (anti-rotation lock!)
// Count must be a multiple of 6 to match hex & 6-slot symmetry (24 = 4 x 6 -> 15 deg pitch)
hirth_teeth_count = 24;
hirth_tooth_h = 1.5;
// Radial margins from the hex bore corners and from the outer knob base rim
hirth_inner_margin = 1.7;
hirth_outer_margin = 1.4;
// Stop-pin orbit radius and pin diameter
stop_orbit_r = 16.0;
stop_pin_d = 3.2;
stop_slot_clearance = 0.30;
// Ergonomic knob dimensions
knob_base_d = 38.0;
knob_waist_d = 30.0;
knob_cap_d = 48.0;
knob_height = 28.0;

/* [Mesh Resolution] */
// Main circular smoothness (96-128 recommended for smooth 3MF exports)
$fn = 96;

// ============================================================================
// Derived Coordinates & Fastener Stack-Up (Assembled frame: z = 0 = counter)
// ============================================================================
R_out = outer_diameter / 2;
R_in = R_out - wall_thickness;

rib_top_z = base_floor_t + rib_height;            // 7.5 mm (bread rests here)
spigot_top_z = seat_z + spigot_height;            // 16.5 mm
spigot_r_out = R_in - bell_spigot_clearance;      // 122.5 mm
spigot_r_in = spigot_r_out - 3.0;                 // 119.5 mm

bell_inner_ceil_z = rib_top_z + interior_height;  // 197.5 mm
bell_top_z = bell_inner_ceil_z + crown_thickness; // 201.1 mm
bell_print_h = bell_top_z - seat_z;               // 191.1 mm

// Fastener geometry (ISO 4762 SHCS + ISO 4032 Hex Nut)
is_m6 = (fastener_mode == "m6_nut");
screw_bore_d = is_m6 ? 6.5 : 5.5;
head_cbore_d = is_m6 ? 11.4 : 9.8;
nut_af = is_m6 ? 10.35 : 8.35;          // Snug capture AF (+0.35 mm over ISO 10.0 / 8.0)
nut_pocket_h = is_m6 ? 5.4 : 4.4;       // ISO nut thickness 5.0 mm (M6) / 4.0 mm (M5)

// Retainer, dial & knob Z-stack (local retainer z = 0 is flat bottom of inner flange)
retainer_flange_t = is_m6 ? 7.0 : 6.0;  // Houses flush hex nut + solid bearing land
stop_slot_r_out = stop_orbit_r + (stop_pin_d / 2 + stop_slot_clearance); // 17.9 mm
retainer_flange_r = min(vent_r_in - 2.0, stop_slot_r_out + 3.6); // 21.5 mm; covers stop slot & clears vents
collar_d = crown_bore_d - 2 * journal_clearance; // 23.2 mm
collar_h = crown_thickness + axial_clearance;    // 3.9 mm

// Hex drive extends through dial (3.2 mm) + 2.4 mm into knob recess so all 3 lock rotationally
knob_hex_engage = 2.4;
knob_hex_recess = knob_hex_engage + 0.4; // 2.8 mm recess so knob clamps solidly onto dial
hex_total_h = dial_thickness + knob_hex_engage; // 5.6 mm

// Derived Hirth face-gear radii (automatically track hex_af, hex_clearance, and knob_base_d)
hex_bore_r_circ = (hex_af + 2 * hex_clearance) / (2 * cos(30)); // ~9.47 mm at hex_af=16
hirth_r_in = hex_bore_r_circ + hirth_inner_margin;              // ~11.17 mm
hirth_r_out = (knob_base_d / 2) - hirth_outer_margin;           // 17.60 mm

// Local Z milestones (measured from flat bottom of vent_retainer = 0)
ret_collar_top_local = retainer_flange_t + collar_h;       // 10.9 mm (dial bottom)
ret_dial_top_local = ret_collar_top_local + dial_thickness;// 14.1 mm (knob bottom)
// Place screw head seat so screw tip stops 0.4 mm recessed inside retainer bottom (100% nut engagement!)
screw_tip_recess = 0.4;
knob_head_seat_local = max(knob_hex_recess + 4.5, (screw_length + screw_tip_recess) - ret_dial_top_local);

// Assembled Z milestones
dial_bot_z = bell_inner_ceil_z + collar_h;        // 201.4 mm (0.3 mm above bell crown)
dial_top_z = dial_bot_z + dial_thickness;         // 204.6 mm
knob_bot_z = dial_top_z;                          // 204.6 mm
knob_top_z = knob_bot_z + knob_height;            // 232.6 mm

// Dome shoulder & handle height bounds (keeps handles safely on straight wall for any interior_height)
dome_arc_z_span = dome_arc_r * sin(45);
z_arc_start = bell_top_z - dome_bevel_h - dome_arc_z_span;
handle_total_h = 3.0 + 9.0 + handle_protrusion;
eff_handle_bottom_z = min(handle_bottom_z, z_arc_start - 3.0 - handle_total_h);

// Twist rotation angle for preview (0 deg = OPEN, 30 deg = CLOSED)
vent_angle = (1 - vent_open_pct / 100) * vent_travel_deg;

// Parametric sanity guards
assert(R_in > spigot_r_out, "bell_spigot_clearance must keep spigot inside bell wall");
assert(retainer_flange_r >= stop_slot_r_out + 1.5, "retainer_flange_r must overlap outer edge of stop slot");
assert(vent_r_in > retainer_flange_r, "Retainer backing flange must clear inner edge of vent slots");
assert(vent_slot_deg <= (360 / vent_count) / 2 - 4, "vent_slot_deg too wide for reliable closed overlap");
assert(eff_handle_bottom_z > seat_z + 28.0, "interior_height too short for side handles above reveal grooves");
assert(hirth_teeth_count % vent_count == 0, "hirth_teeth_count must be a multiple of vent_count (6) for hex symmetry");
assert(hirth_inner_margin >= 1.0 && hirth_outer_margin >= 0.8, "Hirth margins too thin for solid walls");
assert(hirth_r_out - hirth_r_in >= 3.0, "knob_base_d too small for Hirth coupling ring around hex bore");
assert(knob_head_seat_local + (is_m6 ? 6.0 : 5.0) <= knob_height + 0.5, "screw_length too long for knob_height");

// ============================================================================
// Main Dispatcher
// ============================================================================
if (part == "assembly") {
    assembly_view(explode = 0);
} else if (part == "exploded") {
    assembly_view(explode = 1);
} else if (part == "section") {
    section_view();
} else if (part == "bell_dome") {
    // Print orientation: UPSIDE-DOWN (flat top crown on build plate -> 0 supports!)
    // Rotating 180 deg around X flips -45 deg to +45 deg, so an extra +90 deg Z turn keeps
    // both side handles on the (-X,+Y) <-> (+X,-Y) diagonal, clear of the front-left cutter zone.
    rotate([0, 0, 90])
        translate([0, 0, bell_top_z])
            rotate([180, 0, 0])
                bell_dome();
} else if (part == "base_tray") {
    // Print orientation: RIGHT-SIDE-UP (flat bottom on build plate -> 0 supports!)
    base_tray();
} else if (part == "vent_dial") {
    // Print orientation: RIGHT-SIDE-UP (flat bottom on build plate -> 0 supports!)
    vent_dial();
} else if (part == "vent_retainer") {
    // Print orientation: RIGHT-SIDE-UP (flat flange on build plate -> 0 supports!)
    vent_retainer();
} else if (part == "bell_knob") {
    // Print orientation: RIGHT-SIDE-UP (flat base on build plate -> 0 supports!)
    bell_knob();
} else if (part == "hardware_plate") {
    // All 3 small vent/knob parts laid out parametrically on one print plate
    plate_gap = 8.0;
    ret_x = (dial_diameter / 2 + 3.5) + retainer_flange_r + plate_gap;
    knob_y = retainer_flange_r + (knob_cap_d / 2) + 12.5;
    translate([0, 0, 0]) vent_dial();
    translate([ret_x, 0, 0]) vent_retainer();
    translate([ret_x, knob_y, 0]) bell_knob();
}

// ============================================================================
// Assembly & Section Views
// ============================================================================
module assembly_view(explode = 0) {
    color("#D8CBB8")
        base_tray();

    color("#F2ECE1")
        translate([0, 0, explode * 38])
            bell_dome();

    translate([0, 0, explode * 38]) {
        color("#B86B4B")
            translate([0, 0, bell_inner_ceil_z - explode * 30])
                rotate([0, 0, vent_angle])
                    translate([0, 0, -retainer_flange_t])
                        vent_retainer();

        color("#C97B57")
            translate([0, 0, dial_bot_z + explode * 24])
                rotate([0, 0, vent_angle])
                    vent_dial();

        color("#8F4E35")
            translate([0, 0, knob_bot_z + explode * 50])
                rotate([0, 0, vent_angle])
                    bell_knob();
    }

    if (show_ghost_bread) {
        ghost_d = min(230, spigot_r_in * 2 - 9.0);
        ghost_h = min(175, interior_height - retainer_flange_t - 8.0);
        %color("#C48A47", 0.35)
            translate([0, 0, rib_top_z])
                ghost_boule(d = ghost_d, h = ghost_h);
    }
}

module section_view() {
    difference() {
        union() {
            color("#D8CBB8") base_tray();
            color("#F2ECE1") bell_dome();
            color("#B86B4B")
                translate([0, 0, bell_inner_ceil_z])
                    rotate([0, 0, vent_angle])
                        translate([0, 0, -retainer_flange_t])
                            vent_retainer();
            color("#C97B57")
                translate([0, 0, dial_bot_z])
                    rotate([0, 0, vent_angle])
                        vent_dial();
            color("#8F4E35")
                translate([0, 0, knob_bot_z])
                    rotate([0, 0, vent_angle])
                        bell_knob();
        }
        // Quarter-cut (removes front-right quadrant to expose interior + M6 screw stack + side handle!)
        translate([0, -R_out - 40, -10])
            cube([R_out + 40, R_out + 40, knob_top_z + 30]);
    }
}

module ghost_boule(d = 230, h = 175) {
    r = d / 2;
    belly_z = h * 0.30;
    rotate_extrude($fn = 64) {
        polygon(concat(
            [[0, 0], [r * 0.86, 0]],
            [for (i = [0:12])
                let(t = i / 12,
                    rr = r * 0.86 + (r - r * 0.86) * sin(t * 90),
                    zz = belly_z * t)
                [rr, zz]
            ],
            [for (i = [1:24])
                let(a = i * 90 / 24)
                [r * cos(a), belly_z + (h - belly_z) * sin(a)]
            ],
            [[0, h]]
        ));
    }
}

// ============================================================================
// PART 1: Base Tray (Printed right-side-up, 0 supports)
// ============================================================================
module base_tray() {
    moat_cove = 3.5;
    island_top_r = 9.0;
    island_bot_r = island_top_r + rib_height; // Exact 45 deg wall for any rib_height
    rib_crest_half_w = 0.7;
    rib_base_half_w = rib_crest_half_w + rib_height - 0.2; // ~45 deg easy-wipe lower flare (4.0 mm at h=3.5)
    rib_pitch = 19.0;
    r_rib_first = 24.0;
    r_rib_max = spigot_r_in - 16.0; // ~103.5 mm at 252 mm OD -> rings at 24, 43, 62, 81, 100 mm

    union() {
        rotate_extrude(convexity = 6) {
            polygon([
                [0, 0],
                [R_out - 5.0, 0],                   // Flat countertop foot (242 mm dia)
                [R_out, 5.0],                       // 45 deg finger-lift under-bevel
                [R_out, seat_z - 0.8],              // Outer perimeter rim
                [R_out - 0.8, seat_z],              // Subtle matching reveal chamfer
                [spigot_r_out, seat_z],             // Flat bell seating shoulder
                [spigot_r_out, spigot_top_z - 1.5], // Centering spigot outer wall
                [spigot_r_out - 1.5, spigot_top_z], // 45 deg self-centering lead-in chamfer
                [spigot_r_in, spigot_top_z],        // Spigot crest
                [spigot_r_in - 1.8, base_floor_t + moat_cove],     // Tapered upper inner wall
                [spigot_r_in - 1.8 - moat_cove, base_floor_t],     // Smooth 45 deg easy-wipe crumb moat cove
                [0, base_floor_t]                   // Crumb trough floor
            ]);
        }

        // Raised central airflow island (45 deg slanted walls for effortless wipe-down)
        translate([0, 0, base_floor_t - 0.01])
            cylinder(r1 = island_bot_r, r2 = island_top_r, h = rib_height + 0.01);

        // High-airflow concentric anti-soggy-crust ribs with 45 deg easy-clean slanted walls
        // Broken by 8 full-length + 8 outer radial 45 deg V-flared channels (16 exits to moat!)
        r_ch_inner = island_bot_r + 2.5;
        r_ch_outer = r_rib_first + rib_pitch + rib_base_half_w + 5.0; // Midpoint trough between rings 2 & 3
        difference() {
            union() {
                for (r_rib = [r_rib_first : rib_pitch : r_rib_max]) {
                    rotate_extrude(convexity = 4) {
                        polygon([
                            [r_rib - rib_base_half_w, base_floor_t - 0.01],
                            [r_rib + rib_base_half_w, base_floor_t - 0.01],
                            [r_rib + rib_crest_half_w + 0.7, rib_top_z - 0.7],
                            [r_rib + rib_crest_half_w, rib_top_z], // Smooth 1.4 mm rounded crest
                            [r_rib - rib_crest_half_w, rib_top_z],
                            [r_rib - rib_crest_half_w - 0.7, rib_top_z - 0.7]
                        ]);
                    }
                }
            }
            // 8 primary radial 45 deg V-flared airflow channels (center to perimeter moat)
            for (k = [0:7]) {
                rotate([0, 0, k * 45])
                    slanted_radial_channel(r_start = r_ch_inner, r_end = r_rib_max + 8.0, w_bot = 4.0, h = rib_height);
            }
            // 8 secondary outer radial 45 deg V-flared channels (staggered 22.5 deg -> 16 moat exits!)
            for (k = [0:7]) {
                rotate([0, 0, k * 45 + 22.5])
                    slanted_radial_channel(r_start = r_ch_outer, r_end = r_rib_max + 8.0, w_bot = 4.0, h = rib_height);
            }
        }
    }
}

// 45-degree V-flared radial channel cutter (eliminates 90 deg crumb-trapping corners!)
module slanted_radial_channel(r_start, r_end, w_bot, h) {
    len_x = r_end - r_start;
    extra = 0.8;
    // Extrude trapezoidal cross-section along +X from r_start to r_end
    translate([r_start, 0, base_floor_t])
        rotate([90, 0, 90])
            linear_extrude(height = len_x)
                polygon([
                    [-(w_bot / 2), -0.2],
                    [ (w_bot / 2), -0.2],
                    [ (w_bot / 2 + h + extra), h + extra],
                    [-(w_bot / 2 + h + extra), h + extra]
                ]);
}

// ============================================================================
// PART 2: Bell Dome with Integrated Dutch-Oven Side Handles (0 supports upside-down!)
// ============================================================================
module bell_dome() {
    r_arc_center = R_out - dome_arc_r;
    z_arc_center = z_arc_start;

    r_arc_45 = r_arc_center + dome_arc_r * cos(45);
    r_crown_out = r_arc_45 - dome_bevel_h;

    r_in_arc = dome_arc_r - wall_thickness;
    r_in_45 = r_arc_center + r_in_arc * cos(45);
    z_in_45 = z_arc_center + r_in_arc * sin(45);
    dz_in_bevel = bell_inner_ceil_z - z_in_45;
    r_crown_in = r_in_45 - dz_in_bevel;

    arc_steps = 28;
    outer_arc_pts = [
        for (i = [0:arc_steps])
            let(a = i * 45 / arc_steps)
            [r_arc_center + dome_arc_r * cos(a), z_arc_center + dome_arc_r * sin(a)]
    ];
    inner_arc_pts = [
        for (i = [arc_steps:-1:0])
            let(a = i * 45 / arc_steps)
            [r_arc_center + r_in_arc * cos(a), z_arc_center + r_in_arc * sin(a)]
    ];

    // Subtle sculptural horizontal reveal grooves near base (45 deg safe!)
    g1_z = seat_z + 18.0;
    g2_z = seat_z + 25.0;

    bell_profile = concat(
        [
            [R_in + 0.8, seat_z],
            [R_out - 0.8, seat_z],
            [R_out, seat_z + 0.8],
            [R_out, g1_z - 0.6],
            [R_out - 0.5, g1_z],
            [R_out, g1_z + 0.6],
            [R_out, g2_z - 0.6],
            [R_out - 0.5, g2_z],
            [R_out, g2_z + 0.6]
        ],
        outer_arc_pts,
        [
            [r_crown_out, bell_top_z],
            [0, bell_top_z],
            [0, bell_inner_ceil_z],
            [r_crown_in, bell_inner_ceil_z]
        ],
        inner_arc_pts,
        [
            [R_in, seat_z + 1.2]
        ]
    );

    difference() {
        union() {
            rotate_extrude(convexity = 6) {
                polygon(bell_profile);
            }

            // Two sculpted Dutch-oven side handles along the 45 deg diagonal
            // Stay 100% inside the 252x252 mm square footprint & print 100% support-free!
            if (enable_side_handles) {
                for (ang = [handle_angle_deg, handle_angle_deg + 180]) {
                    rotate([0, 0, ang])
                        side_grip_handle();
                }
            }
        }

        // Central journal bore for twist-vent retainer
        translate([0, 0, bell_inner_ceil_z - 1])
            cylinder(d = crown_bore_d, h = crown_thickness + 2);

        // 6 radial sector vent slots
        translate([0, 0, bell_inner_ceil_z - 1])
            vent_slots_2d_extrude(
                r_in = vent_r_in,
                r_out = vent_r_out,
                count = vent_count,
                angle_deg = vent_slot_deg,
                h = crown_thickness + 2
            );

        // 30 deg arcuate rotation stop slot (captures retainer stop pin cleanly)
        translate([0, 0, bell_inner_ceil_z - 1])
            arc_slot(
                r_mid = stop_orbit_r,
                slot_w = stop_pin_d + 2 * stop_slot_clearance,
                a_start = 0,
                a_end = vent_travel_deg,
                h = crown_thickness + 2
            );

        // Subtle recessed OPEN (dot) and CLOSED (dash) indicator marks outside dial rim
        translate([dial_diameter / 2 + 5.0, 0, bell_top_z - 0.6])
            cylinder(d = 3.2, h = 1.0, $fn = 24);
        rotate([0, 0, vent_travel_deg])
            translate([dial_diameter / 2 + 5.0, 0, bell_top_z - 0.6])
                cube([4.0, 1.4, 1.0], center = true);
    }
}

// Sculpted Dutch-oven side handle (extends along +X from bell wall R_out)
// When bell prints upside-down:
//   - Top 45 deg shoulder grows outward & upward at 45 deg -> 0 supports!
//   - Underside finger pocket + 3 mm hooked lip sits on top during print -> 0 supports!
module side_grip_handle() {
    r_inner_anchor = R_out - 2.0;        // 124 mm (buried 2 mm into 3 mm wall)
    r_tip = R_out + handle_protrusion;   // 146 mm
    z_hook = eff_handle_bottom_z;        // 102 mm at default 190 mm interior height
    z_pocket = z_hook + 3.0;             // 105 mm (flat underside finger ledge)
    z_bar_top = z_pocket + 9.0;          // 114 mm (solid 9 mm thick handle bar)
    z_shoulder_top = z_bar_top + handle_protrusion; // 134 mm (exact 45 deg slope!)

    // Dynamic sweep angle guarantees the revolved arc always wraps wider than the rounded plan envelope
    handle_sweep_deg = ceil(2 * atan(((handle_outer_width / 2) + 16) / R_out)) + 6;

    // Span slightly wider than final trimmed shape; intersect with rounded plan-view envelope
    intersection() {
        // Revolved concentric arc following bell curvature centered on +X
        rotate([0, 0, -handle_sweep_deg / 2])
            rotate_extrude(angle = handle_sweep_deg, convexity = 6) {
                polygon([
                    [r_inner_anchor, z_pocket],
                    [r_tip - 8.5, z_pocket],          // Flat underside finger pocket
                    [r_tip - 5.5, z_hook],            // 45 deg inner wall of finger hook lip
                    [r_tip - 2.0, z_hook],            // Rounded finger-hook ridge
                    [r_tip, z_hook + 2.0],            // 45 deg outer edge chamfer
                    [r_tip, z_bar_top],               // Vertical outer grip bar
                    [R_out, z_shoulder_top],          // Exact 45 deg support-free top slope!
                    [r_inner_anchor, z_shoulder_top]
                ]);
            }

        // Smooth rounded-trapezoid plan-view envelope (tapers cleanly back into bell wall)
        // Width tapers from 64 mm at wall to 50 mm at outer grip with R=6 mm rounded corners
        translate([0, 0, z_hook - 2])
            linear_extrude(height = (z_shoulder_top - z_hook) + 4) {
                offset(r = 6.0, $fn = 24)
                    offset(delta = -6.0)
                        polygon([
                            [R_out - 12, -(handle_outer_width / 2 + 12)],
                            [r_tip + 4,  -(handle_outer_width / 2)],
                            [r_tip + 4,   (handle_outer_width / 2)],
                            [R_out - 12,  (handle_outer_width / 2 + 12)]
                        ]);
            }
    }
}

// ============================================================================
// PART 3: Vent Shutter Dial (Printed flat right-side-up, 0 supports)
// ============================================================================
module vent_dial() {
    r_dial = dial_diameter / 2;
    difference() {
        union() {
            rotate_extrude(convexity = 4) {
                polygon([
                    [0, 0],
                    [r_dial, 0],
                    [r_dial, dial_thickness - 0.8],
                    [r_dial - 0.8, dial_thickness],
                    [0, dial_thickness]
                ]);
            }

            // Gentle tactile knurled grip ribs around outer perimeter
            for (k = [0:35]) {
                rotate([0, 0, k * 10])
                    translate([r_dial - 0.2, 0, 0])
                        cylinder(r1 = 0.85, r2 = 0.55, h = dial_thickness - 0.6, $fn = 12);
            }

            // Pointer tab aligned with OPEN (0 deg) so it points to crown ticks
            hull() {
                translate([r_dial - 1.5, 0, 0])
                    cylinder(r1 = 2.4, r2 = 1.8, h = dial_thickness, $fn = 20);
                translate([r_dial + 2.6, 0, 0])
                    cylinder(r1 = 0.9, r2 = 0.6, h = dial_thickness - 0.4, $fn = 16);
            }

            // 24-tooth male radial Hirth face-gear ring (locks knob to dial with zero slip!)
            translate([0, 0, dial_thickness])
                hirth_face_ring(
                    count = hirth_teeth_count,
                    r_in = hirth_r_in,
                    r_out = hirth_r_out,
                    h = hirth_tooth_h,
                    base_frac = 0.82,
                    top_frac = 0.11,
                    z_overlap = 0.15
                );
        }

        // 6 matching sector vent slots
        translate([0, 0, -0.5])
            vent_slots_2d_extrude(
                r_in = vent_r_in,
                r_out = vent_r_out,
                count = vent_count,
                angle_deg = vent_slot_deg,
                h = dial_thickness + 1.0
            );

        // Central hexagonal drive bore (locks rotationally to retainer & knob)
        translate([0, 0, -0.5])
            hex_prism(af = hex_af + 2 * hex_clearance, h = dial_thickness + 1.0);
    }
}

// ============================================================================
// PART 4: Captive Vent Retainer with Flush M6/M5 Hex Nut Pocket (0 supports!)
// ============================================================================
module vent_retainer() {
    z0 = retainer_flange_t;
    z1 = z0 + collar_h;
    z2 = z1 + hex_total_h;

    difference() {
        union() {
            // Inner backing flange (smoothly beveled for easy hand-washing)
            rotate_extrude(convexity = 4) {
                polygon([
                    [0, 0],
                    [retainer_flange_r - 1.6, 0],
                    [retainer_flange_r, 1.6],
                    [retainer_flange_r, z0],
                    [0, z0]
                ]);
            }

            // Circular journal collar (0.3 mm taller than bell crown -> guaranteed non-binding gap!)
            translate([0, 0, z0 - 0.01])
                cylinder(d = collar_d, h = collar_h + 0.01);

            // Rotation stop pin (rides inside bell crown's 30 deg arcuate slot)
            translate([stop_orbit_r, 0, z0 - 0.01])
                cylinder(d1 = stop_pin_d + 0.3, d2 = stop_pin_d - 0.1, h = crown_thickness - 0.4, $fn = 28);

            // Extended hexagonal drive boss (keys BOTH vent_dial AND bell_knob together!)
            translate([0, 0, z1 - 0.01])
                hex_prism(af = hex_af, h = hex_total_h + 0.01);
        }

        // Flush bottom hex nut pocket (captured stainless M6/M5 hex nut!)
        translate([0, 0, -0.05])
            hex_prism(af = nut_af, h = nut_pocket_h + 0.05);

        // Support-free 2-layer orthogonal bridge transition (zero mid-air circles, zero cleanup!)
        sequential_bridge_cutout(
            z_base = nut_pocket_h,
            span_w = nut_af / cos(30) + 0.4,
            hole_d = screw_bore_d,
            layer_h = 0.24
        );

        // Through-bore for stainless M6/M5 screw
        translate([0, 0, nut_pocket_h + 0.44])
            cylinder(d = screw_bore_d, h = z2 - nut_pocket_h + 1.0, $fn = 48);
    }
}

// ============================================================================
// PART 5: Ergonomic Bell Knob with Recessed Top M6/M5 Counterbore (0 supports!)
// ============================================================================
module bell_knob() {
    r_base = knob_base_d / 2;
    r_waist = knob_waist_d / 2;
    r_cap = knob_cap_d / 2;
    z_waist = 10.0;
    z_cap_widest = 21.5;
    z_top = knob_height;

    profile_pts = concat(
        [[0, 0], [r_base - 0.6, 0], [r_base, 0.6]],
        [for (i = [1:12])
            let(t = i / 12,
                zz = 0.6 + t * (z_waist - 0.6),
                rr = r_waist + (r_base - r_waist) * pow(1 - t, 1.8))
            [rr, zz]
        ],
        [for (i = [1:14])
            let(t = i / 14,
                zz = z_waist + t * (z_cap_widest - z_waist),
                s = 0.5 - 0.5 * cos(t * 180),
                rr = r_waist + (r_cap - r_waist) * s)
            [rr, zz]
        ],
        [for (i = [1:14])
            let(a = i * 90 / 14,
                rr = r_cap * cos(a),
                zz = z_cap_widest + (z_top - z_cap_widest) * sin(a))
            [rr, zz]
        ],
        [[0, z_top]]
    );

    knob_hex_af = hex_af + 2 * hex_clearance;

    difference() {
        rotate_extrude(convexity = 6) {
            polygon(profile_pts);
        }

        // Subtle tactile finger-grip scallops around knob cap
        for (k = [0:11]) {
            rotate([0, 0, k * 30])
                translate([r_cap + 2.2, 0, z_cap_widest - 2.0])
                    scale([1, 1, 1.5])
                        sphere(r = 3.0, $fn = 20);
        }

        // Bottom hex key recess (locks knob rotationally to retainer & dial!)
        translate([0, 0, -0.05])
            hex_prism(af = knob_hex_af, h = knob_hex_recess + 0.05);

        // Matching 24-tooth female radial Hirth face-gear grooves (support-free 45 deg V-grooves!)
        // +0.35 mm extra depth and slightly wider flank angle guarantee flank-only clamping with zero binding
        hirth_face_ring(
            count = hirth_teeth_count,
            r_in = hirth_r_in - 0.30,
            r_out = hirth_r_out + 0.30,
            h = hirth_tooth_h + 0.35,
            base_frac = 0.90,
            top_frac = 0.05,
            z_overlap = 0.15
        );

        // Support-free 2-layer orthogonal bridge transition from hex recess into M6/M5 bore
        sequential_bridge_cutout(
            z_base = knob_hex_recess,
            span_w = knob_hex_af / cos(30) + 0.4,
            hole_d = screw_bore_d,
            layer_h = 0.24
        );

        // Central M6/M5 screw clearance bore
        translate([0, 0, knob_hex_recess + 0.44])
            cylinder(d = screw_bore_d, h = z_top + 1.0, $fn = 48);

        // Recessed top counterbore for stainless SHCS head (classic Dutch-oven look, 0 supports!)
        translate([0, 0, knob_head_seat_local])
            cylinder(d = head_cbore_d, h = z_top - knob_head_seat_local + 2.0, $fn = 48);

        // Subtle chamfer around top rim of counterbore so edges feel smooth to fingers
        translate([0, 0, z_top - 1.8])
            cylinder(d1 = head_cbore_d, d2 = head_cbore_d + 2.8, h = 2.4, $fn = 48);
    }
}

// ============================================================================
// Geometry Helpers (Watertight, Zero External Libraries)
// ============================================================================

// Support-free 2-layer sequential bridge cutout (classic Voron/Prusa counterbore trick):
// Converts a wide bottom pocket into a centered circular bore with 100% straight wall-to-wall bridges.
// Uses slight +0.20 mm clearance over hole_d to prevent CGAL tangent-edge degeneracies.
module sequential_bridge_cutout(z_base, span_w, hole_d, layer_h = 0.24) {
    sq_w = hole_d + 0.20;
    // Layer 1: rectangular slot spanning full width in X, sq_w wide in Y
    translate([0, 0, z_base - 0.05])
        linear_extrude(height = layer_h + 0.08)
            square([span_w, sq_w], center = true);
    // Layer 2: centered square sq_w x sq_w so round hole above never prints in mid-air
    translate([0, 0, z_base + layer_h - 0.02])
        linear_extrude(height = layer_h + 0.08)
            square([sq_w, sq_w], center = true);
}

module vent_slots_2d_extrude(r_in, r_out, count, angle_deg, h) {
    linear_extrude(height = h, convexity = 4) {
        for (k = [0:count - 1]) {
            rotate([0, 0, k * (360 / count)])
                sector_slot_2d(r_in, r_out, angle_deg);
        }
    }
}

module sector_slot_2d(r_in, r_out, angle_deg) {
    r_f = 2.0;
    steps = 16;
    a0 = -angle_deg / 2;
    a1 = angle_deg / 2;
    pts = concat(
        [for (i = [0:steps])
            let(a = a0 + (a1 - a0) * i / steps)
            [r_out * cos(a), r_out * sin(a)]
        ],
        [for (i = [steps:-1:0])
            let(a = a0 + (a1 - a0) * i / steps)
            [r_in * cos(a), r_in * sin(a)]
        ]
    );
    offset(r = r_f, $fn = 20)
        offset(delta = -r_f)
            polygon(pts);
}

module arc_slot(r_mid, slot_w, a_start, a_end, h) {
    r_end = slot_w / 2;
    steps = 18;
    linear_extrude(height = h, convexity = 4) {
        union() {
            for (i = [0:steps - 1]) {
                a0 = a_start + (a_end - a_start) * i / steps;
                a1 = a_start + (a_end - a_start) * (i + 1) / steps;
                hull() {
                    translate([r_mid * cos(a0), r_mid * sin(a0)])
                        circle(r = r_end, $fn = 24);
                    translate([r_mid * cos(a1), r_mid * sin(a1)])
                        circle(r = r_end, $fn = 24);
                }
            }
        }
    }
}

module hex_prism(af, h) {
    r_circ = af / (2 * cos(30));
    cylinder(r = r_circ, h = h, $fn = 6);
}

// Radial Hirth face-gear tooth ring (strictly convex 8-vertex wedges -> 100% manifold & support-free)
// Every tooth converges radially toward the rotation axis so tightening the M6 screw locks out rotation.
module hirth_face_ring(count, r_in, r_out, h, base_frac = 0.82, top_frac = 0.11, z_overlap = 0.15) {
    pitch_deg = 360 / count;
    a_base = (pitch_deg * base_frac) / 2;
    a_top = (pitch_deg * top_frac) / 2;

    for (k = [0:count - 1]) {
        rotate([0, 0, k * pitch_deg]) {
            // Convex trapezoidal radial wedge from z = -z_overlap to z = h
            polyhedron(
                points = [
                    // Bottom face (z = -z_overlap)
                    [r_in  * cos(-a_base), r_in  * sin(-a_base), -z_overlap], // 0
                    [r_out * cos(-a_base), r_out * sin(-a_base), -z_overlap], // 1
                    [r_out * cos( a_base), r_out * sin( a_base), -z_overlap], // 2
                    [r_in  * cos( a_base), r_in  * sin( a_base), -z_overlap], // 3
                    // Top crest face (z = h)
                    [r_in  * cos(-a_top),  r_in  * sin(-a_top),  h],          // 4
                    [r_out * cos(-a_top),  r_out * sin(-a_top),  h],          // 5
                    [r_out * cos( a_top),  r_out * sin( a_top),  h],          // 6
                    [r_in  * cos( a_top),  r_in  * sin( a_top),  h]           // 7
                ],
                faces = [
                    [0, 1, 2], [0, 2, 3], // Bottom (normal -Z)
                    [7, 6, 5], [7, 5, 4], // Top    (normal +Z)
                    [0, 4, 5], [0, 5, 1], // -Y flank (triangulated -> strictly planar)
                    [2, 6, 7], [2, 7, 3], // +Y flank (triangulated -> strictly planar)
                    [1, 5, 6], [1, 6, 2], // Outer radial end (+X)
                    [3, 7, 4], [3, 4, 0]  // Inner radial end (-X)
                ],
                convexity = 2
            );
        }
    }
}
