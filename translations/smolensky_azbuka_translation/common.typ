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
// #g("s-kryuk"): a sign in the line of the text, at the height it has in the print
#let g(name, s: 1) = {
  let (x, y, w, h, b) = P.at(name)
  box(width: w * px * s, height: 0pt, place(top + left, dy: -(b - y) * px * s, image("img/" + name + ".svg", width: w * px * s, height: h * px * s)))
}
// a figure on the coordinates of the page: at(x, y, body), put(name)
#let canvas(x0, y0, w, h, body, u: px) = block(width: w * u, height: h * u, above: 0pt, below: 0pt, breakable: false, body(
  (x, y, c) => place(top + left, dx: (x - x0) * u, dy: (y - y0) * u, c),
  name => { let (x, y, w, h, b) = P.at(name); place(top + left, dx: (x - x0) * u, dy: (y - y0) * u, image("img/" + name + ".svg", width: w * u, height: h * u)) },
))
#let centred(c) = place(center + bottom, box(c)) // text centred on a point, its foot on it
#let left-on(c) = place(left + bottom, box(c))

// ---- square notes -----------------------------------------------------------------------------------
// degree 0 is the lowest line (F); the C clef stands on the middle line. a: the distance of two lines
#let deg = ("F": 0, "G": 1, "A": 2, "B": 3, "c": 4, "d": 5, "e": 6, "f": 7, "g": 8, "a": 9, "b": 10)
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
// notes: ("e4", x), "b" with flat: ("-b2", x), "G4^" stem upwards; x in units u from the staff's left end
#let staff(w, a, u, notes, end: false, bar: true) = {
  for i in range(5) { place(top + left, dy: i * a, line(length: w, stroke: .07 * a)) }
  if bar { place(top + left, dx: .1 * a, dy: -.04 * a, line(angle: 90deg, length: 4.08 * a, stroke: .28 * a)) }
  if end { place(top + left, dx: w, dy: -.04 * a, line(angle: 90deg, length: 4.08 * a, stroke: .16 * a)) }
  place(top + left, dx: .75 * a, clef(a))
  for (t, x) in notes {
    let up = t.ends-with("^"); let t = t.trim("^"); let fl = t.starts-with("-"); let t = t.trim("-")
    let y = (4 - deg.at(t.first()) / 2) * a
    if deg.at(t.first()) >= 10 { place(top + left, dx: x * u - .8 * a, dy: -a, line(length: 1.6 * a, stroke: .07 * a)) }
    if fl { place(top + left, dx: x * u - 1.8 * a, dy: y, flat-sign(a)) }
    sq(x * u, y, int(t.last()), a, up: up)
  }
}

// ---- notes at the foot of the page ------------------------------------------------------------------
// Smolensky's notes (#n) are numbered from 1 on each page, as in the print: ¹); the translation's (#tr-fn) have letters
#let fn-count(loc, lbl) = query(selector(lbl).before(loc)).filter(m => m.location().page() == loc.page()).len()
#let raised(body) = box(height: 0pt, text(size: 0.72em, baseline: -0.45em, number-type: "lining", body))
#let n-mark(k) = raised([#k)])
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
