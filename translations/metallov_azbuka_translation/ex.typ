// The reading exercises (pp. 98–127): a line of neumes over a line of Church Slavonic, on the coordinates of the print.
// img/ex.json, for the line "98.0" (page, line): s: the place of the traced signs [x, y, width, height], svg; m: the cinnabar
// marks [name, x, y] with their centres ("line": the red tikhaya [x, y, length], "i": ravno, here a thin stroke [x, top, length],
// "bar": a thin black stroke, part of the sign);
// t: syllables, dashes and note numbers [text, x]; g: tone numerals within the line. All in pixels of the scan, x from the
// left edge of the text, y from the baseline of the text.
#import "common.typ": *
#let exd = json("img/ex.json")
#let slav = "Ponomar Unicode"
#let ssize = 26.5 * px
#let sup-digits = ("⁰", "¹", "²", "³", "⁴", "⁵", "⁶", "⁷", "⁸", "⁹")
#let sl(body, size: ssize, fill: black) = text(font: slav, size: size, fill: fill, lang: "cu", hyphenate: false, top-edge: "baseline", bottom-edge: "baseline", body)
#let note-no(n) = { h(.7pt); set text(font: "Old Standard", lang: "en", top-edge: "baseline", bottom-edge: "baseline"); text(size: 5.6pt, weight: "bold", baseline: -3.6pt, number-type: "lining", n); text(size: 7.4pt, baseline: -2pt, ")"); h(.5pt) }
// a piece of the text: letters, and the numbers of the notes, written ²)
#let piece(s, init: false) = {
  let run = ""; let num = ""; let first = init
  for c in s.clusters() {
    if c in sup-digits { if run != "" { sl(run); run = "" }; num += str(sup-digits.position(d => d == c)) }
    else if num != "" and c == ")" { note-no(num); num = "" }
    else if first { sl(c, fill: red); first = false }
    else { run += c }
  }
  if run != "" { sl(run) }
}
#let mark-at(at, n, x, y, e) = {
  if n == "line" { at(x, y, line(length: e * px, stroke: .6pt + mark-red)) }
  else if n == "i" { at(x, y, line(angle: 90deg, length: e * px, stroke: .55pt + mark-red)) }
  else if n == "bar" { at(x, y, line(angle: 90deg, length: e * px, stroke: .7pt)) }
  else if n == "ka" { at(x, y, place(top + left, dx: -1.9pt, dy: 1.7pt, text(fill: mark-red, size: 7.8pt, lang: "ru", bottom-edge: "baseline", top-edge: "baseline")[к])) }
  else if n == "s" { at(x, y, place(top + left, dx: -1.9pt, dy: 1.5pt, text(fill: mark-red, style: "italic", size: 9.5pt, lang: "ru", bottom-edge: "baseline", top-edge: "baseline")[с])) }
  else {
    let parts = if n == "gn" { (("g", -4.5), ("n", 3.5)) } else if n == "k-n" { (("kn", -5),) } else { ((n, 0),) }
    for (k, d) in parts {
      let (c, l, bo, r, t) = marks.at(k); let s = z-size.at(k, default: 17.5pt)
      at(x + d, y, place(top + left, dx: -(l + r) / 2000 * s, dy: (bo + t) / 2000 * s, text(font: neumes, size: s, bottom-edge: "baseline", top-edge: "baseline", str.from-unicode(c))))
    }
  }
}
#let exline(id, init: false, last: false, pg-no: none) = {
  let d = exd.at(id); let (x, y, w, h) = d.s
  block(width: 100%, height: 103 * px, above: 0pt, below: 0pt, breakable: false, sticky: init or last, place(top + left, dy: 88 * px, {
    let at(x, y, body) = place(top + left, dx: x * px, dy: y * px, body)
    if pg-no != none { at(0, 0, pg(pg-no)) }
    at(x, y, image(bytes(d.svg), format: "svg", width: w * px, height: h * px))
    for (n, x, y, ..e) in d.m { mark-at(at, n, x, y, e.at(0, default: 0)) }
    for (t, x) in d.at("g", default: ()) { at(x, -36, sl(t, fill: red, size: if t.len() > 8 { 1.05 * ssize } else { 1.2 * ssize })) }
    for (i, (t, x, ..e)) in d.t.enumerate() {
      if t == "-" { at(x, -4, line(length: e.at(0) * px, stroke: .8pt)) }
      else if t == "—" { at(x, -2.5, line(length: e.at(0) * px, stroke: .45pt)) }
      else { at(x, 0, piece(t, init: init and i == 0)) }
    }
  }))
}
// headings in red: three sizes, letterspaced as in the print; en: the English, small beneath
#let exh(level, body, en: none, pg-no: none, above: 9pt) = block(width: 100%, above: above, below: 5pt, sticky: true, breakable: false, {
  if pg-no != none { place(top + left, pg(pg-no)) }
  set par(first-line-indent: 0pt, justify: false)
  align(center, {
    for p in body { p; if p != body.last() { h(.9em) } }
    if en != none { linebreak(); v(.6pt); text(size: 8.2pt, style: "italic", en) }
  })
})
#let h1(t) = text(font: slav, size: 16pt, fill: red, tracking: .05em, lang: "cu", hyphenate: false, t)
#let h2(t) = text(font: slav, size: 11.6pt, fill: red, tracking: .12em, lang: "cu", hyphenate: false, t)
#let h3(t) = text(font: slav, size: 12pt, fill: red, tracking: .06em, lang: "cu", hyphenate: false, t)
// the English of a hymn; end: a short rule after it, as in the print
#let entext(body, end: false) = block(width: 100%, above: 1pt, below: 9pt, breakable: false, {
  pad(x: 5mm, { set par(first-line-indent: 0pt, leading: .5em); set text(size: 8.4pt); body })
  if end { v(8pt, weak: true); align(center, rule(13mm)) }
})
#let tn(n) = box(text(fill: red, size: 7.2pt, [(Tone~#n)~]))
// the ornament at the head of p. 98
#let exhead = block(width: 100%, above: 0pt, below: 12mm, align(center, pic("head-98", 814)))
