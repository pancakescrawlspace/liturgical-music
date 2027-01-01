// Layout and helpers of the Metallov translation, modelled on the printed book
// (Свящ. В. Металловъ, «Очеркъ исторіи православнаго церковнаго пѣнія въ Россіи», Saratov 1893).
//
// Measured on the 200 dpi scan:
// - text block 91 × 147 mm: 34 lines on a pitch of 12.2 pt; the trim is not known (the scan is
//   cropped), taken here as 125 × 185 mm;
// - type: a 19th-century modern face, here Old Standard (OFL 1.1), which revives that kind of type
//   and has the old Russian letters and Greek; notes in the small type;
// - the page number centred over a short rule; no running heads;
// - part titles in a bold condensed grotesque (here Oswald), section titles («§ 1. …») in a small bold
//   grotesque (here Libre Franklin), both centred; composers' names in the same bold grotesque;
// - paragraphs indented, justified, no space between them;
// - emphasis: bold italic; notes marked *) and **), beginning again on each page.

#let page-w = 125mm
#let page-h = 185mm
#let margin-x = 17mm
#let margin-top = 23mm
#let margin-bottom = 15mm
#let body-size = 10.7pt
#let pitch = 12.24pt
#let small-size = 8.4pt
#let small-pitch = 9.8pt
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
  let x = if odd { page-w - margin-x + 3mm - p.x } else { margin-x - 3mm - 10mm - p.x }
  place(top + left, dx: x, dy: -0.66em, box(width: 10mm, align(if odd { left } else { right },
    text(font: serif, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#sym.wj]
// translator's addition
#let tr(body) = [\[#body\]]
// Russian or Church Slavonic, in the spelling of the print
#let ru(body) = text(lang: "ru", body)
// the print's emphasis: bold italic
#let bi(body) = { show emph: it => it.body; text(weight: "bold", style: "italic", body) }
// the print's bold italic for a hymn quoted in the original
#let rbi(body) = text(lang: "ru", weight: "bold", style: "italic", body)
// a composer's name, in the bold grotesque
#let nm(body) = text(font: grotesque, weight: "bold", size: 0.86em, body)
// a fraction as printed
#let fr(a, b) = [#super(typographic: false, size: 0.65em, baseline: -0.38em)[#a]/#sub(typographic: false, size: 0.65em, baseline: 0.05em)[#b]]

// Notes. Metallov's own (#n) keep the print's marks: *), **) … beginning again on each page. The
// translation's notes (#tr-fn, and #orig-fn for the original of a quotation) are lettered a, b, c…,
// also page by page. The mark is worked out from the note's own location.
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let fn-letter(loc) = box(width: 0.42em, height: 0pt, text(baseline: -0.55em, numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))))
#let fn-star(loc) = [#("*" * calc.max(fn-count(loc, <n-mark>), 1))\)]
#let n(body) = [#sym.wj#metadata(none)<n-mark>#sym.wj#footnote(numbering: (..n) => context fn-star(here()), body)<starred>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..n) => context fn-letter(here()), body)<lettered>]
#let orig-fn(body) = tr-fn(text(lang: "ru")[„#body“])
// "English"#orig[русскій текстъ]: the original of a short quotation, in parentheses
#let orig(body) = [ (#text(lang: "ru")[„#body“])]

// the condensed grotesque, set narrower still, as in the print
#let narrow(size, body) = scale(x: 82%, reflow: true, text(font: condensed, weight: "medium", size: size, body))

// headings: the visible title is set by hand; a hidden heading feeds the contents and the outline
#let part(num, title, orig: none, brk: true) = {
  if brk { pagebreak(weak: true) }
  block(width: 100%, above: 0pt, below: 8pt, sticky: true, {
    place(hide(heading(level: 1, [#num. #title])))
    set par(first-line-indent: 0pt, justify: false)
    set text(hyphenate: false)
    align(center, {
      if orig != none { pg(orig) }
      text(weight: "bold", size: 14pt, tracking: 0.12em)[#num.]
      v(1pt)
      block(width: 94%, { set par(leading: 5pt); narrow(13pt, title) })
    })
  })
}
#let sect(num, title, orig: none) = block(width: 100%, above: 10pt, below: 8.5pt, sticky: true, {
  place(hide(heading(level: 2, [§ #num. #title])))
  set par(first-line-indent: 0pt, justify: false, leading: 4.5pt)
  set text(hyphenate: false)
  align(center, block(width: 96%, text(font: grotesque, weight: "bold", size: 8.6pt)[#if orig != none { pg(orig) }§ #num. #title]))
})
#let nohead = [#metadata(none)<nohead>]
#let short-rule = align(center, line(length: 22mm, stroke: 0.5pt))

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
    header-ascent: 3.2mm,
    header: context {
      // no folio on the pages before the text (<first> is the note to its title), nor where #nohead stands
      let start = query(<first>).at(0, default: none)
      let front = start != none and here().page() < start.location().page()
      if not front and not query(<nohead>).any(m => m.location().page() == here().page()) {
        set par(first-line-indent: 0pt, justify: false)
        align(center, stack(spacing: 3.6pt, text(size: 10.5pt, counter(page).display()),
          line(length: 11.5mm, stroke: 0.5pt)))
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 6mm, all: true))
  set footnote.entry(separator: line(length: 24mm, stroke: 0.4pt), gap: 0.3em, clearance: 0.9em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  // the star is set at the size of the text, not raised: the font's asterisk already stands high
  show footnote: it => {
    if it.at("label", default: none) in (<starred>, <first>) {
      let first = it.label == <first>
      show super: s => [#h(0.12em)#sym.wj#if first { text(size: 0.75em, baseline: -0.4em, s.body) } else { s.body }]
      it
    } else { it }
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <lettered> { text(size: 0.68em, fn-letter(loc)) }
      else if it.note.at("label", default: none) == <first> [1)] else { fn-star(loc) }
    par(first-line-indent: 0pt, [#h(6mm)#mark#h(0.35em)#it.note.body])
  }
  // Typst's widow/orphan control can leave the note of a moved line behind, so it is switched off
  // in paragraphs that contain a footnote
  show par: it => {
    if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  }
  set outline(indent: 0pt)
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
