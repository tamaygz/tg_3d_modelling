# Claude skills for this repo: research notes

From the session "Parametric 3D modeling tools overview" (2026-11-15). Goal: parametric 3D models for **FDM/resin 3D printing**, prompted in **claude.ai web** (no desktop MCP servers for now).

## Skills uploaded to claude.ai (Customize → Skills)

| Zip | Source (pinned commit) | Purpose |
|---|---|---|
| `openscad.zip` | [pthompson8594/openscad-skill](https://github.com/pthompson8594/openscad-skill) @ `474547b` (2026-10-22), MIT-0 | Main skill: OpenSCAD + BOSL2, numeric checks (clash, clearance, walls), real hardware, STL/3MF/HTML viewer |
| `code-cad.zip` | [fed3c3sa/claude-cad](https://github.com/fed3c3sa/claude-cad) @ `55604c2` (2026-06-29), MIT | build123d, STEP export |
| `mesh-3dprint.zip` | same | STL printability check and repair |
| `dxf-cad.zip` | same | DXF for laser/CNC |
| `svg-2d-drafting.zip` | same | Dimensioned 2D drawings |

**Left out on purpose:** `cad-orchestrator` (tells Claude to handle every CAD request first) and `openscad-cad` (duplicates `openscad`, needs native OpenSCAD). Both would compete with `openscad`.

**Security review:** all code was read. The only downloads are pip packages, npm `openscad-wasm-prebuilt@1.2.0` (integrity-pinned, `--ignore-scripts`) and BOSL2 v2.0.768 (commit-pinned) from GitHub.

**Not tested:** the skills were never run. The setup script installs system packages as root and was blocked in the cloud session.

## Alternatives considered
- [flowful-ai/cad-skill](https://github.com/flowful-ai/cad-skill): CadQuery, 722★, but PolyForm **Noncommercial**.
- [JonFermin/cadsmith](https://github.com/JonFermin/cadsmith): build123d plus a mechanism designer, Claude Code only.
- MCP servers for later: Onshape FeatureScript MCP (official, early access), Autodesk Fusion MCP (official), neka-nat/freecad-mcp, quellant/openscad-mcp.

## Known risks
- build123d (`code-cad`) needs Python 3.10–3.12, and the claude.ai sandbox may run 3.13.
- PNG previews need native OpenSCAD. Without it, the skill works from numbers and the HTML viewer.
- What people report: LLMs have weak 3D intuition, so check fits numerically and test-print small parts first.

## Relation to this repo
- `openscad` as uploaded to claude.ai is the same commit `setup_env.sh` pins (`v2.4.0`). When you bump that pin, re-upload the skill as well.
- To rebuild the upload zips, clone the source at the pinned commit and run, for example, `cd openscad-skill && zip -r openscad.zip openscad`. For claude-cad, zip each folder in `plugins/claude-cad/skills/<name>`.
- The repo only uses the OpenSCAD skill. DXF comes from `asm.py --cut`, so the claude-cad extras are optional.
