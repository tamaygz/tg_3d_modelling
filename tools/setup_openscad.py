#!/usr/bin/env python3
"""Install a pinned OpenSCAD snapshot with the Manifold engine for the build tools (Linux, macOS, Windows).

    python3 tools/setup_openscad.py            install (if missing) and print the folder to put first on PATH
    python3 tools/setup_openscad.py --check    print the folder if installed, exit 1 if not (no download)

Why: OpenSCAD 2021.01 (the last stable release, what apt and the website installers give) renders with CGAL;
the development snapshots render with Manifold, many times faster on this repository's models (tapered walls,
patterns), and they find the bundled fonts like any native OpenSCAD. build.py puts the folder this script prints
first on PATH, so the OpenSCAD skill's scripts (asm.py / oscad.sh, and the Windows patch that calls
openscad.com) pick it up without changes. Without it, build.py falls back to whatever OpenSCAD is installed.

The snapshot is pinned (version + SHA-256 from files.openscad.org) so every machine builds with the same engine.
It goes to a per-user cache, outside the repository:
  Linux    ~/.cache/tg_3d_modelling/openscad/<version>/       (AppImage, extracted: no FUSE needed)
  macOS    ~/Library/Caches/tg_3d_modelling/openscad/<version>/  (OpenSCAD.app copied out of the .dmg)
  Windows  %LOCALAPPDATA%\\tg_3d_modelling\\openscad\\<version>\\  (zip: openscad.exe and openscad.com)
Set TG3D_OPENSCAD_DIR to use another folder. To move to a newer snapshot, change VERSION and the hashes below.
"""
import hashlib, os, platform, shutil, stat, subprocess, sys, tempfile, urllib.request, zipfile
from pathlib import Path

VERSION = "2026.11.27"
BASE = "https://files.openscad.org/snapshots/"
FILES = {   # platform -> (file, sha256)
    "linux-x86_64": (f"OpenSCAD-{VERSION}-x86_64.AppImage", "051d5f0e05a97e53991c68b7dc6aea21eb7cca8e60c97d5090a74d359bc945ec"),
    "windows-x86_64": (f"OpenSCAD-{VERSION}-x86-64.zip", "46b74872f7e7dd17a3568f1cd834c0f2574edd0e9255f35b7851c0a69e10fd86"),
    "macos": (f"OpenSCAD-{VERSION}.dmg", "279cda53cb64806f5c473b27baf9fd13a54a598fd2f5f725a20674f3e6bb1dca"),
}


def plat():
    m = platform.machine().lower()
    if sys.platform == "darwin":
        return "macos"
    if os.name == "nt":
        return "windows-x86_64" if m in ("amd64", "x86_64") else None
    if sys.platform.startswith("linux"):
        return "linux-x86_64" if m in ("x86_64", "amd64") else None
    return None


def root():
    if os.environ.get("TG3D_OPENSCAD_DIR"):
        return Path(os.environ["TG3D_OPENSCAD_DIR"])
    if os.name == "nt":
        base = Path(os.environ.get("LOCALAPPDATA", Path.home() / "AppData" / "Local"))
    elif sys.platform == "darwin":
        base = Path.home() / "Library" / "Caches"
    else:
        base = Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache"))
    return base / "tg_3d_modelling" / "openscad" / VERSION


def bin_dir():
    """folder holding `openscad` (openscad.com/.exe on Windows) of the pinned snapshot"""
    return root() / "bin"


def exe():
    return bin_dir() / ("openscad.com" if os.name == "nt" else "openscad")


def installed():
    return exe().exists()


def cmd(render=True):
    """OpenSCAD command line: the snapshot with Manifold when installed (fast, keeps colours), else `openscad`"""
    if not installed():
        return ["openscad"]
    return [str(exe())] + (["--backend=manifold"] if render else [])


def download(name, sha, dest: Path):
    url = BASE + name
    print(f"downloading {url}", file=sys.stderr)
    h = hashlib.sha256()
    with urllib.request.urlopen(url, timeout=120) as r, open(dest, "wb") as f:
        while True:
            chunk = r.read(1 << 20)
            if not chunk:
                break
            h.update(chunk); f.write(chunk)
    if h.hexdigest() != sha:
        dest.unlink()
        sys.exit(f"checksum mismatch for {name}: got {h.hexdigest()}, expected {sha}")


def install():
    p = plat()
    if p is None:
        sys.exit(f"no pinned OpenSCAD snapshot for {sys.platform} {platform.machine()}: build.py uses the installed OpenSCAD")
    name, sha = FILES[p]
    r = root(); r.mkdir(parents=True, exist_ok=True)
    b = bin_dir()
    with tempfile.TemporaryDirectory(dir=r) as tmp:
        tmp = Path(tmp); pkg = tmp / name
        download(name, sha, pkg)
        if p.startswith("linux"):
            pkg.chmod(pkg.stat().st_mode | stat.S_IXUSR)
            subprocess.run([str(pkg), "--appimage-extract"], cwd=tmp, check=True, stdout=subprocess.DEVNULL)
            app = r / "app"
            shutil.rmtree(app, ignore_errors=True)
            shutil.move(str(tmp / "squashfs-root"), app)
            b.mkdir(exist_ok=True)
            w = b / "openscad"                          # AppRun sets the AppImage's library paths
            w.write_text(f'#!/bin/sh\nexec "{app}/AppRun" "$@"\n')
            w.chmod(0o755)
        elif p.startswith("windows"):
            with zipfile.ZipFile(pkg) as z:
                z.extractall(tmp / "x")
            top = next(d for d in (tmp / "x").iterdir() if d.is_dir())
            shutil.rmtree(b, ignore_errors=True)
            shutil.move(str(top), b)
        else:
            mnt = tmp / "mnt"; mnt.mkdir()
            subprocess.run(["hdiutil", "attach", "-nobrowse", "-readonly", "-mountpoint", str(mnt), str(pkg)], check=True, stdout=subprocess.DEVNULL)
            try:
                app = r / "OpenSCAD.app"
                shutil.rmtree(app, ignore_errors=True)
                shutil.copytree(mnt / "OpenSCAD.app", app, symlinks=True)
            finally:
                subprocess.run(["hdiutil", "detach", str(mnt)], check=False, stdout=subprocess.DEVNULL)
            b.mkdir(exist_ok=True)
            w = b / "openscad"
            w.write_text(f'#!/bin/sh\nexec "{app}/Contents/MacOS/OpenSCAD" "$@"\n')
            w.chmod(0o755)
    v = subprocess.run([str(exe()), "--version"], capture_output=True, text=True)
    print((v.stdout + v.stderr).strip().splitlines()[-1] if (v.stdout + v.stderr).strip() else "installed", file=sys.stderr)


def main():
    if "--check" in sys.argv:
        if installed():
            print(bin_dir()); return
        sys.exit(1)
    if not installed():
        install()
    print(bin_dir())


if __name__ == "__main__":
    main()
