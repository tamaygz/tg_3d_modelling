#!/usr/bin/env python3
"""Marketing pictures for MakerWorld / the README: renders the real models and lays them out with titles.

    python3 tools/make_marketing.py            # all pictures
    python3 tools/make_marketing.py cover      # one (names: see PAGES at the bottom)

Writes 1600 x 1200 PNGs (4:3, MakerWorld's cover ratio) into marketing/images/. Every model is rendered by
OpenSCAD's preview under xvfb at twice the size, its background keyed out, shrunk (anti-aliased) and tinted in a
filament colour, so the pictures always show the current models. Needs openscad, xvfb-run, Pillow and numpy.
The configurator screenshot (page "configurator") also needs Playwright and serves the project folder locally.
"""
import subprocess, sys, tempfile, math, time, os
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "marketing" / "images"
FONT = ROOT / "lib" / "fonts"
W, H = 1600, 1200
BG_TOP, BG_BOT = (24, 32, 42), (44, 58, 72)
ACCENT = (242, 165, 65)
INK, MUTED = (240, 238, 232), (170, 182, 194)
SITE = "tamaygz.github.io/tg_3d_modelling"
FIL = {   # filament-like tints
    "orange": (243, 146, 52), "teal": (38, 176, 160), "white": (226, 222, 212), "red": (214, 72, 72),
    "blue": (66, 128, 214), "green": (104, 186, 88), "yellow": (240, 196, 70), "purple": (146, 108, 214),
    "grey": (150, 160, 170), "wood": (176, 128, 80), "black": (70, 76, 84)}


def font(size, kind="bold"):
    name = {"bold": "Lato-Bold.ttf", "serif": "BookSerif-Bold.ttf", "regular": "LiberationSans-Regular.ttf",
            "sans": "LiberationSans-Bold.ttf"}[kind]
    return ImageFont.truetype(str(FONT / name), size)


# ---------- rendering ----------
def render(scad, defs=(), cam=(58, 28), px=1400, extra=""):
    """Render scad (a path, or source text when `extra` wraps it) and return an RGBA image without background."""
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        src = Path(scad)
        if extra:                       # a wrapper file that includes the model and adds geometry
            w = tmp / "wrap.scad"
            w.write_text(f"include <{src.resolve()}>\n{extra}\n")
            src = w
        img = tmp / "r.png"
        cmd = ["xvfb-run", "-a", "openscad", "-o", str(img), f"--imgsize={2*px},{2*px}", "--viewall", "--autocenter",
               f"--camera=0,0,0,{cam[0]},0,{cam[1]},0", "--colorscheme=DeepOcean"]
        for d in defs:
            cmd += ["-D", d]
        r = subprocess.run(cmd + [str(src)], cwd=src.parent, capture_output=True, text=True)
        if not img.exists():
            raise RuntimeError(f"render failed: {scad} {defs}: {r.stderr[-400:]}")
        a = np.asarray(Image.open(img).convert("RGB")).astype(np.int16)
    bg = a[2, 2]
    key = np.abs(a - bg).sum(axis=2) > 10
    rgba = np.dstack([a.astype(np.uint8), (key * 255).astype(np.uint8)])
    im = Image.fromarray(rgba, "RGBA")
    im = im.crop(im.getbbox())
    im = im.convert("RGBa").resize((max(1, im.width // 2), max(1, im.height // 2)), Image.LANCZOS).convert("RGBA")
    return im


def tint(im, colour, contrast=1.0):
    """Shade an RGBA render in one colour, keeping its light and shadow."""
    a = np.asarray(im).astype(np.float32)
    lum = (0.3*a[..., 0] + 0.59*a[..., 1] + 0.11*a[..., 2]) / 255.0
    m = a[..., 3] > 0
    if m.any():
        lo, hi = np.percentile(lum[m], 2), np.percentile(lum[m], 98)
        lum = np.clip((lum - lo) / max(1e-3, hi - lo), 0, 1) ** contrast
    c = np.array(colour, np.float32)
    dark, light = c*0.28, c*0.72 + 255*0.28
    rgb = dark + (light - dark)*lum[..., None]
    return Image.fromarray(np.dstack([np.clip(rgb, 0, 255), a[..., 3]]).astype(np.uint8), "RGBA")


# ---------- layout ----------
def canvas():
    y = np.linspace(0, 1, H)[:, None]
    base = np.array(BG_TOP)*(1 - y[..., None]) + np.array(BG_BOT)*y[..., None]
    img = np.repeat(base, W, axis=1)
    xx, yy = np.meshgrid(np.linspace(-1, 1, W), np.linspace(-1, 1, H))
    glow = np.exp(-((xx*0.9)**2 + (yy*1.2 - 0.15)**2)*1.6)[..., None]*18        # soft light in the middle
    return Image.fromarray(np.clip(img + glow, 0, 255).astype(np.uint8), "RGB").convert("RGBA")


def shadow(im, r=18, alpha=110):
    s = Image.new("RGBA", (im.width + 4*r, im.height + 4*r), (0, 0, 0, 0))
    mask = im.split()[3].point(lambda v: alpha if v > 0 else 0)
    s.paste((0, 0, 0, 255), (2*r, 2*r), mask)
    return s.filter(ImageFilter.GaussianBlur(r)), 2*r


def place(cv, im, box, drop=True):
    """Fit im into box = (x0, y0, x1, y1), centred, with a soft shadow below."""
    x0, y0, x1, y1 = box
    k = min((x1 - x0)/im.width, (y1 - y0)/im.height)
    im = im.resize((max(1, int(im.width*k)), max(1, int(im.height*k))), Image.LANCZOS)
    x = int(x0 + (x1 - x0 - im.width)/2); y = int(y0 + (y1 - y0 - im.height)/2)
    if drop:
        s, o = shadow(im)
        cv.alpha_composite(s, (x - o + 6, y - o + 14))
    cv.alpha_composite(im, (x, y))
    return (x, y, x + im.width, y + im.height)


def text(d, xy, s, size, kind="bold", fill=INK, anchor="la"):
    d.text(xy, s, font=font(size, kind), fill=fill, anchor=anchor)


def header(cv, title, sub, kicker=None):
    d = ImageDraw.Draw(cv)
    y = 54
    if kicker:
        text(d, (70, y), kicker.upper(), 26, "sans", ACCENT); y += 40
    text(d, (70, y), title, 64, "serif"); y += 84
    if sub:
        text(d, (72, y), sub, 30, "regular", MUTED)
    return d


def footer(cv, s=None):
    d = ImageDraw.Draw(cv)
    d.rectangle((0, H - 64, W, H), fill=(14, 19, 26, 255))
    text(d, (70, H - 32), s or "Free for personal use (CC BY-NC-SA) · OpenSCAD · customize in your browser", 24, "regular", MUTED, "lm")
    text(d, (W - 70, H - 32), SITE, 24, "sans", ACCENT, "rm")


def pill(d, cx, y, s, size=24, fill=(255, 255, 255, 28), ink=INK, kind="sans"):
    f = font(size, kind)
    w = d.textlength(s, font=f)
    d.rounded_rectangle((cx - w/2 - 16, y, cx + w/2 + 16, y + size + 16), radius=(size + 16)//2, fill=fill)
    d.text((cx, y + (size + 16)/2), s, font=f, fill=ink, anchor="mm")


def badge(d, x, y, n):
    d.ellipse((x, y, x + 46, y + 46), fill=ACCENT)
    d.text((x + 23, y + 23), str(n), font=font(26), fill=(24, 32, 42), anchor="mm")


def grid(n_cols, n_rows, top=230, bottom=H - 90, left=50, right=W - 50, label_h=60):
    cw = (right - left)/n_cols; ch = (bottom - top)/n_rows
    return [(left + c*cw, top + r*ch, left + (c + 1)*cw, top + (r + 1)*ch - label_h) for r in range(n_rows) for c in range(n_cols)]


BOX = ROOT / "projects" / "custombox" / "custombox.scad"
ATT = ROOT / "projects" / "attachments" / "attachments.scad"
GAL = ROOT / "projects" / "pattern_gallery" / "pattern_gallery.scad"


SCOOP = ['front_wall=false', 'corners="square"', 'open_drop=35', 'open_slope_style="concave"', 'height=70', 'depth=120', 'width=100']
LABELLED = ['corners="square"', 'compart_cols=3', 'label_wall="front"', 'label_count=3', 'label_text="M3 ; M4 ; M5"',
            'label_icon_side="left"', 'label_icon="screws/screw-flat-top"', 'wall_pattern="triangular_lattice"', 'width=180', 'height=60']


def box(defs, cam=(58, 28)):
    return render(BOX, ['part="box"'] + list(defs), cam)


# ---------- pages ----------
def page_cover():
    cv = canvas()
    looks = [  # (settings, colour)
        (['compart_layout="33,33,33 / 50,50 / 100"', 'height=50'], "orange"),
        (['shape="ellipse"', 'side_wave=2.5', 'side_wave_count=10', 'wall_pattern="voronoi"', 'rim_wave_x_amp=6', 'rim_wave_y_amp=6',
          'rim_wave_x_count=2', 'rim_wave_y_count=2'], "white"),
        (['corners="square"', 'corner_fill="solid"', 'wall_pattern="girih_star_cross"', 'wall_cell=26', 'lid="inset"', 'lid_grip="knob"',
          'part="all"'], "blue"),
        (['corner_fill="solid"', 'wall_pattern="basket_weave"', 'wall_mode="open_lattice"', 'corner_r=10'], "red"),
        (['compart_rows=2', 'compart_cols=3', 'rise_back=20', 'rim_wave_x_amp=5', 'rim_wave_x_count=1.5', 'divider_notch=14',
          'notch_front=14', 'wall_pattern="triangular_lattice"', 'width=160', 'depth=100'], "teal"),
        (SCOOP + ['label_wall="left"', 'label_text="M4"', 'label_pt=30', 'label_pos="center"', 'label_icon_side="left"',
                  'label_icon="screws/screw-flat-top"', 'part="all"', 'cam=1'], "green")]
    d = ImageDraw.Draw(cv)
    text(d, (W/2, 70), "ONE BOX TO RULE THEM ALL", 30, "sans", ACCENT, "ma")
    text(d, (W/2, 112), "The Box Generator", 92, "serif", INK, "ma")
    text(d, (W/2, 228), "Any size · 16 patterns · compartments · scoop bins · labels · snap-in mounts", 32, "regular", MUTED, "ma")
    cells = grid(3, 2, top=290, bottom=H - 160, label_h=0)
    for (defs, col), c in zip(looks, cells):
        cam = (62, -55) if 'cam=1' in defs else (58, 28)              # cam=1: look into the open front
        place(cv, tint(box([x for x in defs if x != 'cam=1'], cam), FIL[col]), (c[0] + 24, c[1] + 12, c[2] - 24, c[3] - 12))
    d = ImageDraw.Draw(cv)
    pill(d, W/2, H - 148, "Customize it free in your browser  →  no install, no account", 28, fill=(*ACCENT, 255), ink=(24, 32, 42))
    footer(cv)
    return cv


def page_evolution():
    cv = canvas()
    header(cv, "From plain box to organizer", "Every step is a setting, not a new model", "One model, every container")
    steps = [
        (['corners="square"', 'corner_fill="solid"', 'wall_mode="solid"', 'back_mode="solid"', 'front_mode="solid"'], "1  Plain box", "size, corners, wall thickness", "white"),
        (['wall_pattern="hex_honeycomb"'], "2  Pattern", "16 patterns × 6 ways to apply them", "orange"),
        (['rise_back=25', 'rim_wave_x_amp=6', 'rim_wave_x_count=1.5'], "3  Slopes & waves", "raise any wall, wavy rim", "yellow"),
        (['rise_back=25', 'notch_front=16', 'notch_front_w=50', 'wall_pattern="triangular_lattice"'], "4  Notches", "grip or pour lip in any wall", "teal"),
        (['rise_back=25', 'notch_front=16', 'notch_front_w=50', 'wall_pattern="triangular_lattice"', 'compart_layout="33,33,33 / 50,50 / 100"',
          'divider_notch=10'], "5  Compartments", "grid or % layout per row", "blue"),
        (['attach_type="skadis"', 'attach_size="M"', 'height=80', 'wall_pattern="triangular_lattice"', 'part="all"', 'compart_rows=2'],
         "6  Mount it", "Skådis, wall, clamp, magnet…", "purple")]
    cells = grid(3, 2, top=250, label_h=90)
    d = ImageDraw.Draw(cv)
    for i, ((defs, title, sub, col), c) in enumerate(zip(steps, cells)):
        cam = (62, 150) if i == 5 else (58, 28)
        im = render(BOX, ['part="box"'] + defs, cam) if i < 5 else render(BOX, defs, cam)
        r = place(cv, tint(im, FIL[col]), (c[0] + 30, c[1] + 10, c[2] - 30, c[3] - 10))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 10), title, 32, "bold", INK, "ma")
        text(d, (cx, c[3] + 50), sub, 24, "regular", MUTED, "ma")
        if i % 3 < 2:
            ax = c[2] - 6; ay = (c[1] + c[3])/2
            d.polygon([(ax - 14, ay - 16), (ax + 8, ay), (ax - 14, ay + 16)], fill=ACCENT)
    footer(cv)
    return cv


PATTERNS = ["hex_honeycomb", "square_grid", "diamond_lattice", "triangular_lattice", "cube_rosette", "basket_weave", "tri_weave",
            "voronoi", "sandy", "fish_scales", "truchet_arcs", "girih_star_cross", "asanoha", "flowing_waves", "concentric_ripples", "fluted"]
NICE = {"hex_honeycomb": "Honeycomb", "square_grid": "Square grid", "diamond_lattice": "Diamond", "triangular_lattice": "Triangles",
        "cube_rosette": "Cube rosette", "basket_weave": "Basket weave", "tri_weave": "Kagome weave", "voronoi": "Voronoi", "sandy": "Sandy stone",
        "fish_scales": "Fish scales", "truchet_arcs": "Truchet arcs", "girih_star_cross": "Girih stars", "asanoha": "Asanoha",
        "flowing_waves": "Waves", "concentric_ripples": "Ripples", "fluted": "Fluted / reeded"}


def page_patterns():
    cv = canvas()
    header(cv, "16 patterns, 6 ways to apply them", "cut through · open lattice · raised · recessed · overlay · solid — on walls, floors, lids",
           "Pattern library")
    g = grid(6, 3, top=250, label_h=52)
    cells = g[:12] + g[13:17]                                     # 16 patterns: the last row of four centred
    cols = ["orange", "teal", "white", "blue", "red", "yellow", "green", "purple", "white", "orange", "teal", "white", "blue", "red", "yellow", "green"]
    for p, c, col in zip(PATTERNS, cells, cols):
        mode = {"truchet_arcs": "raised", "fluted": "raised", "flowing_waves": "through_cut", "basket_weave": "open_lattice",
                "tri_weave": "open_lattice", "sandy": "raised"}.get(p, "through_cut")
        more = {"concentric_ripples": ["ripple_spokes=6"], "fluted": ["flute_style=\"fluted\"", "cell=8"],
                "flowing_waves": ["wave_amplitude=5"], "sandy": ["relief=1.6", "cell=11"]}.get(p, [])
        im = render(GAL, ['view="sample"', f'pattern="{p}"', f'mode="{mode}"', 'sample_w=70', 'sample_h=70', 'sample_shape="rounded"'] + more,
                    (40, 8))
        place(cv, tint(im, FIL[col], 0.9), (c[0] + 18, c[1] + 6, c[2] - 18, c[3] - 6))
        d = ImageDraw.Draw(cv)
        text(d, ((c[0] + c[2])/2, c[3] + 8), NICE[p], 26, "bold", INK, "ma")
    footer(cv)
    return cv


def page_compartments():
    cv = canvas()
    header(cv, "Compartments, your way", "A grid, or type the sizes in % per row — dividers follow the rim and match the walls", "Organizers")
    looks = [(['compart_rows=2', 'compart_cols=3'], 'compart_rows = 2, compart_cols = 3', "teal"),
             (['compart_layout="33,33,33 / 50,50 / 100"'], '"33,33,33 / 50,50 / 100"', "orange"),
             (['compart_layout="50,50 / 25,25,25,25 / 100"', 'compart_order="columns"', 'width=150', 'divider_notch=12'],
              'columns: "50,50 / 25,25,25,25 / 100"', "blue"),
             (['shape="ellipse"', 'compart_layout="30,70 / 100"', 'compart_sizes="40,60"', 'divider_pattern="solid"', 'divider_drop=12',
               'wall_pattern="voronoi"'], '"30,70 / 100", sizes "40,60"', "white")]
    cells = grid(2, 2, top=250, label_h=70)
    for (defs, code, col), c in zip(looks, cells):
        place(cv, tint(box(['height=50'] + defs, (52, 25)), FIL[col]), (c[0] + 40, c[1] + 10, c[2] - 40, c[3] - 6))
        d = ImageDraw.Draw(cv)
        pill(d, (c[0] + c[2])/2, c[3] + 12, code, 24, fill=(0, 0, 0, 90), ink=ACCENT, kind="regular")
    footer(cv)
    return cv


ATT_TYPES = [("wall", "Wall", "2 countersunk screws"), ("keyhole", "Keyhole", "hang on one screw"),
             ("skadis", "Skådis", "IKEA pegboard"), ("hook", "Hook", "over a rail or door"),
             ("magnet", "Magnet", "8 × 2 mm magnets"), ("stand", "Stand", "lean on a desk"),
             ("flat", "Flat", "glue or tape"), ("roof", "Ceiling", "hang from above"),
             ("slide", "Slide track", "slide along a rail"), ("fin", "Fin", "push between cushions"),
             ("clamp", "Clamp", "desk edge, printed screw"), ("pipe", "Pipe claw", "snaps onto tubes")]


JOINTS = [(['attach_type="wall"', 'attach_joint="ball"'], "Ball joint", "turn, tilt, lock with a ring", (60, 35)),
          (['attach_type="wall"', 'attach_joint="angle"', 'attach_angle=30'], "Angle joint", "fixed wedge, ±75°", (110, 120))]


def page_attachments():
    cv = canvas()
    header(cv, "One socket. Twelve ways to mount.", "The same snap-in socket in every host, back or floor: swap plates any time, add a ball or angle joint",
           "Attachment system")
    cells = grid(5, 3, top=250, label_h=78)
    cols = ["grey", "grey", "white", "orange", "red", "teal", "yellow", "blue", "purple", "green", "black", "orange",
            "teal", "red", "wood"]
    extra = 'plate(); attach_all("all", attach_type, attach_size, [0], 0, a_opts, joint=attach_joint, skip_plates=true);'
    tiles = [([f'attach_type="{t}"'], name, sub, (125, 35) if t in ("magnet", "keyhole", "flat") else (60, 35))  # their features face the wall: show that side
             for t, name, sub in ATT_TYPES] + JOINTS
    for (defs, name, sub, cam), c, col in zip(tiles, cells, cols):
        im = render(ATT, defs + ['part="none"', 'attach_size="M"'], cam, extra=extra)
        place(cv, tint(im, FIL[col]), (c[0] + 22, c[1] + 6, c[2] - 22, c[3] - 4))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 6), name, 26, "bold", INK, "ma")
        text(d, (cx, c[3] + 40), sub, 20, "regular", MUTED, "ma")
    c = cells[14]                                          # the test coupon: print it first
    im = render(ATT, ['part="coupon"', 'attach_size="M"'], (125, 35))   # socket side up
    place(cv, tint(im, FIL["wood"]), (c[0] + 40, c[1] + 30, c[2] - 40, c[3] - 20))
    d = ImageDraw.Draw(cv)
    cx = (c[0] + c[2])/2
    text(d, (cx, c[3] + 6), "Test coupon", 26, "bold", ACCENT, "ma")
    text(d, (cx, c[3] + 40), "print first: check the snap", 20, "regular", MUTED, "ma")
    footer(cv)
    return cv


def page_family():
    cv = canvas()
    header(cv, "Built on one shared library", "Holders, planters, organizers and lights reuse the same patterns, walls and mounts",
           "More from the repo")
    P = ROOT / "projects"
    items = [(P/"earbuds"/"earbuds.scad", ['part="holder"', 'rise_back=10'], (62, 28), "Earbud case holder", "presets incl. Soundcore P31i", "white"),
             (P/"sunglasses"/"sunglasses.scad", ['part="holder"'], (62, 28), "Sunglasses tray", "with nose support", "teal"),
             (P/"scoreboard"/"scoreboard.scad", [], (40, 10), "Sliding scoreboard", "wall-mounted, styles & presets", "wood"),
             (P/"planter"/"planter.scad", [], (62, 28), "Self-watering planter", "reservoir, wick, water-level float", "own"),
             (P/"led_kit"/"led_kit.scad", [], (55, 30), "LED strip kit", "tracks, diffusers, cable clips", "grey"),
             (P/"pattern_gallery"/"pattern_gallery.scad", ['view="box"'], (58, 28), "Pattern gallery", "test bench for every pattern", "orange")]
    cells = grid(3, 2, top=250, label_h=90)
    for (scad, defs, cam, title, sub, col), c in zip(items, cells):
        im = render(scad, defs, cam)
        if col in ("wood", "green", "own"):
            im = im                                           # multi-colour models keep their own colours
        else:
            im = tint(im, FIL[col])
        place(cv, im, (c[0] + 30, c[1] + 10, c[2] - 30, c[3] - 10))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 10), title, 30, "bold", INK, "ma")
        text(d, (cx, c[3] + 50), sub, 23, "regular", MUTED, "ma")
    footer(cv)
    return cv


def page_configurator():
    """Screenshot of the browser configurator with a compartment layout, framed."""
    import http.server, threading, functools
    folder = ROOT / "projects" / "custombox"
    class Quiet(http.server.SimpleHTTPRequestHandler):
        def log_message(self, *a):
            pass
    handler = functools.partial(Quiet, directory=str(folder))
    srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    shot = OUT / "_configurator_raw.png"
    js = f"""
const {{ chromium }} = require('playwright');
(async () => {{
  const b = await chromium.launch({{ args: ['--use-gl=swiftshader', '--enable-webgl', '--ignore-gpu-blocklist'] }});
  const p = await b.newPage({{ viewport: {{ width: 1440, height: 900 }}, deviceScaleFactor: 2 }});
  await p.goto('http://127.0.0.1:{srv.server_address[1]}/custombox_configurator.html');
  await p.waitForTimeout(2500);
  const sets = {{ compart_layout: '33,33,33 / 50,50 / 100', rise_back: '20', divider_notch: '10', notch_front: '12' }};
  for (const [k, v] of Object.entries(sets)) await p.fill('#p_' + k, v);
  await p.click('#gen');
  await p.waitForFunction(() => /Done|failed/.test(document.querySelector('#status').textContent), null, {{ timeout: 600000 }});
  await p.waitForTimeout(1200);
  await p.$eval('#p_compart_layout', e => e.scrollIntoView({{ block: 'center' }}));
  await p.waitForTimeout(300);
  await p.screenshot({{ path: '{shot}' }});
  await b.close();
}})();
"""
    with tempfile.NamedTemporaryFile("w", suffix=".js", delete=False) as f:
        f.write(js); jsf = f.name
    try:
        subprocess.run(["node", jsf], check=True, timeout=900)
    finally:
        srv.shutdown(); os.unlink(jsf)
    cv = canvas()
    header(cv, "Customize in your browser", "The real OpenSCAD runs on the page: change a setting, press Generate, download the STL",
           "No install · no account")
    sc = Image.open(shot).convert("RGBA")
    shot.unlink()
    box_ = (110, 260, W - 110, H - 110)
    k = min((box_[2] - box_[0])/sc.width, (box_[3] - box_[1])/sc.height)
    sc = sc.resize((int(sc.width*k), int(sc.height*k)), Image.LANCZOS)
    x = int((W - sc.width)/2); y = box_[1]
    frame = Image.new("RGBA", (sc.width + 16, sc.height + 16), (255, 255, 255, 0))
    ImageDraw.Draw(frame).rounded_rectangle((0, 0, frame.width - 1, frame.height - 1), 14, fill=(10, 14, 20, 255))
    s, o = shadow(frame, 24, 140)
    cv.alpha_composite(s, (x - 8 - o + 8, y - 8 - o + 18))
    cv.alpha_composite(frame, (x - 8, y - 8))
    m = Image.new("L", sc.size, 0); ImageDraw.Draw(m).rounded_rectangle((0, 0, sc.width - 1, sc.height - 1), 8, fill=255)
    cv.paste(sc, (x, y), m)
    footer(cv)
    return cv


def page_showcase():
    """The plates of marketing/showcase.3mf (run tools/make_showcase_3mf.py first), read back from the file."""
    import zipfile, xml.etree.ElementTree as ET
    z = zipfile.ZipFile(ROOT / "marketing" / "showcase.3mf")
    ns = "{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}"
    model = ET.fromstring(z.read("3D/3dmodel.model")); cfg = ET.fromstring(z.read("Metadata/model_settings.config"))
    plates = [(pl.find("metadata[@key='plater_name']").get("value"),
               [int(mi.find("metadata[@key='object_id']").get("value")) for mi in pl.findall("model_instance")]) for pl in cfg.findall("plate")]
    objs = {int(o.get("id")): o for o in model.find(ns + "resources")}
    cv = canvas()
    header(cv, "A print-ready 3MF with 6 plates", "Organizers, a labelled scoop bin, holders, every attachment plate and pattern samples, for a 256 mm bed",
           "showcase.3mf")
    cells = [(60, 250, 560, 680), (560, 250, 1060, 680), (1060, 250, 1560, 680), (60, 700, 560, 1110), (560, 700, 1060, 1110), (1060, 700, 1560, 1110)]
    cols = ["orange", "teal", "green", "white", "blue", "yellow"]
    for (name, ids), c, col in zip(plates, cells, cols):
        with tempfile.TemporaryDirectory() as tmp:
            tri = []
            for i in ids:
                o = objs[i]
                v = np.array([[float(x.get(a)) for a in "xyz"] for x in o.iter(ns + "vertex")])
                f = np.array([[int(t.get(a)) for a in ("v1", "v2", "v3")] for t in o.iter(ns + "triangle")])
                tri.append(v[f])
            tri = np.concatenate(tri)
            stl = Path(tmp) / "p.stl"
            with open(stl, "w") as fh:
                fh.write("solid p\n" + "".join("facet normal 0 0 0\nouter loop\n" + "".join("vertex %f %f %f\n" % tuple(p) for p in t)
                                                + "endloop\nendfacet\n" for t in tri) + "endsolid p\n")
            scad = Path(tmp) / "p.scad"
            scad.write_text(f'color("#c8ccd0") translate([0, 0, -1.2]) cube([256, 256, 1.2]); color("#f0a040") import("{stl}");\n')
            both = render(scad, (), (50, 20), px=900)
        im = tint(both, FIL[col])
        place(cv, im, (c[0] + 20, c[1], c[2] - 20, c[3] - 50))
        d = ImageDraw.Draw(cv)
        text(d, ((c[0] + c[2])/2, c[3] - 40), name, 28, "bold", INK, "ma")
    footer(cv)
    return cv


def icon_image(name, size, colour):
    """An icon of lib/icons/icons_data.scad drawn flat in one colour (RGBA, size px square)."""
    import json
    for line in (ROOT / "lib" / "icons" / "icons_data.scad").read_text().splitlines():
        if line.startswith(f'  ["{name}",'):
            regs = json.loads(line.strip().rstrip(","))[2]
            break
    else:
        raise KeyError(name)
    k = 4*size/24
    m = Image.new("L", (4*size, 4*size), 0)
    for pts, paths in regs:
        r = Image.new("L", m.size, 0); dr = ImageDraw.Draw(r)
        for n, path in enumerate(paths):
            dr.polygon([(pts[i][0]*k, (24 - pts[i][1])*k) for i in path], fill=0 if n else 255)
        m = Image.fromarray(np.maximum(np.asarray(m), np.asarray(r)))
    im = Image.new("RGBA", m.size, (*colour, 255)); im.putalpha(m)
    return im.resize((size, size), Image.LANCZOS)


def page_bins():
    """Open bins (walls switched off, rim sloping to the open side) and slide-in label plates with icons."""
    cv = canvas()
    header(cv, "Open bins & labels", "Leave out any wall, slope the rim down to it, and slide a label with an icon onto the front",
           "Scoop bins · drawers · labels")
    looks = [(SCOOP + ['wall_pattern="hex_honeycomb"'], (62, -55), "Scoop bin", "open front, concave slope", "orange"),
             (LABELLED + ['part="all"'], (70, -20), "Labelled organizer", "one plate per compartment", "teal"),
             (['left_wall=false', 'right_wall=false', 'open_drop=30', 'open_slope_style="s_curve"', 'corners="square"',
               'wall_pattern="flowing_waves"', 'wall_mode="raised"', 'width=160', 'depth=90', 'height=70'], (62, 28),
              "Open-ended tray", "both sides open, s-curve slope", "white")]
    cells = grid(3, 1, top=250, bottom=700, label_h=90)
    for (defs, cam, title, sub, col), c in zip(looks, cells):
        im = render(BOX, (['part="box"'] if 'part="all"' not in defs else []) + defs, cam)
        place(cv, tint(im, FIL[col]), (c[0] + 30, c[1] + 10, c[2] - 30, c[3] - 10))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 10), title, 30, "bold", INK, "ma")
        text(d, (cx, c[3] + 50), sub, 23, "regular", MUTED, "ma")
    # the label plate on its own, in its two colours: plate + raised text, and the icon
    src = (f'use <{ROOT}/lib/label.scad>\nuse <{ROOT}/lib/fonts.scad>\nf = font_for("sans bold"); w = label_auto_w("SCREWS", 36, f, "left"); h = label_h(36);\n'
           'color("#e6e2d8") { label_plate(w, h); label_text("SCREWS", w, h, 36, f, "left"); }\n'
           'color("#303438") label_icon("screws/screw-flat-top", w, h, 36, "left");')
    with tempfile.TemporaryDirectory() as tmp:
        f = Path(tmp) / "l.scad"; f.write_text(src)
        plate = render(f, (), (30, 0), px=900)
    place(cv, plate, (80, 780, 640, 990))
    d = ImageDraw.Draw(cv)
    text(d, (360, 1010), "Slides in from the top · text in pt · icon as 2nd colour", 23, "regular", MUTED, "ma")
    # a few of the 115 icons, one column per category, drawn from the library's polygon data
    cats = [("tools", ["wrench", "hammer", "pliers"]), ("diy", ["brush", "scissors-cutting", "magnet"]),
            ("electronics", ["chip", "resistor", "battery"]), ("arduino", ["developer-board", "usb", "led-outline"]),
            ("3D printing", ["printer-3d-nozzle", "cube-outline", "layers-triple"]), ("screws", ["screw-flat-top", "nut", "bolt"]),
            ("household", ["silverware-fork-knife", "spray-bottle", "pill"]), ("general", ["home", "star", "key"])]
    folder = {"3D printing": "3dprint"}
    x0, x1, y0, s_ = 700, W - 60, 770, 64
    cw = (x1 - x0)/len(cats)
    for i, (cat, names) in enumerate(cats):
        for j, n in enumerate(names):
            ic = icon_image(f"{folder.get(cat, cat)}/{n}", s_, FIL[["orange", "teal", "yellow", "blue", "purple", "white", "green", "red"][i]])
            cv.alpha_composite(ic, (int(x0 + (i + 0.5)*cw - s_/2), y0 + j*80))
        d = ImageDraw.Draw(cv)
        text(d, (x0 + (i + 0.5)*cw, y0 + 3*80 + 4), cat, 20, "regular", MUTED, "ma")
    text(d, ((x0 + x1)/2, 1060), "115 icons in 8 categories", 26, "bold", INK, "ma")
    footer(cv)
    return cv


def page_stacking():
    """Stacking: the three styles of lib/stack.scad, each as a stack of boxes, and a cut through each joint."""
    cv = canvas()
    header(cv, "Stack them", "Boxes of one size stand on each other and stay put: pick how, no supports needed",
           "Stacking · foot · collar · pegs")
    looks = [(['stack="foot"', 'stack_show=2', 'corners="square"', 'corner_r=6', 'compart_cols=2', 'wall_pattern="triangular_lattice"',
               'label_wall="front"', 'label_text="SCREWS"', 'height=45'], "Foot", "steps in, sits in the rim below", "orange"),
             (['stack="collar"', 'stack_show=2', 'shape="ellipse"', 'wall_pattern="voronoi"', 'width=110', 'depth=80', 'height=40'],
              "Collar", "flat bottom sits in a rim collar", "teal"),
             (['stack="pegs"', 'stack_show=2', 'corners="square"', 'corner_fill="solid"', 'wall_pattern="square_grid"', 'height=40'],
              "Pegs", "pegs on corner posts, sockets below", "yellow")]
    cells = grid(3, 1, top=240, bottom=860, label_h=100)
    for (defs, title, sub, col), c in zip(looks, cells):
        im = render(BOX, ['part="all"'] + defs, (68, 25))
        place(cv, tint(im, FIL[col]), (c[0] + 30, c[1] + 10, c[2] - 30, c[3] - 10))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 14), title, 34, "bold", INK, "ma")
        text(d, (cx, c[3] + 58), sub, 24, "regular", MUTED, "ma")
    ex = ROOT / "lib" / "examples" / "stack_styles.scad"
    cut = render(ex, (), (80, 10), px=1100)
    place(cv, tint(cut, FIL["white"]), (180, 900, W - 180, 1080))
    d = ImageDraw.Draw(cv)
    text(d, (W/2, 1092), "cut open: two boxes of each style, 0.3 mm play, 45° faces", 22, "regular", MUTED, "ma")
    footer(cv)
    return cv


PLANTER = ROOT / "projects" / "planter" / "planter.scad"


def page_planter():
    """The self-watering planter in six looks, in its own colours."""
    cv = canvas()
    header(cv, "Self-watering planter", "Reservoir, wick basket, air gap and a float that pops up when there is water",
           "Customizable pot")
    looks = [([], "Raised honeycomb band", "flower float, wavy bead line"),
             (['style_preset="terracotta"', 'topper="sun"'], "Terracotta", "rolled lip, plain band"),
             (['style_preset="reef"', 'band_from=20', 'band_relief=1.6', 'topper="heart"'], "Reef stone", "sandy pits and grain"),
             (['shape="polygon"', 'sides=6', 'style_preset="crown"', 'topper="star"'], "Hexagon crown", "petal rim, engraved asanoha"),
             (['reservoir="side"', 'topper="drop"', 'saucer=true'], "Sealed side tank", "tops the reservoir up, saucer"),
             (['style_preset="blossom"', 'topper="leaf"', 'leaf_form="sprig"', 'topper_size=30'], "Blossom", "wavy outline, laurel sprig")]
    cells = grid(3, 2, top=250, label_h=90)
    for (defs, title, sub), c in zip(looks, cells):
        im = render(PLANTER, defs, (62, 28))
        place(cv, im, (c[0] + 30, c[1] + 10, c[2] - 30, c[3] - 10))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 10), title, 30, "bold", INK, "ma")
        text(d, (cx, c[3] + 50), sub, 23, "regular", MUTED, "ma")
    footer(cv)
    return cv


RAIL_SCENE = """include <{lib}/core.scad>
use <{lib}/attach.scad>
// three rails joined by puzzle tabs, on a wall at y = 0 (rail frame: along x, wall z = 0 -> scene: wall y = 0, up z)
function grooves(holes, a, b) = [for (x=[a:10:b]) if (len([for (h=holes) if (abs(x - h) < 9) 1]) == 0) x];
module on_wall(x) translate([x, 0, 0]) rotate([90, 0, 0]) children();
color("#d9a93a") {{
  on_wall(0) slide_rail(290, [20, 100, 190, 270], ends=[true, false], joints=["none", "tab"], stops=grooves([20, 100, 190, 270], 20, 280));
  on_wall(290) slide_rail(150, [20, 70, 130], joints=["socket", "tab"], detents=[70], size="S", stops=[]);
  on_wall(440) slide_rail(400, [30, 130, 230, 330, 380], ends=[false, true], joints=["socket", "none"], stops=grooves([30, 130, 230, 330, 380], 10, 390));
}}
color("#c9ced3") {{ on_wall(150) slide_stopper(14); on_wall(450) slide_stopper(14); }}
{boxes}
"""


HANG = [  # (project, settings, x on the rail): what hangs on the rail, left to right
    ("custombox", ['compart_layout="33,33,33 / 50,50"', 'width=130', 'depth=80', 'height=55', 'label_wall="front"', 'label_text="SCREWS"',
                   'label_pt=20', 'label_icon_side="left"', 'label_icon="screws/screw-flat-top"'], 75),
    ("planter", [], 215),
    ("ashtray", [], 360),        # on the snap point
    ("scoreboard", [], 640)]


def hang_on_rail(tmp, name, defs, x):
    """Export a project's parts (with attach_type = slide) and place them so its slide plate sits on the scene's rail
    at x: rail along +X, wall at y = 0, the host towards -y, up = +Z. Returns scad lines, coloured from its parts table."""
    import re
    sys.path.insert(0, str(ROOT / "tools"))
    import setup_openscad
    scad = ROOT / "projects" / name / f"{name}.scad"
    defs = ['attach_type="slide"', 'slide_axis="horizontal"'] + list(defs)
    dd = sum([["-D", d] for d in defs], [])
    probe = tmp / f"_{name}_parts.scad"
    probe.write_text(f'include <{scad}>\necho(PARTS=[for (p=parts) [p[0], p[4]]]);\n')
    out = subprocess.run(setup_openscad.cmd() + ["-o", str(tmp / "x.echo"), "-D", 'part="none"'] + dd + [str(probe)],
                         capture_output=True, text=True)
    parts = re.findall(r'\["(\w+)", "(#\w+)"\]', (tmp / "x.echo").read_text())
    def mesh(stl):
        t = Path(stl).read_text() if Path(stl).exists() else ""
        return np.array([list(map(float, m.groups())) for m in re.finditer(r"vertex\s+(\S+)\s+(\S+)\s+(\S+)", t)]).reshape(-1, 3)
    files = []
    for pid, col in parts:
        if pid.startswith("hw_"):
            continue
        f = tmp / f"{name}_{pid}.stl"
        subprocess.run(setup_openscad.cmd() + ["-o", str(f), "--export-format=asciistl", "-D", f'part="{pid}"'] + dd + [str(scad)],
                       cwd=scad.parent, capture_output=True)
        if len(mesh(f)):
            files.append((pid, col, f))
    track = mesh(tmp / f"{name}_attach_track.stl"); host = np.concatenate([mesh(f) for p, c, f in files if p != "attach_track"])
    lo, hi = track.min(0), track.max(0); ext = hi - lo; c = (lo + hi)/2
    ax = int(np.argmax(ext)); nz = int(np.argmin(ext))                      # along the track, out of the wall
    e_a = np.eye(3)[ax]; e_n = np.eye(3)[nz]*np.sign(c[nz] - host.mean(0)[nz])   # host -> wall
    e_t = np.cross(e_a, e_n)
    w = hi[nz] if e_n[nz] > 0 else lo[nz]                                    # the track's wall face
    m = [[*e_a, x - e_a @ c], [*e_n, -e_n[nz]*w], [*e_t, -e_t @ c]]
    mm = "[" + ", ".join("[" + ", ".join(f"{v:.4f}" for v in r) + "]" for r in m) + ", [0, 0, 0, 1]]"
    body = " ".join(f'color("{col}") import("{f}");' for p, col, f in files if p != "attach_track")
    return f"multmatrix({mm}) {{ {body} }}"


def page_slide_rail():
    """The slide rail: three rails joined by their puzzle tabs with projects of this repo hanging on it."""
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        boxes = [hang_on_rail(tmp, n, d, x) for n, d, x in HANG]
        scene = tmp / "rail.scad"
        scene.write_text(RAIL_SCENE.format(lib=ROOT / "lib", boxes="\n".join(boxes)))
        im = render(scene, (), (58, 352), px=1500)
        head = f'include <{ROOT / "lib"}/core.scad>\nuse <{ROOT / "lib"}/attach.scad>\n'
        details = [  # close-ups in the rail frame
            ('color("#d9a93a") { slide_rail(40, [12], joints=["none", "tab"]); translate([46, 0, 0]) slide_rail(40, [28], joints=["socket", "none"]); }',
             (50, 20), "Puzzle tabs", "join rails to any length"),
            ('color("#d9a93a") slide_rail(70, [35], detents=[35], size="S");', (35, 15), "Snap points", "springs click the box in place"),
            ('color("#d9a93a") slide_rail(40, stops=[20]); color("#c9ced3") translate([20, 0, 0]) slide_stopper(14);',
             (55, 200), "Clip-on stoppers", "low, hidden under the box"),
            ('color("#d9a93a") slide_rail(40, [15], ends=[false, true]);', (50, 30), "Closed ends", "or wall spacers, any screw")]
        tiles = []
        for i, (src, cam, *_rest) in enumerate(details):
            f = tmp / f"detail{i}.scad"; f.write_text(head + src + "\n")
            tiles.append(render(f, (), cam, px=700))
    cv = canvas()
    header(cv, "Slide rail", "Anything with an attachment plate hangs on it: mix and move freely, click into snap points, extend at will",
           "Configurable rail")
    place(cv, im, (40, 230, W - 40, 700))
    cells = grid(4, 1, top=740, bottom=H - 90, label_h=90)
    for (src, cam, title, sub), t, c in zip(details, tiles, cells):
        place(cv, t, (c[0] + 30, c[1] + 10, c[2] - 30, c[3] - 10))
        d = ImageDraw.Draw(cv)
        cx = (c[0] + c[2])/2
        text(d, (cx, c[3] + 10), title, 30, "bold", INK, "ma")
        text(d, (cx, c[3] + 50), sub, 23, "regular", MUTED, "ma")
    footer(cv)
    return cv


PAGES = {"cover": page_cover, "evolution": page_evolution, "patterns": page_patterns, "compartments": page_compartments,
         "attachments": page_attachments, "family": page_family, "configurator": page_configurator,
         "showcase": page_showcase, "planter": page_planter, "slide_rail": page_slide_rail, "bins": page_bins,
         "stacking": page_stacking}
ORDER = ["cover", "evolution", "compartments", "patterns", "attachments", "configurator", "family", "showcase", "planter", "slide_rail", "bins", "stacking"]


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    names = sys.argv[1:] or ORDER
    for n in names:
        t = time.time()
        img = PAGES[n]().convert("RGB")
        path = OUT / f"{ORDER.index(n) + 1:02d}_{n}.png"
        img.save(path, optimize=True)
        print(f"{path.relative_to(ROOT)}  ({path.stat().st_size // 1024} kB, {time.time() - t:.0f} s)")


if __name__ == "__main__":
    main()
