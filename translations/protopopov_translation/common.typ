// Layout and helpers of the Protopopov translation, modelled on the printed book
// (Протоіерей С. Протопоповъ, «О художественномъ элементѣ въ православномъ церковномъ пѣніи»,
// Свято-Троицкая Сергіева Лавра 1901).
//
// Measured on the 400 dpi scan:
// - page 136 × 204.5 mm; text block 109 mm wide, 40 lines on a pitch of 12.76 pt;
// - type: a 19th-century modern face, here Old Standard (OFL 1.1), which revives that kind of type
//   and has the old Russian letters; notes in the small type;
// - the page number centred between dashes (— 2 —); no running heads;
// - the title over the text in a bold condensed grotesque (here Oswald); the sections have only
//   their Roman number, centred;
// - paragraphs indented, justified, no space between them;
// - emphasis: italic; notes marked ¹), ²), beginning again on each page.

#let page-w = 136mm
#let page-h = 204.5mm
#let margin-x = 13.5mm
#let margin-top = 14.6mm
#let margin-bottom = 10mm
#let body-size = 11pt
#let pitch = 12.76pt
#let small-size = 8.8pt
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

// Notes. Protopopov's own (#n) keep the print's marks: ¹), ²) … beginning again on each page. The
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

// a section: only its Roman number, as in the print; a hidden heading feeds the PDF outline
#let sect(num) = block(width: 100%, above: 17pt, below: 15pt, sticky: true, {
  place(hide(heading(level: 1, outlined: true, [#num.])))
  set par(first-line-indent: 0pt)
  align(center)[#num.]
})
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
    header-ascent: 3.6mm,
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
    first-line-indent: (amount: 4.3mm, all: true))
  set footnote.entry(separator: line(length: 18mm, stroke: 0.4pt), gap: 0.3em, clearance: 1em)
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
    par(first-line-indent: 0pt, [#h(4.3mm)#mark#h(0.35em)#it.note.body])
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
