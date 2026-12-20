#!/usr/bin/env python3
"""Export all 6 v3.0 Direct-Hub printable STLs, run watertightness checks,
exact trimesh+manifold3d volumetric collision audits, 2D hole/gusset clearances,
closed-form structural FoS checks, and render OpenCSG inspection PNGs.
"""

from __future__ import annotations

import math
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np
import trimesh

REPO_ROOT = Path(__file__).resolve().parent.parent
SCAD_FILE = REPO_ROOT / "cad" / "meade_infinity70_direct_hub_v3.scad"
STL_V3_DIR = REPO_ROOT / "stl" / "v3"
RENDERS_DIR = REPO_ROOT / "media" / "renders"
MOTORIZED_STL_DIR = REPO_ROOT.parent / "motorized-azel-heavy-mount" / "stl" / "printed_parts"
OPENSCAD_COM = Path(r"C:\Program Files (x86)\OpenSCAD\openscad.com")

PRINT_EXPORTS = [
    ("fit_test_spider", "1_v3_fit_test_spider_gauge.stl"),
    ("universal_base", "2_v3_direct_hub_universal_base.stl"),
    ("bottom_plug", "3_v3_bottom_clamp_plug.stl"),
    ("star_knob", "4_v3_m10_star_knob.stl"),
    ("az_centering_ring", "5_v3_az_centering_ring.stl"),
    ("center_q20_plug", "6_v3_center_q20_adapter_plug.stl"),
]

RENDERS = [
    ("scene_v3_assembly", "v3_direct_hub_assembly.png", "0,0,-10,68,0,34,360", "1600,1200"),
    ("scene_v3_cutaway", "v3_direct_hub_cutaway.png", "0,0,-15,82,0,90,260", "1600,1200"),
    ("scene_v3_exploded", "v3_direct_hub_exploded.png", "0,0,28,70,0,34,470", "1600,1200"),
    ("scene_v3_underside", "v3_direct_hub_underside.png", "0,0,0,126,0,32,340", "1600,1200"),
    ("scene_v3_noaa", "v3_direct_hub_noaa.png", "0,0,-10,68,0,40,560", "1600,1200"),
]


def run_openscad(args: list[str], label: str) -> None:
    cmd = [str(OPENSCAD_COM), *args, str(SCAD_FILE)]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        print(res.stdout)
        print(res.stderr, file=sys.stderr)
        raise RuntimeError(f"OpenSCAD failed for {label} (exit {res.returncode})")


def export_stl(part: str, out_path: Path, print_orientation: bool) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    run_openscad(
        [
            "--export-format", "binstl",
            "-o", str(out_path),
            "-D", f'part="{part}"',
            "-D", f"print_orientation={'true' if print_orientation else 'false'}",
        ],
        f"STL {part} (print={print_orientation})",
    )


def render_png(part: str, out_path: Path, camera: str, imgsize: str) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    # Do NOT pass --render so OpenCSG preserves vivid color() shading!
    run_openscad(
        [
            "-o", str(out_path),
            f"--imgsize={imgsize}",
            "--projection=p",
            "--colorscheme=Tomorrow",
            f"--camera={camera}",
            "--autocenter", "--viewall",
            "-D", f'part="{part}"',
            "-D", "print_orientation=false",
        ],
        f"PNG {out_path.name}",
    )


def load_mesh(path: Path) -> trimesh.Trimesh:
    m = trimesh.load_mesh(path, force="mesh")
    m.process(validate=True)
    return m


def bool_vol(a: trimesh.Trimesh, b: trimesh.Trimesh) -> tuple[float, list | None]:
    if not (
        a.bounds[0][0] <= b.bounds[1][0] + 0.05 and a.bounds[1][0] >= b.bounds[0][0] - 0.05
        and a.bounds[0][1] <= b.bounds[1][1] + 0.05 and a.bounds[1][1] >= b.bounds[0][1] - 0.05
        and a.bounds[0][2] <= b.bounds[1][2] + 0.05 and a.bounds[1][2] >= b.bounds[0][2] - 0.05
    ):
        return 0.0, None
    inter = trimesh.boolean.intersection([a, b], engine="manifold")
    if inter is None or len(inter.faces) == 0:
        return 0.0, None
    v = max(0.0, float(abs(inter.volume)))
    bb = inter.bounds.round(2).tolist() if v > 0.1 else None
    return v, bb


def seg_point_dist(px: float, py: float, ax: float, ay: float, bx: float, by: float) -> float:
    dx, dy = bx - ax, by - ay
    t = max(0.0, min(1.0, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
    return math.hypot(px - (ax + t * dx), py - (ay + t * dy))


def audit_deck_2d_clearances() -> bool:
    print("\n=== 3. 2D HOLE, NUT, EDGE, PEDESTAL & GUSSET CLEARANCE AUDIT ===")
    ok = True
    holes = [("M10_ctr", 0.0, 0.0, 10.5, 22.4)]
    for a in [0, 60, 120, 180, 240, 300]:
        holes.append((f"M8_{a}", 68 * math.cos(math.radians(a)), 68 * math.sin(math.radians(a)), 8.5, 13.3 / math.cos(math.pi / 6)))
    m5_pts = [
        (-52, -40), (-20, -40), (0, -40), (20, -40), (52, -40),
        (-52, -20), (-20, -20), (20, -20), (52, -20),
        (-20, 36), (0, 36), (20, 36),
        (-52, 20), (52, 20), (-52, 40), (52, 40),
    ]
    for x, y in m5_pts:
        holes.append((f"M5_{x}_{y}", float(x), float(y), 5.4, 9.2))  # include washer/head clearance ~9.2 mm
    for x, y in [(-40, -40), (40, -40), (-40, 40), (40, 40)]:
        holes.append((f"M6_{x}_{y}", float(x), float(y), 6.4, 10.5))  # DIN 912 M6 head/nut
    for sx in [-1, 1]:
        holes.append((f"NOAA_h_{sx}", sx * 17.5, 24.0, 4.4, 7.6))
        holes.append((f"NOAA_zip_{sx}", sx * 17.5, 56.0, 6.5, 6.5))
        holes.append((f"NOAA_coax_{sx}", sx * 28.0, -6.0, 6.5, 6.5))
    for y in [-56.0, 52.0]:
        holes.append((f"Q20_{int(y)}", 0.0, y, 6.8, 11.4 / math.cos(math.pi / 6)))

    min_bore_gap = 1e9
    min_nut_gap = 1e9
    for i in range(len(holes)):
        for j in range(i + 1, len(holes)):
            n1, x1, y1, d1, k1 = holes[i]
            n2, x2, y2, d2, k2 = holes[j]
            dist = math.hypot(x1 - x2, y1 - y2)
            bg = dist - (d1 + d2) / 2
            ng = dist - (k1 + k2) / 2
            min_bore_gap = min(min_bore_gap, bg)
            min_nut_gap = min(min_nut_gap, ng)
            if bg < 4.0:
                print(f"  [FAIL] Bore gap {n1} <-> {n2}: {bg:.2f} mm")
                ok = False
            elif ng < 2.0:
                print(f"  [WARN] Tight nut/washer gap {n1} <-> {n2}: {ng:.2f} mm (bore gap={bg:.2f} mm)")

    # Deck edge R = 81.0 mm
    min_edge_gap = min(81.0 - (math.hypot(x, y) + d / 2) for _, x, y, d, _ in holes)
    print(f"  Total holes/slots: {len(holes)} | Min bore-to-bore wall: {min_bore_gap:.2f} mm | Min nut/washer gap: {min_nut_gap:.2f} mm | Min rim wall: {min_edge_gap:.2f} mm")

    # Gussets: (angle, r_out), thickness = 6.0 mm (half = 3.0)
    gussets = [(10, 50.0), (170, 50.0), (255, 38.0), (285, 38.0)]
    min_gus_gap = 1e9
    for name, hx, hy, hd, hk in holes:
        if name == "M10_ctr":
            continue
        for ang, r_out in gussets:
            rad = math.radians(ang)
            ax, ay = 21.0 * math.cos(rad), 21.0 * math.sin(rad)
            bx, by = r_out * math.cos(rad), r_out * math.sin(rad)
            d_seg = seg_point_dist(hx, hy, ax, ay, bx, by)
            gap = d_seg - 3.0 - hk / 2
            min_gus_gap = min(min_gus_gap, gap)
            if gap < 2.0:
                print(f"  [FAIL] Gusset {ang}° too close to {name}: gap={gap:.2f} mm")
                ok = False
    print(f"  Min gusset-to-nut/washer clearance: {min_gus_gap:.2f} mm")
    if ok:
        print("  [PASS] All hole, edge, pedestal, and gusset clearances verified!")
    return ok


def print_structural_margins() -> None:
    print("\n=== 4. CONSERVATIVE CLOSED-FORM STRUCTURAL SANITY CHECK ===")
    # Load case: Peak Motorized Az/El holding torque = 25.0 N·m (dynamic = 17.8 N·m)
    T_peak = 25.0  # N·m
    # 1) Legacy single M6 side screw @ r = 11.2 mm:
    F_m6_legacy = T_peak / 0.0112
    # 2) v3.1 Dual Reinforced Unbroken Valley Wedges (210° & 330°, 4 broad faces: 2 CW + 2 CCW)
    #    Conservative 2 active faces sharing torque in one direction at r_eff = 21.5 mm:
    A_face = 17.5 * 9.5  # ~166 mm² per main unbroken valley face (r=16.05..26.0)
    F_per_face = T_peak / (2 * 0.0215)
    sigma_bear = F_per_face / A_face
    fos_bear_petg = 45.0 / sigma_bear  # PETG compressive/bearing ~45 MPa conservative
    # Shear across BOTH unbroken wedge roots (2 × ~140 mm² root section)
    tau_shear = (T_peak / (2 * 0.0215)) / 140.0
    fos_shear_petg = 18.0 / tau_shear  # PETG interlayer shear conservative 18 MPa

    # 3) M10 Grade 8.8 steel central tie-rod (proof strength 580 MPa, stress area 58.0 mm²)
    F_proof = 580.0 * 58.0  # 33.6 kN
    F_clamp = 8000.0  # Moderate hand/wrench tightening ~8 kN (~15 N·m on M10)
    M_wind = 40.0  # N·m overturning gust moment
    # Clamping radius on bottom cast boss = 14.5 mm; top turret rim r = 13.5 mm
    F_tension_wind = M_wind / 0.0135
    fos_m10 = F_proof / (F_clamp + F_tension_wind)

    # 4) Compression stress in Ø31.7/Ø22.4 turret wall (A = pi/4*(31.7^2 - 22.4^2) = 395 mm²)
    A_rim = math.pi / 4 * (31.7**2 - 22.4**2)
    sigma_comp_petg = F_clamp / A_rim
    fos_comp_petg = 55.0 / sigma_comp_petg  # PETG compression ~55 MPa

    print(f"  Legacy single M6 side screw @ 25 N·m : {F_m6_legacy:6.1f} N ({F_m6_legacy/9.81:4.1f} kgf) — high slop/wear!")
    print(f"  v3.1 Dual Wedge face load @ 25 N·m   : {F_per_face:6.1f} N/face | bearing={sigma_bear:.2f} MPa (FoS {fos_bear_petg:.1f}x) | shear={tau_shear:.2f} MPa (FoS {fos_shear_petg:.1f}x)")
    print(f"  M10 Grade 8.8 central tie-rod        : proof={F_proof/1000:.1f} kN | 8 kN clamp + 40 N·m gust -> FoS {fos_m10:.1f}x")
    print(f"  PETG compression on Ø31.7 rim        : {sigma_comp_petg:.1f} MPa (FoS {fos_comp_petg:.1f}x, 100% compressive)")


def main() -> int:
    if not OPENSCAD_COM.exists():
        raise FileNotFoundError(OPENSCAD_COM)

    print("=== 1. EXPORTING & VALIDATING 6 PRINTABLE STLs (stl/v3/) ===")
    all_ok = True
    for scad_part, fname in PRINT_EXPORTS:
        out = STL_V3_DIR / fname
        export_stl(scad_part, out, print_orientation=True)
        m = load_mesh(out)
        ext = m.extents
        z_min = m.bounds[0][2]
        vol_cm3 = abs(m.volume) / 1000.0
        # Conservative PETG mass estimate (~0.62 effective fill at 5 walls / 45% gyroid)
        mass_g = vol_cm3 * 1.27 * (0.68 if vol_cm3 < 30 else 0.62)
        wt = m.is_watertight
        fits_bed = bool(ext[0] <= 220 and ext[1] <= 220 and ext[2] <= 220)
        flat_z0 = abs(z_min) < 0.05
        st = "PASS" if (wt and fits_bed and flat_z0 and vol_cm3 > 0) else "FAIL"
        if st == "FAIL":
            all_ok = False
        print(
            f"  [{st}] {fname:36s} wt={str(wt):5s} z0={z_min:5.2f} "
            f"bbox={ext[0]:5.1f}x{ext[1]:5.1f}x{ext[2]:4.1f} mm  "
            f"vol={vol_cm3:6.1f} cm3  ~{mass_g:5.0f} g PETG  tris={len(m.faces)}"
        )

    print("\n=== 2. EXACT 3D VOLUMETRIC BOOLEAN COLLISION AUDIT (manifold3d) ===")
    with tempfile.TemporaryDirectory() as td:
        tdir = Path(td)
        p_cast = tdir / "cast_hub.stl"
        p_m6 = tdir / "m6_knob.stl"
        p_univ = tdir / "univ_up.stl"
        p_fit = tdir / "fit_up.stl"
        p_plug = tdir / "plug_up.stl"
        p_knob = tdir / "knob_up.stl"
        p_ring = tdir / "ring_up.stl"
        export_stl("cast_hub_real", p_cast, False)
        export_stl("m6_thumbscrew_real", p_m6, False)
        export_stl("universal_base", p_univ, False)
        export_stl("fit_test_spider", p_fit, False)
        export_stl("bottom_plug", p_plug, False)
        export_stl("star_knob", p_knob, False)
        export_stl("az_centering_ring", p_ring, False)

        m_cast = load_mesh(p_cast)
        m_m6 = load_mesh(p_m6)
        m_univ = load_mesh(p_univ)
        m_fit = load_mesh(p_fit)
        m_plug = load_mesh(p_plug)
        m_knob = load_mesh(p_knob)
        m_ring = load_mesh(p_ring)

        # Explicit Open M10 Through-Bore Check on PRINT-ORIENTED STLs (zero membrane!)
        m_bolt_test = trimesh.creation.cylinder(radius=5.0, height=90.0, sections=48)
        m_bolt_test.apply_translation([0.0, 0.0, 40.0])
        m_univ_print = load_mesh(STL_V3_DIR / "2_v3_direct_hub_universal_base.stl")
        m_fit_print = load_mesh(STL_V3_DIR / "1_v3_fit_test_spider_gauge.stl")

        pairs = [
            ("OPEN M10 BORE: universal_base (print STL)", m_univ_print, m_bolt_test),
            ("OPEN M10 BORE: fit_test_spider (print STL)", m_fit_print, m_bolt_test),
            ("v3_universal_base vs cast_hub_real", m_univ, m_cast),
            ("v3_universal_base vs m6_thumbscrew_real", m_univ, m_m6),
            ("v3_fit_test_spider vs cast_hub_real", m_fit, m_cast),
            ("v3_fit_test_spider vs m6_thumbscrew_real", m_fit, m_m6),
            ("v3_bottom_clamp_plug vs cast_hub_real", m_plug, m_cast),
            ("v3_bottom_clamp_plug vs v3_universal_base", m_plug, m_univ),
            ("v3_m10_star_knob vs cast_hub_real", m_knob, m_cast),
            ("v3_m10_star_knob vs v3_bottom_clamp_plug", m_knob, m_plug),
        ]

        # Also test direct mating against motorized-azel-heavy-mount 04 & 05!
        p_az04 = MOTORIZED_STL_DIR / "04_az_base_housing.stl"
        p_az05 = MOTORIZED_STL_DIR / "05_az_drive_pod.stl"
        if p_az04.exists() and p_az05.exists():
            m_az04 = load_mesh(p_az04)
            m_az05 = load_mesh(p_az05)
            # Mount world Z=0 sits on v3 deck top Z=+26.0
            m_az04.apply_translation([0, 0, 26.0])
            m_az05.apply_translation([0, 0, 26.0])
            m_ring_world = m_ring.copy().apply_translation([0, 0, 24.5])
            pairs.extend([
                ("v3_universal_base vs 04_az_base_housing", m_univ, m_az04),
                ("v3_universal_base vs 05_az_drive_pod", m_univ, m_az05),
                ("v3_az_centering_ring vs 04_az_base_housing", m_ring_world, m_az04),
                ("v3_az_centering_ring vs v3_universal_base", m_ring_world, m_univ),
                ("m6_thumbscrew_real vs 04_az_base_housing", m_m6, m_az04),
                ("m6_thumbscrew_real vs 05_az_drive_pod", m_m6, m_az05),
            ])

        for label, a, b in pairs:
            v, bb = bool_vol(a, b)
            st = "PASS" if v <= 0.1 else "FAIL"
            if st == "FAIL":
                all_ok = False
            extra = f"  bbox={bb}" if bb else ""
            print(f"  [{st}] {label:48s} vol={v:7.3f} mm3{extra}")

        # Verify axial crush gap between main pilot bottom and bottom plug pilot top
        pilot_bot = m_univ.bounds[0][2]
        plug_top = m_plug.bounds[1][2]
        gap = plug_top - pilot_bot  # plug_top should be LOWER (more negative) -> wait: gap = pilot_bot - plug_top
        crush_gap = pilot_bot - plug_top
        print(f"  Axial crush gap (main pilot Z={pilot_bot:.2f} vs plug top Z={plug_top:.2f}): {crush_gap:.2f} mm")
        if crush_gap < 3.0:
            print("  [FAIL] Crush gap < 3.0 mm!")
            all_ok = False

    if not audit_deck_2d_clearances():
        all_ok = False
    print_structural_margins()

    print("\n=== 5. RENDERING OPENCSG INSPECTION PNGS ===")
    for part_name, png_name, cam, sz in RENDERS:
        out = RENDERS_DIR / png_name
        render_png(part_name, out, cam, sz)
        print(f"  [PNG] {out.relative_to(REPO_ROOT)} ({out.stat().st_size // 1024} KB)")

    print("\nOVERALL:", "ALL CHECKS PASSED!" if all_ok else "SOME CHECKS FAILED!")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
