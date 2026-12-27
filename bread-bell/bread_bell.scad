// ============================================================================
// Parametric Round Artisan Bread Bell (Cloche) with Adjustable Twist Vent
// Default interior: 246 mm ID x 190 mm height (183 mm under central retainer); fits 256 x 256 mm printers
// 100% support-free, M6x30 stainless screw + captured hex nut + 24-tooth Hirth lock, side handles
// Dependency: BOSL2 (https://github.com/BelfrySCAD/BOSL2)
// ============================================================================

include <BOSL2/std.scad>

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
base_floor_t = 4.0;
rib_height = 3.5;
seat_z = 10.0;
spigot_height = 6.5;
bell_spigot_clearance = 0.50;

/* [Dome Shoulder Profile (100% <= 45 deg overhang)] */
dome_arc_r = 68.0;
dome_bevel_h = 8.0;

/* [Dutch-Oven Side Handles (45 deg diagonal -> fits inside 252x252 mm!)] */
enable_side_handles = true;
handle_protrusion = 20.0; // [14:1:24]
handle_outer_width = 50.0; // [40:2:64]
handle_bottom_z = 102.0; // [70:2:130]
// -45 deg = front-right / back-left diagonal (avoids Bambu front-left cutter zone)
handle_angle_deg = -45.0;

/* [Adjustable Twist-Vent & Stainless-Bolt Knob (mm)] */
fastener_mode = "m6_nut"; // ["m6_nut", "m5_nut"]
screw_length = 30.0; // [25, 30, 35]
crown_bore_d = 24.0;
journal_clearance = 0.40;
axial_clearance = 0.30;
vent_r_in = 23.5;
vent_r_out = 39.5;
vent_count = 6;
vent_slot_deg = 24.0;
vent_travel_deg = 30.0;
dial_diameter = 90.0;
dial_thickness = 3.2;
hex_af = 16.0;
hex_clearance = 0.20;
// 24-tooth radial Hirth face-gear lock between dial and knob (multiple of 6 for hex symmetry)
hirth_teeth_count = 24;
hirth_tooth_h = 1.5;
hirth_inner_margin = 1.7;
hirth_outer_margin = 1.4;
stop_orbit_r = 16.0;
stop_pin_d = 3.2;
stop_slot_clearance = 0.30;
knob_base_d = 38.0;
knob_waist_d = 30.0;
knob_cap_d = 48.0;
knob_height = 28.0;

/* [Mesh Resolution] */
$fn = 96;

// ============================================================================
// Derived Coordinates & Fastener Stack-Up (Assembled frame: z = 0 = countertop)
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
nut_af = is_m6 ? 10.35 : 8.35;                    // +0.35 mm over ISO 10.0 / 8.0 AF
nut_pocket_h = is_m6 ? 5.4 : 4.4;                 // DIN 934 nut: 5.0 mm (M6) / 4.0 mm (M5)

// Retainer, dial & knob Z-stack (local retainer z = 0 is bottom of inner flange)
retainer_flange_t = is_m6 ? 7.0 : 6.0;
stop_slot_r_out = stop_orbit_r + (stop_pin_d / 2 + stop_slot_clearance);
retainer_flange_r = min(vent_r_in - 2.0, stop_slot_r_out + 3.6);
collar_d = crown_bore_d - 2 * journal_clearance;  // 23.2 mm
collar_h = crown_thickness + axial_clearance;     // 3.9 mm (0.3 mm non-binding gap)

// Extended hex drive locks retainer, dial, and knob rotationally
knob_hex_engage = 2.4;
knob_hex_recess = knob_hex_engage + 0.4;
hex_total_h = dial_thickness + knob_hex_engage;

// Derived Hirth coupling radii (track hex_af, hex_clearance, and knob_base_d)
hex_bore_r_circ = (hex_af + 2 * hex_clearance) / (2 * cos(30));
hirth_r_in = hex_bore_r_circ + hirth_inner_margin;
hirth_r_out = (knob_base_d / 2) - hirth_outer_margin;

// Screw head seat: keeps screw tip 0.4 mm recessed inside retainer bottom (full nut engagement)
ret_dial_top_local = retainer_flange_t + collar_h + dial_thickness;
knob_head_seat_local = max(knob_hex_recess + 4.5, (screw_length + 0.4) - ret_dial_top_local);

// Assembled Z milestones
dial_bot_z = bell_inner_ceil_z + collar_h;
dial_top_z = dial_bot_z + dial_thickness;
knob_bot_z = dial_top_z;
knob_top_z = knob_bot_z + knob_height;

// Dome shoulder & handle bounds (auto-clamps handles onto straight cylinder wall)
z_arc_start = bell_top_z - dome_bevel_h - dome_arc_r * sin(45);
eff_handle_bottom_z = min(handle_bottom_z, z_arc_start - 3.0 - (12.0 + handle_protrusion));
vent_angle = (1 - vent_open_pct / 100) * vent_travel_deg;

// Compile-time parametric invariants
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
    // Print orientation: UPSIDE-DOWN (flat crown on bed -> 0 supports!)
    // +90 deg Z turn after 180 deg X flip keeps handles on the (-X,+Y) <-> (+X,-Y) diagonal.
    zrot(90) up(bell_top_z) xrot(180) bell_dome();
} else if (part == "base_tray") {
    base_tray();
} else if (part == "vent_dial") {
    vent_dial();
} else if (part == "vent_retainer") {
    vent_retainer();
} else if (part == "bell_knob") {
    bell_knob();
} else if (part == "hardware_plate") {
    // All 3 small vent/knob parts laid out parametrically on one print plate
    ret_x = (dial_diameter / 2 + 3.5) + retainer_flange_r + 8.0;
    knob_y = retainer_flange_r + (knob_cap_d / 2) + 12.5;
    vent_dial();
    right(ret_x) vent_retainer();
    move([ret_x, knob_y, 0]) bell_knob();
}

// ============================================================================
// Assembly & Section Views
// ============================================================================
module assembly_view(explode = 0) {
    color("#D8CBB8") base_tray();

    up(explode * 38) {
        color("#F2ECE1") bell_dome();
        zrot(vent_angle) {
            color("#B86B4B") up(bell_inner_ceil_z - retainer_flange_t - explode * 30) vent_retainer();
            color("#C97B57") up(dial_bot_z + explode * 24) vent_dial();
            color("#8F4E35") up(knob_bot_z + explode * 50) bell_knob();
        }
    }

    if (show_ghost_bread) {
        ghost_d = min(230, spigot_r_in * 2 - 9.0);
        ghost_h = min(175, interior_height - retainer_flange_t - 8.0);
        %color("#C48A47", 0.35) up(rib_top_z) ghost_boule(d = ghost_d, h = ghost_h);
    }
}

module section_view() {
    difference() {
        assembly_view(explode = 0);
        // Quarter-cut removes front-right quadrant (+X, -Y) to expose interior + M6 stack
        move([0, -(R_out + 40), -10])
            cuboid([R_out + 40, R_out + 40, knob_top_z + 30], anchor = BOTTOM + LEFT + FRONT);
    }
}

module ghost_boule(d = 230, h = 175) {
    r = d / 2;
    belly_z = h * 0.30;
    rotate_extrude($fn = 64)
        polygon(concat(
            [[0, 0], [r * 0.86, 0]],
            [for (i = [0:12]) let(t = i / 12) [r * (0.86 + 0.14 * sin(t * 90)), belly_z * t]],
            [for (i = [1:24]) let(a = i * 90 / 24) [r * cos(a), belly_z + (h - belly_z) * sin(a)]],
            [[0, h]]
        ));
}

// ============================================================================
// PART 1: Base Tray (45 deg easy-clean airflow ribs & 16 radial moat exits)
// ============================================================================
module base_tray() {
    moat_cove = 3.5;
    island_top_r = 9.0;
    island_bot_r = island_top_r + rib_height;
    rib_crest_half_w = 0.7;
    rib_base_half_w = rib_crest_half_w + rib_height - 0.2;
    rib_pitch = 19.0;
    r_rib_first = 24.0;
    r_rib_max = spigot_r_in - 16.0;

    union() {
        rotate_extrude(convexity = 6)
            polygon([
                [0, 0],
                [R_out - 5.0, 0],                              // Countertop foot
                [R_out, 5.0],                                  // 45 deg finger-lift under-bevel
                [R_out, seat_z - 0.8],
                [R_out - 0.8, seat_z],                         // Matching reveal chamfer
                [spigot_r_out, seat_z],                        // Flat bell seating shoulder
                [spigot_r_out, spigot_top_z - 1.5],
                [spigot_r_out - 1.5, spigot_top_z],            // 45 deg self-centering spigot lead-in
                [spigot_r_in, spigot_top_z],
                [spigot_r_in - 1.8, base_floor_t + moat_cove],
                [spigot_r_in - 1.8 - moat_cove, base_floor_t], // 45 deg easy-wipe crumb moat cove
                [0, base_floor_t]
            ]);

        // Raised central airflow island (45 deg slanted walls)
        up(base_floor_t - 0.01)
            cyl(r1 = island_bot_r, r2 = island_top_r, h = rib_height + 0.01, anchor = BOTTOM);

        // Concentric 45 deg slanted ribs sliced by 8 inner + 8 staggered outer 45 deg V-channels
        r_ch_inner = island_bot_r + 2.5;
        r_ch_outer = r_rib_first + rib_pitch + rib_base_half_w + 5.0;
        difference() {
            union() {
                for (r_rib = [r_rib_first : rib_pitch : r_rib_max])
                    rotate_extrude(convexity = 4)
                        polygon([
                            [r_rib - rib_base_half_w,        base_floor_t - 0.01],
                            [r_rib + rib_base_half_w,        base_floor_t - 0.01],
                            [r_rib + rib_crest_half_w + 0.7, rib_top_z - 0.7],
                            [r_rib + rib_crest_half_w,       rib_top_z],
                            [r_rib - rib_crest_half_w,       rib_top_z],
                            [r_rib - rib_crest_half_w - 0.7, rib_top_z - 0.7]
                        ]);
            }
            zrot_copies(n = 8)
                slanted_radial_channel(r_ch_inner, r_rib_max + 8.0, w_bot = 4.0, h = rib_height);
            zrot(22.5) zrot_copies(n = 8)
                slanted_radial_channel(r_ch_outer, r_rib_max + 8.0, w_bot = 4.0, h = rib_height);
        }
    }
}

module slanted_radial_channel(r_start, r_end, w_bot, h) {
    extra = 0.8;
    ch_h = h + extra + 0.2;
    // xrot(90) maps +Y->+Z and +Z->-Y; zrot(90) then aligns extrusion along +X
    move([r_start, 0, base_floor_t - 0.2])
        zrot(90) xrot(90)
            linear_extrude(r_end - r_start)
                trapezoid(h = ch_h, w1 = w_bot, w2 = w_bot + 2 * ch_h, anchor = BOTTOM);
}

// ============================================================================
// PART 2: Bell Dome with Integrated 45-Deg-Diagonal Dutch-Oven Side Handles
// ============================================================================
module bell_dome() {
    r_arc_center = R_out - dome_arc_r;
    z_arc_center = z_arc_start;
    r_crown_out = r_arc_center + dome_arc_r * cos(45) - dome_bevel_h;

    r_in_arc = dome_arc_r - wall_thickness;
    r_crown_in = (r_arc_center + r_in_arc * cos(45)) - (bell_inner_ceil_z - (z_arc_center + r_in_arc * sin(45)));

    g1_z = seat_z + 18.0;
    g2_z = seat_z + 25.0;

    bell_profile = concat(
        [
            [R_in + 0.8, seat_z], [R_out - 0.8, seat_z], [R_out, seat_z + 0.8],
            [R_out, g1_z - 0.6],  [R_out - 0.5, g1_z],   [R_out, g1_z + 0.6],
            [R_out, g2_z - 0.6],  [R_out - 0.5, g2_z],   [R_out, g2_z + 0.6]
        ],
        arc(r = dome_arc_r, cp = [r_arc_center, z_arc_center], angle = [0, 45], n = 28),
        [[r_crown_out, bell_top_z], [0, bell_top_z], [0, bell_inner_ceil_z], [r_crown_in, bell_inner_ceil_z]],
        arc(r = r_in_arc, cp = [r_arc_center, z_arc_center], angle = [45, 0], n = 28),
        [[R_in, seat_z + 1.2]]
    );

    difference() {
        union() {
            rotate_extrude(convexity = 6) polygon(bell_profile);
            if (enable_side_handles)
                zrot(handle_angle_deg) zrot_copies(n = 2) side_grip_handle();
        }

        // Journal bore, 6 radial vent windows, and 30 deg rotation stop slot
        up(bell_inner_ceil_z - 1) {
            cyl(d = crown_bore_d, h = crown_thickness + 2, anchor = BOTTOM);
            linear_extrude(crown_thickness + 2, convexity = 4) {
                zrot_copies(n = vent_count) sector_slot_2d(vent_r_in, vent_r_out, vent_slot_deg);
                stroke(arc(r = stop_orbit_r, angle = [0, vent_travel_deg], n = 24),
                       width = stop_pin_d + 2 * stop_slot_clearance, endcaps = "round");
            }
        }

        // Recessed OPEN (dot) and CLOSED (dash) crown marks outside dial rim
        up(bell_top_z - 0.6) {
            right(dial_diameter / 2 + 5.0) cyl(d = 3.2, h = 1.0, anchor = BOTTOM, $fn = 24);
            zrot(vent_travel_deg) right(dial_diameter / 2 + 5.0)
                cuboid([4.0, 1.4, 1.0], anchor = BOTTOM);
        }
    }
}

module side_grip_handle() {
    r_inner_anchor = R_out - 2.0;
    r_tip = R_out + handle_protrusion;
    z_hook = eff_handle_bottom_z;
    z_pocket = z_hook + 3.0;
    z_bar_top = z_pocket + 9.0;
    z_shoulder_top = z_bar_top + handle_protrusion;
    handle_sweep_deg = ceil(2 * atan(((handle_outer_width / 2) + 16) / R_out)) + 6;

    // Intersect curved side-profile revolution with rounded top-down trapezoid footprint
    intersection() {
        zrot(-handle_sweep_deg / 2)
            rotate_extrude(angle = handle_sweep_deg, convexity = 6)
                polygon([
                    [r_inner_anchor, z_pocket],
                    [r_tip - 8.5,    z_pocket],       // Flat underside finger pocket (prints up!)
                    [r_tip - 5.5,    z_hook],         // 45 deg finger-hook inner wall
                    [r_tip - 2.0,    z_hook],         // Hooked grip lip
                    [r_tip,          z_hook + 2.0],
                    [r_tip,          z_bar_top],
                    [R_out,          z_shoulder_top], // Exact 45 deg support-free top slope!
                    [r_inner_anchor, z_shoulder_top]
                ]);

        up(z_hook - 2)
            linear_extrude((z_shoulder_top - z_hook) + 4)
                polygon(round_corners([
                    [R_out - 12, -(handle_outer_width / 2 + 12)],
                    [r_tip + 4,  -(handle_outer_width / 2)],
                    [r_tip + 4,   (handle_outer_width / 2)],
                    [R_out - 12,  (handle_outer_width / 2 + 12)]
                ], radius = 6.0, $fn = 24));
    }
}

// ============================================================================
// PART 3: Vent Shutter Dial (6 slots + knurled rim + 24-tooth Hirth lock)
// ============================================================================
module vent_dial() {
    r_dial = dial_diameter / 2;
    difference() {
        union() {
            cyl(d = dial_diameter, h = dial_thickness, chamfer2 = 0.8, anchor = BOTTOM);
            zrot_copies(n = 36)
                right(r_dial - 0.2)
                    cyl(r1 = 0.85, r2 = 0.55, h = dial_thickness - 0.6, anchor = BOTTOM, $fn = 12);
            hull() {
                right(r_dial - 1.5) cyl(r1 = 2.4, r2 = 1.8, h = dial_thickness, anchor = BOTTOM, $fn = 20);
                right(r_dial + 2.6) cyl(r1 = 0.9, r2 = 0.6, h = dial_thickness - 0.4, anchor = BOTTOM, $fn = 16);
            }
            up(dial_thickness)
                hirth_face_ring(hirth_teeth_count, hirth_r_in, hirth_r_out, hirth_tooth_h,
                                base_frac = 0.82, top_frac = 0.11, z_overlap = 0.15);
        }

        down(0.5) linear_extrude(dial_thickness + 1.0, convexity = 4) {
            zrot_copies(n = vent_count) sector_slot_2d(vent_r_in, vent_r_out, vent_slot_deg);
            hexagon(id = hex_af + 2 * hex_clearance);
        }
    }
}

// ============================================================================
// PART 4: Captive Vent Retainer (Flush M6/M5 hex nut pocket + BOSL2 attach chain)
// ============================================================================
module vent_retainer() {
    total_h = retainer_flange_t + collar_h + hex_total_h;
    difference() {
        cyl(r = retainer_flange_r, h = retainer_flange_t, chamfer1 = 1.6, anchor = BOTTOM) {
            // Circular journal collar (exact collar_h proud of flange -> 0.30 mm non-binding gap)
            attach(TOP, BOTTOM, overlap = 0.01)
                cyl(d = collar_d, h = collar_h + 0.01)
                    // Extended hex drive boss (keys both vent_dial and bell_knob)
                    position(TOP) down(0.01)
                        linear_extrude(hex_total_h + 0.01) hexagon(id = hex_af);
            // Rotation stop pin (rides inside bell crown's 30 deg arcuate slot)
            position(TOP) down(0.01) right(stop_orbit_r)
                cyl(d1 = stop_pin_d + 0.3, d2 = stop_pin_d - 0.1, h = crown_thickness - 0.4, anchor = BOTTOM, $fn = 28);
        }

        down(0.05) linear_extrude(nut_pocket_h + 0.05) hexagon(id = nut_af);
        sequential_bridge_cutout(nut_pocket_h, nut_af / cos(30) + 0.4, screw_bore_d);
        up(nut_pocket_h + 0.44) cyl(d = screw_bore_d, h = total_h, anchor = BOTTOM, $fn = 48);
    }
}

// ============================================================================
// PART 5: Ergonomic Bell Knob (Hirth lock grooves + recessed M6/M5 counterbore)
// ============================================================================
module bell_knob() {
    r_base = knob_base_d / 2;
    r_waist = knob_waist_d / 2;
    r_cap = knob_cap_d / 2;
    z_waist = 10.0;
    z_cap_widest = 21.5;
    knob_hex_af = hex_af + 2 * hex_clearance;

    profile_pts = concat(
        [[0, 0], [r_base - 0.6, 0], [r_base, 0.6]],
        [for (i = [1:12]) let(t = i / 12) [r_waist + (r_base - r_waist) * pow(1 - t, 1.8), 0.6 + t * (z_waist - 0.6)]],
        [for (i = [1:14]) let(t = i / 14) [r_waist + (r_cap - r_waist) * (0.5 - 0.5 * cos(t * 180)), z_waist + t * (z_cap_widest - z_waist)]],
        [for (i = [1:14]) let(a = i * 90 / 14) [r_cap * cos(a), z_cap_widest + (knob_height - z_cap_widest) * sin(a)]],
        [[0, knob_height]]
    );

    difference() {
        rotate_extrude(convexity = 6) polygon(profile_pts);

        // Tactile finger-grip scallops around cap
        zrot_copies(n = 12)
            move([r_cap + 2.2, 0, z_cap_widest - 2.0])
                scale([1, 1, 1.5]) sphere(r = 3.0, $fn = 20);

        // Bottom hex key recess + matching 24-tooth female Hirth V-grooves
        down(0.05) linear_extrude(knob_hex_recess + 0.05) hexagon(id = knob_hex_af);
        hirth_face_ring(hirth_teeth_count, hirth_r_in - 0.30, hirth_r_out + 0.30, hirth_tooth_h + 0.35,
                        base_frac = 0.90, top_frac = 0.05, z_overlap = 0.15);

        // Support-free sequential bridge + M6/M5 clearance bore + top SHCS counterbore
        sequential_bridge_cutout(knob_hex_recess, knob_hex_af / cos(30) + 0.4, screw_bore_d);
        up(knob_hex_recess + 0.44) cyl(d = screw_bore_d, h = knob_height + 1.0, anchor = BOTTOM, $fn = 48);
        up(knob_head_seat_local) cyl(d = head_cbore_d, h = knob_height - knob_head_seat_local + 2.0, anchor = BOTTOM, $fn = 48);
        up(knob_height - 1.8) cyl(d1 = head_cbore_d, d2 = head_cbore_d + 2.8, h = 2.4, anchor = BOTTOM, $fn = 48);
    }
}

// ============================================================================
// Geometry Helpers
// ============================================================================

// Support-free 2-layer orthogonal bridge transition (Voron/Prusa counterbore trick)
module sequential_bridge_cutout(z_base, span_w, hole_d, layer_h = 0.24) {
    sq_w = hole_d + 0.20; // +0.20 mm avoids CGAL tangent-edge degeneracies
    up(z_base - 0.05)           cuboid([span_w, sq_w, layer_h + 0.08], anchor = BOTTOM);
    up(z_base + layer_h - 0.02) cuboid([sq_w,   sq_w, layer_h + 0.08], anchor = BOTTOM);
}

// Rounded annular sector vent slot using BOSL2 arc() + 2D offset filleting
module sector_slot_2d(r_in, r_out, angle_deg) {
    path = concat(
        arc(r = r_out, angle = [-angle_deg / 2,  angle_deg / 2], n = 16),
        arc(r = r_in,  angle = [ angle_deg / 2, -angle_deg / 2], n = 16)
    );
    offset(r = 2.0, $fn = 20) offset(delta = -2.0) polygon(path);
}

// Radial Hirth face-gear tooth ring (strictly triangulated convex wedges -> 0 CGAL warnings)
module hirth_face_ring(count, r_in, r_out, h, base_frac = 0.82, top_frac = 0.11, z_overlap = 0.15) {
    pitch_deg = 360 / count;
    a_base = (pitch_deg * base_frac) / 2;
    a_top = (pitch_deg * top_frac) / 2;

    zrot_copies(n = count)
        polyhedron(
            points = [
                [r_in  * cos(-a_base), r_in  * sin(-a_base), -z_overlap],
                [r_out * cos(-a_base), r_out * sin(-a_base), -z_overlap],
                [r_out * cos( a_base), r_out * sin( a_base), -z_overlap],
                [r_in  * cos( a_base), r_in  * sin( a_base), -z_overlap],
                [r_in  * cos(-a_top),  r_in  * sin(-a_top),  h],
                [r_out * cos(-a_top),  r_out * sin(-a_top),  h],
                [r_out * cos( a_top),  r_out * sin( a_top),  h],
                [r_in  * cos( a_top),  r_in  * sin( a_top),  h]
            ],
            faces = [
                [0, 1, 2], [0, 2, 3],
                [7, 6, 5], [7, 5, 4],
                [0, 4, 5], [0, 5, 1],
                [2, 6, 7], [2, 7, 3],
                [1, 5, 6], [1, 6, 2],
                [3, 7, 4], [3, 4, 0]
            ],
            convexity = 2
        );
}
