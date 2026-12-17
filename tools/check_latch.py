"""Walk a free pin round the push-push heart track and check that it latches and opens.

Reads the track points from lib/latch.scad (latch_heart_out / latch_heart_island), moves the pin's centre
straight along the push axis and lets it slide along any wall it meets. Every wall it slides
on must be at least 30 degrees off square to the push (friction 0.3 needs 16.7).
Run: python3 tools/check_latch.py
"""
import json
import math
import pathlib
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import setup_openscad

SCAD = pathlib.Path(__file__).resolve().parent.parent / "lib" / "latch.scad"
STEP = 0.01
TOL = 1e-6


def track(L):
    """the two outlines as OpenSCAD evaluates them (echo export), so any formatting of latch.scad works"""
    with tempfile.TemporaryDirectory() as d:
        probe, echo = pathlib.Path(d) / "p.scad", pathlib.Path(d) / "p.echo"
        probe.write_text(f"use <{SCAD.as_posix()}>\necho(TRACK=[latch_heart_out({L}), latch_heart_island({L})]);\n")
        subprocess.run(setup_openscad.cmd(render=False) + ["-o", str(echo), str(probe)], capture_output=True, check=True)
        m = re.search(r"TRACK = (\[.*\])\s*$", echo.read_text(), re.M)
    if not m:
        raise SystemExit(f"no track from {SCAD} for L = {L}")
    out, isl = json.loads(m.group(1))
    return out, isl


def edges(poly):
    return [(poly[i], poly[(i + 1) % len(poly)]) for i in range(len(poly))]


def seg_dist(p, a, b):
    ax, ay = b[0] - a[0], b[1] - a[1]
    t = max(0, min(1, ((p[0] - a[0]) * ax + (p[1] - a[1]) * ay) / (ax * ax + ay * ay)))
    return math.hypot(p[0] - a[0] - t * ax, p[1] - a[1] - t * ay)


def inside(p, poly):
    c = False
    for a, b in edges(poly):
        if (a[1] > p[1]) != (b[1] > p[1]) and p[0] < a[0] + (p[1] - a[1]) * (b[0] - a[0]) / (b[1] - a[1]):
            c = not c
    return c


def free(p, out, isl):
    on = lambda poly: any(seg_dist(p, a, b) < TOL for a, b in edges(poly))
    return (inside(p, out) or on(out)) and (not inside(p, isl) or on(isl))


def move(p, ds, out, isl, slid):
    """Move the pin along s (ds = +1 let go, -1 pushed) until it stops; returns where it stops."""
    for _ in range(100000):
        q = (p[0], p[1] + ds * STEP)
        if free(q, out, isl):
            p = q
            continue
        best = None
        for a, b in edges(out) + edges(isl):
            if seg_dist(p, a, b) > 3 * STEP:
                continue
            n = math.hypot(b[0] - a[0], b[1] - a[1])
            t = ((b[0] - a[0]) / n, (b[1] - a[1]) / n)
            if t[1] * ds < 0:
                t = (-t[0], -t[1])
            if t[1] * ds < 1e-9:
                continue                                    # wall square to the push: no slide
            q = (p[0] + t[0] * STEP, p[1] + t[1] * STEP)
            if free(q, out, isl) and (best is None or t[1] * ds > best[1][1] * ds):
                best = (q, t, (a, b))
        if best is None:
            return p
        p = best[0]
        slid.add((tuple(best[2][0]), tuple(best[2][1])))
    raise RuntimeError("pin never stopped")


def check(L):
    out, isl = track(L)
    slid = set()
    p = (0.0, -0.05)
    for cycle in range(2):
        p = move(p, -1, out, isl, slid)                     # push to the stop
        p = move(p, +1, out, isl, slid)                     # let go: latched in the notch
        assert abs(p[0]) < 0.05 and abs(p[1] + L) < 0.05, f"L={L}: not latched, pin at {p}"
        p = move(p, -1, out, isl, slid)                     # push again
        p = move(p, +1, out, isl, slid)                     # let go: back at the start
        assert abs(p[0]) <= 0.45 and p[1] > -0.1, f"L={L}: not back at the start, pin at {p}"
    for a, b in slid:
        ang = math.degrees(math.atan2(abs(b[1] - a[1]), abs(b[0] - a[0])))
        assert ang >= 30, f"L={L}: the pin slides on a {ang:.0f} degree wall {a}-{b} (friction)"
    print(f"L = {L}: latches and opens, {len(slid)} walls slid on, all >= 30 degrees")


if __name__ == "__main__":
    for L in (5.2, 8, 15.5):
        check(L)
