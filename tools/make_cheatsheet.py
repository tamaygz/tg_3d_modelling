#!/usr/bin/env python3
"""Draw a project's settings cheatsheet: views of the model with an arrow for each setting, and every
Customizer setting with its description.

    python3 tools/make_cheatsheet.py <project> [<project> ...]

The model lists what to draw in two tables after `report` (evaluated with each view's settings):

    cheatsheet_views = [[key, title, camera, assignments], ...]
        camera: "front" (X right, Z up), "side" (seen from +X: Y right, Z up) or "top" (X right, Y up);
        assignments: "" or "name = value; name = 'text'" for that view only (single quotes for strings)
    cheatsheet = [[key, setting, [a, b], [a, b], [dx, dy]], ...]
        two points in that view's plane (mm): an arrow between them, or a pointer when they are the same;
        the optional [dx, dy] moves the label (points)

Writes <project>/images/<project>_cheatsheet.png. The configurator pages link it when it exists.

Needs, like make_screenshots.py: OpenSCAD (the snapshot from setup_openscad.py for the model, `openscad` on PATH
under `xvfb-run` for the pictures; Linux / Claude Code on the web / CI), Python trimesh, matplotlib and Pillow;
ImageMagick `convert` only shrinks the PNG and is skipped when missing.
"""
import json, re, subprocess, sys, tempfile, textwrap
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import setup_openscad
from make_configurator import parse_params

ROOT = Path(__file__).resolve().parent.parent
CAM = {"front": ("90,0,0", (0, 2)), "side": ("90,0,90", (1, 2)), "top": ("0,0,0", (0, 1))}
PX = (1400, 1050)


def tables(scad: Path, assigns=""):
    probe = scad.with_name("_cheat_probe.scad")
    probe.write_text(f"include <{scad.name}>\necho(CHEAT_JSON=[cheatsheet_views, cheatsheet]);\n")
    try:
        with tempfile.TemporaryDirectory() as t:
            echo = Path(t) / "x.echo"
            subprocess.run(setup_openscad.cmd() + ["-o", str(echo), "-D", 'part="__none__"'] + defines(assigns) + [str(probe)],
                           capture_output=True, text=True, timeout=600)
            txt = echo.read_text() if echo.exists() else ""
    finally:
        probe.unlink(missing_ok=True)
    m = re.search(r"CHEAT_JSON = (\[.*\])\s*$", txt, re.M)
    if not m:
        sys.exit(f"{scad.name}: no cheatsheet_views / cheatsheet tables")
    return json.loads(m.group(1))


def defines(assigns):
    out = []
    for a in re.split(r';(?=(?:[^"]*"[^"]*")*[^"]*$)', assigns or ""):
        if a.strip():
            out += ["-D", a.strip().replace(" = ", "=").replace("'", '"')]   # 'text' in the model's table: OpenSCAD's echo does not escape quotes
    return out


def render_view(scad: Path, camera, assigns, tmp: Path, key):
    """Picture cropped to the model, and the model's box in the view's plane (mm)."""
    from PIL import Image
    d = defines(assigns) + ["-D", "ghosts=false"]
    stl, png = tmp / f"{key}.stl", tmp / f"{key}.png"
    subprocess.run(setup_openscad.cmd() + ["-o", str(stl)] + d + [scad.name], cwd=scad.parent, capture_output=True, timeout=1200)
    subprocess.run(["xvfb-run", "-a", "openscad", "-o", str(png), f"--imgsize={PX[0]},{PX[1]}", "--viewall", "--autocenter",
                    f"--camera=0,0,0,{CAM[camera][0]},0", "--projection=o", "--colorscheme=Tomorrow"] + d + [scad.name],
                   cwd=scad.parent, capture_output=True, timeout=600)
    import trimesh
    lo, hi = trimesh.load(stl).bounds
    img = Image.open(png).convert("RGB")
    bg = img.getpixel((0, 0))
    mask = Image.eval(Image.merge("RGB", [c.point(lambda p, b=b: 255 if abs(p - b) > 6 else 0) for c, b in zip(img.split(), bg)]).convert("L"), lambda p: 255 if p else 0)
    img = img.crop(mask.getbbox())
    i, j = CAM[camera][1]
    return img, (lo[i], hi[i], lo[j], hi[j])


def draw(scad: Path):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    views, rows = tables(scad)
    params = parse_params(scad.read_text())
    n = len(views)
    cols = min(3, n)
    vrows = (n + cols - 1) // cols
    fig = plt.figure(figsize=(7 * cols, 6 * vrows + 0.3 * len(params) / 2 + 2), dpi=110)
    gs = fig.add_gridspec(vrows + 1, cols, height_ratios=[6] * vrows + [0.3 * len(params) / 2 + 1.5])
    with tempfile.TemporaryDirectory() as t:
        for k, (key, title, camera, assigns) in enumerate(views):
            img, (x0, x1, y0, y1) = render_view(scad, camera, assigns, Path(t), key)
            ax = fig.add_subplot(gs[k // cols, k % cols])
            rows = tables(scad, assigns)[1]                 # sizes as they are in this view
            ax.imshow(img, extent=(x0, x1, y0, y1), interpolation="lanczos")
            pts = [(x0, y0), (x1, y1)]
            for r in rows:
                if r[0] != key:
                    continue
                p, q = r[2], r[3]
                off = r[4] if len(r) > 4 and r[4] else None
                pts += [p, q]
                if abs(p[0] - q[0]) + abs(p[1] - q[1]) < 1e-6:
                    ax.annotate(r[1], p, xytext=off or (18, 18), textcoords="offset points", fontsize=9, color="#b3261e",
                                fontfamily="monospace", arrowprops=dict(arrowstyle="-|>", color="#b3261e", lw=1),
                                bbox=dict(boxstyle="round,pad=0.2", fc="white", ec="#b3261e", lw=0.6))
                else:
                    ax.annotate("", q, p, arrowprops=dict(arrowstyle="<|-|>", color="#1b4fa8", lw=1.2, shrinkA=0, shrinkB=0))
                    ax.annotate(r[1], ((p[0] + q[0]) / 2, (p[1] + q[1]) / 2), xytext=off or (0, 6), textcoords="offset points",
                                ha="center", fontsize=9, color="#1b4fa8", fontfamily="monospace",
                                bbox=dict(boxstyle="round,pad=0.2", fc="white", ec="#1b4fa8", lw=0.6))
            xs, ys = [p[0] for p in pts], [p[1] for p in pts]
            m = 0.08 * max(max(xs) - min(xs), max(ys) - min(ys))
            ax.set_xlim(min(xs) - m, max(xs) + m)
            ax.set_ylim(min(ys) - m, max(ys) + m)
            ax.set_aspect("equal")
            ax.set_title(title, fontsize=12, loc="left")
            ax.tick_params(labelsize=7)
            ax.grid(alpha=0.15)
    ax = fig.add_subplot(gs[vrows, :])
    ax.axis("off")
    lines, sec = [], None
    for p in params:
        if p["section"] != sec:
            sec = p["section"]
            lines.append(("h", sec))
        txt = f'{p["name"]} = {p["raw"]}: {p["comment"]}'
        for i, w in enumerate(textwrap.wrap(txt, 62 * cols // 3 + 8)):
            lines.append(("p", w if i == 0 else "    " + w))
    per = (len(lines) + cols - 1) // cols
    for c in range(cols):
        y = 1.0
        for kind, text in lines[c * per:(c + 1) * per]:
            ax.text(c / cols, y, text, transform=ax.transAxes, va="top", fontsize=10 if kind == "h" else 8.5,
                    fontweight="bold" if kind == "h" else "normal", fontfamily="sans-serif" if kind == "h" else "monospace")
            y -= 1.0 / max(per, 1)
    fig.suptitle(f"{scad.stem.replace('_', ' ')}: settings cheatsheet (default values; arrows in mm)", fontsize=15, x=0.01, ha="left")
    fig.tight_layout()
    out = scad.parent / "images" / f"{scad.stem}_cheatsheet.png"
    out.parent.mkdir(exist_ok=True)
    fig.savefig(out)
    try:
        subprocess.run(["convert", str(out), "-strip", "-colors", "128", str(out)], check=False)
    except OSError:                                     # no ImageMagick: keep the larger PNG
        pass
    return out


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    for name in sys.argv[1:]:
        print(draw(ROOT / "projects" / name / f"{name}.scad").relative_to(ROOT))
