// Layout and helpers of the translation, modelled on the printed book
// (Дим. Разумовскій, «Церковное пѣніе въ Россіи (опытъ историко-техническаго изложенія)»,
// Moscow 1867–69).
//
// Measured on the scan, which is enlarged to A4; the true size is not known, and the text block is
// taken here as 104 mm wide:
// - 35 lines on a pitch of 12.5 pt;
// - type: a 19th-century modern face, here Old Standard (OFL 1.1), which revives that kind of type
//   and has the old Russian letters; notes in the small type;
// - the page number centred between dashes (— 2 —); no running heads;
// - a chapter begins on a new page, lower down: its Roman number, then the title in a bold roman,
//   centred; headings over the music in a condensed bold roman;
// - paragraphs indented, justified, no space between them;
// - emphasis: italic; notes marked (1), (2), beginning again on each page.
//
// build: typst compile --font-path ../metallov_translation/fonts razumovsky_en.typ

#let page-w = 148mm
#let page-h = 218mm
#let block-w = 104mm
#let margin-x = 22mm
#let margin-top = 27mm
#let margin-bottom = 23mm
#let body-size = 10.4pt
#let pitch = 13pt
#let small-size = 8.6pt
#let small-pitch = 10.5pt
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
})#metadata(n)<pgmark>#sym.wj]
// a page of the print, as a link to where it begins in the translation: #pr(59)
#let pr(n, body: none) = context {
  let t = if body == none { [#n] } else { body }
  let m = query(<pgmark>).filter(m => m.value == n)
  if m.len() > 0 { link(m.first().location(), t) } else { t }
}
// translator's addition
#let tr(body) = [\[#body\]]
// Russian or Church Slavonic, in the spelling of the print
#let ru(body) = text(lang: "ru", body)

// Notes. Those of the print (#n: Razumovsky's, and Prince Odoevsky's, which are signed) keep its
// marks: (¹), (²) … beginning again on each page. The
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
#let narrow(body, size: 13pt, x: 76%, w: block-w) = scale(x: x, reflow: true, block(width: w / (x / 100%), {
  set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  set text(size: size, weight: "bold", hyphenate: false)
  align(center, body)
}))
// #division("I", [title]): a division's own title page; #chapter("I", [title]): a chapter, on a new page.
// Hidden headings feed the PDF outline.
#let division(num, title) = { pagebreak(weak: true, to: "odd"); [#metadata(none)<nohead>]
  v(58mm); place(hide(heading(level: 1, outlined: true, [Division #num. #title])))
  align(center, { set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    text(size: 13pt)[DIVISION #num.]; v(6mm); text(weight: "bold", size: 11.5pt, hyphenate: false, tracking: 0.02em, upper(title)) }) }
#let chapter(num, title, sub: none) = { pagebreak(weak: true); [#metadata(none)<nohead>]
  v(22mm); place(hide(heading(level: 2, outlined: true, [#num. #title])))
  block(width: 100%, below: 10mm, align(center, { set par(first-line-indent: 0pt, justify: false, leading: 0.6em); set text(hyphenate: false)
    text(size: 11pt)[#num.]; v(4.5mm); text(weight: "bold", size: 11.4pt, tracking: 0.02em, title)
    if sub != none { v(4mm); narrow(size: 11pt, x: 80%, sub) } })) }
// a subheading inside a chapter, and a heading over music
#let sub(title) = block(width: 100%, above: 14pt, below: 9pt, sticky: true, narrow(size: 11pt, x: 80%, title))
#let mhead(title) = block(width: 100%, above: 13pt, below: 7pt, sticky: true, narrow(size: 10.6pt, x: 80%, title))
#let mcap(title, at-start: none, note: none) = block(width: 100%, above: 12pt, below: 7pt, sticky: true, { if at-start != none { place(top + left, dy: 0.5em, box(pg(at-start))) }; align(center, text(size: 7.6pt, tracking: 0.1em, { upper(title); note })) })

// Music. #mus("p106-1", w, above: …, below: …): a crop of the print's staff, w = its width in scan
// pixels (430 dpi); 2570 px are the 104 mm of the text block. The print's captions are cut
// (at-start: the page of the print that begins with this staff)
// out of the crops and set here in English: above (one caption), marks (labels) and below, as (x, body) or (x, line, body), x in scan pixels.
#let px = block-w / 2570
#let mus(name, w, above: none, marks: (), below: (), gap: 9pt, width: none, at-start: none, mid: false) = {
  let u = if width == none { px } else { width / w }
  let lines = calc.max(0, ..below.map(l => if l.len() == 3 { l.at(1) } else { 1 }))
  block(width: 100%, breakable: false, above: gap, below: 0pt, {
    set par(first-line-indent: 0pt, justify: false)
    set text(size: small-size)
    if above != none { block(above: 0pt, below: 2.5pt, inset: (left: above.at(0) * u), above.at(1)) }
    if marks.len() > 0 { block(width: 100%, height: 9pt, above: 0pt, below: 1pt, { for (x, t) in marks { place(top + left, dx: x * u, box(t)) }; if at-start != none { place(top + left, dy: 0.66em, box(pg(at-start))) } }) }
    block(width: 100%, above: 0pt, below: 0pt, { if at-start != none and marks.len() == 0 { place(top + left, dy: 0.66em, box(pg(at-start))) }; align(if mid { center } else { left }, image("img/" + name + ".png", width: w * u)) })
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
// Several crops one below the other: the staves p-from, p-from+1, … with the widths ws.
// at: the first of them begins page p of the print
#let staves(p, from, ws, gap: 5pt, first: auto, at: false) = for (i, w) in ws.enumerate() {
  mus("s" + str(p) + "-" + str(from + i), w, gap: if i == 0 and first != auto { first } else { gap }, at-start: if at and i == 0 { p } else { none })
}
// a neume or a cinnabar letter in the line of text; h = its height in scan pixels, drop = the part below the line
#let zn(name, h, drop: 26%) = box(baseline: drop, inset: (x: 1.6pt), image("img/" + name + ".png", height: h * px * 0.92))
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
    first-line-indent: (amount: 6mm, all: true))
  set footnote.entry(separator: line(length: 32mm, stroke: 0.3pt), gap: 0.45em, clearance: 1.2em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => {
    let own = it.at("label", default: none) == <own>
    show super: s => if own [#h(0.12em)#sym.wj#raised[(#s.body)]] else { raised(s.body) }
    it
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <own> { raised[(#fn-own(loc))] } else { raised(fn-letter(loc)) }
    par(first-line-indent: 0pt, [#h(6mm)#mark#h(0.35em)#it.note.body])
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

// a row of a table of tones (pp. 16-17): the notes, with F (final) over the note of index f and D
// (dominant) over that of index d
#let tone-row(label, notes, f, d) = block(width: 100%, above: 0pt, below: 7.5pt, breakable: false, grid(
  columns: (44mm, 1fr), align: bottom, label,
  grid(columns: (1fr,) * 8, align: center, row-gutter: 2pt,
    ..range(8).map(i => text(size: 7.6pt, if i == f [F] else if i == d [D] else [~])),
    ..notes.map(x => emph(x)))))
// the end of a chapter
#let endrule = { v(9mm, weak: true); align(center, line(length: 17mm, stroke: 0.4pt)) }
