// The layout of the primer (pp. 1-24 of the print): on the left the print, line for line; on the right the translation.
// Places on the page are given as read on the scan, in units of 1/1.45 pixel: the text is 1240 wide, 65.25 from line to line.
#import "common.typ": *

#let ustav = "Menaion Unicode"
#let U = 0.165mm / 1.45
#let step = 65.25
#let signs3 = ("paraklit", "stopitsa", "kryuk", "kr-mr", "kr-sv", "kr-tr", "kr-sv-s", "kr-s", "ot1", "ot2", "ot3", "ot4", "ot5", "ot6", "zapyataya", "zap-kr")
#let sign-name(pg, i) = if pg == 7 { "s-" + signs3.at(i - 1) } else { let two(k) = if k < 10 { "0" + str(k) } else { str(k) }; "p" + two(pg) + "-" + two(i) }
#let sign(pg, i, s: 1, flat: false) = g(sign-name(pg, i), s: s, flat: flat)
// How far the lines of a page are to be moved down, so that the signs stay clear of the line above: a list of (y, by), for all
// that stands at y or lower. close: how far lines with room to spare may come closer together, as a part of their distance
#let openings(pg, src, more, close) = {
  let l = ()
  let (si, y, below) = (0, 0, 0)
  for s in src.split("\n").filter(s => s.trim() != "") {
    let w = s.trim().split(" ")
    if w.at(1) in ("m", "M") { continue }
    let y1 = if w.at(0) == "." { y + step } else { float(w.at(0)) }
    let (up, down) = (44, 14) // the letters: a stroke or letter above the line, a tail below it
    for k in range(s.split("¤").len() - 1) { si += 1; let (_, sy, _, h, b) = P.at(sign-name(pg, si)); up = calc.max(up, (b - sy) * 1.45); down = calc.max(down, (sy + h - b) * 1.45) }
    let need = up + below + 5 - (y1 - y)
    if y > 0 and need > 0 and (up > 44 or below > 14) { l.push((y1 - 45, need)) }
    else if y > 0 and need < 0 and close > 0 and y1 - y < 130 { l.push((y1 - 45, calc.max(need, -close * (y1 - y)))) }
    (y, below) = (y1, down)
  }
  l + more
}

// A page of the print. Each line of src: its baseline (. : the next line), what it is, and the text; ¤ is the next sign.
//   |  a full line    >  the same, indented    <  the last line of a paragraph    ><  the same, indented
//   #<X  a heading, as far as X    #@X  a heading from X on
//   =  centred    s  centred and spaced    #  a heading, full line    #=  a heading, centred    @X  from X on    m  in the margin
#let cu-page(pg, src, x: (0, 1240), left: none, mx: 0, top: 150, folio: none, fx: 80, fy: 1800, open: (), close: 0, size: 15pt, hsize: 15.5pt, extra: none) = {
  // with a margin for the numbers and references the print is wider: it is reduced a little
  let full = if left == none { 141mm } else { 150mm }
  let (xa, xb) = x
  let xl = if left == none { xa } else { left.at(0) }
  let xr = if left == none { xb } else { left.at(1) }
  let u = full / (xr - xl)
  let z = u / U
  let opens = openings(pg, src, open, close)
  let off(y) = opens.filter(o => o.at(0) <= y).map(o => o.at(1)).sum(default: 0)
  let put(px, py, c, at: auto) = place(std.top + std.left, dx: (px - xl) * u, dy: (py + off(if at == auto { py } else { at }) - top) * u, c)
  let word(t, font, size) = text(font: font, lang: "cu", size: size * z, hyphenate: false, top-edge: "baseline", bottom-edge: "baseline", t)
  nohead
  context pad(x: (141mm - full) / 2, box(width: full, height: 200mm, {
    set par(justify: true, first-line-indent: 0pt, leading: 0pt, spacing: 0pt)
    let si = 0
    let y = 0
    let my = (-100, 0) // the last line in the margin, and the first of its note: a note is moved as a whole
    for l in src.split("\n").filter(l => l.trim() != "") {
      let w = l.trim().split(" ")
      y = if w.at(0) == "." { y + step } else { float(w.at(0)) }
      let mode = w.at(1)
      let t = w.slice(2).join(" ")
      let parts = t.split("¤")
      let c = parts.at(0)
      let body = [#c]
      for p in parts.slice(1) { si += 1; body = body + sign(pg, si, s: z, flat: true) + [#p] }
      if mode in ("m", "M") { my = (y, if y - my.at(0) < 72 { my.at(1) } else { y }) }
      if mode == "m" { let c = word(body, slav, 11pt); let wm = measure(box(c)).width; let k = calc.min(1, 222 * u / wm)
        put(mx - calc.min(wm, 222 * u) / u / 2, y, at: my.at(1), scale(x: k * 100%, origin: std.top + std.left, box(width: wm + .5pt, c))); continue }
      if mode == "M" { put(mx, y, at: my.at(1), place(center, box(word(body, ustav, 14.5pt)))) ; continue }
      let head = mode.starts-with("#")
      let c = if head { word(body, ustav, hsize) } else if mode == "s" { word(text(tracking: .32em, body), slav, size) } else { word(body, slav, size) }
      let ind = if mode.starts-with(">") { 55 } else { 0 }
      if mode.starts-with("#@") { put(float(mode.slice(2)), y, box(c)); continue }
      if mode.starts-with("@") { put(float(mode.slice(1)), y, box(c)); continue }
      let w0 = measure(box(c)).width
      let xe = if mode.starts-with("#<") { float(mode.slice(2)) } else { xb }
      let W = (xe - xa - ind) * u
      // a line too long for the measure is narrowed (the faces here are a little wider than those of the print)
      let k = calc.min(1, W / (w0 + .5pt))
      let squeeze(c) = if k < 1 { scale(x: k * 100%, origin: std.top + std.left, c) } else { c }
      if mode in ("|", ">", "#") or mode.starts-with("#<") {
        put(xa + ind, y, squeeze(block(width: calc.max(W, w0 + .5pt), { c; linebreak(justify: true) })))
      } else if mode in ("<", "><") {
        put(xa + ind, y, squeeze(box(width: w0 + .5pt, c)))
      } else {
        put((xa + xb) / 2 - calc.min(w0, W) / u / 2, y, squeeze(box(width: w0 + .5pt, c)))
      }
    }
    if folio != none { put(fx, fy, place(center, box(word(folio, slav, 13pt)))) }
    if extra != none { extra(put, z, word) }
  }))
}
// a piece of the scan in its place, in units of the page
#let piece(put, z, name, soft: false, at: auto) = {
  let (x, y, w, h, b) = P.at(name)
  put(x * 1.45, y * 1.45, at: if at == auto { y * 1.45 } else { at }, { place(image("img/" + name + ".svg", width: w * px * z)); if soft { place(image("img/" + name + "-r.png", width: w * px * z)) } })
}
#let mark-at(put, z, name, x, y) = { let (_, y0, w, h, b) = P.at("m-" + name); put(x, y - (b - y0) * 1.45, image("img/m-" + name + ".svg", width: w * px * z)) }

// the marks of the scale over «Господи, помилуй»: (mark, its left side), (syllable, its left side), in pixels of the print
#let marks-line(ms, ss) = block(width: 100%, height: 58 * px, above: 0pt, below: 0pt, {
  for (m, x) in ms { let (_, y, w, h, b) = P.at("m-" + m); place(top + left, dx: (x - 48) * px, dy: (24 - (b - y)) * px, image("img/m-" + m + ".svg", width: w * px)) }
  for (s, x) in ss { place(top + left, dx: (x - 48) * px, dy: 53 * px, place(left + bottom, box(sl(text(top-edge: "baseline", bottom-edge: "baseline", s), size: 15pt)))) }
})
#let scale-up = marks-line(
  (("xgn", 52), ("xn", 113), ("ts", 212), ("gn", 304), ("n", 361), ("t", 434), ("m", 524), ("p", 573), ("v", 631), ("gv", 713), ("pt", 780), ("vt", 848)),
  (("Го", 83), ("спо", 140), ("ди", 221), ("по", 312), ("ми", 359), ("лꙋй,", 427), ("Го", 527), ("спо", 564), ("ди", 636), ("по", 725), ("ми", 780), ("лꙋй.", 847)))
#let scale-down = marks-line(
  (("vt", 80), ("pt", 140), ("gv", 205), ("v", 304), ("p", 356), ("m", 413), ("t", 523), ("n", 570), ("gn", 633), ("ts", 724), ("xn", 760), ("xgn", 818)),
  (("Го", 83), ("спо", 138), ("ди", 218), ("по", 306), ("ми", 352), ("лꙋй,", 420), ("Го", 522), ("спо", 565), ("ди", 636), ("по", 727), ("ми", 780), ("лꙋй.", 854)))

// A page of the translation, facing its original; ¤ is the next sign, as there
#let sc = counter("signs")
#let en-page(k, pg: none, size: 12pt, pitch: 16.6pt, body) = {
  nohead
  sc.update(0)
  set text(size: size)
  set par(leading: lead(size, pitch), spacing: lead(size, pitch) + 2pt, first-line-indent: (amount: 5.5mm, all: true))
  show "¤": { sc.step(); context sign(pg, sc.get().first(), s: .86) }
  [#metadata(k)<folio>]
  v(1mm)
  body
}
#let head(c) = align(center, block(above: 5mm, below: 4mm, par(justify: false, text(size: 1.08em, weight: "bold", c))))
#let sub(c, above: 3.6mm, below: 2.6mm) = align(center, block(above: above, below: below, par(justify: false, first-line-indent: 0pt, c)))
#let cont(c) = par(first-line-indent: 0pt, c)
// an article of the third part, with its number and references in the margin
#let art(num, title, mar: [], body) = block(above: if title == none { 3mm } else { 5mm }, below: 0pt, grid(columns: (1fr, 27mm), column-gutter: 4.5mm,
  { if title != none { sub(above: 0pt, below: 3.8mm, emph(title)) }; body },
  { set text(size: 8.8pt); set par(justify: false, first-line-indent: 0pt, leading: lead(8.8pt, 10.8pt), spacing: lead(8.8pt, 10.8pt) + 2.5pt)
    if num != none { align(center, block(above: 0pt, below: 5mm, text(size: 12pt, weight: "bold", number-type: "lining", str(num)))) }; mar }))
#let inc(cu, en) = [«#text(lang: "ru", cu)» (#en)]
