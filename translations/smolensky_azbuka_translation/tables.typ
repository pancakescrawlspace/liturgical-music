// The fourteen folding tables: each sheet on two turned pages facing one another, then a page with the words of its lines.
// Everything stands where it does in the print (pixels of the scan, from the corner of the picture); lettering and neumes are
// traced, the staves drawn anew.
#import "common.typ": *
#let u = 218mm / 1221
#let ga = 5.9
#let half(body) = page(width: page-h, height: page-w, margin: (x: 7mm, y: 8mm), header: none, {
  nohead
  set par(first-line-indent: 0pt, justify: false)
  let at(x, y, c) = place(top + left, dx: x * u, dy: y * u, c)
  let put(name) = { let (x, y, w, h, b) = P.at(name); if name not in P.fine { at(x, y, image("img/" + name + "-r.png", width: w * u, height: h * u)) }; at(x, y, image("img/" + name + ".svg", width: w * u, height: h * u)) }
  body(at, put)
})
#let vr(at, x, y0, y1) = at(x, y0, line(angle: 90deg, length: (y1 - y0) * u, stroke: .7pt))
#let hr(at, x0, x1, y) = at(x0, y, line(length: (x1 - x0) * u, stroke: .7pt))
#let H(c) = centred(text(size: 9.4pt, tracking: .03em, c))
#let small(c, s: 8.6pt) = centred(text(size: s, c))
// the left half: no the number of the table; v the four upright lines; names the traced columns; fols "x,y,4v": the leaves of
// the manuscripts; notes: explanations at the heads of the columns
// lit: the lithographer's name at the foot; txt (x, y, what): other remarks between the columns
#let left-half(no, v, names, fols, y1: 811, y0: 45, notes: ([], [], []), lit: none, txt: ()) = half((at, put) => {
  let m = (v.at(0) + v.at(1), v.at(1) + v.at(2), v.at(2) + v.at(3), v.at(3) + 1221).map(k => k / 2)
  at(m.at(0), y0 - 15, H[12th–13th c.]); at(m.at(1), y0 - 15, H[End of the 15th c.#notes.at(0)]); at(m.at(2), y0 - 15, H[Filaret text.#notes.at(1)]); at(m.at(3), y0 - 15, H[Joseph text.#notes.at(2)])
  hr(at, v.at(0), 1221, y0)
  for x in v { vr(at, x, y0 - 25, y1) }
  for k in names { put(k) }
  for f in fols.split(" ").filter(k => k != "") { let (x, y, n) = f.split(","); let w = 46 + if n.ends-with("v") { 7 } else { 0 } + 9 * (n.len() - if n.ends-with("v") { 2 } else { 1 }); let r = v.filter(k => k > float(x)).at(0, default: 1221); at(calc.min(float(x), r - w - 3), float(y), left-on(text(size: 7.4pt)[(fol. #n)])) }
  for (x, y, c) in txt { at(x, y, left-on(text(size: 7.4pt, c))) }
  if lit != none { at(v.at(1) + 14, 806, left-on(text(size: 7.4pt, style: "italic", lit))) }
  at(v.at(0) + 10, 805, left-on(text(size: 11pt, style: "italic")[#no.]))
})
// the right half: v the five upright lines; rems (y, what): the remarks at the left; then the staves and the headings of the
// Irmologion: s(x0, y, x1, notes, words) a staff, its notes and syllables "what@x"; e: closed by a line; b: a stroke before the clef
#let right-half(v, names, rems, body, y1: 811, y0: 38, parts: ([], [])) = half((at, put) => {
  let mid(i, j) = (v.at(i) + v.at(j)) / 2
  at(mid(0, 2), y0 - 14, centred(text(size: 11pt, tracking: .06em)[AZBUKA OF ALEXANDER MEZENETS.])); at(mid(2, 3), y0 - 11, small[Translation of Mezenets's lines.]); at(mid(3, 4), y0 - 11, small[Synodal Irmologion.])
  hr(at, 0, v.at(4), y0)
  for (i, x) in v.enumerate() { vr(at, x, if i == 1 { y0 } else if i > 2 { y0 - 8 } else { y0 - 30 }, y1) }
  if parts.at(0) != [] { at(mid(0, 1), y0 + 30, small(s: 8.4pt, parts.at(0))); at(mid(1, 2), y0 + 30, small(s: 8.4pt, parts.at(1))) }
  for k in names { put(k) }
  for (y, c) in rems { at(2, y, block(width: (v.at(0) - 5) * u, text(size: 8.4pt, hyphenate: false, par(leading: .48em, c)))) }
  let s(x0, y, x1, notes, words, e: false, b: false, a: ga, w: 11.5) = { // w: how far the words stand under the staff
    at(x0, y, staff((x1 - x0) * u, a * u, u, items(notes).map(((t, x)) => (t.trim("~"), x - x0)), end: e, bar: b))
    let l = items(notes); let k = 0 // eighths: joined in pairs, a single one ("e8" between other notes, or "e8~") with a tail
    while k < l.len() {
      let t = l.at(k).at(0); if not t.contains("8") { k += 1; continue }
      let up = t.ends-with("^"); let end((t, x)) = ((x + .34 * a) * u, (y + (4 - deg.at(t.slice(0, t.position("8"))) / 2 + if up { -2.2 } else { 2.2 }) * a) * u)
      if k + 1 < l.len() and not t.ends-with("~") and l.at(k + 1).at(0).ends-with(if up { "8^" } else { "8" }) { place(top + left, line(start: end(l.at(k)), end: end(l.at(k + 1)), stroke: .5 * a * u)); k += 2 }
      else { let p = end(l.at(k)); place(top + left, dx: p.at(0), dy: p.at(1), line(end: (.75 * a * u, if up { .9 } else { -.9 } * a * u), stroke: .2 * a * u)); k += 1 }
    }
    context { let r = 0 // a syllable that would run into the one before it moves a little to the right
      for (t, x) in items(words) { let c = text(size: 5.9pt, lang: "ru", style: "italic", hyphenate: false, t.replace("_", " ")); let x = calc.max(x, r); r = x + measure(c).width / u + if t.match(regex("^[-–—]+$")) != none or t.match(regex("[-–—]$")) != none { 1 } else { 4 }
        at(x, y + 4 * a + w, left-on(c)) } }
  }
  let n(x, y, c, s: 6.8pt) = at(x - 64, y, box(width: 60 * u, height: 0pt, align(right + horizon, text(size: s, style: "italic", c)))) // x: its right edge
  let h(x, y, c, s: 7.4pt) = context { let w = v.at(4) - 3 - x; let b = text(size: s, c); let k = calc.min(1, w * u / measure(b).width); at(x, y, left-on(text(size: s * k, c))) }
  body(s, n, h)
})
// the words of the lines: w(no, where, (column, Slavonic, English), …)
#let words-page(t, intro: none, ..rows) = page(header: none, {
  nohead
  align(center)[#text(weight: "bold", size: 12pt)[THE LINES OF TABLE #t]]
  if intro != none { v(1mm); block(text(size: 9.6pt, intro)) }
  v(3mm)
  for (no, where, ..v) in rows.pos() {
    block(above: 8pt, below: 3pt, sticky: true)[*No.~#no.* #h(.5em) #it(where)]
    for (w, s, e) in v { block(above: 4.5pt, below: 0pt, inset: (left: 8mm), { set par(first-line-indent: 0pt, hanging-indent: 5mm, justify: false); [#text(size: 9pt)[#w:] #sl(size: 12.5pt, s) #h(.5em) #if type(e) != str { e } else if e.starts-with("(") { e.replace("'", "’") } else ["#e.replace("'", "’")"]] }) }
  }
})
