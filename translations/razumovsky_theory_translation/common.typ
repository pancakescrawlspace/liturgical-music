// Layout and helpers of the translation, modelled on the printed book
// (прот. Д. В. Разумовскій, «Богослужебное пѣніе Православной Греко-россійской церкви.
// I. Теорія и практика церковнаго пѣнія», Moscow 1886).
//
// Measured on the scan (about 111 dpi, black and white); the true size is not known, and the text
// block is taken here as 92 mm wide:
// - 34 lines to the page; the page number centred at the head, a short thin rule under it;
// - type: a wide modern face of the 19th century, here Old Standard (OFL 1.1);
// - sections numbered, their titles in bold, centred; emphasis in italic;
// - notes in the small type, marked 1), 2) …, beginning again on each page, the first line indented;
// - the diagrams and the first staves are drawn anew after the print; the staves from p. 18 on, the
//   neumes, ornaments and facsimiles are cropped from the scan (img/);
// - the alphabetical index (app3.typ) is written by index/build.py from index/p*.txt.
//
// build, in this directory: typst compile --font-path .. razumovsky_theory_en.typ

#let page-w = 134mm
#let page-h = 202mm
#let margin-x = 21mm
#let margin-top = 27mm
#let margin-bottom = 20mm
#let block-w = page-w - 2 * margin-x
#let body-size = 10.6pt
#let pitch = 12.9pt
#let small-size = 8.5pt
#let small-pitch = 10pt
#let serif = "Old Standard"
#let grey = luma(75)
#let lead(size, p) = p - 0.70 * size // 0.70: cap height of Old Standard, em

// start of page n of the original, in the outer margin, level with the line; #pr(n): a link to it
#let pg(n, col: false) = [#box(width: 0pt, context {
  let p = here().position()
  let odd = if col { p.x > page-w / 2 } else { calc.odd(p.page) }
  let x = if odd { page-w - margin-x + 2.4mm - p.x } else { margin-x - 2.4mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.66em, box(width: 9mm, align(if odd { left } else { right },
    text(font: serif, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#metadata(n)<pgmark>#sym.wj]
#let pr(n) = context {
  let m = query(<pgmark>).filter(m => m.value == n)
  if m.len() > 0 { link(m.first().location(), [#n]) } else { [#n] }
}
#let ru(body) = text(lang: "ru", body)
#let gr(body) = text(lang: "el", body)
#let orig(body) = [ (#ru[«#body»])]
#let fl = box(text(font: "DejaVu Sans Mono", size: 1em, style: "normal")[♭])
#let sh = box(text(font: "DejaVu Sans Mono", size: 1em, style: "normal")[♯])
// a small upright fraction, as in the print
#let vfrac(a, b) = box(baseline: 0.22em, inset: (x: 0.06em), {
  set par(first-line-indent: 0pt); set text(style: "normal")
  let t(x) = text(size: 0.62em, top-edge: "cap-height", bottom-edge: "baseline", x)
  grid(columns: 1, align: center, row-gutter: 0.09em, t(a), line(length: 0.36em, stroke: 0.035em), t(b))
})
#let half = vfrac("1", "2")
#let quarter = vfrac("1", "4")

// Notes: Razumovsky's (#n) are marked 1), 2) … and the translation's (#tr-fn) a, b …, page by page
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let fn-letter(loc) = numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))
#let fn-own(loc) = [#calc.max(fn-count(loc, <n-mark>), 1))]
#let raised(body) = box(height: 0pt, text(size: 0.7em, baseline: -0.5em, style: "normal", body))
#let n(body) = [#sym.wj#metadata(none)<n-mark>#h(0.1em)#sym.wj#footnote(numbering: (..x) => context fn-own(here()), body)<own>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..x) => context fn-letter(here()), body)<lettered>]

#let nohead = [#metadata(none)<nohead>]
#let has-note(c) = {
  if c.func() == footnote { true }
  else if c.has("children") { c.children.any(has-note) }
  else if c.has("child") { has-note(c.child) }
  else if c.has("body") and type(c.body) == content { has-note(c.body) }
  else { false }
}

#let edition(body) = {
  set page(width: page-w, height: page-h,
    margin: (x: margin-x, top: margin-top, bottom: margin-bottom),
    header-ascent: 5mm,
    header: context {
      if not query(<nohead>).any(m => m.location().page() == here().page()) {
        set par(first-line-indent: 0pt, justify: false)
        set align(center)
        block(above: 0pt, below: 1.5mm, text(size: 10pt, counter(page).display()))
        line(length: 15mm, stroke: 0.4pt)
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 6.5mm, all: true))
  set footnote.entry(separator: line(length: 19mm, stroke: 0.4pt), gap: 0.45em, clearance: 1em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch), spacing: lead(small-size, small-pitch))
  show footnote: it => { show super: s => raised(s.body); it }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <own> { raised(fn-own(loc)) } else { raised(fn-letter(loc)) }
    block(width: 100%, breakable: true, par(first-line-indent: (amount: 5mm, all: true), [#mark#h(0.35em)#it.note.body]))
  }
  show par: it => if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  body
}

// headings: a part, a numbered section, a heading over a table
#let part-head(body) = align(center, block(above: 0pt, below: 11mm, text(size: 13pt, weight: "bold", tracking: 0.06em, hyphenate: false, body)))
#let section(num, title) = {
  place(hide(heading(level: 1, outlined: true)[#num. #title]))
  align(center, block(above: 9mm, below: 6.5mm, sticky: true, text(size: 12.6pt, weight: "bold", hyphenate: false)[#num.#h(5mm)#title]))
}
#let fig(body) = block(width: 100%, above: 6mm, below: 6.5mm, breakable: false, { set par(first-line-indent: 0pt, justify: false, leading: 0.5em); set text(hyphenate: false, size: small-size); align(center, body) })

// a word set with its middle at x, its baseline at y
#let base(body, size: small-size) = text(size: size, top-edge: 1em, bottom-edge: "baseline", body)
#let at(x, y, body, size: small-size) = place(top + left, context { let t = base(size: size, body); place(top + left, dx: x - measure(t).width / 2, dy: y - size, t) })
#let from(x, y, body, size: small-size) = place(top + left, dx: x, dy: y - size, base(size: size, body)) // … its left edge at x
#let brace(x1, x2, y, up: true) = place(top + left, dx: x1, dy: y, {
  let w = x2 - x1; let h = if up { 1.5mm } else { -1.5mm }
  curve(stroke: (thickness: 0.7pt, cap: "round"), curve.move((0mm, h)), curve.quad((0.6mm, 0mm), (2.4mm, 0mm)), curve.line((w - 2.4mm, 0mm)), curve.quad((w - 0.6mm, 0mm), (w, h)))
})

// Church Slavonic in the old letters, here Ponomar Unicode (OFL 1.1)
#let sl(body) = text(font: "Ponomar Unicode", lang: "cu", hyphenate: false, size: 1.02em, body)
// passages set in the small type, inset at the left as in the print
#let small(body) = block(width: 100%, inset: (left: 6mm), above: 1.1em, below: 1.1em, {
  set text(size: 9.2pt); set par(leading: lead(9.2pt, 11.1pt), spacing: lead(9.2pt, 11.1pt), first-line-indent: (amount: 5mm, all: true)); body; parbreak() })
// a heading over a figure: bold, or spaced small capitals
#let fighead(body) = align(center, block(above: 1.4em, below: 0.9em, sticky: true, text(weight: "bold", size: 10.4pt, hyphenate: false, body)))
#let caphead(body) = align(center, block(above: 1.6em, below: 1em, sticky: true, text(size: 8.6pt, tracking: 0.09em, hyphenate: false, upper(body))))
// a heading inside a section
#let sub(body) = { place(hide(heading(level: 2, outlined: true, body))); align(center, block(above: 7mm, below: 4.5mm, sticky: true, text(size: 11.6pt, weight: "bold", hyphenate: false, body))) }
// a quotation with the original on the left and the English on the right
#let beside(a, b, w: (1fr, 1fr)) = block(width: 100%, above: 1.1em, below: 1.1em, { set par(first-line-indent: 0pt, justify: false, leading: 0.5em); set text(size: 9.2pt, hyphenate: false); grid(columns: w, column-gutter: 5mm, a, b) })
// a passage of the print that the scan lacks
#let gap(body) = block(width: 100%, above: 1.4em, below: 1.4em, inset: (x: 5mm, y: 3mm), stroke: (top: 0.4pt + luma(120), bottom: 0.4pt + luma(120)), { set par(first-line-indent: 0pt, justify: false); set text(size: 9.2pt); align(center, body) })

// Music and neumes, cropped from the scan: a stave w pixels wide (1280 px = the text block).
// above, below: words over and under it, (x, body) or (x, line, body), x in pixels; en: the English of the words
#let px = block-w / 1290
#let mus(name, w, above: (), below: (), en: none, gap: 5mm, lines: auto, x: 0, c: false, size: 8pt, over: none, ext: "svg") = {
  let n = if lines != auto { lines } else { calc.max(0, ..below.map(l => if l.len() == 3 { l.at(1) } else { 1 })) }
  block(width: 100%, breakable: false, above: gap, below: 0pt, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.35em); set text(size: size, hyphenate: false)
    let put(l, d) = { let (q, i, t) = if l.len() == 3 { l } else { (l.at(0), 1, l.at(1)) }
      let t = text(top-edge: 1em, bottom-edge: "baseline", t)
      place(top + left, dx: q * px, dy: d + (i - 1) * 3.5mm, if c { context { let m = measure(t); move(dx: -m.width / 2, t) } } else { t }) }
    if above.len() > 0 { block(width: 100%, height: 3mm, above: 0pt, below: 1.2mm, for l in above { let (q, t) = l; place(top + left, dx: q * px, text(size: 6pt, tracking: 0.08em, upper(t))) }) }
    block(above: 0pt, below: 0pt, inset: (left: x * px), image("img/" + name + "." + ext, width: w * px))
    if n > 0 { block(width: 100%, height: n * 3.5mm + 0.9mm, above: 0pt, below: 0pt, { if over != none { place(top + left, over) }; for l in below { put(l, 0.6mm) } }) }
    if en != none { block(above: 0.9mm, below: 0pt, inset: (left: 9mm), text(size: 7.8pt, style: "italic", en)) }
  })
}
#let mend = v(6mm, weak: true)

// eight sounds with the seven intervals between them, and a second row beneath: the identity of two octaves
#let pair(a, iv, b, d: 5) = {
  let h = (none, [d.]).at(1)
  let row(r) = r.map(x => (x, [])).flatten().slice(0, 15)
  grid(columns: (4mm,) + (1fr,) * 15, align: center + horizon, row-gutter: 1.6mm,
    [], [f.], ..range(1, 15).map(i => if i == (d - 1) * 2 { [d.] } else { [] }),
    grid.cell(rowspan: 3, { set align(right); box(height: 12mm, curve(stroke: 0.6pt, curve.move((1.6mm, 0mm)), curve.quad((0mm, 0.3mm), (0mm, 2mm)), curve.line((0mm, 10mm)), curve.quad((0mm, 11.7mm), (1.6mm, 12mm)))) }),
    ..row(a), ..iv.map(x => ([], x)).flatten(), [], ..row(b))
}
// groups of intervals under arcs, separated by bars: arcs(((a, b), (c, d)), step)
#let arcs(groups, step: 3.45mm) = {
  set text(size: 8pt)
  let arcw(n) = n * step
  let one(items) = box(width: items.len() * step, { place(top + left, curve(stroke: 0.7pt, curve.move((0.5mm, 1.5mm)), curve.quad((items.len() * step / 2, -0.9mm), (items.len() * step - 0.5mm, 1.5mm))))
    v(2.6mm); grid(columns: (step,) * items.len(), align: center + horizon, ..items) })
  grid(columns: groups.len() * 2 - 1, align: horizon, ..groups.map(g => (g.map(one).join(), [#h(0.5mm)#box(height: 7mm, line(angle: 90deg, length: 7mm, stroke: 0.4pt))#h(0.3mm)])).flatten().slice(0, groups.len() * 2 - 1))
}
// a main heading without a number
#let section-plain(title) = { place(hide(heading(level: 1, outlined: true, title)))
  align(center, block(above: 9mm, below: 6mm, sticky: true, text(size: 12.6pt, weight: "bold", tracking: 0.05em, hyphenate: false, title))) }
// a facsimile under its caption; it stands at the head or the foot of a page if it does not fit where it is called
#let facs(name, caption, w: 100%, float: true, ext: "svg") = {
  let b = block(width: 100%, breakable: false, above: 5mm, below: 6mm, { set par(first-line-indent: 0pt, justify: false)
    align(center, text(size: 8.6pt, tracking: 0.09em, hyphenate: false, caption)); v(3mm, weak: true); align(center, image("img/" + name + "." + ext, width: w)) })
  if float { place(auto, float: true, clearance: 7mm, b) } else { b }
}
// small text at a pixel position beside a stave (see mus)
#let pxat(x, y, body, size: 8pt) = place(top + left, dx: x * px, dy: y, text(size: size, body))

// Neumes in the running text, cropped from the scan: i-… sharp pages, j-… coarse pages (in greys); widths in scan pixels
#let nm-w = ("i-duda": 90, "i-truba": 122, "i-mechik": 89, "i-kichigi": 195, "i-derbitsa": 63, "i-skameitsa": 66, "i-golub": 51, "i-kryuk": 65, "i-stopitsa": 36, "i-paraklit": 40, "i-statya": 35, "i-parott": 70, "i-strela": 96, "i-kryzh": 33, "i-rog": 35, "i-ottyazhka": 30, "i-otseka": 16, "i-podch": 29, "i-obl": 44, "j-nozhka": 29, "j-psi": 31, "j-g": 40, "j-n": 42, "j-s": 40, "j-m": 63, "j-p": 44, "j-v": 68, "j-gkr": 94, "j-nkr": 98, "j-mkr": 103, "j-npal": 66, "j-lo": 54, "j-r": 32, "j-dash": 39, "j-kach": 36, "j-b": 52, "j-u": 44, "j-z": 44, "j-r2": 36, "j-sl": 37, "j-t": 41, "j-kul": 387, "j-fita": 33)
#let nm(name, k: 1.0) = context { let i = image("img/" + name + (if name.first() == "i" { ".svg" } else { ".png" }), width: nm-w.at(name) * px * k); let h = measure(i).height; box(baseline: h / 2 - 0.27em, i) }
// a line of music with neumes (see mus); ext: "png" for the coarse pages
#let musg = mus.with(ext: "png")
#let chart(title, body) = block(breakable: false, width: 100%, above: 6mm, below: 5mm)[#align(center, block(above: 0pt, below: 1em, text(size: 8.6pt, hyphenate: false, tracking: 0.09em, upper(title))))#body]
// The range of the tones of a chant. names, xs: the sounds and where they stand (x0 … x0 + w = the text block);
// rows: (from, to, ((sound, letter, shift in mm), …), label); left: labels at the left, with points leading to the line
#let range-chart(names, xs, x0, w, rows, left: false, verts: (), rh: 4.5mm, foot: 6mm) = {
  let u = block-w / w; let X(i) = (xs.at(i) - x0) * u; let st = 0.7pt + black
  block(width: 100%, height: 5mm + rows.len() * rh + 1mm, breakable: false, above: 2mm, below: foot, {
    for (i, nm) in names.enumerate() { at(calc.min(calc.max(X(i), 1.2mm), block-w - 1.6mm), 3mm, nm) }
    if left { from(0mm, 6.2mm)[Tones:] }
    for (k, r) in rows.enumerate() {
      let (a, b, ls, lab) = r; let y = 5mm + (k + 1) * rh
      if left { from(5.2mm, y - 0.6mm, lab); if X(a) > 14mm { place(top + std.left, dx: 12mm, dy: y - 1.2mm, line(length: X(a) - 14mm, stroke: (thickness: 0.7pt, dash: ("dot", 3.2mm)))) } }
      else { from(X(b) + 1.2mm, y - 0.6mm, lab) }
      place(top + std.left, curve(stroke: st, curve.move((X(a), y - rh + 0.4mm)), curve.line((X(a), y)), curve.line((X(b), y)), curve.line((X(b), y - rh + 0.4mm))))
      for l in ls { at(X(l.at(0)) + l.at(2, default: if l.at(0) == a { 1.9 } else if l.at(0) == b { -1.9 } else { 0 }) * 1mm, y - 1.2mm, size: 9.4pt, l.at(1)) }
    }
    for v in verts { place(top + std.left, dx: X(v.at(0)), dy: 5.4mm, line(angle: 90deg, length: v.at(1) * rh - 0.4mm, stroke: st)) }
  })
}

// Appendices: the title, and the hymns with what is said of them
#let app-title(num, title, note: none) = { pagebreak(weak: true); nohead
  place(hide(heading(level: 1, outlined: true)[Appendix #num. #title]))
  v(16mm); set par(justify: false); align(center, { text(size: 17pt, tracking: 0.14em)[APPENDIX #num.]; v(5mm, weak: true); line(length: 15mm, stroke: 0.5pt); v(6mm, weak: true)
    text(size: 11.6pt, weight: "bold", hyphenate: false, title + note) }); v(6mm, weak: true) }
#let app-size = 9.4pt
#let app(body) = { set text(size: app-size); set par(leading: lead(app-size, 11.9pt), spacing: lead(app-size, 11.9pt), first-line-indent: (amount: 4.5mm, all: true)); body }
#let hy-head(s, en) = [#text(size: 11.4pt, sl(s))#if en != none [ (#en)]]
// … the hymn on a line of its own
#let hy(s, en, body) = {
  block(above: 3.2mm, below: 1.6mm, sticky: true, { set par(first-line-indent: 0pt, hanging-indent: 7.5mm, justify: false); hy-head(s, en); parbreak() })
  block(above: 0pt, below: 3.2mm, inset: (left: 7.5mm), width: 100%, { body; parbreak() }) }
// … the text running on after it
#let hr(s, en, body) = block(above: 3.2mm, below: 3.2mm, width: 100%, { set par(first-line-indent: 0pt, hanging-indent: 7.5mm); hy-head(s, en); body; parbreak() })
