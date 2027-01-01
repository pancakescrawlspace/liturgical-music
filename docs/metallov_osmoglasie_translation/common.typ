// Layout and helpers of the translation, modelled on the printed book
// (Свящ. В. Металловъ, «Осмогласіе знаменнаго роспѣва. Опытъ руководства къ изученію осмогласія
// знаменнаго роспѣва по гласовымъ попѣвкамъ», Moscow, Synodal Printing House, 1899).
//
// Measured on the scan, which is enlarged to A4; the true size is not known, and the text block is
// taken here as 98 mm wide. In that measure:
// - the text block is 157 mm high, 36 lines on a pitch of 12.4 pt, with the folio (— 2 —) above it;
// - type: the text in an Elzevir with old-style figures, here EB Garamond (OFL 1.1), which has the old
//   Russian letters; the title page, the introduction and the headings in a modern face, here Old
//   Standard (OFL 1.1), the section titles condensed, the section numbers and «Гласъ 1.» wide and fat;
// - emphasis, and the names of the popevki: italic; notes marked *), **), beginning again on each page.
//
// build: typst compile --font-path fonts --font-path ../metallov_translation/fonts osmoglasie_en.typ

#let page-w = 142mm
#let page-h = 212mm
#let margin-x = 22mm
#let margin-top = 28mm
#let margin-bottom = 26mm
#let body-size = 11.6pt
#let pitch = 12.4pt
#let small-size = 8.6pt
#let small-pitch = 9.7pt
#let serif = "EB Garamond"
#let modern = "Old Standard"
#let cap = 0.65 // cap height of EB Garamond, em
#let lead(size, p) = p - cap * size
#let px = 98mm / 1422 // a pixel of the scan (232 dpi)

// [59]: start of page 59 of the original, set in the outer margin, level with the line
#let pg(n) = [#box(width: 0pt, context {
  let p = here().position()
  let odd = calc.odd(p.page)
  let x = if odd { page-w - margin-x + 2.4mm - p.x } else { margin-x - 2.4mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.62em, box(width: 9mm, align(if odd { left } else { right },
    text(font: modern, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#sym.wj]
// Russian or Church Slavonic, in the spelling of the print
#let ru(body) = text(lang: "ru", body)
#let it(body) = text(style: "italic", body)

// Notes. Metallov's own (#n) keep the print's marks: *), **) … beginning again on each page. The
// translation's notes (#tr-fn, and #orig-fn for the original of a quotation) are lettered a, b, c…,
// also page by page. The mark is worked out from the note's own location.
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let raised(body) = box(height: 0pt, text(size: 0.7em, baseline: -0.5em, body))
#let fn-letter(loc) = numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))
#let fn-star(loc) = [#("*" * calc.max(fn-count(loc, <n-mark>), 1))\)]
#let n(body) = [#sym.wj#metadata(none)<n-mark>#sym.wj#footnote(numbering: (..n) => context fn-star(here()), body)<starred>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..n) => context fn-letter(here()), body)<lettered>]
#let orig-fn(body) = tr-fn(text(lang: "ru")[«#body»])
#let orig(body) = [ (#text(lang: "ru")[«#body»])]

#let nohead = [#metadata(none)<nohead>]
#let tailrule = block(width: 100%, above: 10pt, below: 0pt, align(center, line(length: 15mm, stroke: 0.4pt)))
#let pic(name, w) = image("img/" + name + ".png", width: w * px)

// #sect("1")[title]; a hidden heading feeds the PDF outline
#let sect(num, title, above: 20pt, orig: none) = block(width: 100%, above: above, below: 9pt, sticky: true, {
  place(hide(heading(level: 1, outlined: true, [§ #num. #title])))
  set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  set text(font: modern, weight: "bold", hyphenate: false, number-type: "lining")
  if orig != none { place(top + left, dy: 0.66em, box(pg(orig))) }
  align(center, {
    scale(x: 122%, reflow: true, text(size: 13.5pt)[§ #num.])
    v(7.5pt)
    scale(x: 72%, reflow: true, block(width: 94mm / 0.72, text(size: 13pt, tracking: 0.02em, title)))
  })
})

// The tables of popevki. #pop("t57-1", w, (x, n, [Russian], [English]), …): a staff from the print, w
// pixels wide, with the names of its popevki over it, each beginning at x: the print's, and the
// English under it, both drawn in a little where the next name is too near. A name without a number
// (n: none) is the end of the name before it. sub: ((x, [a)]), …), the variants of a popevka; page: the
// page of the original that begins here. A fifth item is the number in the list, where the table has another
#let tone-now = state("tone", 0)
#let pop(name, w, ..items, sub: (), page: none, gap: 6.5pt) = block(width: 100%, breakable: false, above: gap, below: 0pt, {
  set par(first-line-indent: 0pt, justify: false)
  set text(hyphenate: false)
  let its = items.pos()
  let hh = (if its.len() > 0 { 20.5pt } else { 0pt }) + (if sub.len() > 0 { 9.5pt } else { 0pt })
  block(width: 100%, height: if hh > 0pt { hh } else { 5pt }, above: 0pt, below: 0pt, {
    if page != none { place(top + left, dy: 7pt, box(pg(page))) }
    for (i, it) in its.enumerate() {
      let (x, n, r, e) = it.slice(0, 4)
      let key = it.at(4, default: n)
      if key != none { place(top + left, context [#metadata(n)#label("p-" + str(tone-now.get()) + "-" + str(key))]) }
      place(top + left, dx: x * px, context {
        let num = if n != none { [#text(font: modern, weight: "bold", size: 8.8pt, number-type: "lining")[#n.]#h(4pt)] }
        let ind = measure(num).width
        let end = if i + 1 < its.len() { its.at(i + 1).at(0) * px - 5pt } else { 98mm + 5pt }
        let room = end - x * px - ind
        let fit(body) = { let m = measure(body).width; if m > room { scale(x: room / m * 100%, origin: left, reflow: true, body) } else { body } }
        place(top + left, box(height: 7pt, align(bottom, num)))
        place(top + left, dx: ind, box(height: 7pt, align(bottom, fit(text(size: 9.1pt, lang: "ru", r)))))
        place(top + left, dx: ind, dy: 9.6pt, box(height: 7pt, align(bottom, fit(text(size: 8.2pt, style: "italic", fill: luma(75), e)))))
      })
    }
    for (x, t) in sub { place(top + left, dx: x * px, dy: hh - 9.5pt, text(size: 9.1pt, t)) }
  })
  image("img/" + name + ".png", width: w * px)
})
// a staff in the text, with figures over it: marks = ((x, [1.]), …)
#let mus(name, w, marks: (), above: 7pt, below: 8pt) = block(width: 100%, breakable: false, above: above, below: below, {
  set par(first-line-indent: 0pt, justify: false)
  if marks.len() > 0 { block(width: 100%, height: 9.5pt, above: 0pt, below: 1.5pt, for (x, t) in marks {
    place(top + left, dx: x * px, text(font: modern, weight: "bold", size: 9.6pt, number-type: "lining", t))
  }) }
  image("img/" + name + ".png", width: w * px)
})
#let tone(num) = tone-now.update(num) + block(width: 100%, above: 17pt, below: 11pt, sticky: true, {
  place(hide(heading(level: 2, outlined: true, [Tone #num])))
  set par(first-line-indent: 0pt)
  align(center, scale(x: 135%, reflow: true, text(font: modern, weight: "bold", size: 12.5pt, tracking: 0.16em, number-type: "lining")[Tone #num.]))
})

// the ornament between the tables of two tones, and the heading of the second table
#let ornament = block(width: 100%, above: 16pt, below: 0pt, align(center, pic("tail-rule", 589)))
#let fity-head = {
  tone-now.update("f")
  nohead
  place(hide(heading(level: 1, outlined: true)[Fity common to the tones of Znamenny chant]))
  align(center, text(size: 14.4pt, hyphenate: false)[#pg(88)II. Fity common to the tones of Znamenny chant.])
  v(5mm)
}

// Church Slavonic type of the headings over the two hymns: Ponomar Unicode (OFL 1.1)
#let slav(body) = text(font: "Ponomar Unicode", lang: "cu", hyphenate: false, body)

// A brace opening to the right, w wide and h high, with its point at the height m; t is the weight of the stem
#let brace(w, h, m: none, t: 1.1pt) = {
  let m = if m == none { h / 2 } else { m }
  let s = w * 0.42 // the stem
  let r = calc.min(w * 1.5, h * 0.22)
  let half(sy, e) = curve(fill: black, stroke: 0.25pt + black,
    curve.move((w, sy)),
    curve.cubic((w * 0.72, sy + e * r * 0.25), (s, sy + e * r * 0.6), (s, sy + e * r)),
    curve.line((s, m - e * r)),
    curve.cubic((s, m - e * r * 0.4), (w * 0.2, m - e * r * 0.12), (0pt, m)),
    curve.cubic((w * 0.3, m - e * r * 0.16), (s + t, m - e * r * 0.45), (s + t, m - e * r)),
    curve.line((s + t, sy + e * r)),
    curve.cubic((s + t, sy + e * r * 0.6), (w * 0.8, sy + e * r * 0.25), (w, sy)),
    curve.close())
  box(width: w, height: h, { place(top + left, half(0pt, 1)); place(top + left, half(h, -1)) })
}

// The music of the two hymns, set out as in the print. Measures are those of the scan at 150 dpi, from the
// corner (x0, y0). staves: (name, x, y, w); nums: (x, y, [1.]); braces: (x, y, w, h, point, weight);
// labels: (x, y, size, body), turned to read upwards, centred on (x, y)
// vs draws the staves nearer together
#let score(x0, y0, height, vs: 1, staves: (), nums: (), braces: (), labels: ()) = {
  let u = 98mm / 919
  block(width: 100%, height: height * u * vs, breakable: false, {
    set par(first-line-indent: 0pt, justify: false)
    set text(hyphenate: false, number-type: "lining")
    let at(x, y, body) = place(top + left, dx: (x - x0) * u, dy: (y - y0) * u * vs, body)
    for (name, x, y, w) in staves { at(x, y, image("img/" + name + ".png", width: w * px)) }
    for (x, y, t) in nums { at(x, y, place(bottom + left, text(font: modern, weight: "bold", size: 9.6pt, bottom-edge: "baseline", t))) }
    for (x, y, w, h, m, t) in braces { at(x, y, brace(w * u, (h * vs + 48 * (1 - vs)) * u, m: (m * vs + 24 * (1 - vs)) * u, t: t)) }
    for (x, y, size, t) in labels { at(x, y, place(center + horizon, rotate(-90deg, reflow: true, box(text(font: modern, size: size, t))))) }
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
        set text(font: modern, size: 10pt, number-type: "lining")
        let roman = query(<text-start>).any(m => m.location().page() > here().page())
        // the introduction has its roman figure at the side, the rest — 2 —
        if roman { align(if calc.odd(here().page()) { right } else { left }, counter(page).display("I")) }
        else { align(center)[#box(baseline: -0.25em, line(length: 5mm, stroke: 0.4pt))#h(0.5em)#counter(page).display()#h(0.5em)#box(baseline: -0.25em, line(length: 5mm, stroke: 0.4pt))] }
      }
    },
    footer: none,
    // the rule between the columns of the index
    background: context {
      let ys = query(<idx-item>).map(m => m.location().position()).filter(p => p.page == here().page()).map(p => p.y)
      if ys.len() > 0 {
        let first = query(<idx-item>).first().location().page() == here().page()
        let top-y = if first or calc.min(..ys) > margin-top + 15mm { calc.min(..ys) - 8pt } else { margin-top }
        place(top + left, dx: page-w / 2, dy: top-y, line(angle: 90deg, length: calc.max(..ys) + 3pt - top-y, stroke: 0.4pt))
      }
    })
  set text(font: serif, size: body-size, lang: "en", hyphenate: true, number-type: "old-style")
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 8mm, all: true))
  set footnote.entry(separator: line(length: 30mm, stroke: 0.3pt), gap: 0.35em, clearance: 1.1em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => {
    let own = it.at("label", default: none) == <starred>
    show super: s => if own [#h(0.12em)#sym.wj#s.body] else { raised(s.body) }
    it
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <starred> { fn-star(loc) } else { raised(fn-letter(loc)) }
    par(first-line-indent: 0pt, [#h(8mm)#mark#h(0.35em)#it.note.body])
  }
  // Typst's widow/orphan control can leave the note of a moved line behind
  show par: it => {
    if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  }
  body
}
