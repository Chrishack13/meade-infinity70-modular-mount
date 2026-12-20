"""Build script for Meade Infinity 70 Modular Mount CAD assets.

Exports:
  1. Modular PBR binary STLs into docs/models/ (for Three.js GitHub Pages)
  2. Full-assembly showcase binary STLs into stl/showcase/ (for GitHub 3D viewer)
  3. High-resolution colored PNG renders into media/renders/
  4. Annotated 3-panel wide showcase_banner.png via Pillow
"""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont, ImageOps

REPO_ROOT = Path(__file__).resolve().parent.parent
SHOWCASE_SCAD = REPO_ROOT / "cad" / "meade_infinity70_tripod_showcase.scad"
OPENSCAD_COM = Path(r"C:\Program Files (x86)\OpenSCAD\openscad.com")

DOCS_MODELS_DIR = REPO_ROOT / "docs" / "models"
SHOWCASE_STL_DIR = REPO_ROOT / "stl" / "showcase"
RENDERS_DIR = REPO_ROOT / "media" / "renders"


def run_openscad(args: list[str], label: str) -> None:
    cmd = [str(OPENSCAD_COM), *args, str(SHOWCASE_SCAD)]
    print(f"[OpenSCAD] {label} ...", flush=True)
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        print(res.stdout)
        print(res.stderr, file=sys.stderr)
        raise RuntimeError(f"OpenSCAD failed for {label} (exit {res.returncode})")


def export_stl(export_part: str, out_path: Path, extra_defs: dict[str, object] | None = None) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    args = [
        "--export-format", "binstl",
        "-o", str(out_path),
        "-D", f'export_part="{export_part}"',
    ]
    if extra_defs:
        for k, v in extra_defs.items():
            val = f'"{v}"' if isinstance(v, str) else str(v)
            args.extend(["-D", f"{k}={val}"])
    run_openscad(args, f"STL -> {out_path.relative_to(REPO_ROOT)}")


def render_png(
    export_part: str,
    out_path: Path,
    camera: str,
    imgsize: str = "1600,1200",
    colorscheme: str = "Tomorrow",
    viewall: bool = False,
    extra_defs: dict[str, object] | None = None,
) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    # NOTE: Do NOT pass --render (OpenSCAD 2021.01 strips color() under --render).
    args = [
        "-o", str(out_path),
        f"--imgsize={imgsize}",
        "--projection=p",
        f"--colorscheme={colorscheme}",
        f"--camera={camera}",
    ]
    if viewall:
        args.extend(["--autocenter", "--viewall"])
    args.extend(["-D", f'export_part="{export_part}"'])
    if extra_defs:
        for k, v in extra_defs.items():
            val = f'"{v}"' if isinstance(v, str) else str(v)
            args.extend(["-D", f"{k}={val}"])
    run_openscad(args, f"PNG -> {out_path.relative_to(REPO_ROOT)}")


def build_showcase_banner() -> None:
    def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
        for cand in [
            rf"C:\Windows\Fonts\segoeui{'b' if bold else ''}.ttf",
            rf"C:\Windows\Fonts\arial{'bd' if bold else ''}.ttf",
        ]:
            if Path(cand).exists():
                return ImageFont.truetype(cand, size)
        return ImageFont.load_default()

    f_hdr = load_font(30, bold=True)
    f_sub = load_font(20, bold=False)
    f_cap = load_font(21, bold=True)
    f_cap_sub = load_font(16, bold=False)

    panels = [
        (
            RENDERS_DIR / "hero_v3_tripod_universal_iso.png",
            "1. v3.0 Direct-Hub Triple-Lock",
            "No Y-fork! Tri-wing crown + M10 tie-rod + M6 lock",
            (56, 189, 248),
        ),
        (
            RENDERS_DIR / "v3_direct_hub_cutaway.png",
            "2. Zero-Play Internal Section",
            "Flush M10, blind M6 pocket, 3.8 mm crush gap",
            (251, 191, 36),
        ),
        (
            RENDERS_DIR / "hero_v3_tripod_motorized.png",
            "3. Direct 6xM8 Motorized Az/El",
            "Bolts straight on + NOAA 35 mm + 16xM5 + 4xM6",
            (74, 222, 128),
        ),
    ]

    pw, ph = 540, 440
    pad = 22
    top_h = 92
    cap_h = 68
    w = pad * 4 + pw * 3
    h = top_h + pad + cap_h + ph + pad

    banner = Image.new("RGB", (w, h), (13, 17, 23))
    draw = ImageDraw.Draw(banner)
    draw.rectangle([0, 0, w, top_h], fill=(22, 27, 34))
    draw.text((pad, 14), "Meade Infinity 70 — v3.0 Direct-Hub Triple-Lock Universal Base", fill=(240, 246, 252), font=f_hdr)
    draw.text((pad, 52), "Y-Fork Removed | 14/14 = 0.000 mm3 Verified | Direct 6xM8 Motorized Az/El, 16xM5, 4xM6, 137 MHz NOAA & 1/4-20", fill=(139, 148, 158), font=f_sub)

    for idx, (img_path, title, sub, accent) in enumerate(panels):
        x0 = pad + idx * (pw + pad)
        y0 = top_h + pad
        draw.rectangle([x0, y0, x0 + pw, y0 + cap_h], fill=(30, 38, 50))
        draw.text((x0 + 14, y0 + 8), title, fill=accent, font=f_cap)
        draw.text((x0 + 14, y0 + 38), sub, fill=(203, 213, 225), font=f_cap_sub)
        with Image.open(img_path) as im:
            fitted = ImageOps.fit(im.convert("RGB"), (pw, ph), method=Image.Resampling.LANCZOS)
            banner.paste(fitted, (x0, y0 + cap_h))
        draw.rectangle([x0, y0, x0 + pw, y0 + cap_h + ph], outline=(48, 54, 61), width=2)

    out = RENDERS_DIR / "showcase_banner.png"
    banner.save(out, quality=95)
    print(f"[Pillow] Banner -> {out.relative_to(REPO_ROOT)}", flush=True)


def main() -> None:
    if not OPENSCAD_COM.exists():
        raise FileNotFoundError(f"OpenSCAD CLI not found at {OPENSCAD_COM}")

    # 1. Export modular PBR STLs for docs/models/ (v3.0 Direct-Hub + legacy v2.1)
    pbr_exports = [
        ("part_v3_tripod_alu", "v3_tripod_aluminum.stl"),
        ("part_v3_tripod_black", "v3_tripod_black.stl"),
        ("part_v3_universal_base", "v3_universal_base.stl"),
        ("part_v3_bottom_hardware", "v3_bottom_hardware.stl"),
        ("part_v3_noaa_payload", "v3_noaa_vdipole.stl"),
    ]
    for part_name, filename in pbr_exports:
        export_stl(part_name, DOCS_MODELS_DIR / filename)

    # 2. Export GitHub native 3D preview showcase STL (v3.0 Direct-Hub)
    export_stl("scene_v3_tripod_universal", SHOWCASE_STL_DIR / "meade_infinity70_v3_direct_hub_tripod.stl")

    # 3. Render high-resolution colored PNG previews (v3.0 Direct-Hub)
    render_png(
        "scene_v3_tripod_universal",
        RENDERS_DIR / "hero_v3_tripod_universal_iso.png",
        camera="0,0,0,72,0,34,100",
        viewall=True,
    )
    render_png(
        "scene_v3_tripod_noaa",
        RENDERS_DIR / "hero_v3_tripod_noaa.png",
        camera="0,0,0,66,0,28,100",
        viewall=True,
    )
    render_png(
        "scene_v3_tripod_motorized_telescope",
        RENDERS_DIR / "hero_v3_tripod_motorized.png",
        camera="0,0,0,70,0,38,100",
        viewall=True,
        extra_defs={"demo_az": -28, "demo_el": 28},
    )

    # 4. Build 3-panel showcase banner
    build_showcase_banner()
    print("All v3.0 assets built successfully.")


if __name__ == "__main__":
    main()
