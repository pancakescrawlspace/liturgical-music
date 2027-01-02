// Layout and helpers of the translation, modelled on the printed book
// (И. Вознесенскій, «Осмогласные роспѣвы трехъ послѣднихъ вѣковъ Православной Русской Церкви.
// III. Греческій роспѣвъ въ Россіи», Kiev 1893).
// The same as for Part II (../voznesensky_osmoglasie2_translation/common.typ), but the sections are numbered;
// the music is traced from the scan (trace/).
//
// build: typst compile --font-path ../metallov_translation/fonts osmoglasie3_en.typ

#let page-w = 142mm
#let page-h = 214mm
#let margin-x = 22mm
#let margin-top = 26mm
#let margin-bottom = 24mm
#let body-size = 11pt
#let pitch = 14.9pt
#let small-size = 8.9pt
#let small-pitch = 11.3pt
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
// #sect(1)[title]: a section title; a hidden heading feeds the PDF outline
#let sect(no, title) = block(width: 100%, above: 20pt, below: 13pt, sticky: true, {
  place(hide(heading(level: 1, outlined: true, if no != none [§~#no. #title] else { title })))
  set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  set text(font: condensed, size: 10.6pt, weight: "medium", tracking: 0.02em, hyphenate: false)
  align(center, block(width: 92%, [#if no != none { text(font: serif, size: 11pt, weight: "regular")[§~#no.~~] }#title]))
})
// #sub[title]: the title of a part of a section
#let sub(title) = block(width: 100%, above: 15pt, below: 10pt, sticky: true, {
  place(hide(heading(level: 2, outlined: true, title)))
  set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  align(center, block(width: 92%, text(hyphenate: false, title)))
})
// a subtitle in spaced capitals (TONE ONE)
#let tone-head(body, at-start: none) = block(width: 100%, above: 17pt, below: 12pt, sticky: true, {
  set par(first-line-indent: 0pt)
  if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) }
  align(center, text(tracking: 0.22em, upper(body)))
})

// Music. #mus("p14-1"): a staff traced from the print with the words under it (img/NAME.svg). Its place on the
// scan, and the captions over and under it, which are left out of the tracing and set here in English, stand
// in img/pieces.json (made by trace/cut.py). A system of several staves is one piece.
// The text block of the scan is about 1290 px wide.
#let px = 98mm / 1290
#let P = json("img/pieces.json")
#let mus(name, gap: 8pt, at-start: none) = {
  let m = P.at(name)
  let u = calc.min(px, 98mm / m.w)
  let dx = calc.max(0pt, (98mm - m.w * u) / 2)
  let caps(l) = for (q, t) in l { place(top + left, dx: dx + calc.max(0, q - m.x) * u, box(t)) }
  block(width: 100%, breakable: false, above: gap, below: 0pt, {
    set par(first-line-indent: 0pt, justify: false)
    set text(size: small-size)
    if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) }
    if m.above.len() > 0 { block(width: 100%, height: 7.6pt, above: 0pt, below: 1pt, caps(m.above)) }
    block(above: 0pt, below: 0pt, inset: (left: dx), {
      image("img/" + name + ".svg", width: m.w * u, height: m.h * u)
      for (x, y, t) in m.at("mid", default: ()) { place(top + left, dx: (x - m.x) * u, dy: y * u - 3.2pt, box(t)) }
    })
    if m.below.len() > 0 { block(width: 100%, height: 8pt, above: 2.5pt, below: 0pt, for (q, t) in m.below { place(top + right, dx: -dx, box(t)) }) }
  })
}
// the space after a group of staves
#let mend = v(11pt, weak: true)
// Greek
#let gr(body) = text(lang: "el", body)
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

// verses with a heading: the original, and the English beside it, or beneath it if the lines are long
#let verse(title, orig, en, two: true) = block(width: 100%, above: 8pt, below: 8pt, breakable: false, {
  set text(size: small-size + 0.4pt)
  set par(first-line-indent: 0pt, justify: false, leading: lead(small-size + 0.4pt, small-pitch + 0.3pt), spacing: 4pt)
  if title != none { align(center, block(above: 0pt, below: 5pt, emph(title))) }
  let a = text(lang: "ru", orig); let b = text(fill: luma(75), en)
  if two { grid(columns: (1.1fr, 1fr), column-gutter: 2mm, a, b) } else { par(a); par(b) }
})

// scales with the intervals under them: each row (notes, intervals, remark)
#let scales(rows) = block(width: 100%, above: 9pt, below: 10pt, breakable: false, {
  set par(first-line-indent: 0pt, justify: false)
  for (notes, steps, rem) in rows {
    block(above: 0pt, below: 7pt, {
      let w = 7.6mm
      grid(columns: (4mm,) + (w,) * notes.len() + (1fr,), row-gutter: 3.5pt,
        [], ..notes, text(size: 10pt, rem),
        [], ..steps.map(s => box(width: w, align(center, pad(left: 1mm, s)))))
    })
  }
})
