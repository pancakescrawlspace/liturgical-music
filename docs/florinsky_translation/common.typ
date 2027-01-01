// Layout and helpers of the translation, modelled on the printed book
// (Протоіерей Н. И. Флоринскій, «Исторія богослужебныхъ пѣснопѣній православной, каѳолической
// восточной церкви», 2nd ed., Kiev 1881).
//
// Measured on the scan; the true size is not known, and the text block is taken here as 100 mm wide.
// In that measure:
// - the text block is about 150 mm high, 33 lines on a pitch of 12.9 pt, the folio (— 6 —) above it;
// - type: a 19th-century modern face, here Old Standard (OFL 1.1), which has the old Russian and the
//   Greek letters; the first two lines of the titles condensed; the author's name in a script, here
//   Niconne (OFL 1.1);
// - words quoted from Scripture and the hymns in italics or between « »;
// - notes marked (¹), (²) …, under a short rule; 1–7 in the introduction, then from 1 again through the
//   whole book.
//
// build: typst compile --font-path fonts --font-path ../metallov_translation/fonts florinsky_en.typ

#let page-w = 142mm
#let page-h = 212mm
#let margin-x = 21mm
#let margin-top = 30mm
#let margin-bottom = 27mm
#let body-size = 11pt
#let pitch = 12.9pt
#let small-size = 8.7pt
#let small-pitch = 10pt
#let serif = "Old Standard"
#let script = "Niconne"
#let cap = 0.70 // cap height of Old Standard, em
#let lead(size, p) = p - cap * size

// [59]: start of page 59 of the original, set in the outer margin, level with the line; the word
// joiner keeps the line from breaking between the mark and the word it stands before
#let pg(n) = [#box(width: 0pt, context {
  let p = here().position()
  let odd = calc.odd(p.page)
  let x = if odd { page-w - margin-x + 2.4mm - p.x } else { margin-x - 2.4mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.66em, box(width: 9mm, align(if odd { left } else { right },
    text(font: serif, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#sym.wj]
// Russian or Church Slavonic, in the spelling of the print; Greek
#let ru(body) = text(lang: "ru", body)
#let gr(body) = text(lang: "el", body)
#let it(body) = text(style: "italic", body)

// Notes. Florinsky's own, #n(3)[…], keep the numbers of the print. The
// translation's (#tr-fn, and #orig-fn or #sl-fn for the original of a quotation) are lettered a, b, c…,
// beginning again on each page; the mark is worked out from the note's own location.
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let fn-letter(loc) = numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))
#let raised(body) = box(height: 0pt, text(size: 0.68em, baseline: -0.5em, style: "normal", body))
#let n(num, body) = [#sym.wj#h(0.22em)#sym.wj#footnote(numbering: (..x) => str(num), body)<own>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..x) => context fn-letter(here()), body)<lettered>]
// the original of a quotation. Short: "English"#orig[…] gives («…»), _English_#sl[…] gives (_…_), the
// italics being the print's way with Scripture and the hymns. Long: in a lettered note
#let orig(body) = [ (#ru[«#body»])]
#let sl(body) = [ (#ru(it(body)))]
#let orig-fn(body) = tr-fn(ru[«#body»])
#let sl-fn(body) = tr-fn(ru(it(body)))

#let nohead = [#metadata(none)<nohead>]
// a line of a title, condensed to the part x of its width
#let narrow(x, body) = scale(x: x * 100%, reflow: true, box(width: page-w / x, align(center, body)))

// a chapter: its number, its title, and the words that stand over it
#let chapter(num, title, page: none, epigraph: none, source: none, epigraph-width: 50mm) = {
  pagebreak(weak: true)
  nohead
  place(hide(heading(level: 1, outlined: true, [#num. #title])))
  set par(first-line-indent: 0pt)
  v(14mm)
  align(center, scale(x: 74%, reflow: true, text(size: 21pt, weight: "bold")[#num.]))
  v(5mm)
  align(center, { set par(justify: false); text(size: 10.4pt, tracking: 0.02em, hyphenate: false, upper(title)) })
  if epigraph != none {
    v(2mm)
    align(right, block(width: epigraph-width, {
      set align(left)
      set text(size: small-size)
      set par(leading: lead(small-size, small-pitch), spacing: lead(small-size, small-pitch), justify: true)
      epigraph
      if source != none { v(1.2mm); pad(left: 7mm, source) }
    }))
  }
  v(4.5mm)
}
#let tail = block(width: 100%, above: 14pt, below: 0pt, align(center, image("img/tail.svg", width: 37mm)))
#let vignette(f, w) = block(width: 100%, above: 16pt, below: 0pt, align(center, image("img/" + f, width: w)))

#let has-note(c) = {
  if c.func() == footnote { true }
  else if c.has("children") { c.children.any(has-note) }
  else if c.has("child") { has-note(c.child) }
  else if c.has("body") and type(c.body) == content { has-note(c.body) }
  else { false }
}

#let len-of(c) = {
  if type(c) == str { c.len() / 2 }
  else if c.has("text") { c.text.len() / 2 } // Cyrillic letters take two bytes
  else if c.has("children") { c.children.map(len-of).sum(default: 0) }
  else if c.has("child") { len-of(c.child) }
  else if c.has("body") and type(c.body) == content { len-of(c.body) }
  else { 1 }
}
// a hymn or a long quotation, set off: the original as in the print, the English beneath it in grey
#let hymn(orig, en) = {
  // a short original stays on one page with its English; a long one may break between pages
  // (and one with a note must, or the note is left behind on the page before)
  block(width: 100%, above: lead(body-size, pitch), below: 0pt, sticky: not has-note(orig) and len-of(orig) < 260, par(ru(orig)))
  block(width: 100%, above: 5.6pt, below: 8.6pt, {
    set text(size: 9.6pt, fill: luma(75))
    set par(leading: lead(9.6pt, 11.3pt))
    par(en)
  })
}
// the singers in a dialogue: #voice("Одна.", "One.")
#let voice(orig, en) = block(width: 100%, above: 7pt, below: 0pt, sticky: true, align(center, {
  let c = orig.clusters()
  ru(text(tracking: 0.16em, c.first() + text(size: 0.8em, upper(c.slice(1).join()))))
  h(0.5em)
  text(size: 9.2pt, fill: luma(75), style: "italic", en)
}))
// the title over a hymn, with its English
#let piece(orig, en) = block(width: 100%, above: 11pt, below: 2pt, sticky: true, align(center, {
  set par(justify: false)
  set text(hyphenate: false)
  ru(it(orig))
  linebreak()
  text(size: 9.2pt, fill: luma(75), style: "italic", en)
}))
// «Кондакъ 1-й:» over the parts of the Akathist, letterspaced
#let ak(orig, en) = piece(text(tracking: 0.14em, orig), en)
// the same two inside a note: a title, and a hymn with its English
#let n-piece(orig, en) = block(width: 100%, above: 6pt, below: 3pt, sticky: true, align(center, {
  set par(justify: false)
  set text(hyphenate: false)
  ru(it(orig))
  linebreak()
  text(size: 8pt, fill: luma(75), style: "italic", en)
}))
#let n-hymn(orig, en) = {
  block(width: 100%, above: 3.4pt, below: 0pt, par(first-line-indent: (amount: 5.5mm, all: true), ru(orig)))
  block(width: 100%, above: 3.2pt, below: 4.6pt, {
    set text(size: 8.1pt, fill: luma(75))
    set par(leading: lead(8.1pt, 9.4pt))
    par(first-line-indent: (amount: 5.5mm, all: true), en)
  })
}
#let n-par(body) = block(width: 100%, above: 3.4pt, below: 0pt, par(first-line-indent: (amount: 5.5mm, all: true), body))
// the paragraph goes on after a quotation that is set off
#let cont(body) = par(first-line-indent: 0pt, body)

#let edition(body) = {
  set page(width: page-w, height: page-h,
    margin: (x: margin-x, top: margin-top, bottom: margin-bottom),
    header-ascent: 5.4mm,
    header: context {
      if not query(<nohead>).any(m => m.location().page() == here().page()) {
        set par(first-line-indent: 0pt, justify: false)
        align(center)[—#h(0.6em)#counter(page).display()#h(0.6em)—]
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 8mm, all: true))
  set footnote.entry(separator: line(length: 32mm, stroke: 0.4pt), gap: 0.35em, clearance: 1em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => {
    let own = it.at("label", default: none) == <own>
    show super: s => if own [(#raised(s.body))] else { raised(s.body) }
    it
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <own> [(#numbering(it.note.numbering, 1))] else { raised(fn-letter(loc)) }
    // not par(…): a paragraph drops the blocks (hymns, titles) that some notes contain
    set par(first-line-indent: 0pt)
    block(width: 100%, breakable: true, [#h(5.5mm)#mark#h(0.4em)#it.note.body])
  }
  // Typst's widow/orphan control can leave the note of a moved line behind, so it is switched off
  // in paragraphs that contain a footnote
  show par: it => {
    if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  }
  body
}
