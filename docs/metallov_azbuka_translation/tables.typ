// The tables are set on the coordinates of the print: one page of the table for one page of the book, in pixels
// of the scan, from the left edge of its text (x0) and the top (y0). Rows of neumes are traced from the print as
// a whole (img/rows.json has their places), the cinnabar marks named as for #zz; staves and dashes are drawn.
#import "common.typ": *

#let rows = json("img/rows.json")
#let sans = "Oswald"
#let tpage(y0, y1, body) = block(width: 100%, height: (y1 - y0) * px, above: 0pt, below: 0pt, body)
// a page's own helpers, from its origin
#let on(x0, y0) = {
  let at(x, y, body) = place(top + left, dx: (x - x0) * px, dy: (y - y0) * px, body)
  // y: the baseline
  let txt(x, y, size: 6.9pt, align: left, body) = at(x, y, place(align + bottom, box(width: auto, text(size: size, number-type: "lining", top-edge: "cap-height", bottom-edge: "baseline", hyphenate: false, body))))
  (
    at: at, txt: txt,
    head: (x, y, size: 9pt, tracking: .2pt, body) => txt(x, y, size: size, align: center, text(font: sans, weight: "medium", tracking: tracking, body)),
    col: (y, ..xs) => for (x, t) in xs.pos() { txt(x, y, align: center, text(size: 7.2pt, t)) },
    // the name of a row: the lines on the print's pitch, the later ones indented; x: the left edge
    lab: (x, y, ..ls) => for (i, l) in ls.pos().enumerate() { txt(if i == 0 { x } else { x + 19 }, y + i * 20, l) },
    dash: (y, w: 38, ..xs) => for x in xs.pos() { at(x, y, line(length: w * px, stroke: .45pt)) },
    row: (id, names) => {
      let (x, y) = rows.at("p" + id); let (w, h0, b, places, ink) = zmeta.at("p" + id)
      at(x, y, image("img/p" + id + ".svg", width: w * px, height: h0 * px))
      for (i, n) in names.split(" ").filter(t => t != "").enumerate() {
        if n == "-" { continue }
        // "g@521,563": a mark that the tracing did not find, with its centre
        let (n, at-xy) = if "@" in n { let (k, c) = n.split("@"); (k, c.split(",").map(float)) } else { (n, none) }
        let p = if at-xy == none { places.at(i) } else { (0, 0, 0, 0) }
        let (cx, cy) = if at-xy == none { (x + (p.at(0) + p.at(2)) / 2, y + (p.at(1) + p.at(3)) / 2) } else { at-xy }
        if n == "line" { at(x + p.at(0), cy, line(length: (p.at(2) - p.at(0)) * px, stroke: .6pt + mark-red)) }
        else if n == "s" { at(cx, cy, place(top + left, dx: -1.9pt, dy: 1.5pt, text(fill: mark-red, style: "italic", size: 9.5pt, lang: "ru", bottom-edge: "baseline", top-edge: "baseline")[с])) }
        else {
          // "gn", "kgn": two and three signs of the font, side by side
          let parts = if n == "gn" { (("g", -4.5), ("n", 3.5)) } else if n == "kgn" { (("kg", -11), ("n", 5)) } else if n == "k-n" { (("kn", -6.5),) } else { ((n, 0),) }
          for (k, d) in parts {
            let (c, l, bo, r, t) = marks.at(k); let s = z-size.at(k, default: 17.5pt)
            at(cx + d, cy, place(top + left, dx: -(l + r) / 2000 * s, dy: (bo + t) / 2000 * s, text(font: neumes, size: s, bottom-edge: "baseline", top-edge: "baseline", str.from-unicode(c))))
          }
        }
      }
    },
    // a staff from xa to xb, its top line at y, its lines g pixels apart; bars: x …; notes: "384:G1 431:A1", x: the left edge of the head
    staff: (xa, xb, y, notes, bars: (), clef: none, g: 10) => {
      let G = g * px
      for i in range(5) { at(xa, y + i * g, line(length: (xb - xa) * px, stroke: .045 * G)) }
      for x in (xa + .8, ..bars, xb - .8) { at(x, y - .05 * g, line(angle: 90deg, length: 4.1 * G, stroke: .2 * G)) }
      if clef != none { at(clef, y, {
        place(top + left, dy: 1.75 * G, rect(width: .72 * G, height: .5 * G, fill: black))
        place(top + left, dx: .62 * G, dy: 1.8 * G, line(angle: 90deg, length: 2.1 * G, stroke: .12 * G))
        place(top + left, dx: .62 * G, dy: 3.9 * G, diamond(G, r: .27)) }) }
      for t in notes.split(" ").filter(t => t != "") {
        let (x, q) = t.split(":"); let x = float(x)
        let flat = q.starts-with("_"); let u = q.trim("_", at: start); let dot = u.ends-with("."); u = u.trim(".", at: end)
        let d = u.match(regex("[0-9]+$")); let v = if d == none { 4 } else { int(d.text) }
        let p = pitches.at(u.replace(regex("[0-9]+$"), "")); let online = calc.rem(p, 2) == 0; let yy = y + (4 - p / 2) * g
        for l in range(10, calc.max(p, 9) + 1, step: 2) { at(x - .2 * g, y + (4 - l / 2) * g, line(length: 1.1 * G, stroke: .045 * G)) }
        if flat { at(x - 1.25 * g, yy - 1.05 * g, image("img/flat.svg", height: 1.65 * G)) }
        at(x - if v == 1 { .03 * g } else { 0 }, yy, if v == 1 { whole(G) } else if v == 2 { half(G, online: online) } else { quarter(G, online: online) })
        if dot { at(x + 1.4 * g, yy, diamond(G, r: .22)) }
      }
    },
  )
}
#let agr = ([Simple agreement.], [Dark agreement.], [Bright agreement.], [Thrice-bright agr.])
