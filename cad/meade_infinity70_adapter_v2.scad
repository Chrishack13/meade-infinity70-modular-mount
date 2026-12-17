// ============================================================================
// Meade Infinity 70 Y-Fork -> Level Universal Tripod Adapter System (v2)
// ============================================================================
// Corrections from real-world Ender 3 V2 test print & video verification:
//   1. Angle correction:
//      - v1 (40.5 deg) measured -1.8 deg to -5.8 deg (midpoint = -3.8 deg,
//        with the +Y mouth end sitting +3.8 deg HIGH and -Y end -3.8 deg LOW).
//      - v2.1 (45.6 deg): calibrated from v2 test print (44.3 deg measured
//        Y = -1.7 deg vs tripod base Y = -0.4 deg -> pure error = -1.3 deg;
//        44.3 + 1.3 = 45.6 deg brings adapter dead-parallel to tripod base!).
//   2. Play elimination (was 4.0 deg rotational wobble):
//      - Caliper & macro photo inspection showed the cast aluminum U-notch is
//        NOT parallel: it is 16.0 mm at the semicircle (r=0) and flares outward
//        to 16.7 mm near the mouth (r~13 mm) with slight die-cast draft in X.
//      - v2 replaces the straight 15.75 mm lug with a 3D-tapered flared wedge
//        lug matching BOTH the in-plane mouth flare and X-depth cast draft,
//        self-centering to zero play as the bolt holes align.
//   3. Three print-ready parts (all exported upside-down flat on Z=0):
//      - part = "fit_test_fast" : Ultra-light fast test fit (~65% less PLA)
//      - part = "noaa_single"   : Single-side quick mount for NOAA 137 MHz
//                                 V-dipole (35.0 mm holes + zip-tie slots)
//      - part = "adapter"       : Full dual-side bridged universal platform
//                                 (1/4"-20 + 12x M5 grid + NOAA 35 mm mount)
//   4. Visual verification modes (always upright):
//      - part = "assembly_adapter"
//      - part = "assembly_noaa"
//      - part = "assembly_fit_test"
//
// Coordinate convention (upright / mounted orientation):
//   Origin (0, 0, 0) : Midpoint between left & right fork pivot bolt holes
//   +X               : Right fork arm (no altitude slow-motion rod)
//   +Y               : Forward (toward the open mouth of the U-notches)
//   +Z               : Up (true level / 0.0 deg tilt relative to tripod base)
// ============================================================================

// --- Mode & Print Selectors ---
part = "adapter";             // "fit_test_fast" | "noaa_single" | "adapter" |
                              // "assembly_fit_test" | "assembly_noaa" | "assembly_adapter"
print_orientation = true;     // Flips printable parts upside-down onto Z=0

// Optional path to NOAA STL for visual assembly check only
noaa_stl_path = "";

// --- Measured Meade Infinity 70 Y-Fork Dimensions (mm / deg) ---
fork_floor_span     = 107.3;  // Left notch floor to right notch floor (caliper)
boss_thickness      = 13.7;   // Total circular fork boss thickness (caliper)
boss_back_wall      = 3.5;    // Outer wall thickness behind notch floor (caliper)
notch_depth         = boss_thickness - boss_back_wall;       // 10.2 mm
fork_inner_gap      = fork_floor_span - 2 * notch_depth;     // 86.9 mm
notch_width_root    = 16.0;   // Semicircle width at r=0 (caliper: 16.0 mm)
notch_angle_deg     = 45.6;   // Calibrated from v2 test: 44.3 + 1.3 = 45.6 deg (matches tripod base 0.0 deg)
boss_outer_diam     = 36.5;   // Outer diameter of circular cast boss (~36-37 mm)
fork_bolt_hole_diam = 8.65;   // Fork pivot bolt hole diameter (8.6-8.7 mm)

// --- Zero-Play 3D-Tapered Flared Lug Parameters (mm / deg) ---
// Cast notch flares from 16.0 mm (r=0) to ~16.7 mm (r=13 mm) with slight X draft.
// Tip (floor, x=52.85): slightly narrower for effortless entry & zero floor bind.
// Base (inner boss rim, x=43.45): snugly fills the flared mouth to kill 4 deg play.
lug_width_tip       = 15.80;  // Diameter at r=0 near notch floor (clearance 0.20 mm)
lug_flare_tip_deg   = 1.50;   // Per-side flare at notch floor (w=16.48 at r=13 mm)
lug_width_base      = 15.96;  // Diameter at r=0 at inner boss face
lug_flare_base_deg  = 1.85;   // Per-side flare at inner boss face (w=16.80 at r=13 mm)

span_clearance      = 0.40;   // 107.3 - 0.40 = 106.90 mm outer lug-to-lug span
inner_gap_clearance = 1.40;   // 86.9 - 1.40 = 85.50 mm bridge width
lug_span_total      = fork_floor_span - span_clearance;      // 106.90 mm
bridge_width        = fork_inner_gap - inner_gap_clearance;  // 85.50 mm
lug_half_x          = lug_span_total / 2;                    // 53.45 mm
bridge_half_x       = bridge_width / 2;                      // 42.75 mm
lug_chamfer         = 0.60;                                  // Entry tip chamfer

// --- Fasteners & Captive Hex Nut Pockets (ISO M8) ---
bolt_hole_diam  = 8.4;        // Snug slip fit for M8 bolt (prints ~8.15 mm on Ender 3)
use_nut_pockets = true;       // Captive M8 hex nut traps on full adapter & NOAA mount
nut_af          = 13.3;       // ISO M8 hex nut (13.0 mm AF + 0.3 mm PLA clearance)
nut_thickness   = 7.2;        // ISO M8 hex nut (6.5 mm + 0.7 mm clearance)
nut_center_x    = 36.0;       // Centered inside side riser

// --- Structural Riser & Cross-Bridge Geometry ---
riser_inner_x   = 29.0;       // Inner face of full-adapter side risers
bridge_half_y   = 12.0;       // Y half-width of central cross-bridge
bridge_bottom_z = -11.0;      // Lowest Z of bridge & risers (11 mm below bolt axis)
riser_rear_y    = -50.0;      // Rear buttress top termination under full plate
riser_front_y   = 39.0;       // Forward lug/riser termination under plate (matches 45.6 deg)

// --- Full Universal Top Platform (Part 3) ---
plate_width     = 128.0;      // X in [-64, +64]
plate_depth     = 104.0;      // Y in [-60, +44] (with plate_y_offset = -8)
plate_y_offset  = -8.0;
plate_bottom_z  = 24.0;       // Clears boss top (z=18.25) by 5.75 mm
plate_thickness = 10.0;       // Top level surface at z = 34.0 mm
plate_corner_r  = 6.0;

// --- Top Plate Mounting Holes ---
m5_hole_diam     = 5.4;       // M5 clearance
m4_zip_hole_diam = 4.4;       // Fits both 3.6 mm zip ties & M4 bolts (NOAA bracket = 4.0 mm)
tripod_hole_diam = 6.8;       // 1/4"-20 or M6 clearance
tripod_nut_af    = 11.4;      // 7/16" (11.1 mm) 1/4"-20 hex nut + 0.3 mm clearance
tripod_nut_depth = 5.0;       // Underside hex trap depth (z = 24..29)

// --- Part 1: Ultra-Fast Fit Test Gauge Parameters ---
fast_riser_x_min = 37.0;      // Slim 5.75 mm backing wall (vs 13.75 mm in v1)
fast_shelf_x_min = 37.0;
fast_shelf_x_max = 55.0;      // 18 mm wide flat strip for phone level
fast_shelf_y_min = -10.0;     // No bulky -50 mm rear tail!
fast_shelf_y_max = 38.5;      // 48.5 mm long flat strip for phone level
fast_shelf_thick = 4.0;       // Top surface at z = 28.0 mm (~68% less PLA than v1!)

// --- Part 2: NOAA 137 MHz Single-Side Quick Mount Parameters ---
// Measured directly from NOAA_137Mhz_antenna_bracket.stl:
//   - Two Ø4.0 mm mounting holes at exact 35.0 mm spacing (X = +-17.5, Y = -55.0)
//   - Semi-circular flange arc at X = +-17.5 ends 27.56 mm from holes (arc apex 30.40 mm)
//   - Coax apex tab is 40.0 mm opposite the flange (X = +-8.0)
// Mapping onto +X fork arm:
//   - Centered at X = 43.0 mm -> holes at X = 25.5 & 60.5 mm (100% open air under BOTH!)
//   - Holes at Y = 0.0 mm (directly over M8 bolt axis for balanced loading)
//   - Curved flange & 53 cm dipole rods extend toward -Y (over tripod center for stability)
//   - Coax apex sits at Y = +40.0 mm (supported cleanly on front edge of plate)
noaa_center_x      = 43.0;
noaa_hole_y        = 0.0;
noaa_hole_spacing  = 35.0;
noaa_riser_x_min   = 30.5;    // 2.8 mm clear of left hole (x=25.5, r=2.2 -> 27.7)
noaa_nut_center_x  = 36.6;    // Centered in 12.25 mm riser (x=30.5..42.75)
noaa_plate_x_min   = 15.0;    // 56 mm wide (centered at x=43.0)
noaa_plate_x_max   = 71.0;
noaa_plate_y_min   = -36.5;   // Extends past curved flange arc (-30.4) for zip-tie slots
noaa_plate_y_max   = 42.5;    // Supports coax apex (+40.0) cleanly
noaa_plate_thick   = 6.0;     // Top surface at z = 30.0 mm (11.75 mm above both fork bosses)
noaa_zip_slot_y    = -31.0;   // 3.4 mm clear outside curved arc at X=+-17.5 (Y=-27.56)
noaa_zip_slot_w    = 6.5;     // Fits standard 3.6-4.8 mm zip ties easily
noaa_zip_slot_d    = 3.2;

// --- CGAL / Mesh Quality ---
eps = 0.05;
$fn = 64;

// ============================================================================
// Helper Modules
// ============================================================================

module rounded_rect_2d(w, d, r) {
    offset(r = r)
        square([w - 2 * r, d - 2 * r], center = true);
}

module slot_cutout(cx, cy, w, d, z_start, h) {
    translate([cx, cy, z_start])
        linear_extrude(height = h)
            rounded_rect_2d(w, d, min(w, d) * 0.35);
}

// 2D YZ profile (local X_2d -> world Y, local Y_2d -> world Z) of flared locking lug
// Circle 1 at (0,0) radius r0, Circle 2 at (L,0) radius r0 + L*sin(flare_deg)
// creates exact tangent walls diverging at +-flare_deg from the r0 semicircle!
module lug_profile_2d(w0, flare_deg, inset = 0) {
    r0 = w0 / 2 - inset;
    L  = 55.0;
    r1 = r0 + L * sin(flare_deg);
    intersection() {
        rotate([0, 0, notch_angle_deg])
            hull() {
                circle(r = r0);
                translate([L, 0])
                    circle(r = r1);
            }
        // Clip cleanly slightly above plate_bottom_z so it merges seamlessly into plate
        translate([-100, -100])
            square([200, 100 + plate_bottom_z + 0.5]);
    }
}

// 3D-tapered flared locking lug on +X side (mirror for -X)
// Lofts smoothly from base (inner boss rim) to tip (notch floor) + 0.6 mm entry chamfer.
module half_lug_plus_x() {
    x_start    = bridge_half_x - 1.0;      // 41.75 (overlaps riser by 1.0 mm)
    x_body_end = lug_half_x - lug_chamfer; // 52.85

    // Main 3D-tapered lug body (convex profile -> exact loft via hull!)
    hull() {
        translate([x_start, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = eps)
                    lug_profile_2d(lug_width_base, lug_flare_base_deg, 0);
        translate([x_body_end - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = eps)
                    lug_profile_2d(lug_width_tip, lug_flare_tip_deg, 0);
    }

    // Chamfered outer tip for smooth insertion into cast U-notch
    hull() {
        translate([x_body_end - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = eps)
                    lug_profile_2d(lug_width_tip, lug_flare_tip_deg, 0);
        translate([lug_half_x - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = eps)
                    lug_profile_2d(lug_width_tip, lug_flare_tip_deg, lug_chamfer);
    }
}

// Generic 2D YZ profile for a side riser (rear_y & front_y parameterized per part)
module riser_profile_2d(rear_y = riser_rear_y, front_y = riser_front_y, bottom_z = bridge_bottom_z) {
    hull() {
        // Upper span directly under mounting plate
        translate([rear_y, plate_bottom_z - 0.5])
            square([front_y - rear_y, 1.0]);
        // Lower rounded boss/root around bolt axis
        translate([-bridge_half_y + 4.0, bottom_z + 4.0])
            circle(r = 4.0);
        translate([bridge_half_y - 4.0, bottom_z + 4.0])
            circle(r = 4.0);
        // Full circular support around the lug root
        translate([0, 0])
            circle(r = lug_width_base / 2);
    }
}

// Side riser on +X side
module half_riser_plus_x(x_min = riser_inner_x, rear_y = riser_rear_y, front_y = riser_front_y, bottom_z = bridge_bottom_z) {
    translate([x_min, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = bridge_half_x - x_min + eps)
                riser_profile_2d(rear_y, front_y, bottom_z);
}

// Central cross-bridge (connects left & right risers in Part 3)
module bridge_profile_2d() {
    hull() {
        translate([-bridge_half_y, plate_bottom_z - 0.5])
            square([2 * bridge_half_y, 1.0]);
        translate([-bridge_half_y + 4.0, bridge_bottom_z + 4.0])
            circle(r = 4.0);
        translate([bridge_half_y - 4.0, bridge_bottom_z + 4.0])
            circle(r = 4.0);
    }
}

module central_bridge() {
    translate([-bridge_half_x - eps, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = 2 * (bridge_half_x + eps))
                bridge_profile_2d();
}

// Horizontal M8 bolt bore & optional drop-in captive hex nut pocket
module fastener_cutout_plus_x(bore_x_min, bore_x_max, with_nut = use_nut_pockets, nut_x = nut_center_x, bottom_z = bridge_bottom_z) {
    // Horizontal M8 bolt bore
    translate([bore_x_min, 0, 0])
        rotate([0, 90, 0])
            cylinder(h = bore_x_max - bore_x_min, d = bolt_hole_diam);

    // Captive M8 hex nut pocket + self-supporting 60 deg drop-in slot
    if (with_nut) {
        hex_r = nut_af / (2 * cos(30));
        translate([nut_x, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = nut_thickness, r = hex_r, center = true, $fn = 6);
        translate([nut_x, 0, bottom_z / 2 - 1.0])
            cube([nut_thickness, nut_af, abs(bottom_z) + 2.0], center = true);
    }
}

// ============================================================================
// PART 1: Ultra-Fast Lightweight Fit-Test Gauge (fit_test_fast)
// ============================================================================
// Uses the exact v2 45.6 deg 3D-tapered flared lug + minimal backing collar
// and a slim 21 x 50 x 4 mm level-checking shelf (~65% less PLA than v1).

module fit_test_fast_upright() {
    difference() {
        union() {
            // Slim level-checking top shelf (50 x 21 x 4 mm)
            translate([(fast_shelf_x_min + fast_shelf_x_max) / 2,
                       (fast_shelf_y_min + fast_shelf_y_max) / 2,
                       plate_bottom_z])
                linear_extrude(height = fast_shelf_thick)
                    rounded_rect_2d(fast_shelf_x_max - fast_shelf_x_min,
                                    fast_shelf_y_max - fast_shelf_y_min, 2.0);
            // Compact minimal riser (no rear tail, 8.25 mm thick)
            half_riser_plus_x(x_min = fast_riser_x_min,
                              rear_y = fast_shelf_y_min + 1.0,
                              front_y = fast_shelf_y_max - 0.5,
                              bottom_z = -9.5);
            // Exact v2 3D-tapered flared lug
            half_lug_plus_x();
        }
        // Clean M8 through-bore (use bolt + washer + nut against flat inner face x=34.5)
        fastener_cutout_plus_x(fast_riser_x_min - 2.0, lug_half_x + 2.0, with_nut = false);
    }
}

// ============================================================================
// PART 2: Single-Side Quick Mount for NOAA 137 MHz V-Dipole (noaa_single)
// ============================================================================
// Mounts on the +X fork arm; holds the NOAA 137 MHz bracket dead horizontal
// with exact 35.0 mm holes (100% open air under BOTH holes!) + dedicated
// front zip-tie return slots + rear coax/neck zip-tie slots + underside bridge
// pass-through window. Also accepts 2x M4 bolts + nuts directly.

module noaa_single_upright() {
    cx = noaa_center_x;
    pw = noaa_plate_x_max - noaa_plate_x_min;
    pd = noaa_plate_y_max - noaa_plate_y_min;
    py = (noaa_plate_y_min + noaa_plate_y_max) / 2;
    z_cut = plate_bottom_z - 1.0;
    h_cut = noaa_plate_thick + 2.0;

    difference() {
        union() {
            // Flat horizontal mounting platform (56 x 79 x 6 mm, rounded corners)
            translate([cx, py, plate_bottom_z])
                linear_extrude(height = noaa_plate_thick)
                    rounded_rect_2d(pw, pd, 5.0);

            // Sturdy side riser supporting rear flange & front coax apex
            half_riser_plus_x(x_min = noaa_riser_x_min,
                              rear_y = -28.0,
                              front_y = riser_front_y,
                              bottom_z = bridge_bottom_z);

            // Exact v2 3D-tapered flared lug
            half_lug_plus_x();
        }

        // M8 bolt bore + captive M8 hex nut pocket (flat inner face at x=30.5 also accepts external nut)
        fastener_cutout_plus_x(noaa_riser_x_min - 2.0, lug_half_x + 2.0,
                               with_nut = true, nut_x = noaa_nut_center_x);

        // 1. Exact 35.0 mm NOAA 137 MHz mounting hole pair (Ø4.4 mm: fits zip ties & M4 bolts)
        //    Left hole at X=25.5 (clear inside riser x=30.5), Right at X=60.5 (clear outside boss x=57.15)
        for (sx = [-1, 1]) {
            translate([cx + sx * noaa_hole_spacing / 2, noaa_hole_y, z_cut])
                cylinder(h = h_cut, d = m4_zip_hole_diam);

            // 2. Dedicated front zip-tie return slots right outside curved "137 MHz" flange edge
            //    (Pass zip tie down through hole -> under plate -> up through slot -> lock over flange!)
            slot_cutout(cx + sx * noaa_hole_spacing / 2, noaa_zip_slot_y,
                        noaa_zip_slot_w, noaa_zip_slot_d, z_cut, h_cut);

            // 3. Optional extra zip-tie slots near front V-neck / coax apex (for 3rd tie or coax relief)
            slot_cutout(cx + sx * 21.0, 32.0, 3.2, 6.5, z_cut, h_cut);
        }

        // 4. Self-supporting 45-deg pitched pass-through tunnel under plate at Y=0 so a
        //    single zip tie can also bridge directly hole-to-hole underneath the platform!
        translate([noaa_riser_x_min - 1.0, noaa_hole_y, plate_bottom_z])
            rotate([90, 0, 90])
                linear_extrude(height = bridge_half_x - noaa_riser_x_min + 2.0)
                    polygon([[-4.2, eps], [4.2, eps], [4.2, -3.5], [0, -7.7], [-4.2, -3.5]]);
    }
}

// ============================================================================
// PART 3: Full Dual-Side Universal Tripod Adapter (adapter)
// ============================================================================
// Bridges both Y-fork arms with v2 45.6 deg zero-play flared lugs and provides
// a large 128 x 104 x 10 mm dead-level platform with:
//   - Center 1/4"-20 (or M6) tripod hole + underside hex nut trap at (0, -28)
//   - 12x M5 universal mounting grid (100% clear underside)
//   - Built-in centered NOAA 137 MHz 35.0 mm hole pair + zip-tie return slots

module top_plate() {
    translate([0, plate_y_offset, plate_bottom_z])
        linear_extrude(height = plate_thickness)
            rounded_rect_2d(plate_width, plate_depth, plate_corner_r);
}

module top_plate_hole_cutouts() {
    z_start = plate_bottom_z - 1.0;
    h_thru  = plate_thickness + 2.0;

    // 1. Primary center 1/4"-20 (or M6) tripod mount at (0, -28)
    translate([0, -28, z_start])
        cylinder(h = h_thru, d = tripod_hole_diam);

    // Underside captive hex nut recess for 1/4"-20 nut (prints upside-down with no support!)
    translate([0, -28, plate_bottom_z - eps])
        rotate([0, 0, 30])
            cylinder(h = tripod_nut_depth + eps, r = tripod_nut_af / (2 * cos(30)), $fn = 6);

    // 2. Rear open bay M5 grid (100% unobstructed underside)
    for (x = [-52, -20, 0, 20, 52]) {
        translate([x, -48, z_start])
            cylinder(h = h_thru, d = m5_hole_diam);
    }
    for (x = [-52, -20, 20, 52]) {
        translate([x, -28, z_start])
            cylinder(h = h_thru, d = m5_hole_diam);
    }

    // 3. Front open bay M5 row (100% unobstructed underside between side risers & ahead of bridge)
    for (x = [-20, 0, 20]) {
        translate([x, 28, z_start])
            cylinder(h = h_thru, d = m5_hole_diam);
    }

    // 4. Centered NOAA 137 MHz direct-mount pair (exact 35.0 mm spacing at Y=-18, clear of bridge Y=-12)
    //    Plus matching rear zip-tie return slots at Y=-55.5 (outside curved flange arc at Y=-45.6)
    for (sx = [-1, 1]) {
        translate([sx * noaa_hole_spacing / 2, -18.0, z_start])
            cylinder(h = h_thru, d = m4_zip_hole_diam);
        slot_cutout(sx * noaa_hole_spacing / 2, -55.5,
                    noaa_zip_slot_w, noaa_zip_slot_d, z_start, h_thru);
    }
}

module full_adapter_upright() {
    difference() {
        union() {
            top_plate();
            central_bridge();
            half_riser_plus_x();
            mirror([1, 0, 0]) half_riser_plus_x();
            half_lug_plus_x();
            mirror([1, 0, 0]) half_lug_plus_x();
        }
        // Continuous horizontal M8 bolt bore across the entire adapter (supports 1 long M8 rod!)
        translate([-(lug_half_x + 2.0), 0, 0])
            rotate([0, 90, 0])
                cylinder(h = 2 * (lug_half_x + 2.0), d = bolt_hole_diam);

        // Captive M8 nut pockets on left and right risers (supports 2 short M8 bolts!)
        if (use_nut_pockets) {
            fastener_cutout_plus_x(riser_inner_x - 1.0, lug_half_x + 2.0);
            mirror([1, 0, 0])
                fastener_cutout_plus_x(riser_inner_x - 1.0, lug_half_x + 2.0);
        }

        // Universal top mounting pattern
        top_plate_hole_cutouts();
    }
}

// ============================================================================
// Virtual Reference Ghosts (Visual Clearance Verification Only)
// ============================================================================

module fork_arm_ghost_plus_x() {
    x_inner = fork_inner_gap / 2;       // 43.45 mm
    x_floor = fork_floor_span / 2;      // 53.65 mm
    x_outer = x_floor + boss_back_wall; // 57.15 mm
    arm_len = 72.0;

    difference() {
        union() {
            translate([x_inner, 0, 0])
                rotate([0, 90, 0])
                    cylinder(h = boss_thickness, d = boss_outer_diam);
            translate([x_outer - 8.5, 0, 0])
                rotate([notch_angle_deg, 0, 0])
                    translate([0, -arm_len, -10.0])
                        cube([8.5, arm_len, 20.0]);
        }
        // Realistic flared U-notch slot (16.0 mm at r=0, flaring 1.8 deg/side toward mouth)
        translate([x_inner - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = notch_depth + eps)
                    rotate([0, 0, notch_angle_deg])
                        hull() {
                            circle(d = notch_width_root);
                            translate([35.0, 0])
                                circle(r = notch_width_root / 2 + 35.0 * sin(1.8));
                        }
        // Fork bolt hole
        translate([x_inner - 1.0, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = boss_thickness + 2.0, d = fork_bolt_hole_diam);
    }
}

module fork_ghost_assembly() {
    %union() {
        fork_arm_ghost_plus_x();
        mirror([1, 0, 0]) fork_arm_ghost_plus_x();
        cradle_y = -62.0;
        cradle_z = -52.0;
        translate([-57.15, cradle_y - 12.0, cradle_z - 5.0])
            cube([114.3, 24.0, 10.0]);
    }
}

module noaa_bracket_ghost(tx, ty, tz) {
    // NOAA STL has bottom flat at Z=-37.5 and holes at (X=+-17.5, Y=-55.0)
    if (noaa_stl_path != "") {
        color([0.95, 0.72, 0.15, 0.85])
            translate([tx, ty + 55.0, tz + 37.5])
                import(noaa_stl_path, convexity = 6);
    }
}

// ============================================================================
// Top-Level Dispatch
// ============================================================================

if (part == "assembly_adapter") {
    full_adapter_upright();
    fork_ghost_assembly();
    noaa_bracket_ghost(0.0, -18.0, plate_bottom_z + plate_thickness);
} else if (part == "assembly_noaa") {
    noaa_single_upright();
    fork_ghost_assembly();
    noaa_bracket_ghost(noaa_center_x, noaa_hole_y, plate_bottom_z + noaa_plate_thick);
} else if (part == "assembly_fit_test") {
    fit_test_fast_upright();
    fork_ghost_assembly();
} else if (part == "fit_test_fast") {
    if (print_orientation) {
        translate([0, 0, plate_bottom_z + fast_shelf_thick])
            rotate([180, 0, 0])
                fit_test_fast_upright();
    } else {
        fit_test_fast_upright();
    }
} else if (part == "noaa_single") {
    if (print_orientation) {
        translate([0, 0, plate_bottom_z + noaa_plate_thick])
            rotate([180, 0, 0])
                noaa_single_upright();
    } else {
        noaa_single_upright();
    }
} else {
    // Default: "adapter"
    if (print_orientation) {
        translate([0, 0, plate_bottom_z + plate_thickness])
            rotate([180, 0, 0])
                full_adapter_upright();
    } else {
        full_adapter_upright();
    }
}
