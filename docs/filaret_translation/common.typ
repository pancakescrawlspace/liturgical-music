// Layout and helpers of the translation, modelled on the printed book
// (Филаретъ (Гумилевскій), архіепископъ Черниговскій, «Историческій обзоръ пѣснопѣвцевъ и
// пѣснопѣнія греческой Церкви», 3rd ed., St Petersburg 1902).
//
// Measured on the scan; the true size is not known, and the text block is taken here as 100 mm wide.
// In that measure:
// - the text block is about 163 mm high, 40 lines on a pitch of 11.7 pt (opened here to 12 pt), with the
//   folio in the outer corner above it and a running title in small capitals: the title of the book on
//   the left-hand pages, the name of the hymnographer on the right;
// - type: a 19th-century modern face, here Old Standard (OFL 1.1), which has the old Russian and the
//   Greek letters; the headings in a narrow grotesque, here Oswald (OFL 1.1);
// - each part opens with a headpiece; the sections are numbered, the name in bold, run in;
// - notes marked ¹), ²) …, beginning again on each page, under a short rule.
//
// build: typst compile --font-path ../metallov_translation/fonts filaret_en.typ

#let page-w = 142mm
#let page-h = 224mm
#let margin-x = 21mm
#let margin-top = 31mm
#let margin-bottom = 27mm
#let body-size = 10.6pt
#let pitch = 12.2pt
#let small-size = 8.5pt
#let small-pitch = 9.8pt
#let serif = "Old Standard"
#let condensed = "Oswald"
#let cap = 0.70 // cap height of Old Standard, em
#let lead(size, p) = p - cap * size

// [59]: start of page 59 of the original, set in the outer margin, level with the line; the word
// joiner keeps the line from breaking between the mark and the word it stands before
#let pg(n) = [#[#metadata(n)#label("p" + str(n))]#box(width: 0pt, context {
  let p = here().position()
  let odd = calc.odd(p.page)
  let x = if odd { page-w - margin-x + 2.4mm - p.x } else { margin-x - 2.4mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.66em, box(width: 9mm, align(if odd { left } else { right },
    text(font: serif, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#sym.wj]
// Russian or Church Slavonic, in the spelling of the print; Greek
#let ru(body) = text(lang: "ru", body)
#let gr(body) = text(lang: "el", style: "normal", body)
#let it(body) = text(style: "italic", body)

// Notes. Philaret's own, #n(261)[…], are numbered 1), 2) … anew on each page, as in the print (the
// number in the source is that of the whole series, for checking). The translation's (#tr-fn, and
// #orig-fn or #sl-fn for the original of a quotation) are lettered a, b, c…, anew on each page.
// Both counters are set back in the header of the page.
#let own = counter("own")
#let lettered = counter("lettered")
#let raised(body) = box(height: 0pt, text(size: 0.68em, baseline: -0.5em, style: "normal", weight: "regular", body))
#let n(num, body) = [#sym.wj#h(0.16em)#sym.wj#own.step()#footnote(numbering: (..x) => context own.display("1"), body)<own>]
#let tr-fn(body) = [#sym.wj#lettered.step()#sym.wj#footnote(numbering: (..x) => context lettered.display("a"), body)<lettered>]
// the original of a quotation. Short: "English"#orig[…] gives («…»), _English_#sl[…] gives (_…_), the
// italics being the print's way with Scripture. Long: in a lettered note
#let orig(body) = [ (#ru[«#body»])]
#let sl(body) = [ (#ru(it(body)))]
#let orig-fn(body) = tr-fn(ru[«#body»])
#let sl-fn(body) = tr-fn(ru(it(body)))

#let nohead = [#metadata(none)<nohead>]
#let runhead(s) = [#metadata(s)<runhead>]

#let plain(c) = if c.has("text") { c.text } else if c.has("children") { c.children.map(plain).join() } else { " " }
// a section: its number, its entry in the PDF outline, and the name for the running title
#let sec(title, head, first: false) = {
  // "[38. St John Damascene]" is read as an item of a numbered list: make plain text of it
  if title.func() == enum.item { title = text(str(title.number) + ". " + plain(title.body)) }
  if not first { v(22pt, weak: true) }
  block(width: 100%, height: 0pt, above: if first { 0pt } else { 22pt }, below: 0pt, sticky: true, {
    place(hide(heading(level: 2, outlined: true, title)))
    runhead(head)
  })
}
// a hymnographer without a number of his own, within a section
#let sub(toc, head) = { v(6mm, weak: true); place(hide(heading(level: 2, outlined: true, toc))); runhead(head) }
// a part: headpiece, number, years, contents
#let part(img, w, num, years, contents, toc: none, head: "") = {
  pagebreak(weak: true)
  nohead
  place(hide(heading(level: 1, outlined: true, toc)))
  runhead(head)
  set par(first-line-indent: 0pt)
  v(-7mm)
  align(center, image("img/" + img, width: w))
  v(15mm)
  align(center, text(size: 14pt, tracking: 0.12em, upper(num)))
  v(1.6mm)
  align(center, text(size: 9.4pt, years))
  v(1.6mm)
  align(center, line(length: 7.4mm, stroke: 0.4pt))
  v(2.4mm)
  {
    set text(size: 8.9pt)
    set par(leading: lead(8.9pt, 10.6pt), first-line-indent: (amount: 5.5mm, all: true))
    par[#text(tracking: 0.02em)[CONTENTS.] #contents]
  }
  v(6mm)
}
#let vignette(f, w, above: 20pt) = block(width: 100%, above: above, below: 0pt, align(center, image("img/" + f, width: w)))
#let centred(body) = block(width: 100%, above: 15pt, below: 8pt, sticky: true, align(center, body))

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
  block(width: 100%, above: 5.2pt, below: 8.2pt, {
    set text(size: 9.3pt, fill: luma(75))
    set par(leading: lead(9.3pt, 10.9pt))
    par(en)
  })
}
// verses: the lines of the original at the left, the English at the right of them or beneath
#let verse(orig, en, indent: 14mm) = {
  block(width: 100%, above: 7pt, below: 0pt, sticky: true, inset: (left: indent), {
    set par(first-line-indent: 0pt, justify: false, hanging-indent: 4mm, leading: lead(9.3pt, 10.9pt))
    set text(size: 9.3pt, hyphenate: false)
    ru(orig)
  })
  block(width: 100%, above: 5pt, below: 8.2pt, inset: (left: indent), {
    set par(first-line-indent: 0pt, justify: false, hanging-indent: 4mm, leading: lead(8.8pt, 10.3pt))
    set text(size: 8.8pt, fill: luma(75), hyphenate: false)
    en
  })
}
// a long poem in short lines: the original at the left, the English beside it, stanza by stanza
// and line by line where both have the same number of lines
#let verse-lines(c) = {
  let out = ((),)
  for k in (if c.has("children") { c.children } else { (c,) }) {
    if k.func() == linebreak { out.push(()) } else { out.last().push(k) }
  }
  out.map(l => l.join())
}
#let verses(..rows) = block(width: 100%, above: 7pt, below: 8.2pt, {
  set par(first-line-indent: 0pt, justify: false, hanging-indent: 4mm, leading: lead(9.3pt, 10.9pt))
  set text(size: 9.3pt, hyphenate: false)
  let en(c) = text(size: 8.6pt, fill: luma(75), c)
  let p = rows.pos()
  let cells = ()
  for i in range(calc.quo(p.len(), 2)) {
    let (a, b) = (verse-lines(p.at(2 * i)), verse-lines(p.at(2 * i + 1)))
    if i > 0 { cells += (v(2pt), []) }
    if a.len() == b.len() { cells += a.zip(b).map(((x, y)) => (ru(x), en(y))).flatten() }
    else { cells += (ru(p.at(2 * i)), en(p.at(2 * i + 1))) }
  }
  grid(columns: (auto, 1fr), column-gutter: 4mm, row-gutter: lead(9.3pt, 10.9pt), ..cells)
})
// the same inside a note
#let n-hymn(orig, en) = {
  block(width: 100%, above: 3.4pt, below: 0pt, par(first-line-indent: (amount: 5.5mm, all: true), ru(orig)))
  block(width: 100%, above: 3.2pt, below: 4.6pt, {
    set text(size: 7.9pt, fill: luma(75))
    set par(leading: lead(7.9pt, 9.2pt))
    par(first-line-indent: (amount: 5.5mm, all: true), en)
  })
}
#let n-par(body) = block(width: 100%, above: 3.4pt, below: 0pt, par(first-line-indent: (amount: 5.5mm, all: true), body))
// who sings or speaks, centred over the words, the English after the original
#let role(orig, en) = block(width: 100%, above: 5pt, below: 1.5pt, sticky: true, align(center)[#ru(orig) #text(size: 9.3pt, fill: luma(75), en)])
// the three stars between the odes of a canon
#let aster = block(width: 100%, above: 7pt, below: 7pt, sticky: true, align(center, text(size: 9pt, box(height: 7pt, {
  place(center, dy: -3pt, [\*]); place(center, dx: -6pt, dy: 1.5pt, [\*]); place(center, dx: 6pt, dy: 1.5pt, [\*]) }))))
// a page wanting in the print
#let gap(body) = block(width: 100%, breakable: false, above: 9pt, below: 9pt, inset: (x: 8mm), text(size: 9.3pt, fill: luma(75), style: "italic", par(first-line-indent: 0pt, leading: lead(9.3pt, 11pt), body)))
// the paragraph goes on after a quotation that is set off
#let cont(body) = par(first-line-indent: 0pt, body)

#let edition(body) = {
  set page(width: page-w, height: page-h,
    margin: (x: margin-x, top: margin-top, bottom: margin-bottom),
    header-ascent: 5.2mm,
    header: {
      own.update(0)
      lettered.update(0)
      context {
        let pg = here().page()
        if not query(<nohead>).any(m => m.location().page() == pg) {
          set par(first-line-indent: 0pt, justify: false)
          let num = counter(page).display()
          let t = if calc.even(pg) { "Historical survey of the hymnographers." } else {
            let h = query(<runhead>).filter(m => m.location().page() <= pg)
            if h.len() > 0 { h.last().value + "." } else { "" }
          }
          let t = text(size: 7.4pt, tracking: 0.04em, upper(t))
          if calc.even(pg) { grid(columns: (12mm, 1fr, 12mm), align: (left, center, right), num, t, []) }
          else { grid(columns: (12mm, 1fr, 12mm), align: (left, center, right), [], t, num) }
        }
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 5.5mm, all: true))
  set footnote.entry(separator: line(length: 32mm, stroke: 0.4pt), gap: 0.3em, clearance: 0.9em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => {
    let o = it.at("label", default: none) == <own>
    show super: s => if o [#raised(s.body))] else { raised(s.body) }
    it
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <own> [#raised(numbering("1", own.at(loc).first())))] else { raised(numbering("a", calc.max(1, lettered.at(loc).first()))) }
    // not par(…): a paragraph drops the blocks that some notes contain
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
