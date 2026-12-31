// "All STLs (.zip)" and "Export .3MF" on the web-openscad-editor pages (injected by tools/make_pages.py, after
// print_export.js). The editor only exports what it shows, so this renders the parts one by one in workers of its own:
// the page's worker script answers {type: "render"} with the STL, or with OpenSCAD's log when there is no geometry.
document.addEventListener("DOMContentLoaded", () => {
  const model = window.__WOSE_MODEL__, bar = document.getElementById("controls");
  if (!model || !bar) return;
  const el = (tag, cls, text) => Object.assign(document.createElement(tag), { className: cls, textContent: text });
  const zipButton = el("button", "btn btn-primary", "All STLs (.zip)"), mfButton = el("button", "btn btn-primary", "Export .3MF");
  const note = el("div", "alert alert-secondary mt-2 d-none", "");
  note.setAttribute("role", "status"); note.style.cssText = "max-width: 40em; white-space: pre-line";
  zipButton.type = mfButton.type = "button";
  document.getElementById("download-stl").after(" ", zipButton, " ", mfButton);
  bar.append(note);
  const say = (text) => { note.textContent = text; note.classList.remove("d-none") };
  const name = model.scadInputPath.split("/").pop().replace(/\.scad$/, "");

  // the settings as the page has them: the defaults plus the changes it keeps in the URL
  function settingsNow() {
    const hash = decodeURIComponent(location.hash.slice(1)), all = { ...model.defaultCustomization };
    return hash ? Object.assign(all, JSON.parse(new TextDecoder().decode(Uint8Array.from(atob(hash), c => c.charCodeAt(0))))) : all;
  }
  function render(worker, values, part) {
    const normal = {}, extra = { part };                          // -D: also takes a part the dropdown does not list
    for (const k in values) if (k !== "part") (model.additionalParamNames.includes(k) ? extra : normal)[k] = values[k];
    return new Promise((done, fail) => {
      worker.onmessage = (e) => done(e.data);
      worker.onerror = (e) => fail(new Error(e.message || "the OpenSCAD worker stopped"));
      worker.postMessage({ type: "render", input: model.scadInputPath, previewStyle: "shaded", normalParams: normal, additionalParams: extra });
    });
  }
  async function run(button, make) {
    const label = button.textContent, workers = [];
    zipButton.disabled = mfButton.disabled = true; button.textContent = "Exporting…";
    try {
      const values = settingsNow(), start = () => { const w = new Worker(model.workerUrl, { type: "module" }); workers.push(w); return w };
      say("Reading the parts…");
      const first = start(), table = PrintExport.readEcho((await render(first, values, "__print__")).log || "");
      const wanted = table.parts.filter(p => values["show_" + p.id] !== false), failed = [];
      if (!wanted.length) throw new Error("no part is ticked under Show parts");
      let next = 0, done = 0;
      const work = async (w) => {
        while (next < wanted.length) {
          const p = wanted[next++], r = await render(w, values, p.id);
          if (r.type === "ok") p.stl = new Uint8Array(r.stl);
          else if (!/top level object is empty/i.test(r.log || "")) failed.push(p.label);
          say(`Rendering the parts: ${++done} of ${wanted.length}…`);
        }
      };
      const n = Math.min(3, wanted.length, Math.max(1, (navigator.hardwareConcurrency || 2) - 1));
      await Promise.all([first, ...Array.from({ length: n - 1 }, start)].map(work));
      const parts = wanted.filter(p => p.stl);
      if (!parts.length) throw new Error("no part could be rendered");
      const text = await make(parts, table.settings);
      say(text + (failed.length ? `\nNot in the file, they failed to render: ${failed.join(", ")}.` : ""));
    } catch (e) { say("Export failed: " + (e.message || e)) }
    for (const w of workers) w.terminate();
    zipButton.disabled = mfButton.disabled = false; button.textContent = label;
  }
  async function save(files, file) {
    const a = document.createElement("a");
    a.href = URL.createObjectURL(await PrintExport.zip(files)); a.download = file;
    document.body.append(a); a.click(); a.remove();
    setTimeout(() => URL.revokeObjectURL(a.href), 4000);
  }
  zipButton.onclick = () => run(zipButton, async (parts, settings) => {
    const files = PrintExport.stls(parts, settings, PRINT_PROFILE);
    await save(files, name + "_stl.zip");
    return `${files.length} STL${files.length === 1 ? "" : "s"}, turned for printing.`;
  });
  mfButton.onclick = () => run(mfButton, async (parts, settings) => {
    const r = PrintExport.project({ name, title: name.replace(/_/g, " "), parts, settings, profile: PRINT_PROFILE });
    await save(r.files, name + ".3mf");
    return PrintExport.summary(r);
  });
});
