// Section summary for the configurator pages: the short hint shown next to a collapsed section's name.
// Inlined by tools/make_configurator.py (own page) and tools/make_pages.py (web-openscad-editor pages).
// items: [{ name, value, changed }] for the visible parameters of one section, in page order.
// Changed values come first (they are what the user set), then the first defaults; at most 3, then "+N".
function sectionSummary(items, max = 3) {
  const short = (s) => { s = String(s).replace(/_/g, " ").replace(/\s+/g, " ").trim(); return s.length > 18 ? s.slice(0, 17) + "…" : s };
  const fmt = (it) => it.value === true ? short(it.name) : it.value === false ? "no " + short(it.name)
                                        : short(it.name) + " " + (short(it.value) || "–");
  const order = [...items.filter(i => i.changed), ...items.filter(i => !i.changed)];
  const shown = order.slice(0, max).map(fmt);
  const more = order.length - shown.length;
  const nChanged = items.filter(i => i.changed).length;
  return { text: shown.join(" · ") + (more > 0 ? ` +${more}` : ""),
           title: (nChanged ? `${nChanged} changed. ` : "") + order.map(fmt).join(" · ") };
}
