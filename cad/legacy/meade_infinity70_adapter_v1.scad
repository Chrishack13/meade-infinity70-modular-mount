// ============================================================================
// Meade Infinity 70 Y-Fork -> Level Universal Tripod Adapter (Parametric)
// ============================================================================
// Coordinate convention (upright / mounted orientation):
//   Origin (0, 0, 0) : Midpoint between the left and right fork bolt holes
//   +X               : Right fork arm
//   +Y               : Forward (toward the open mouth of the U-notches)
//   +Z               : Up (true level / 0 deg tilt relative to tripod base)
//
// Usage in OpenSCAD / CLI:
//   part = "adapter";   // "adapter" | "fit_test" | "assembly"
//   print_orientation = true; // Flips adapter / fit_test upside-down onto Z=0
// ============================================================================

// --- Mode & Print Selectors ---
part = "adapter";           // "adapter", "fit_test", or "assembly"
print_orientation = true;   // Ignored in "assembly" mode (always upright)

// --- Measured Meade Infinity 70 Y-Fork Dimensions (mm / deg) ---
fork_floor_span     = 107.3;  // Distance from left notch floor to right notch floor
boss_thickness      = 13.7;   // Total thickness of each circular fork boss
boss_back_wall      = 3.5;    // Outer wall thickness behind the notch floor
notch_depth         = boss_thickness - boss_back_wall;       // 10.2 mm
fork_inner_gap      = fork_floor_span - 2 * notch_depth;     // 86.9 mm
notch_width         = 16.0;   // Parallel inner wall width of each U-notch (16.0-16.2 mm)
notch_angle_deg     = 40.5;   // U-notch tilt above horizontal (measured 40-41 deg)
boss_outer_diam     = 37.0;   // Outer diameter of circular boss (~35-37 mm)
fork_bolt_hole_diam = 8.65;   // Fork pivot bolt hole diameter (measured 8.6-8.7 mm)

// --- PLA Print Tolerances & Derived Fit Dimensions (mm) ---
lug_width_clearance = 0.25;   // 16.0 - 0.25 = 15.75 mm snug anti-rotation fit
span_clearance      = 0.40;   // 107.3 - 0.40 = 106.9 mm outer lug-to-lug span
inner_gap_clearance = 1.40;   // 86.9 - 1.40 = 85.5 mm bridge width (clears inner boss rims)

lug_width      = notch_width - lug_width_clearance;          // 15.75 mm
lug_span_total = fork_floor_span - span_clearance;           // 106.90 mm (x = +-53.45)
bridge_width   = fork_inner_gap - inner_gap_clearance;       // 85.50 mm (x = +-42.75)

lug_half_x     = lug_span_total / 2;                         // 53.45 mm
bridge_half_x  = bridge_width / 2;                           // 42.75 mm
lug_chamfer    = 0.60;                                       // Tip chamfer for smooth entry

// --- Fasteners & Captive Hex Nut Pockets (ISO M8 default) ---
bolt_hole_diam  = 8.5;        // Clearance for M8 bolt / thumbscrew / threaded rod
use_nut_pockets = true;       // Enable drop-in captive M8 hex nut traps
nut_af          = 13.3;       // ISO M8 hex nut (13.0 mm across flats + 0.3 mm PLA clearance)
nut_thickness   = 7.2;        // ISO M8 hex nut (6.5 mm + 0.7 mm clearance)
nut_center_x    = 36.0;       // Centered inside each 13.75 mm side riser (x = +-36.0)

// --- Structural Riser & Cross-Bridge Geometry ---
riser_inner_x   = 29.0;       // Inner face of side risers (leaves 3.4 mm wall inside nut)
bridge_half_y   = 12.0;       // Y half-width of central cross-bridge (y in [-12, +12])
bridge_bottom_z = -11.0;      // Lowest Z of bridge & risers (11 mm below bolt axis)
riser_rear_y    = -50.0;      // Rear buttress top termination under plate
riser_front_y   = 40.2;       // Forward lug/riser termination under plate

// --- Top Universal Mounting Platform ---
plate_width     = 128.0;      // X in [-64, +64]
plate_depth     = 104.0;      // Y in [-60, +44] (with plate_y_offset = -8)
plate_y_offset  = -8.0;       // Shifted slightly rearward toward azimuth post for balance
plate_bottom_z  = 24.0;       // Clears OD 37 mm boss top (z=18.5) by 5.5 mm & slide-in path
plate_thickness = 10.0;       // Top level surface at z = 34.0 mm
plate_corner_r  = 6.0;

// --- Top Plate Mounting Holes ---
m5_hole_diam     = 5.4;       // M5 clearance (also works with M4 + washers)
tripod_hole_diam = 6.8;       // 1/4"-20 or M6 clearance
tripod_nut_af    = 11.4;      // 7/16" (11.1 mm) 1/4"-20 hex nut + 0.3 mm PLA clearance
tripod_nut_depth = 5.0;       // Underside hex trap depth (z = 24..29)

// --- Fit-Test Gauge Dimensions ---
fit_shelf_x_min  = 24.0;
fit_shelf_x_max  = 60.0;
fit_shelf_y_min  = -14.0;
fit_shelf_y_max  = 40.0;
fit_shelf_thick  = 6.0;       // Top surface at z = 30.0 mm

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

// 2D YZ profile of a single locking lug extending along notch_angle_deg up to plate_bottom_z
module lug_profile_yz(inset = 0) {
    r = lug_width / 2 - inset;
    intersection() {
        rotate([notch_angle_deg, 0, 0])
            hull() {
                circle(r = r);
                translate([0, -r])
                    square([58.0, 2 * r]);
            }
        // Clip cleanly slightly above plate_bottom_z so it merges seamlessly into the plate
        translate([-100, -100])
            square([200, 100 + plate_bottom_z + 0.5]);
    }
}

// Actually rotate() on 2D shapes rotates around Z!
// Let's write 2D profiles in XY and extrude/rotate into YZ cleanly.
module lug_profile_2d(inset = 0) {
    // In local 2D coordinates: X_2d -> world Y, Y_2d -> world Z
    r = lug_width / 2 - inset;
    intersection() {
        rotate([0, 0, notch_angle_deg])
            hull() {
                circle(r = r);
                translate([0, -r])
                    square([60.0, 2 * r]);
            }
        translate([-100, -100])
            square([200, 100 + plate_bottom_z + 0.5]);
    }
}

// Single locking lug on +X side (mirror for -X)
module half_lug_plus_x() {
    x_start = bridge_half_x - 1.0;       // 41.75 (overlaps bridge/riser by 1.0 mm)
    x_body_end = lug_half_x - lug_chamfer; // 52.85

    // Main straight lug body
    translate([x_start, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = x_body_end - x_start)
                lug_profile_2d(0);

    // Chamfered outer tip for effortless insertion into the cast U-notch
    hull() {
        translate([x_body_end - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = eps)
                    lug_profile_2d(0);
        translate([lug_half_x - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = eps)
                    lug_profile_2d(lug_chamfer);
    }
}

// 2D profile (X_2d -> world Y, Y_2d -> world Z) of the side riser
module riser_profile_2d() {
    hull() {
        // Upper span directly under the mounting plate
        translate([riser_rear_y, plate_bottom_z - 0.5])
            square([riser_front_y - riser_rear_y, 1.0]);
        // Lower rounded boss/root around bolt axis
        translate([-bridge_half_y + 4.0, bridge_bottom_z + 4.0])
            circle(r = 4.0);
        translate([bridge_half_y - 4.0, bridge_bottom_z + 4.0])
            circle(r = 4.0);
        // Ensure full support under the angled lug entry
        translate([0, 0])
            circle(r = lug_width / 2);
    }
}

// Single side riser on +X side
module half_riser_plus_x() {
    translate([riser_inner_x, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = bridge_half_x - riser_inner_x + eps)
                riser_profile_2d();
}

// 2D profile (X_2d -> world Y, Y_2d -> world Z) of the central cross-bridge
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

module top_plate() {
    translate([0, plate_y_offset, plate_bottom_z])
        linear_extrude(height = plate_thickness)
            rounded_rect_2d(plate_width, plate_depth, plate_corner_r);
}

// Bolt bore & drop-in captive hex nut slot on +X side (reused in both adapter & fit_test)
module fastener_cutout_plus_x(bore_x_min, bore_x_max) {
    // Horizontal M8 bolt bore
    translate([bore_x_min, 0, 0])
        rotate([0, 90, 0])
            cylinder(h = bore_x_max - bore_x_min, d = bolt_hole_diam);

    // Captive M8 hex nut pocket + bottom drop-in slot
    if (use_nut_pockets) {
        hex_r = nut_af / (2 * cos(30)); // Points at +-Z (self-supporting 60 deg V when upside-down)
        translate([nut_center_x, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = nut_thickness, r = hex_r, center = true, $fn = 6);
        // Drop-in channel breaking cleanly through bottom face (z = -11)
        translate([nut_center_x, 0, bridge_bottom_z / 2 - 1.0])
            cube([nut_thickness, nut_af, abs(bridge_bottom_z) + 2.0], center = true);
    }
}

module top_plate_hole_cutouts() {
    z_start = plate_bottom_z - 1.0;
    h_thru  = plate_thickness + 2.0;

    // 1. Primary center 1/4"-20 (or M6) tripod mount at (0, -28)
    translate([0, -28, z_start])
        cylinder(h = h_thru, d = tripod_hole_diam);

    // Underside captive hex nut recess for 1/4"-20 nut (open-top when printed upside-down!)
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
}

// ============================================================================
// Main Assemblies
// ============================================================================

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
        // Continuous horizontal bolt bore across the entire adapter
        translate([-(lug_half_x + 2.0), 0, 0])
            rotate([0, 90, 0])
                cylinder(h = 2 * (lug_half_x + 2.0), d = bolt_hole_diam);

        // Captive M8 nut pockets on left and right risers
        if (use_nut_pockets) {
            fastener_cutout_plus_x(riser_inner_x - 1.0, lug_half_x + 2.0);
            mirror([1, 0, 0])
                fastener_cutout_plus_x(riser_inner_x - 1.0, lug_half_x + 2.0);
        }

        // Top universal mounting holes & central 1/4"-20 nut trap
        top_plate_hole_cutouts();
    }
}

module fit_test_gauge_upright() {
    difference() {
        union() {
            // Compact horizontal spirit-level shelf on +X side
            translate([fit_shelf_x_min, fit_shelf_y_min, plate_bottom_z])
                cube([fit_shelf_x_max - fit_shelf_x_min,
                      fit_shelf_y_max - fit_shelf_y_min,
                      fit_shelf_thick]);
            half_riser_plus_x();
            half_lug_plus_x();
        }
        fastener_cutout_plus_x(riser_inner_x - 2.0, lug_half_x + 2.0);
    }
}

// Virtual Meade Infinity 70 Y-Fork Ghost (for visual clearance verification only)
module fork_arm_ghost_plus_x() {
    x_inner = fork_inner_gap / 2;   // 43.45 mm
    x_floor = fork_floor_span / 2;  // 53.65 mm
    x_outer = x_floor + boss_back_wall; // 57.15 mm
    arm_len = 72.0;

    difference() {
        union() {
            // Outer circular boss
            translate([x_inner, 0, 0])
                rotate([0, 90, 0])
                    cylinder(h = boss_thickness, d = boss_outer_diam);
            // Sloped fork arm descending toward the horizontal U-cradle
            translate([x_outer - 8.5, 0, 0])
                rotate([notch_angle_deg, 0, 0])
                    translate([0, -arm_len, -10.0])
                        cube([8.5, arm_len, 20.0]);
        }
        // U-notch slot (16.0 mm wide, 10.2 mm deep)
        translate([x_inner - eps, 0, 0])
            rotate([notch_angle_deg, 0, 0])
                hull() {
                    rotate([0, 90, 0])
                        cylinder(h = notch_depth + eps, d = notch_width);
                    translate([0, 0, -notch_width / 2])
                        cube([notch_depth + eps, 40.0, notch_width]);
                }
        // Fork bolt hole (8.65 mm)
        translate([x_inner - 1.0, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = boss_thickness + 2.0, d = fork_bolt_hole_diam);
    }
}

module fork_ghost_assembly() {
    %union() {
        fork_arm_ghost_plus_x();
        mirror([1, 0, 0]) fork_arm_ghost_plus_x();
        // Horizontal U-cradle bottom reference bar
        cradle_y = -62.0;
        cradle_z = -52.0;
        translate([-57.15, cradle_y - 12.0, cradle_z - 5.0])
            cube([114.3, 24.0, 10.0]);
    }
}

// ============================================================================
// Top-Level Dispatch
// ============================================================================

if (part == "assembly") {
    full_adapter_upright();
    fork_ghost_assembly();
} else if (part == "fit_test") {
    if (print_orientation) {
        translate([0, 0, plate_bottom_z + fit_shelf_thick])
            rotate([180, 0, 0])
                fit_test_gauge_upright();
    } else {
        fit_test_gauge_upright();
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
