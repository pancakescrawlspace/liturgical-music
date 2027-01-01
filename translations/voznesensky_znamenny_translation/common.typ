// Layout and helpers of the translation, modelled on the printed book
// (И. Вознесенскій, «О церковномъ пѣніи православной Греко-Россійской Церкви. Большой и малый
// знаменный роспѣвъ. Выпускъ первый», 2nd ed., Riga 1890).
//
// Measured on the scan, which is enlarged to A4; the true size is not known, and the text block is
// taken here as 98 mm wide. In that measure:
// - the text block is 173 mm high, with the folio 10 mm above it; lines on a pitch of 13.8 pt;
// - type: a 19th-century modern face, here Old Standard (OFL 1.1), which revives that kind of type
//   and has the old Russian letters; notes in the small type, on a pitch of 10.3 pt;
// - the page number centred between dashes (— 2 —); no running heads;
// - the section titles in a condensed bold roman, centred; those of the parts in a larger, light one;
// - emphasis by letterspacing; the print has no italics (here they mark transliterated words only);
// - notes marked ¹), ²), beginning again on each page.
//
// build: typst compile --font-path ../metallov_translation/fonts znamenny_en.typ

#let page-w = 142mm
#let page-h = 220mm
#let margin-x = 22mm
#let margin-top = 26mm
#let margin-bottom = 21mm
#let body-size = 11pt
#let pitch = 13.8pt
#let small-size = 8.5pt
#let small-pitch = 10.3pt
#let serif = "Old Standard"
#let grotesque = "Libre Franklin"
#let condensed = "Oswald"
#let cap = 0.70 // cap height of Old Standard, em
#let lead(size, p) = p - cap * size

// [59]: start of page 59 of the original, set in the outer margin, level with the line; the word
// joiner keeps the line from breaking between the mark and the word it stands before
#let pg(n) = [#box(width: 0pt, context {
  let p = here().position()
  let odd = calc.odd(p.page)
  let x = if odd { page-w - margin-x + 2.2mm - p.x } else { margin-x - 2.2mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.66em, box(width: 9mm, align(if odd { left } else { right },
    text(font: serif, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#sym.wj]
// translator's addition
#let tr(body) = [\[#body\]]
// Russian or Church Slavonic, in the spelling of the print
#let ru(body) = text(lang: "ru", body)

// Notes. Voznesensky's own (#n) keep the print's marks: ¹), ²) … beginning again on each page. The
// translation's notes (#tr-fn, and #orig-fn for the original of a quotation) are lettered a, b, c…,
// also page by page. The mark is worked out from the note's own location.
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let fn-letter(loc) = numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))
#let fn-own(loc) = [#calc.max(fn-count(loc, <n-mark>), 1)]
#let raised(body, w: none) = box(height: 0pt, ..if w != none { (width: w) }, text(size: 0.68em, baseline: -0.52em, body))
#let n(body) = [#sym.wj#metadata(none)<n-mark>#sym.wj#footnote(numbering: (..n) => context fn-own(here()), body)<own>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..n) => context fn-letter(here()), body)<lettered>]
#let orig-fn(body) = tr-fn(text(lang: "ru")[„#body“])
// "English"#orig[русскій текстъ]: the original of a short quotation, in parentheses
#let orig(body) = [ (#text(lang: "ru")[„#body“])]

// condensed bold roman, as in the print's titles: Old Standard Bold narrowed to x percent
#let narrow(body, size: 13pt, x: 76%, w: 98mm) = scale(x: x, reflow: true, block(width: w / (x / 100%), {
  set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  set text(size: size, weight: "bold", hyphenate: false)
  align(center, body)
}))
#let px = 98mm / 2500
// a sign from the print, set in the line: h = its height in scan pixels, up = its foot over the baseline
#let sg(name, h, up: 0pt) = box(baseline: -up, inset: (x: 1.2pt), image("img/" + name + ".png", height: h * px))
// transliterated words
#let it(body) = text(style: "italic", body)
// #part([big line], [the rest]): the title of a part
#let part(big, rest, above: 0pt, below: 13pt, small: 14pt, dash: true) = block(width: 100%, above: above, below: below, sticky: true, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  set text(hyphenate: false)
  align(center, { scale(x: 82%, reflow: true, text(size: 19pt, big)); v(1mm); text(size: small, rest); if dash { v(2mm); line(length: 12mm, stroke: 0.4pt) } })
})
// the short rule between two subjects
#let rule = block(width: 100%, above: 10pt, below: 10pt, align(center, line(length: 16mm, stroke: 0.4pt)))
// #sect("1")[title]: a section title (note: a footnote to it); a hidden heading feeds the PDF outline
#let sect(num, title, note: none) = block(width: 100%, above: 20pt, below: 14pt, sticky: true, {
  place(hide(heading(level: 1, outlined: true, [§ #num. #title])))
  narrow(size: 11.6pt, x: 82%)[§ #num. #title#note]
})
// a subtitle in spaced capitals (TONE ONE)
#let tone-head(body, at-start: none) = block(width: 100%, above: 17pt, below: 12pt, sticky: true, {
  set par(first-line-indent: 0pt)
  if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) }
  align(center, text(tracking: 0.22em, upper(body)))
})

// Music. #mus("p9-1", w, above: …, below: …): a crop of the print's staff, w = its width in scan
// pixels (462 dpi); 2500 px of the scan are the 98 mm of the text block. The print's captions are cut
// (at-start: the page of the print that begins with this staff)
// out of the crops and set here in English: above (one caption), marks (labels) and below, as (x, body) or (x, line, body), x in scan pixels.
#let mus(name, w, above: none, marks: (), below: (), gap: 9pt, width: none, at-start: none) = {
  let u = if width == none { px } else { width / w }
  let lines = calc.max(0, ..below.map(l => if l.len() == 3 { l.at(1) } else { 1 }))
  block(width: 100%, breakable: false, above: gap, below: 0pt, {
    set par(first-line-indent: 0pt, justify: false)
    set text(size: small-size)
    if above != none { block(above: 0pt, below: 2.5pt, inset: (left: above.at(0) * u), above.at(1)) }
    if marks.len() > 0 { block(width: 100%, height: 9pt, above: 0pt, below: 1pt, { for (x, t) in marks { place(top + left, dx: x * u, box(t)) }; if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) } }) }
    block(above: 0pt, below: 0pt, image("img/" + name + ".png", width: w * u))
    if lines > 0 {
      block(width: 100%, height: lines * 10pt + 2pt, above: 0pt, below: 0pt, {
        for l in below {
          let (x, n, t) = if l.len() == 3 { l } else { (l.at(0), 1, l.at(1)) }
          place(top + left, dx: x * u, dy: 3pt + (n - 1) * 9.5pt, box(t))
        }
      })
    }
  })
}
// #subsect[1)~…]: a subtitle in italics, as in § 2 of the print
#let subsect(body) = block(width: 100%, above: 20pt, below: 11pt, sticky: true, {
  set par(first-line-indent: 0pt, justify: false)
  set text(hyphenate: false)
  align(center, text(size: 11.5pt, style: "italic", body))
})

// Figures drawn on the page: #fig(h)[…] is a field as wide as the text block; #at(x, y)[…] sets
// something in it centred on x, #lft(x, y)[…] beginning at x; #brace(x0, x1, y) is a flat brace
// (flip: under the notes instead of over them). x and y in mm.
#let fig(height, body, above: 9pt, below: 9pt, at-start: none, size: small-size + 0.5pt) = block(width: 100%, height: height * 1mm, breakable: false, above: above, below: below, {
  set par(first-line-indent: 0pt, justify: false)
  set text(size: size, hyphenate: false)
  if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) }
  body
})
#let at(x, y, body) = place(top + left, dx: x * 1mm - 25mm, dy: y * 1mm, box(width: 50mm, align(center, body)))
#let lft(x, y, body) = place(top + left, dx: x * 1mm, dy: y * 1mm, box(body))
#let row(y, xs, items) = for (x, t) in xs.zip(items) { at(x, y, t) }
#let steps(x0, d, k) = range(k).map(i => x0 + i * d)
#let brace(x0, x1, y, flip: false, w: 1.1pt) = {
  let d = if flip { -1mm } else { 1mm }
  place(top + left, dx: x0 * 1mm, dy: y * 1mm, curve(stroke: (thickness: w, cap: "round"),
    curve.move((0mm, d)), curve.quad((0.2mm, 0mm), (1.6mm, 0mm)),
    curve.line(((x1 - x0) * 1mm - 1.6mm, 0mm)), curve.quad(((x1 - x0) * 1mm - 0.2mm, 0mm), ((x1 - x0) * 1mm, d))))
}
#let vl(x, y0, y1, w: 0.7pt) = place(top + left, dx: x * 1mm, dy: y0 * 1mm, line(angle: 90deg, length: (y1 - y0) * 1mm, stroke: w))
#let hl(x0, x1, y, w: 0.4pt) = place(top + left, dx: x0 * 1mm, dy: y * 1mm, line(length: (x1 - x0) * 1mm, stroke: w))

// A crop of a staff with rows of words or figures centred beneath its notes: rows = ((label, xs, items), …),
// xs in scan pixels; heads = captions over the staff, centred: ((x, [text]), …); right: a source, at the right end
#let staff(name, w, heads: (), rows: (), right: none, label: none, over: (), indent: 0mm, gap: 9pt, at-start: none, pitch: 12pt, size: small-size + 0.5pt) = block(width: 100%, breakable: false, above: gap, below: 0pt, {
  set par(first-line-indent: 0pt, justify: false)
  set text(size: size, hyphenate: false)
  let put(x, dy, t) = place(top + left, dx: indent + x * px - 25mm, dy: dy, box(width: 50mm, align(center, t)))
  if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) }
  if heads.len() > 0 { block(width: 100%, height: 10pt, above: 0pt, below: 2pt, for (x, t) in heads { put(x, 0pt, t) }) }
  if label != none { place(top + left, dy: if heads.len() > 0 { 19pt } else { 9pt }, box(label)) }
  block(width: 100%, above: 0pt, below: 0pt, {
    pad(left: indent, image("img/" + name + ".png", width: w * px))
    // over = captions on the crop itself, centred on the point (x, y): ((x, y, [text]), …)
    for (x, y, t) in over { place(top + left, dx: indent + x * px - 25mm, dy: y * px - 20mm, box(width: 50mm, height: 40mm, align(center + horizon, t))) }
  })
  let k = rows.len()
  if k > 0 { block(width: 100%, height: k * pitch + 2pt, above: 0pt, below: 0pt, for (i, r) in rows.enumerate() {
    let y = 4pt + i * pitch
    if r.at(0) != none { place(top + left, dy: y, box(r.at(0))) }
    for (x, t) in r.at(1).zip(r.at(2)) { put(x, y, t) }
  }) }
  if right != none { v(3pt); align(std.right, text(size: small-size, right)) }
})
// the source of the staff above it, at the right end
#let src(body) = block(width: 100%, above: 4pt, below: 0pt, align(std.right, text(size: small-size, body)))
// the space after a group of staves
#let mend = v(11pt, weak: true)
#let nohead = [#metadata(none)<nohead>]

// whether a paragraph's content holds a footnote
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
    header-ascent: 5.5mm,
    header: context {
      // no folio on the pages before the text, on its first page, nor where #nohead stands
      let start = query(<text-start>).at(0, default: none)
      let front = start != none and here().page() <= start.location().page()
      if not front and not query(<nohead>).any(m => m.location().page() == here().page()) {
        set par(first-line-indent: 0pt, justify: false)
        align(center)[—#h(0.75em)#counter(page).display()#h(0.75em)—]
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 7mm, all: true))
  set footnote.entry(separator: line(length: 32mm, stroke: 0.3pt), gap: 0.45em, clearance: 1.2em)
  show emph: it => text(style: "normal", tracking: 0.13em, it.body)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => {
    let own = it.at("label", default: none) == <own>
    show super: s => if own [#h(0.1em)#sym.wj#raised(s.body))] else { raised(s.body) }
    it
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <own> [#raised(fn-own(loc)))] else { raised(fn-letter(loc)) }
    par(first-line-indent: 0pt, [#h(7mm)#mark#h(0.35em)#it.note.body])
  }
  // Typst's widow/orphan control can leave the note of a moved line behind, so it is switched off
  // in paragraphs that contain a footnote
  show par: it => {
    if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  }
  body
}

// a longer quotation, set off in the small type: the original, the English beneath it in grey
#let qq(orig, en, breakable: true) = block(width: 100%, above: 7.5pt, below: 7.5pt, breakable: breakable, {
  set text(size: small-size + 0.4pt)
  set par(leading: lead(small-size + 0.4pt, small-pitch + 0.3pt), spacing: lead(small-size, small-pitch))
  par(text(lang: "ru", orig))
  par(text(fill: luma(75), en))
})
// the paragraph goes on after a quotation that is set off
#let cont(body) = par(first-line-indent: 0pt, body)
