// Exports of the configurator pages: all parts as a zip of STLs, or as a Bambu Studio project (.3mf) with the parts
// turned for printing, grouped by filament and laid out on plates, with each part's print settings.
// Inlined by tools/make_configurator.py (own page) and tools/make_pages.py (web-openscad-editor pages), and run by
// tools/check_3mf.py in Node. Printer, filaments and allowed settings: tools/print_profile.json; the settings of each
// part: the model's `print_settings` table (docs/printing.md).
const PrintExport = (() => {
  const enc = new TextEncoder();

  // ---------- tables ----------
  // rows of the model's `parts` table -> [{ id, label, color, tags }] (the same reading as the OpenSCAD skill's asm.py)
  function readParts(rows) {
    return rows.filter(r => r && typeof r[0] === "string" && !r[0].startsWith("hw_")).map(r => {
      const p = { id: r[0], label: r[0], color: "#9aa4ad", tags: {} }, text = [];
      for (const x of r.slice(1)) {
        if (typeof x !== "string") continue;
        const m = /^(\w+)=(.*)$/.exec(x);
        if (m) p.tags[m[1]] = m[2].trim(); else if (/^#[0-9a-f]{6}/i.test(x)) p.color = x.slice(0, 7); else text.push(x);
      }
      if (text[0]) p.label = text[0];
      return p;
    });
  }
  const glob = (pat, id) => new RegExp("^" + pat.replace(/[.\\+?^${}()|[\]]/g, "\\$&").replace(/\*/g, ".*") + "$").test(id);
  // `print_settings` rows that name the part: later rows win; "modify" / "block" / "enforce" rows are boxes
  function settingsFor(id, rows, profile) {
    const set = { filament: "PETG" }, boxes = [];
    for (const r of rows) {
      if (!String(r[0]).split(/\s+/).some(g => glob(g, id))) continue;
      const kv = {};
      for (const x of r.slice(1)) { const m = typeof x === "string" && /^(\w+)=(.*)$/.exec(x); if (m) kv[m[1]] = m[2].trim() }
      if (Array.isArray(r[2])) boxes.push({ kind: r[1], lo: r[2], size: r[3], set: kv }); else Object.assign(set, kv);
    }
    if (boxes.some(b => b.kind === "enforce") && !("enable_support" in set))   // only where the boxes ask for it
      Object.assign(set, { enable_support: "1", support_type: set.support_type || "normal(manual)" });
    for (const s of [set, ...boxes.map(b => b.set)])      // the default gyroid is slow and pointless in a solid part
      if (s.sparse_infill_density === "100%" && !s.sparse_infill_pattern) s.sparse_infill_pattern = "zig-zag";
    if (!profile.filaments[set.filament]) set.filament = "PETG";
    return { set, boxes };
  }

  // ---------- meshes: Float64Array, 9 numbers per triangle ----------
  function parseStl(bytes) {
    const d = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength), n = d.getUint32(80, true), t = new Float64Array(9 * n);
    for (let i = 0; i < n; i++) for (let k = 0; k < 9; k++) t[9 * i + k] = d.getFloat32(96 + 50 * i + 4 * k, true);
    return t;
  }
  function toStl(tri) {                  // normals stay 0: every slicer works them out from the corners
    const n = tri.length / 9, d = new DataView(new ArrayBuffer(84 + 50 * n));
    d.setUint32(80, n, true);
    for (let i = 0; i < n; i++) for (let k = 0; k < 9; k++) d.setFloat32(96 + 50 * i + 4 * k, tri[9 * i + k], true);
    return new Uint8Array(d.buffer);
  }
  function box(lo, size) {
    const c = i => [i & 1, i >> 1 & 1, i >> 2 & 1].map((b, a) => lo[a] + b * size[a]);
    const f = [0, 2, 1, 1, 2, 3, 4, 5, 6, 5, 7, 6, 0, 1, 4, 1, 5, 4, 2, 6, 3, 3, 6, 7, 0, 4, 2, 2, 4, 6, 1, 3, 5, 3, 7, 5];
    return Float64Array.from(f.flatMap(c));
  }
  const concat = (list) => { const o = new Float64Array(list.reduce((s, a) => s + a.length, 0)); let i = 0; for (const a of list) { o.set(a, i); i += a.length } return o };
  function bounds(tri) {
    const b = [Infinity, Infinity, Infinity, -Infinity, -Infinity, -Infinity];
    for (let i = 0; i < tri.length; i++) { const a = i % 3; if (tri[i] < b[a]) b[a] = tri[i]; if (tri[i] > b[a + 3]) b[a + 3] = tri[i] }
    return b;
  }
  function rotation(spec) {              // "x180", "x90,z45": turns about the axes one after the other
    let R = [1, 0, 0, 0, 1, 0, 0, 0, 1];
    for (const m of (spec || "").matchAll(/([xyz])\s*(-?[0-9.]+)/g)) {
      const a = m[2] * Math.PI / 180, c = Math.cos(a), s = Math.sin(a);
      const M = { x: [1, 0, 0, 0, c, -s, 0, s, c], y: [c, 0, s, 0, 1, 0, -s, 0, c], z: [c, -s, 0, s, c, 0, 0, 0, 1] }[m[1]];
      R = R.map((_, i) => M[3 * (i / 3 | 0)] * R[i % 3] + M[3 * (i / 3 | 0) + 1] * R[3 + i % 3] + M[3 * (i / 3 | 0) + 2] * R[6 + i % 3]);
    }
    return R;
  }
  function move(tri, R, t = [0, 0, 0]) {
    const o = new Float64Array(tri.length);
    for (let i = 0; i < tri.length; i += 3) for (let a = 0; a < 3; a++) o[i + a] = R[3 * a] * tri[i] + R[3 * a + 1] * tri[i + 1] + R[3 * a + 2] * tri[i + 2] + t[a];
    return o;
  }
  function overhang(tri) {               // area facing down more steeply than 45 degrees and not on the bed
    const z0 = bounds(tri)[2]; let sum = 0;
    for (let i = 0; i < tri.length; i += 9) {
      const [ax, ay, az, bx, by, bz, cx, cy, cz] = tri.subarray(i, i + 9);
      const x = (by - ay) * (cz - az) - (bz - az) * (cy - ay), y = (bz - az) * (cx - ax) - (bx - ax) * (cz - az), z = (bx - ax) * (cy - ay) - (by - ay) * (cx - ax);
      const n = Math.hypot(x, y, z);
      if (n > 1e-9 && z / n < -Math.SQRT1_2 - 1e-9 && Math.max(az, bz, cz) >= z0 + 0.05) sum += n / 2;
    }
    return sum;
  }
  function orient(tri, tag, colors) {    // the `print=` tag; "auto" = least overhang, then lowest (as the print files);
                                         // several colours: lowest first, every layer with both costs filament changes
    if (tag !== "auto") return tag || "";
    let best = null;
    for (const o of ["", "x90", "x180", "x270", "y90", "y270"]) {
      const t = move(tri, rotation(o)), a = overhang(t), b = bounds(t), h = b[5] - b[2];
      const k = colors > 1 ? [h, a] : [a, h];
      if (!best || k[0] < best.k[0] - 1e-3 || (Math.abs(k[0] - best.k[0]) <= 1e-3 && k[1] < best.k[1])) best = { o, k };
    }
    return best.o;
  }
  function weld(tri) {
    const at = new Map(), v = [], f = [], id = [0, 0, 0];
    for (let i = 0; i < tri.length; i += 9) {
      for (let k = 0; k < 3; k++) {
        const x = Math.round(tri[i + 3 * k] * 1e4) / 1e4, y = Math.round(tri[i + 3 * k + 1] * 1e4) / 1e4, z = Math.round(tri[i + 3 * k + 2] * 1e4) / 1e4, key = x + "," + y + "," + z;
        if (!at.has(key)) { at.set(key, v.length); v.push([x, y, z]) }
        id[k] = at.get(key);
      }
      if (id[0] !== id[1] && id[1] !== id[2] && id[0] !== id[2]) f.push([...id]);
    }
    return { v, f };
  }
  // the separate pieces of one part, or null when it is one piece or they touch or lie inside one another (the inner
  // skin of a hollow is a "piece" too); stacked = turned for printing, some hang in the air above others
  function pieces(tri) {
    const { v, f } = weld(tri), up = v.map((_, i) => i), find = x => { while (up[x] !== x) x = up[x] = up[up[x]]; return x };
    for (const [a, b, c] of f) { up[find(b)] = find(a); up[find(c)] = find(a) }
    const parts = new Map();
    for (const t of f) { const r = find(t[0]); if (!parts.has(r)) parts.set(r, []); for (const i of t) parts.get(r).push(...v[i]) }
    const list = [...parts.values()].map(p => ({ p, b: bounds(p) }));
    const over = ({ b: c }, { b: d }) => c[0] < d[3] && d[0] < c[3] && c[1] < d[4] && d[1] < c[4], touch = ({ b: c }, { b: d }) => c[2] < d[5] + 0.05 && d[2] < c[5] + 0.05;
    const pairs = (test) => list.some((c, i) => list.some((d, j) => j > i && test(c, d)));
    if (list.length < 2 || pairs((c, d) => over(c, d) && touch(c, d))) return null;
    return Object.assign(list.map(({ p, b }) => Float64Array.from(p, (x, i) => i % 3 === 2 ? x - b[2] : x)), { stacked: pairs(over) });      // each down on the bed
  }

  // ---------- parts -> things to print: a part, or the parts of one `plate=` tag printed together in place ----------
  // parts: readParts() rows with `stl` (Uint8Array as modelled)
  function units(parts, rows, profile) {
    const groups = new Map();
    for (const p of parts) { const k = p.tags.plate ? "plate " + p.tags.plate : p.id; if (!groups.has(k)) groups.set(k, []); groups.get(k).push(p) }
    return [...groups.values()].flatMap(ps => {
      let bodies = ps.map(p => ({ part: p, tri: parseStl(p.stl), ...settingsFor(p.id, rows, profile) }));
      const tag = ps.map(p => p.tags.print).filter(Boolean).sort()[0], R = rotation(orient(concat(bodies.map(b => b.tri)), tag, new Set(ps.map(p => p.color)).size));
      const seat = (list) => {           // centred on the origin, standing on z = 0; the boxes move along
        const b = bounds(concat(list.map(x => x.tri))), t = [-(b[0] + b[3]) / 2, -(b[1] + b[4]) / 2, -b[2]], I = rotation("");
        return { w: b[3] - b[0], d: b[4] - b[1], h: b[5] - b[2], bodies: list.map(x => ({ ...x, tri: move(x.tri, I, t), boxes: x.boxes.map(q => ({ ...q, tri: move(q.tri, I, t) })) })) };
      };
      const unit = (list, more) => ({ ...seat(list), brim: Math.max(...list.map(x => Math.max(x.set.brim_type && x.set.brim_type !== "no_brim" ? +(x.set.brim_width || 5) : 0, x.set.enable_support === "1" ? 3 : 0))),   // room round the part: brim, or supports reaching out
        qty: Math.max(1, parseInt(ps[0].tags.qty) || 1), group: list[0].set.group || "", name: ps.length > 1 ? `${ps[0].label} (${ps.length} bodies)` : ps[0].label, ...more });
      bodies = bodies.map(x => ({ ...x, tri: move(x.tri, R), boxes: x.boxes.map(q => ({ ...q, tri: move(box(q.lo, q.size), R) })) }));
      const whole = unit(bodies);
      if (ps.length > 1) return [whole];
      // loose pieces modelled as one part: laid out one by one when asked for (split=1), when they do not fit as they
      // stand or when turning the part stacked them; otherwise (the letters of a title) they keep their places, each down on the bed
      const list = pieces(whole.bodies[0].tri);
      if (list && !bodies[0].boxes.length && (list.stacked || bodies[0].set.split === "1" || whole.w > profile.bed[0] || whole.d > profile.bed[1]))
        return list.map((tri, i) => unit([{ ...bodies[0], tri }], { name: `${ps[0].label} ${i + 1}`, piece: i + 1 }));
      return list ? [unit([{ ...whole.bodies[0], tri: concat(list) }])] : [whole];
    });
  }

  // ---------- plates ----------
  const hits = (a, b) => a[0] < b[2] - 1e-6 && b[0] < a[2] - 1e-6 && a[1] < b[3] - 1e-6 && b[1] < a[3] - 1e-6;
  // free space as the largest free rectangles [x0, y0, x1, y1] (MaxRects): cut `r` out of them
  const cut = (free, r) => {
    const out = free.flatMap(f => !hits(f, r) ? [f] : [[f[0], f[1], r[0], f[3]], [r[2], f[1], f[2], f[3]], [f[0], f[1], f[2], r[1]], [f[0], r[3], f[2], f[3]]]
      .filter(q => q[2] - q[0] > 1 && q[3] - q[1] > 1));
    return out.filter((a, i) => !out.some((b, j) => i !== j && b[0] <= a[0] && b[1] <= a[1] && b[2] >= a[2] && b[3] >= a[3] && (j < i || b.some((v, k) => v !== a[k]))));
  };
  function newPlate(P, key, tower, m = P.margin) {
    const S = P.spacing, plate = { key, items: [], free: [[m, m, P.bed[0] - m + S, P.bed[1] - m + S]], tower: null };   // every item carries its gap
    for (const [a, b, c, d] of P.exclude) plate.free = cut(plate.free, [a, b, c + S, d + S]);
    if (tower) {                         // with ribs and brim, measured in sliced plates: 63 mm with 8 or 9 filaments, 71 mm with 15
      const n = key.split(",").length, size = P.prime_tower + (n > 9 ? 26 : n > 3 ? 18 : 0), y = P.bed[1] - m - size;
      plate.tower = [m + 3, y + 5.5]; plate.free = cut(plate.free, [m, y, m + size + S, P.bed[1] + S]);
    }
    return plate;
  }
  function place(plate, u, P) {
    let best = null;
    for (const angle of [0, 90, 45]) {   // 45 degrees only for long parts that fit no other way
      if (angle === 45 && best) break;
      const r = angle * Math.PI / 180, c = Math.abs(Math.cos(r)), s = Math.abs(Math.sin(r)), pad = 2 * u.brim + P.spacing;
      const w = u.w * c + u.d * s + pad, d = u.w * s + u.d * c + pad;
      for (const f of plate.free) {
        const dx = f[2] - f[0] - w, dy = f[3] - f[1] - d;
        if (dx < -1e-6 || dy < -1e-6) continue;
        const score = Math.min(dx, dy);
        if (!best || score < best.score) best = { score, angle, box: [f[0], f[1], f[0] + w, f[1] + d] };
      }
    }
    if (!best) return false;
    plate.free = cut(plate.free, best.box);
    plate.items.push({ u, angle: best.angle, box: best.box, x: (best.box[0] + best.box[2] - P.spacing) / 2, y: (best.box[1] + best.box[3] - P.spacing) / 2 });
    return true;
  }
  function arrange(list, P, notes) {
    const plates = [];
    let tower = true;
    const all = list.flatMap(u => Array(u.qty).fill(u)).sort((a, b) => Math.max(b.w, b.d) - Math.max(a.w, a.d) || b.w * b.d - a.w * a.d);
    for (const u of all) {
      if (u.h > P.height) notes.add(`${u.name} is ${u.h.toFixed(0)} mm tall: more than the printer's ${P.height} mm`);
      const colors = [...new Set(u.bodies.map(b => b.fil))].sort((a, b) => a - b), key = u.group + "|" + colors;   // one set of filaments per plate: no swaps for its neighbours
      if (plates.some(p => p.key === key && place(p, u, P))) continue;
      let p = newPlate(P, key, colors.length > 1), ok = place(p, u, P);
      if (!ok && colors.length > 1) { p = newPlate(P, key, true, 1); ok = place(p, u, P) }   // closer to the edge before giving up the tower
      if (!ok) {
        p = newPlate(P, key, false, 1);  // a large part may come closer to the edge
        if (!place(p, u, P)) {           // still too large: alone, in the middle
          p.free = []; p.items.push({ u, angle: 0, box: [0, 0, 0, 0], x: P.bed[0] / 2, y: P.bed[1] / 2 });
          notes.add(`${u.name} (${u.w.toFixed(0)} x ${u.d.toFixed(0)} mm) does not fit the ${P.bed[0]} x ${P.bed[1]} mm plate`);
        }
        if (colors.length > 1) { tower = false; notes.add(`No room for the prime tower beside ${u.name}: it is switched off`) }
      }
      p.group = u.group; plates.push(p);
    }
    for (const p of plates) {            // centre the layout where nothing is in the way
      if (p.tower || !p.free.length) continue;
      const b = [0, 1, 2, 3].map(k => p.items.reduce((v, i) => (k < 2 ? Math.min : Math.max)(v, i.box[k]), k < 2 ? Infinity : -Infinity));
      const dx = (P.bed[0] + P.spacing - b[0] - b[2]) / 2, dy = (P.bed[1] + P.spacing - b[1] - b[3]) / 2;
      if (p.items.some(i => P.exclude.some(e => hits([i.box[0] + dx, i.box[1] + dy, i.box[2] + dx, i.box[3] + dy], e)))) continue;
      for (const i of p.items) { i.x += dx; i.y += dy }
    }
    // test pieces and other named groups first come, then the plates with most parts of one filament
    plates.sort((a, b) => (b.group ? 1 : 0) - (a.group ? 1 : 0) || a.key.localeCompare(b.key, undefined, { numeric: true }));
    return { plates, tower };
  }

  // purge volume between two colours, as Bambu Studio computes it (FlushVolCalc.cpp)
  function purge(from, to, min) {
    const rgb = c => [1, 3, 5].map(i => parseInt(c.slice(i, i + 2), 16) / 255), a = rgb(from), b = rgb(to);
    const lum = c => 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2];
    const hs = ([r, g, b]) => { const v = Math.max(r, g, b), d = v - Math.min(r, g, b); let h = !d ? 0 : v === r ? ((g - b) / d) % 6 : v === g ? (b - r) / d + 2 : (r - g) / d + 4; h *= Math.PI / 3; return [Math.cos(h) * d, Math.sin(h) * d, v] };
    const p = hs(a), q = hs(b), la = lum(a), lb = lum(b);
    let dist = Math.min(1.2, Math.hypot(p[0] - q[0], p[1] - q[1])), l;
    if (lb >= la) l = Math.pow(lb - la, 0.7) * 560; else { l = (la - lb) * 80; dist = Math.min(0.67 * q[2] + 0.33 * p[2], dist) }
    const e = 230 * dist;
    return Math.min(900, Math.round(Math.max(60, Math.sqrt(e * e + l * l + e * l)) + min));
  }

  // ---------- Bambu Studio project ----------
  const esc = s => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
  const meta = (o, pad) => Object.entries(o).map(([k, v]) => `${pad}<metadata key="${k}" value="${esc(v)}"/>\n`).join("");
  const only = (set, keys) => Object.fromEntries(Object.entries(set).filter(([k]) => keys.includes(k)));

  // -> { files: [[path, text]], plates: [{ name, parts }], notes: [text] }
  function project({ name, title, parts, settings, profile: P }) {
    const notes = new Set(), every = units(parts, settings, P), needed = every.filter(u => u.bodies[0].set.skip !== "1");
    const list = needed.length ? needed : every, fils = [];      // a skipped part the user asks for by itself is exported
    if (list !== every && list.length < every.length) notes.add(`Left out, not needed with these settings: ${every.filter(u => !list.includes(u)).map(u => u.name).join(", ")}`);
    for (const u of list) for (const b of u.bodies) {
      const color = (b.set.color || b.part.color).toUpperCase(), type = b.set.filament;
      let i = fils.findIndex(f => f.color === color && f.type === type);
      if (i < 0) i = fils.push({ color, type }) - 1;
      b.fil = i + 1;
    }
    const { plates, tower } = arrange(list, P, notes), model = [], config = [], items = [];
    const KIND = { modify: "modifier_part", block: "support_blocker", enforce: "support_enforcer" };
    let id = 0, uuid = 0;
    const uid = () => `00000000-0000-4000-8000-${(++uuid).toString(16).padStart(12, "0")}`;
    for (const u of list) {
      const comps = [], cfg = [];
      const add = (label, tri, subtype, extra) => {
        const { v, f } = weld(tri);
        model.push(`<object id="${++id}" p:UUID="${uid()}" type="model" name="${esc(label)}"><mesh><vertices>`, v.map(p => `<vertex x="${p[0]}" y="${p[1]}" z="${p[2]}"/>`).join(""),
          "</vertices><triangles>", f.map(t => `<triangle v1="${t[0]}" v2="${t[1]}" v3="${t[2]}"/>`).join(""), "</triangles></mesh></object>\n");
        comps.push(`<component objectid="${id}" p:UUID="${uid()}" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>`);
        cfg.push(`    <part id="${id}" subtype="${subtype}">\n${meta({ name: label, matrix: "1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1", ...extra }, "      ")}    </part>\n`);
      };
      for (const b of u.bodies) add(b.part.label, b.tri, "normal_part", { extruder: b.fil, ...only(b.set, P.part_keys) });
      for (const b of u.bodies) for (const q of b.boxes) if (KIND[q.kind]) add(`${b.part.label} ${q.kind}`, q.tri, KIND[q.kind], only(q.set, P.box_keys));
      model.push(`<object id="${++id}" p:UUID="${uid()}" type="model" name="${esc(u.name)}"><components>${comps.join("")}</components></object>\n`);
      const objectSet = Object.assign({}, ...u.bodies.map(b => only(b.set, P.object_keys)).reverse());
      config.push(`  <object id="${id}">\n${meta({ name: u.name, extruder: u.bodies[0].fil, ...objectSet }, "    ")}${cfg.join("")}  </object>\n`);
      u.oid = id; u.copies = 0;
    }
    const cols = Math.ceil(Math.sqrt(plates.length)), names = [];
    plates.forEach((p, k) => {           // Bambu Studio lays plates out in a grid, 1.2 beds apart
      const ox = (k % cols) * P.bed[0] * 1.2, oy = -Math.floor(k / cols) * P.bed[1] * 1.2;
      let inst = "";
      for (const { u, angle, x, y } of p.items) {
        const r = angle * Math.PI / 180, c = Math.cos(r).toFixed(6), s = Math.sin(r).toFixed(6), m = (-Math.sin(r)).toFixed(6);
        items.push(`<item objectid="${u.oid}" p:UUID="${uid()}" transform="${c} ${s} 0 ${m} ${c} 0 0 0 1 ${(ox + x).toFixed(3)} ${(oy + y).toFixed(3)} 0" printable="1"/>\n`);
        inst += `    <model_instance>\n${meta({ object_id: u.oid, instance_id: u.copies++, identify_id: 1000 + items.length }, "      ")}    </model_instance>\n`;
      }
      const labels = [...new Set(p.items.map(i => i.u.name))], types = [...new Set(p.items.flatMap(i => i.u.bodies.map(b => b.set.filament)))].join(" + ");
      const n = `${p.group ? p.group + ": " : ""}${labels.slice(0, 3).join(", ")}${labels.length > 3 ? ` + ${labels.length - 3} more` : ""} (${types})`;
      names.push({ name: n, parts: p.items.map(i => i.u.name), filaments: [...new Set(p.items.flatMap(i => i.u.bodies.map(b => fils[b.fil - 1].type + " " + fils[b.fil - 1].color)))] });
      config.push(`  <plate>\n${meta({ plater_id: k + 1, plater_name: n, locked: "false" }, "    ")}${inst}  </plate>\n`);
    });
    // Only what differs is listed: Bambu Studio fills every other value from its own presets of these names
    const changed = { ...P.defaults, ...(tower ? {} : { enable_prime_tower: "0" }) };
    const project = { from: "project", name: "project_settings", version: "02.00.00.00", printer_settings_id: P.printer, printer_model: P.printer_model, print_settings_id: P.process,
      filament_settings_id: fils.map(f => P.filaments[f.type].preset), filament_ids: fils.map(f => P.filaments[f.type].id), filament_type: fils.map(f => f.type), filament_colour: fils.map(f => f.color),
      // Bambu Studio ignores the config when these two do not cover every filament (check_project_config)
      filament_self_index: fils.map((_, i) => String(i + 1)), filament_extruder_variant: fils.map(() => "Direct Drive Standard"),
      filament_diameter: fils.map(() => "1.75"),  // its length is the filament count for Preset::normalize
      curr_bed_type: P.bed_type, nozzle_diameter: ["0.4"], different_settings_to_system: [Object.keys(changed).join(";"), ...fils.map(() => ""), ""], ...changed,
      flush_volumes_matrix: fils.flatMap(a => fils.map(b => a === b ? "0" : String(purge(a.color, b.color, P.purge_min)))), flush_volumes_vector: fils.flatMap(() => ["140", "140"]), flush_multiplier: ["1"],
      wipe_tower_x: plates.map(p => String(p.tower ? p.tower[0] : 15)), wipe_tower_y: plates.map(p => String(p.tower ? p.tower[1] : 200)) };
    const xml = '<?xml version="1.0" encoding="UTF-8"?>\n';
    const head = xml + '<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" xmlns:BambuStudio="http://schemas.bambulab.com/package/2021" xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06" requiredextensions="p">\n'
      + Object.entries({ Application: "BambuStudio-02.00.00.00", "BambuStudio:3mfVersion": "1", Title: title || name, License: "CC BY-NC-SA 4.0" }).map(([k, v]) => ` <metadata name="${k}">${esc(v)}</metadata>\n`).join("");
    const report = list.map(u => `${u.name}${u.qty > 1 ? " x" + u.qty : ""}: ${u.w.toFixed(0)} x ${u.d.toFixed(0)} x ${u.h.toFixed(0)} mm, overhang ${overhang(concat(u.bodies.map(b => b.tri))).toFixed(0)} mm2, `
      + u.bodies.map(b => Object.entries(b.set).map(([k, v]) => `${k}=${v}`).join(" ") + b.boxes.map(q => ` [${q.kind}]`).join("")).filter((x, i, a) => a.indexOf(x) === i).join(" / "));
    return { plates: names, notes: [...notes], parts: report, files: [
      ["[Content_Types].xml", xml + '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/><Default Extension="config" ContentType="text/xml"/></Types>'],
      ["_rels/.rels", xml + '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/></Relationships>'],
      ["3D/3dmodel.model", [head, " <resources>\n", ...model, ` </resources>\n <build p:UUID="${uid()}">\n`, ...items, " </build>\n</model>\n"]],
      ["Metadata/model_settings.config", [xml, "<config>\n", ...config, "</config>\n"]],
      ["Metadata/project_settings.config", JSON.stringify(project, null, 1)]] };
  }
  // every part as an STL, turned for printing and standing on the bed; parts of one multi-colour print keep their
  // common origin, so a slicer can load them together as one object
  function stls(parts, settings, profile) {
    return units(parts, settings, profile).flatMap(u => u.bodies.map(b => [`${b.part.id}${u.piece ? `_${u.piece}` : ""}${u.qty > 1 ? `_x${u.qty}` : ""}.stl`, toStl(b.tri)]));
  }

  // ---------- zip ----------
  const CRC = new Uint32Array(256).map((_, n) => { for (let k = 0; k < 8; k++) n = n & 1 ? 0xedb88320 ^ (n >>> 1) : n >>> 1; return n });
  async function zip(files) {            // [[path, Uint8Array | text | [text]]] -> Blob
    const out = [], dir = []; let at = 0;
    for (const [path, content] of files) {
      const data = content instanceof Uint8Array ? content : new Uint8Array(await new Blob([content].flat()).arrayBuffer());
      const packed = new Uint8Array(await new Response(new Blob([data]).stream().pipeThrough(new CompressionStream("deflate-raw"))).arrayBuffer());
      let crc = -1; for (let i = 0; i < data.length; i++) crc = CRC[(crc ^ data[i]) & 255] ^ (crc >>> 8);
      const fn = enc.encode(path), h = new DataView(new ArrayBuffer(26));      // the fields both headers share
      [[0, 20], [2, 0x800], [4, 8], [6, 0], [8, 33]].forEach(([o, v]) => h.setUint16(o, v, true));
      h.setUint32(10, ~crc >>> 0, true); h.setUint32(14, packed.length, true); h.setUint32(18, data.length, true); h.setUint16(22, fn.length, true);
      const extra = new DataView(new ArrayBuffer(14)); extra.setUint32(10, at, true);
      out.push(Uint8Array.of(80, 75, 3, 4), h.buffer, fn, packed);
      dir.push(Uint8Array.of(80, 75, 1, 2, 20, 0), h.buffer, extra.buffer, fn);
      at += 30 + fn.length + packed.length;
    }
    const size = dir.reduce((s, b) => s + b.byteLength, 0), end = new DataView(new ArrayBuffer(22));
    end.setUint32(0, 0x06054b50, true); end.setUint16(8, files.length, true); end.setUint16(10, files.length, true); end.setUint32(12, size, true); end.setUint32(16, at, true);
    return new Blob([...out, ...dir, end.buffer], { type: "application/zip" });
  }
  // OpenSCAD's echo of [parts, print_settings] (the line holding `PRINT_JSON = `) -> { parts, settings }
  function readEcho(log) {
    const m = /PRINT_JSON = (\[.*\])/.exec(log);
    if (!m) throw new Error("the model's parts table could not be read");
    const [parts, settings] = JSON.parse(m[1].replace(/\bundef\b/g, "null"));
    return { parts: readParts(parts), settings };
  }
  // what a page says after the export (one line per plate and note)
  const summary = r => [`${r.plates.length} plate${r.plates.length === 1 ? "" : "s"}, grouped by filament:`, ...r.plates.map((p, i) => `${i + 1}. ${p.name}`), ...r.notes.map(n => n + ".")].join("\n");
  return { readEcho, summary, project, stls, zip };
})();
if (typeof module !== "undefined") module.exports = PrintExport;
