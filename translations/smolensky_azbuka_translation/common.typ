// Layout and helpers of the translation, modelled on the printed book («Азбука знаменнаго пѣнія (Извѣщеніе о согласнѣйшихъ
// помѣтахъ) старца Александра Мезенца. Издалъ съ объясненіями и примѣчаніями Ст. Смоленскій», Kazan, 1888).
//
// Measured on the scan, where the text is 855 pixels wide in all parts; a pixel is taken as 0.165 mm (text 141 mm wide):
// - Smolensky's own text: 25 px from line to line (11.7 pt), a modern face, here Old Standard (OFL 1.1);
// - the primer: 45 px (21 pt) in Church Slavonic type, here Ponomar Unicode (OFL 1.1), line for line as in the print,
//   on the left-hand pages; the translation faces it on the right;
// - the tables: each sheet is two halves, which lie side by side; here two pages of the same size, turned.
// The signs are traced from the scan (trace/), black and red apart; the staves are drawn here.

#let page-w = 168mm
#let page-h = 232mm
#let margin-x = 13.5mm
#let px = 0.165mm
#let body-size = 10.6pt
#let pitch = 11.8pt
#let small-size = 8.6pt
#let small-pitch = 9.7pt
#let serif = "Old Standard"
#let slav = "Ponomar Unicode"
#let sans = "Libre Franklin"
#let red = rgb("#c4281b")
#let cap = 0.7
#let lead(size, p) = p - cap * size

#let ru(body) = text(lang: "ru", body)
#let sl(body, size: 1em, fill: black) = text(font: slav, lang: "cu", size: size, fill: fill, hyphenate: false, body)
#let orig(body) = [ (#text(lang: "ru")[«#body»])]
#let it(body) = text(style: "italic", body)

// ---- signs ------------------------------------------------------------------------------------------
#let P = json("img/pieces.json")
// #g("s-kryuk"): a sign in the line of the text, at the height it has in the print. The line is opened as far as a tall sign
// needs to stay clear of the line above (in the print they run into each other); flat: it is not
#let g(name, s: 1, flat: false) = {
  let (x, y, w, h, b) = P.at(name)
  let (up, down) = ((b - y) * px * s, (y + h - b) * px * s)
  let img = image("img/" + name + ".svg", width: w * px * s, height: h * px * s)
  if flat { box(width: w * px * s, height: 0pt, place(top + left, dy: -up, img)) } else { context {
    let em = text.size
    let a = calc.max(0pt, up - par.leading.to-absolute() + .32 * em) // what stands above the space between two lines
    let d = calc.max(0pt, down - .12 * em)
    box(width: w * px * s, height: a + d, baseline: d, place(top + left, dy: a - up, img))
  } }
}
// a figure on the coordinates of the page: at(x, y, body), put(name)
#let canvas(x0, y0, w, h, body, u: px, above: 0pt, below: 0pt) = block(width: w * u, height: h * u, above: above, below: below, breakable: false, body(
  (x, y, c) => place(top + left, dx: (x - x0) * u, dy: (y - y0) * u, c),
  (name, dx: 0, dy: 0) => { let (x, y, w, h, b) = P.at(name); place(top + left, dx: (x + dx - x0) * u, dy: (y + dy - y0) * u, image("img/" + name + ".svg", width: w * u, height: h * u)) },
))
#let centred(c) = place(center + bottom, box(c)) // text centred on a point, its foot on it
#let left-on(c) = place(left + bottom, box(c))

// ---- square notes -----------------------------------------------------------------------------------
// degree 0 is the lowest line (F); the C clef stands on the middle line. a: the distance of two lines
#let deg = ("C,": -3, "D,": -2, "E,": -1, "F": 0, "G": 1, "A": 2, "B": 3, "c": 4, "d": 5, "e": 6, "f": 7, "g": 8, "a": 9, "b": 10, "C": 11, "D": 12)
#let clef(a) = {
  place(dx: 0pt, dy: 1.72 * a, rect(width: .78 * a, height: .52 * a, fill: black))
  place(dx: .78 * a, dy: 1.78 * a, line(angle: 90deg, length: 2.1 * a, stroke: .13 * a))
  place(dx: .5 * a, dy: 3.35 * a, polygon(fill: black, (.28 * a, 0 * a), (.58 * a, .32 * a), (.28 * a, .64 * a), (-.02 * a, .32 * a)))
}
#let flat-sign(a) = {
  place(dx: -.3 * a, dy: -1.1 * a, line(angle: 90deg, length: 1.5 * a, stroke: .11 * a))
  place(dx: -.3 * a, dy: .36 * a, curve(stroke: .13 * a, curve.move((0pt, 0pt)), curve.cubic((.1 * a, .5 * a), (.75 * a, .4 * a), (.72 * a, -.45 * a))))
  place(dx: -.62 * a, dy: 0pt, line(length: 1.7 * a, stroke: .09 * a))
}
// x is the middle of the head; v: 4, 2 or 1; up: the stem upwards
#let sq(x, y, v, a, up: false) = {
  if v == 1 {
    for s in (-.5, .5) { place(top + left, dx: x, dy: y + s * a, polygon(fill: black, (-.42 * a, 0pt), (0pt, -.3 * a), (.42 * a, 0pt), (0pt, .3 * a))) }
  } else {
    place(top + left, dx: x, dy: y, polygon(fill: black, (-.4 * a, -.22 * a), (.4 * a, -.36 * a), (.4 * a, .26 * a), (-.4 * a, .36 * a)))
    let (s, e) = if v == 2 { (-1.1, 1.15) } else if up { (-2.3, .2) } else { (-.2, 2.3) }
    place(top + left, dx: x + .34 * a, dy: y + s * a, line(angle: 90deg, length: (e - s) * a, stroke: .15 * a))
  }
}
// a note: "e4" (a quarter; 2 a half, 1 a whole), "d." an augmentation dot, "-b2" with the flat, "G4^" the stem upwards,
// "flat" the sign alone, "|" a bar line; x in points from the left end
#let note(t, x, a) = {
  if t == "|" { place(top + left, dx: x, dy: -.04 * a, line(angle: 90deg, length: 4.08 * a, stroke: .26 * a)); return }
  if t == "flat" { place(top + left, dx: x - .1 * a, dy: -a, flat-sign(a)); return }
  if t.starts-with("*") { place(top + left, dx: x - .14 * a, dy: (4 - deg.at(t.slice(1)) / 2) * a - .14 * a, circle(radius: .15 * a, fill: black)); return } // a dot after a note: "*e"
  if t.contains("/") { // two heads on one stem: "e/c"
    let (p, q) = t.split("/").map(k => (4 - deg.at(k) / 2) * a)
    for (i, y) in (p, q).enumerate() { place(top + left, dx: x - .12 * a + i * .24 * a, dy: y, polygon(fill: black, (-.4 * a, -.3 * a), (.4 * a, -.4 * a), (.4 * a, .2 * a), (-.4 * a, .32 * a))) }
    place(top + left, dx: x + .2 * a, dy: p, line(length: calc.sqrt(.04 + calc.pow((q - p) / a, 2)) * a, angle: 84deg, stroke: .15 * a))
    place(top + left, dx: x + .42 * a, dy: q - .1 * a, line(angle: 90deg, length: 1.9 * a, stroke: .15 * a)); return
  }
  let up = t.ends-with("^"); let t = t.trim("^"); let fl = t.starts-with("-"); let t = t.trim("-")
  let d = deg.at(t.slice(0, -1)); let v = t.last(); let y = (4 - d / 2) * a
  for k in range(10, d + 1, step: 2) { place(top + left, dx: x - .75 * a, dy: (4 - k / 2) * a, line(length: 1.5 * a, stroke: .07 * a)) }
  for k in range(2, -d + 1, step: 2) { place(top + left, dx: x - .75 * a, dy: (4 + k / 2) * a, line(length: 1.5 * a, stroke: .07 * a)) }
  if fl { place(top + left, dx: x - 1.5 * a, dy: y, flat-sign(a)) }
  if v == "." { place(top + left, dx: x, dy: y, polygon(fill: black, (-.4 * a, 0pt), (0pt, -.32 * a), (.4 * a, 0pt), (0pt, .32 * a))) }
  else if v == "8" { sq(x, y, 4, a, up: up) }
  else { sq(x, y, int(v), a, up: up) }
}
#let staff-lines(w, a, bar: true, end: false, cl: true) = {
  for i in range(5) { place(top + left, dy: i * a, line(length: w, stroke: .07 * a)) }
  if bar { place(top + left, dx: .1 * a, dy: -.04 * a, line(angle: 90deg, length: 4.08 * a, stroke: .28 * a)) }
  if end { place(top + left, dx: w - .05 * a, dy: -.04 * a, line(angle: 90deg, length: 4.08 * a, stroke: .22 * a)) }
  if cl { place(top + left, dx: .75 * a, clef(a)) }
}
// notes: ("e4", x), …; x in units u from the staff's left end
#let staff(w, a, u, notes, end: false, bar: true) = {
  staff-lines(w, a, bar: bar, end: end)
  for (t, x) in notes { note(t, x * u, a) }
}
// a list of "what@x" (x in pixels of the page; _ stands for a space within an item)
#let items(s) = s.split(regex("\\s+")).filter(t => t != "").map(t => { let k = t.split("@"); (k.at(0), float(k.at(1))) })
// a staff on a canvas, as trace/staves.py reads it: x y the left end of the top line, w the length, a the distance of two
// lines, all in pixels of the page
#let st(at, x, y, w, a, notes, beam: 1.9, ..o) = at(x, y, {
  staff-lines(w * px, a * px, ..o)
  let l = items(notes)
  for (t, nx) in l { note(t, (nx - x) * px, a * px) }
  // eighths come in pairs, joined by a stroke
  let e = l.filter(q => q.at(0).ends-with("8"))
  for k in range(0, e.len() - 1, step: 2) { // beam: how far below the lower head; a list, where the pairs differ
    let b = if type(beam) == array { beam.at(calc.quo(k, 2)) } else { beam }
    let (p, q) = (e.at(k), e.at(k + 1)); let d = calc.min(..(p, q).map(r => deg.at(r.at(0).slice(0, -1)))) - b
    place(top + left, dx: (p.at(1) - x + .3 * a) * px, dy: (4 - d / 2) * a * px, line(length: (q.at(1) - p.at(1)) * px, stroke: .55 * a * px))
  }
})
// syllables, or labels, beginning at x, their foot at y
#let syl(at, y, s, size: 9.7pt) = for (t, x) in items(s) { at(x, y, left-on(sl(size: size, t.replace("_", " ")))) }
#let lab(c, size: 8.4pt) = text(size: size, tracking: .02em, c)
#let labs(at, y, size: 8.4pt, ..l) = for (x, c) in l.pos() { at(x, y, place(center + top, box({ set par(leading: .45em, first-line-indent: 0pt, justify: false); set align(center); lab(c, size: size) }))) }
#let labl(at, y, size: 8.4pt, ..l) = for (x, c) in l.pos() { at(x, y, place(left + top, box({ set par(leading: .45em, first-line-indent: 0pt, justify: false); lab(c, size: size) }))) }
// a bracket over the notes from x0 to x1, with its number
#let brk(at, y, ..l) = for (x0, x1, c) in l.pos() {
  let w = (x1 - x0) * px; let h = 1.1mm
  at(x0, y, { place(top + left, curve(stroke: .7pt, curve.move((0pt, h)), curve.quad((.2mm, 0pt), (1.3mm, 0pt)), curve.line((w - 1.3mm, 0pt)), curve.quad((w - .2mm, 0pt), (w, h))))
    if c != none { place(top + left, dx: w / 2, dy: -1mm, centred(lab(c))) } })
}

// ---- notes at the foot of the page ------------------------------------------------------------------
// Smolensky's notes (#n) are numbered from 1 on each page, as in the print: ¹); the translation's (#tr-fn) have letters
#let fn-count(loc, lbl) = query(selector(lbl).before(loc)).filter(m => m.location().page() == loc.page()).len()
#let raised(body) = box(height: 0pt, text(size: 0.72em, baseline: -0.45em, number-type: "lining", body))
#let n-mark(k) = raised([#k)])
// a note to a place in a figure: #marked("id", body) before the figure, #nref("id") in it
#let marked(id, body) = [#metadata(id)<n-mark>#footnote(numbering: (..n) => none, body)<numbered>]
#let nref(id) = context { let m = query(<n-mark>).filter(m => m.value == id); if m.len() > 0 { n-mark(fn-count(m.first().location(), <n-mark>)) } }
#let n(body) = [#sym.wj#metadata(none)<n-mark>#sym.wj#footnote(numbering: (..n) => context [#fn-count(here(), <n-mark>))], body)<numbered>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..n) => context numbering("a", fn-count(here(), <tr-mark>)), body)<lettered>]
#let orig-fn(body) = tr-fn(text(lang: "ru")[«#body»])
#let nohead = [#metadata(none)<nohead>]
#let rule(w) = line(length: w, stroke: 0.4pt)

#let edition(body) = {
  set page(width: page-w, height: page-h, margin: (x: margin-x, top: 17mm, bottom: 14mm), header-ascent: 3.2mm,
    header: context {
      if not query(<nohead>).any(m => m.location().page() == here().page()) {
        // the page of the print, — 57 —, or the pages, — 28–29 —, where the print's page turns lower down than the first line
        let m = query(<print-page>).filter(m => m.location().page() <= here().page())
        if m.len() > 0 {
          let on = m.filter(m => m.location().page() == here().page()); let before = m.slice(0, m.len() - on.len())
          let first = if before.len() == 0 or (on.len() > 0 and on.first().location().position().y < 22mm) { on.first().value } else { before.last().value }
          let last = m.last().value
          align(center, text(size: 10.5pt, number-type: "lining", [— #first#if last != first [–#last] —]))
        }
      }
    }, footer-descent: 3mm, footer: context {
      // the facing pages of the primer
      let m = query(<folio>).filter(m => m.location().page() == here().page())
      if m.len() > 0 { align(right, pad(right: 9mm, text(size: 10.5pt, number-type: "lining", str(m.first().value)))) }
    })
  set text(font: serif, size: body-size, lang: "en", hyphenate: true)
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch), first-line-indent: (amount: 8mm, all: true))
  set footnote.entry(separator: line(length: 43mm, stroke: 0.35pt), gap: 0.6em, clearance: 0.5em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => { show super: s => raised(s.body); it }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <numbered> { raised[#fn-count(loc, <n-mark>))] } else { raised(numbering("a", fn-count(loc, <tr-mark>))) }
    par(first-line-indent: 0pt, [#h(8mm)#mark#h(0.4em)#it.note.body])
  }
  body
}
#let print-page(k) = [#metadata(k)<print-page>]
// a longer quotation: the original, and the translation beneath it
#let bq(mark: none, o, e, ..tail) = {
  let m = if mark == none { [] } else { [#mark ] }
  block(above: 2.3mm, below: 1.7mm, width: 100%, { set text(size: 9.4pt, lang: "ru"); set par(leading: lead(9.4pt, 10.8pt), spacing: lead(9.4pt, 10.8pt)); par(first-line-indent: (amount: 8mm, all: true), [#m«#o»]) })
  block(above: 1.7mm, below: 2.3mm, width: 100%, par(first-line-indent: (amount: 8mm, all: true), [#m"#e"#if tail.pos().len() > 0 [ #tail.pos().at(0)]]))
}
#let short-rule = align(center, block(above: 3.6mm, below: 3.6mm, line(length: 36mm, stroke: 0.7pt)))
// a cinnabar mark (m-…) with its middle at x, y
#let mk(at, name, x, y, s: 1) = { let (a, b, w, h, bl) = P.at("m-" + name); at(x - w * s / 2, y - h * s / 2, image("img/m-" + name + ".svg", width: w * s * px, height: h * s * px)) }
// one sign of the numbered table (pp. 64-72): its neumes, its staff, its name at the left, a remark at the right
#let sig(c, n, x, y, w, a, notes, name, lx: 57, r: none, dy: 0) = {
  let (at, put) = c; put("z" + str(n)); st(at, x, y, w, a, notes, beam: 3.5, bar: false, cl: false)
  at(lx, y - 7 + dy, block(width: (x - lx - 10) * px, { set par(leading: .42em, justify: false, first-line-indent: (amount: 2.2mm, all: true)); set text(hyphenate: false); lab[#n. #name] }))
  if r != none { at(x + w + 9, y + 26, place(left + horizon, { set par(leading: .42em, first-line-indent: 0pt); lab(r) })) }
}
// a heading of the table: the original, and the translation beneath it; x its middle, y its top
#let thead(at, x, y, o, e) = at(x, y, place(center + top, { set par(leading: .4em, first-line-indent: 0pt, justify: false); set align(center); text(size: 9.6pt, weight: "bold", ru(o)); linebreak(); text(size: 9pt, style: "italic", e) }))
// the heading of a note to one of the articles, or lines: the original, and the translation after it
#let art(o, e, f: none) = [*#ru(o)* (_#{e}_#if f != none [, #f]):]
// a figure within a footnote, on lines of its own
#let infn(c) = [#linebreak()#box({ set par(first-line-indent: 0pt); c })]
// text in a figure: its first line at y, w pixels wide
#let para(at, x, y, w, size: body-size, p: pitch, c) = at(x, y, block(width: w * px, { set text(size: size); set par(first-line-indent: 0pt, leading: lead(size, p)); c }))
#let lbl(at, x, y, c, size: body-size) = at(x, y, left-on(text(size: size, c)))
