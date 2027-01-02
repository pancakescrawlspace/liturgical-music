// Layout and helpers of the translation, modelled on the printed book
// (В. Ундольскій, «Замѣчанія для исторіи церковнаго пѣнія въ Россіи», Moscow 1846).
//
// Measured on the scan; the true size is not known, and the text block is taken here as 100 mm wide.
// In that measure:
// - the text block is about 165 mm high, on a pitch of 11.4 pt; over it a running head in capitals,
//   with the folio at the outer edge;
// - type: a modern face of the first half of the 19th century, here Old Standard (OFL 1.1); quotations
//   from the manuscripts in an old uncial, here Ponomar Unicode (OFL 1.1);
// - the title page in the fancy types of the time: UnifrakturMaguntia, Bungee Inline, Abril Fatface,
//   Niconne (OFL 1.1), Ultra (Apache 2.0);
// - notes numbered 1, 2 … through the whole book, hanging, under a short rule.
//
// build, in this directory: typst compile --font-path .. undolsky_en.typ

#let page-w = 142mm
#let page-h = 218mm
#let margin-x = 21mm
#let margin-top = 30mm
#let margin-bottom = 24mm
#let body-size = 10.4pt
#let pitch = 12.2pt
#let small-size = 8.8pt
#let small-pitch = 10.2pt
#let serif = "Old Standard"
#let script = "Niconne"
#let uncial = "Ponomar Unicode"
#let grey = luma(75)
#let cap = 0.70 // cap height of Old Standard, em
#let lead(size, p) = p - cap * size

// [59]: start of page 59 of the original, set in the outer margin, level with the line
#let pg(n) = [#box(width: 0pt, context {
  let p = here().position()
  let odd = calc.odd(p.page)
  let x = if odd { page-w - margin-x + 2.4mm - p.x } else { margin-x - 2.4mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.66em, box(width: 9mm, align(if odd { left } else { right },
    text(font: serif, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#metadata(n)<pgmark>#sym.wj]
#let pr(n) = context {
  let m = query(<pgmark>).filter(m => m.value == n)
  if m.len() > 0 { link(m.first().location(), [#n]) } else { [#n] }
}
// Russian or Church Slavonic, in the spelling of the print; the manuscripts' own letters
#let ru(body) = text(lang: "ru", body)
#let ms(body) = text(font: uncial, lang: "cu", size: 1.3em, body)

// Notes. Undolsky's own, #n[…], are numbered as in the print. The translation's (#tr-fn, and #orig-fn
// for the original of a quotation) are lettered a, b, c…, beginning again on each page.
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let fn-letter(loc) = numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))
#let raised(body) = box(height: 0pt, text(size: 0.7em, baseline: -0.5em, style: "normal", body))
#let n(num, body) = [#sym.wj#h(0.12em)#sym.wj#footnote(numbering: (..x) => str(num), body)<own>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..x) => context fn-letter(here()), body)<lettered>]
// the original of a quotation: short, in parentheses; long, in a lettered note
#let orig(body) = [ (#ru[„#body“])]
#let orig-fn(body) = tr-fn(ru[„#body“])

#let nohead = [#metadata(none)<nohead>]
// in the appendices (p. 18 of the print on) the left-hand running head is "Materials for the History"
#let left-head = state("left-head", "Notes for the History")

// inside a note: a paragraph, and a text with its English beneath it
#let n-par(body) = block(width: 100%, above: 5pt, below: 0pt, par(first-line-indent: (amount: 5mm, all: true), body))
#let n-text(orig, en) = {
  block(width: 100%, above: 5.4pt, below: 0pt, par(first-line-indent: (amount: 5mm, all: true), ru(orig)))
  block(width: 100%, above: 3.6pt, below: 6pt, {
    set text(size: 8.4pt, fill: grey)
    set par(leading: lead(8.4pt, 9.8pt))
    par(first-line-indent: (amount: 5mm, all: true), en)
  })
}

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
        let odd = calc.odd(here().page())
        let num = text(size: 12.4pt, weight: "bold", counter(page).display())
        let t = text(size: 8pt, tracking: 0.08em, upper(if odd { [of Russian Church Singing.] } else { left-head.get() }))
        grid(columns: (12mm, 1fr, 12mm), align: (left + bottom, center + bottom, right + bottom),
          if not odd { num }, t, if odd { num })
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 7.5mm, all: true))
  set footnote.entry(separator: line(length: 15mm, stroke: 0.7pt), gap: 0.4em, clearance: 1.1em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch), spacing: lead(small-size, small-pitch))
  show footnote: it => { show super: s => raised(s.body); it }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) in (<own>, <star>) { raised(numbering(it.note.numbering, 1)) } else { raised(fn-letter(loc)) }
    set par(first-line-indent: 0pt)
    block(width: 100%, breakable: true, inset: (left: 3.2mm), [#h(-3.2mm)#box(width: 3.2mm, mark)#it.note.body])
  }
  show par: it => {
    if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  }
  body
}

// verse, and lists of signs: each line of the original, and its English beneath it
#let pairs(..l) = block(width: 100%, above: 9pt, below: 10pt, {
  set par(spacing: 0pt, justify: false, first-line-indent: 0pt)
  set text(hyphenate: false)
  for (o, e) in l.pos() {
    block(width: 100%, above: 0pt, below: 4.6pt, breakable: false, {
      set par(leading: lead(9.8pt, 11.4pt), hanging-indent: 8mm)
      text(size: 9.8pt, ru(o))
      block(above: 3.4pt, below: 0pt, inset: (left: 5mm), {
        set text(size: 8.4pt, fill: grey)
        set par(leading: lead(8.4pt, 9.6pt), hanging-indent: 3mm)
        e
      })
    })
  }
})
// the ornamental rule at the end of a section
#let end-rule(w: 25mm) = align(center, block(above: 9mm, below: 9mm, image("img/rule.png", width: w)))
// the sources in the appendices: the original, and the English beneath it
#let doc(orig, en) = {
  set text(size: 9.2pt)
  set par(leading: lead(9.2pt, 10.8pt), spacing: lead(9.2pt, 10.8pt), first-line-indent: (amount: 6mm, all: true))
  block(width: 100%, above: 7pt, below: 0pt, { ru(orig); parbreak() })
  block(width: 100%, above: 4.2pt, below: 8pt, { text(fill: luma(60), en); parbreak() })
}
// the heading of an appendix; of a document; a remark of Undolsky's on a document
#let app-head(num, title, sub) = {
  set align(center)
  set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
  set text(hyphenate: false)
  block(above: 0pt, below: 7mm, text(font: "Abril Fatface", size: 17pt)[#num.])
  block(above: 0pt, below: if sub != none { 5mm } else { 7mm }, text(size: 13pt, weight: "bold", style: "italic", tracking: 0.12em, title))
  if sub != none { block(above: 0pt, below: 7mm, { set par(leading: lead(11.4pt, 15pt)); text(size: 11.4pt, style: "italic", sub) }) }
}
#let doc-head(num, date, title) = block(width: 100%, above: 16pt, below: 11pt, sticky: true, {
  set par(first-line-indent: 0pt, justify: false, leading: lead(10.6pt, 14.4pt), hanging-indent: 5mm)
  set text(size: 10.6pt, hyphenate: false)
  [#text(font: "Abril Fatface", size: 15pt)[#num.] #h(2mm) #text(weight: "bold")[#date.] #h(1mm) #title]
})
#let caps(body) = text(size: 0.84em, tracking: 0.05em, upper(body))
#let rem(body) = {
  set text(size: 9.2pt)
  set par(leading: lead(9.2pt, 10.8pt))
  block(width: 100%, above: 6pt, below: 8pt, par(first-line-indent: (amount: 6mm, all: true), body))
}
// Undolsky's notes on the documents, marked with a star or with figures of their own
#let star(mark, body) = [#sym.wj#footnote(numbering: (..x) => mark, body)<star>]
// the alphabet of names (alphabet.txt): original | English; @n: page n of the print begins; == title
// the last entries, after a line "==", are set in two equal columns of the height h
#let names(file, h) = {
  set text(size: 9.4pt, hyphenate: false)
  set par(justify: false, hanging-indent: 5mm, first-line-indent: 0pt, leading: lead(9.4pt, 11pt))
  // the print's page number, in the margin on the side of its column
  let side(n) = [#box(width: 0pt, context {
    let x0 = here().position().x
    let left-col = x0 < page-w / 2
    let x = if left-col { margin-x - 2.4mm - 9mm - x0 } else { page-w - margin-x + 2.4mm - x0 }
    place(top + left, dx: x, dy: -0.66em, box(width: 9mm, align(if left-col { right } else { left }, text(size: 7pt, fill: luma(110))[#n])))
  })#metadata(n)<pgmark>#sym.wj]
  let entries(t) = {
    let mark = none
    for l in t.split("
").filter(l => l.trim() != "") {
      if l.starts-with("@") { mark = side(int(l.slice(1))); continue }
      let (r, e) = l.split("|").map(s => s.trim())
      if r.starts-with("==") {
        block(width: 100%, above: 9mm, below: 7mm, sticky: true, align(center)[#ru(r.slice(2).trim()) #text(size: 8.4pt, fill: luma(70), e)])
      } else {
        block(above: 0pt, below: 4.4pt, breakable: false, par[#mark#ru(r) #text(size: 8.4pt, fill: luma(70), eval(e, mode: "markup"))])
      }
      mark = none
    }
  }
  let (a, b) = read(file).split("
==
")
  columns(2, gutter: 6mm, entries(a))
  pagebreak()
  block(width: 100%, height: h, above: 0pt, below: 0pt, columns(2, gutter: 6mm, entries(b)))
}
