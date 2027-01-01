// Layout and helpers of the translation, modelled on the printed book
// (Свящ. В. Металловъ, «Азбука крюковаго пѣнія. Опытъ систематическаго руководства къ чтенію крюковой
// семіографіи пѣснопѣній знаменнаго роспѣва, періода киноварныхъ помѣтъ», Moscow, Synodal Printing House, 1899).
//
// Measured on the scan (210 dpi, if the text block is taken as 98 mm wide, as in the translation of
// Metallov's «Осмогласіе», printed by the same press in the same year):
// - the text block is 160 mm high, 34 lines on a pitch of 13.3 pt; the foreword has 12.5 pt and a modern face;
// - type: an Elzevir with old-style figures, here EB Garamond (OFL 1.1); foreword, chapter titles and headings in
//   a modern face, here Old Standard (OFL 1.1), the section titles condensed, the section numbers wide and fat;
// - notes marked *, **, ***, beginning again on each page; the cinnabar marks, and the title, in red.
//
// The neumes (#z) are traced from the print; img/z.json has their width, height and baseline in pixels of the scan.
// The marks beside them (#m) are set in Noto Znamenny Musical Notation (OFL 1.1); the staves (#staff) are drawn here.
//
// build: typst compile --font-path fonts --font-path ../metallov_osmoglasie_translation/fonts --font-path ../metallov_translation/fonts azbuka_en.typ

#let page-w = 142mm
#let page-h = 210mm
#let margin-x = 22mm
#let margin-top = 27mm
#let margin-bottom = 23mm
#let body-size = 12pt
#let pitch = 13.3pt
#let small-size = 9pt
#let small-pitch = 10.3pt
#let serif = "EB Garamond"
#let modern = "Old Standard"
#let neumes = "Noto Znamenny Musical Notation"
#let red = rgb("#b3261a")
#let cap = 0.65 // cap height of EB Garamond, em
#let lead(size, p) = p - cap * size
#let px = 98mm / 814 // a pixel of the scan

// [9]: start of page 9 of the original, set in the outer margin, level with the line
#let pg(n) = [#box(width: 0pt, context {
  let p = here().position()
  let odd = calc.odd(p.page)
  let x = if odd { page-w - margin-x + 2.4mm - p.x } else { margin-x - 2.4mm - 9mm - p.x }
  place(top + left, dx: x, dy: -0.62em, box(width: 9mm, align(if odd { left } else { right },
    text(font: modern, size: 7pt, weight: "regular", style: "normal", tracking: 0pt, fill: luma(110))[#n])))
})#sym.wj]
#let ru(body) = text(lang: "ru", body)
#let it(body) = text(style: "italic", body)
// a name or term: Russian in the spelling of the print, then the English word for it
#let gl(r, e) = [ (#text(lang: "ru", r), "#e")]

// ---- neumes ------------------------------------------------------------------------------------
#let zmeta = json("img/z.json")
// The cinnabar marks: code and ink box (left, bottom, right, top; thousandths of an em) in the font
#let marks = (
  kg: (0x1CF00, -341, 208, -49, 560), kn: (0x1CF01, -372, 208, -35, 559), ts: (0x1CF02, -240, 297, -36, 558),
  g: (0x1CF03, -217, 400, -56, 560), n: (0x1CF04, -221, 400, -35, 559), t: (0x1CF05, -75, 430, -9, 496),
  m: (0x1CF06, -318, 397, -21, 560), p: (0x1CF07, -226, 400, -35, 560), v: (0x1CF08, -229, 400, -35, 560),
  mt: (0x1CF09, -325, 397, -28, 634), pt: (0x1CF0A, -226, 400, -35, 634), vt: (0x1CF0B, -229, 400, -35, 634),
  r: (0x1CF22, -185, 386, -32, 559),
  b: (0x1CF24, -262, 397, -24, 561), u: (0x1CF25, -280, 299, -34, 562), lo: (0x1CF27, 33, 399, 350, 561), ka: (0x1CF29, -193, 631, -80, 725),
  z: (0x1CF2A, 22, -62, 156, 100),
)
#let msize = 21pt
#let mark-red = rgb("#ff0000") // the red built into the font
#let z-size = (b: 21.5pt, u: 19pt, z: 25pt, ka: 27pt, lo: 24pt)
// one mark, its foot (400) on the line, raised by up
#let mk(k, up: 0pt, size: msize) = if k == "s" or k == "ve" {
  box(height: 0pt, move(dy: -up, text(fill: mark-red, style: "italic", size: size * 0.47, lang: "ru", bottom-edge: "baseline", top-edge: "baseline", if k == "s" [с] else [в])))
} else if k == "gn" or k == "kgn" { [#mk(if k == "gn" { "g" } else { "kg" }, up: up, size: size)#h(-0.1pt)#mk("n", up: up, size: size)] } else {
  let (c, l, b, r, t) = marks.at(k)
  box(width: (r - l) / 1000 * size, height: 0pt, place(bottom + left, dx: -l / 1000 * size, dy: (if k in ("z", "ka", "u", "lo", "b") { b / 1000 } else { 0.4 }) * size - up,
    text(font: neumes, size: size, bottom-edge: "baseline", top-edge: "baseline", str.from-unicode(c))))
}
// #m("g", "n", "t"): marks in the line of the text
#let m(..ks) = box(ks.pos().map(k => mk(k, size: z-size.at(k, default: msize))).join(h(0.45em)))

// #z("kryuk"): a neume in the line of the text. mark: a cinnabar mark at its upper left, its foot drop pixels
// below the top of the neume; above: over the neume, instead of before it
#let z(name, mark: none, drop: 13, above: false, scale: 1) = {
  let (w, h0, b) = zmeta.at(name)
  let u = px * scale
  let pic = box(width: w * u, height: 0pt, place(top + left, dy: -b * u, image("img/" + name + ".svg", width: w * u, height: h0 * u)))
  if mark == none { pic }
  else if above { box[#box(width: 0pt, mk(mark, up: (b + 3) * u))#pic] }
  else { box[#mk(mark, up: (b - drop) * u)#h(0.6pt)#pic] }
}

// #zz("31.0", …"s -"…): neume 0 of the scan's page 31, with its cinnabar marks. The places of the marks are in z.json, from
// left to right; here they are named in that order, "-" for one that is not a mark (a speck, a mark of the next neume).
#let zz(id, names, dy: 0) = {
  let (w, h0, b, places, ink) = zmeta.at("p" + id)
  let u = px
  let ns = names.split(" ").filter(x => x != "")
  let used = ()
  for (i, n) in ns.enumerate() { if n != "-" { used.push((n, places.at(i))) } }
  for p in places { if p.len() == 5 and p.at(2) - p.at(0) > 13 and p.at(3) - p.at(1) < 5 and (p.at(1) > ink.at(1) + 5) { used.push(("line", p)) } }
  let geo(n) = { let (c, l, bo, r, t) = marks.at(n); let s = z-size.at(n, default: 17.5pt); (c, l / 1000 * s, bo / 1000 * s, r / 1000 * s, t / 1000 * s, s) }
  let x0 = ink.at(0) * u
  let x1 = ink.at(2) * u
  for (n, p) in used {
    let c = (p.at(0) + p.at(2)) / 2 * u
    let half = if n == "line" { (p.at(2) - p.at(0)) / 2 * u } else if n == "s" { 1.6pt } else { let g = geo(n); (g.at(3) - g.at(1)) / 2 }
    x0 = calc.min(x0, c - half); x1 = calc.max(x1, c + half)
  }
  let bot = ink.at(3)
  // where the baseline of the line was not found rightly, the usual place: a strela hangs half below the line
  let base = (if b > bot + 3 or b < bot - 25 { if bot - ink.at(1) > 34 { bot - 18 } else { bot } } else { b }) + dy
  box(width: x1 - x0, height: 0pt, {
    place(top + left, dx: -x0, dy: -base * u, image("img/p" + id + ".svg", width: w * u, height: h0 * u))
    for (n, p) in used {
      let cx = (p.at(0) + p.at(2)) / 2 * u - x0; let cy = ((p.at(1) + p.at(3)) / 2 - base) * u
      if n == "line" { place(top + left, dx: p.at(0) * u - x0, dy: cy, line(length: (p.at(2) - p.at(0)) * u, stroke: 0.6pt + mark-red)) }
      else if n == "s" { place(top + left, dx: cx - 1.9pt, dy: cy + 1.5pt, text(fill: mark-red, style: "italic", size: 9.5pt, lang: "ru", bottom-edge: "baseline", top-edge: "baseline")[с]) }
      else {
        let (c, l, bo, r, t, s) = geo(n)
        place(top + left, dx: cx - (l + r) / 2, dy: cy + (bo + t) / 2, text(font: neumes, size: s, bottom-edge: "baseline", top-edge: "baseline", str.from-unicode(c)))
      }
    }
  })
}

// ---- square notes -------------------------------------------------------------------------------
// Drawn after the type of the print, in units of g, the distance between two lines of the staff.
// Pitch: 0 is the lowest line (F), 1 the space above it …; the C clef stands on the third line.
#let pitches = ("F": 0, "G": 1, "A": 2, "B": 3, "c": 4, "d": 5, "e": 6, "f": 7, "g": 8, "a": 9, "b": 10, "cc": 11, "dd": 12)
#let quarter(g, online: true) = {
  let e = if online { 2.5 } else { 2.05 }
  polygon(fill: black, (0 * g, -.2 * g), (.1 * g, -.24 * g), (.8 * g, -.32 * g), (.72 * g, e * g), (.56 * g, e * g + .05 * g), (.38 * g, e * g + .04 * g), (.47 * g, .2 * g), (.04 * g, .36 * g))
}
#let half(g, online: true) = {
  let up = if online { .62 } else { 1.05 }; let e = if online { 1.28 } else { .84 }
  curve(fill: black, curve.move((0 * g, -.26 * g)), curve.line((.36 * g, -.17 * g)), curve.quad((.5 * g, -.3 * g), (.66 * g, -up * g)), curve.line((.76 * g, -(up - .04) * g)),
    curve.quad((.62 * g, -.1 * g), (.68 * g, .1 * g)), curve.line((.64 * g, e * g)), curve.line((.42 * g, e * g)), curve.line((.44 * g, .33 * g)), curve.line((.02 * g, .22 * g)), curve.close())
}
#let diamond(g, r: .25) = polygon(fill: black, (0pt, -r * g), (r * g, 0pt), (0pt, r * g), (-r * g, 0pt))
#let whole(g) = { place(top + left, dx: .27 * g, dy: -.5 * g, diamond(g, r: .33)); place(top + left, dx: .27 * g, dy: .5 * g, diamond(g, r: .33)) }
// notes in the line of the text, without a staff: #note(1), #note(2), #note(4); #note("2.") dotted
#let note(v) = {
  let g = 9.85 * px
  let (w, dy, b) = if v == 1 { (.54, -.62, whole(g)) } else if v == 2 { (.76, -.9, half(g, online: false)) }
    else if v == "2." { (1.25, -.9, { place(half(g, online: false)); place(dx: 1.08 * g, dy: -.15 * g, diamond(g, r: .17)) }) } else { (.8, -1.45, quarter(g)) }
  box(width: w * g, height: 0pt, place(top + left, dy: dy * g, b))
}
// #staff("f e d2"): a little staff in the line of the text; a bare letter is a quarter, 2 a half, 1 a whole note
// "." after a note: a dot; "|" a bar; "_b" a flat; "[a g]" two quarters joined at the foot; "f/d" two heads on one stem
#let staff-parse(notes) = {
  let out = (); let x = .9; let beam = none
  for t in notes.replace("[", " [ ").replace("]", " ] ").split(" ").filter(t => t != "") {
    if t == "|" { out.push((kind: "bar", x: x - .35)); x += .55 }
    else if t == "[" { beam = out.len() }
    else if t == "]" { out.push((kind: "beam", a: beam, b: out.len() - 1)) }
    else {
      let flat = t.starts-with("_"); let u = t.trim("_", at: start); let dot = u.ends-with("."); u = u.trim(".", at: end)
      if flat { x += .9 }
      let d = u.match(regex("[0-9]+$")); let v = if d == none { 4 } else { int(d.text) }
      let ps = u.replace(regex("[0-9]+$"), "").split("/").map(q => pitches.at(q))
      out.push((kind: "note", x: x, ps: ps, v: v, dot: dot, flat: flat))
      x += if dot { 2.75 } else if v == 1 { 2.1 } else { 2.15 }
      if ps.len() > 1 { x += .4 }
    }
  }
  (out, x - .25)
}
#let staff-body(notes, g) = {
  let (ns, w) = staff-parse(notes)
  let w = w * g
  let bar(x) = place(top + left, dx: x, dy: -.05 * g, line(angle: 90deg, length: 4.1 * g, stroke: .2 * g))
  box(width: w, height: 4 * g, {
    for i in range(5) { place(top + left, dy: i * g, line(length: w, stroke: .045 * g)) }
    bar(.1 * g); bar(w - .1 * g)
    for n in ns {
      if n.kind == "bar" { bar(n.x * g) }
      else if n.kind == "beam" {
        let foot(k) = { let q = ns.at(k); ((q.x + .64) * g, (4 - q.ps.at(0) / 2 + 2.3) * g) }
        let (p, q) = (foot(n.a), foot(n.b))
        place(top + left, polygon(fill: black, (p.at(0) - .08 * g, p.at(1) - .28 * g), (q.at(0) + .08 * g, q.at(1) - .28 * g), (q.at(0) + .08 * g, q.at(1) + .12 * g), (p.at(0) - .08 * g, p.at(1) + .12 * g)))
      } else {
        let p = n.ps.at(0); let on = calc.rem(p, 2) == 0; let y = (4 - p / 2) * g
        for l in range(10, calc.max(p, 9) + 1, step: 2) { place(top + left, dx: (n.x - .2) * g, dy: (4 - l / 2) * g, line(length: 1.15 * g, stroke: .045 * g)) }
        if n.flat { place(top + left, dx: (n.x - 1.25) * g, dy: y - 1.05 * g, image("img/flat.svg", height: 1.65 * g)) }
        if n.ps.len() > 1 {
          let y2 = (4 - n.ps.at(1) / 2) * g
          place(top + left, dx: n.x * g, dy: y, polygon(fill: black, (0 * g, -.2 * g), (.8 * g, -.32 * g), (.78 * g, y2 - y), (.44 * g, y2 - y), (.47 * g, .2 * g), (.04 * g, .36 * g)))
          place(top + left, dx: (n.x + .44) * g, dy: y2, quarter(g, online: calc.rem(n.ps.at(1), 2) == 0))
        } else { place(top + left, dx: n.x * g, dy: y, if n.v == 1 { whole(g) } else if n.v == 2 { half(g, online: on) } else { quarter(g, online: on) }) }
        if n.dot { place(top + left, dx: (n.x + 1.5) * g, dy: y, diamond(g, r: .22)) }
      }
    }
  })
}
#let staff(notes) = {
  let g = 9.85 * px
  let (_, w) = staff-parse(notes)
  box(width: w * g, height: 0pt, place(top + left, dy: -3.05 * g, staff-body(notes, g)))
}
// the church scale with its marks and syllables, p. 7 of the print
#let scale-figure = block(width: 100%, above: 6mm, below: 5mm, breakable: false, {
  let g = 9.85 * px
  let u = px
  let xs = (64, 121, 178, 238, 299, 357, 413, 473, 533, 590, 647, 706)
  let ps = ("G", "A", "B", "c", "d", "e", "f", "g", "a", "b", "cc", "dd")
  let w = 750 * u
  align(center, block(width: 814 * u, height: 6.3 * g + 11.5mm, {
    let x0 = 52 * u; let y0 = 2.3 * g
    place(top + left, dx: x0, dy: y0, {
      for i in range(5) { place(dy: i * g, line(length: w, stroke: .045 * g)) }
      for x in (.1 * g, w - .1 * g) { place(dx: x, dy: -.05 * g, line(angle: 90deg, length: 4.1 * g, stroke: .2 * g)) }
      // the C clef
      place(dx: .9 * g, dy: 1.75 * g, rect(width: .72 * g, height: .5 * g, fill: black))
      place(dx: 1.55 * g, dy: 1.8 * g, line(angle: 90deg, length: 2.1 * g, stroke: .12 * g))
      place(dx: 1.55 * g, dy: 3.9 * g, diamond(g, r: .27))
    })
    for (i, p) in ps.enumerate() {
      let x = x0 + xs.at(i) * u; let n = pitches.at(p)
      if n > 10 { place(top + left, dx: x - .55 * g, dy: y0 - g, line(length: 1.1 * g, stroke: .045 * g)) }
      if n > 11 { place(top + left, dx: x - .55 * g, dy: y0 - 2 * g, line(length: 1.1 * g, stroke: .045 * g)) }
      if p == "b" { place(top + left, dx: x - 1.3 * g, dy: y0 - 1.75 * g, image("img/flat.svg", height: 1.6 * g)) }
      place(top + left, dx: x - .27 * g, dy: y0 + (4 - n / 2) * g, whole(g))
      let lab(dy, c) = place(top + left, dx: x, dy: y0 + dy, place(center + bottom, box(c)))
      let mm = ("kgn", "kn", "ts", "g", "n", "t", "m", "p", "v", "mt", "pt", "vt").at(i)
      lab(4 * g + 3.2mm, if mm == "t" [#mk("t")~(#mk("s"))] else { mk(mm) })
      lab(4 * g + 7.4mm, text(size: 10pt, ("sol", "la", "si", "do", "re", "mi", "fa", "sol", "la", "si", "do", "re").at(i)))
      lab(4 * g + 11mm, text(size: 10pt, ("ut", "re", "mi", "ut", "re", "mi", "fa", "sol", "la", "fa", "sol", "la").at(i)))
    }
    place(top + left, dx: 0pt, dy: y0 + 4 * g + 11mm, place(left + bottom, text(size: 10pt)[or:]))
  }))
})
#let eq = [#sym.wj#h(1.5pt)#sym.wj=#sym.wj#h(1.5pt)#sym.wj]

// ---- notes at the foot of the page -----------------------------------------------------------------
// Metallov's own (#n) keep the print's marks: *, **, *** … beginning again on each page. The translation's
// (#tr-fn, and #orig-fn for the original of a quotation) are lettered a, b, c…, also page by page.
#let fn-count(loc, lbl) = {
  let p = loc.page()
  query(selector(lbl).before(loc)).filter(m => m.location().page() == p).len()
}
#let raised(body) = box(height: 0pt, text(size: 0.7em, baseline: -0.5em, body))
#let fn-letter(loc) = numbering("a", calc.max(fn-count(loc, <tr-mark>), 1))
#let fn-star(loc) = "*" * calc.max(fn-count(loc, <n-mark>), 1)
#let n(body) = [#sym.wj#metadata(none)<n-mark>#sym.wj#footnote(numbering: (..n) => context fn-star(here()), body)<starred>]
#let tr-fn(body) = [#sym.wj#metadata(none)<tr-mark>#sym.wj#footnote(numbering: (..n) => context fn-letter(here()), body)<lettered>]
#let orig-fn(body) = tr-fn(text(lang: "ru")[«#body»])
#let orig(body) = [ (#text(lang: "ru")[«#body»])]

// ---- headings and ornaments --------------------------------------------------------------------------
#let nohead = [#metadata(none)<nohead>]
#let pic(name, w) = image("img/" + name + ".png", width: w * px)
#let rule(w) = line(length: w, stroke: 0.4pt)
#let tail-rule(above: 14pt) = block(width: 100%, height: 0pt, above: above, below: 0pt, align(center, rule(13mm)))
#let tailrule = tail-rule()
// an initial of three lines in a frame, as at the beginning of the foreword and the introduction
#let initial(letter, size: 14.4mm) = box(width: size, height: size, stroke: 0.5pt + luma(90), inset: 0.9mm,
  box(width: 100%, height: 100%, stroke: 0.3pt + luma(130), fill: red.lighten(92%), align(center + horizon,
    text(font: modern, size: size * 0.86, fill: red, top-edge: "cap-height", bottom-edge: "baseline", letter))))
// the first lines of a paragraph, set beside the initial
#let with-initial(letter, w, lines, rest) = {
  grid(columns: (14.4mm, 1fr), column-gutter: 1mm, initial(letter), { set par(first-line-indent: 0pt); lines })
  rest
}
#let big(letter) = text(size: 1.5em, bottom-edge: "baseline", top-edge: "baseline", letter)
// #sect("1")[title]; a hidden heading feeds the PDF outline
#let sect(num, title, above: 22pt, orig: none, note: none) = block(width: 100%, above: above, below: 17pt, sticky: true, {
  place(hide(heading(level: 2, outlined: true, [§ #num. #title])))
  set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
  set text(font: modern, weight: "bold", hyphenate: false, number-type: "lining")
  if orig != none { place(top + left, dy: 0.66em, box(pg(orig))) }
  align(center, {
    scale(x: 122%, reflow: true, text(size: 13.5pt)[§ #num.])
    v(7.5pt)
    scale(x: 74%, reflow: true, block(width: 98mm / 0.74, text(size: 12.6pt, tracking: 0.02em, weight: "bold", title + note)))
  })
})
#let part(num, title, head, orig: none) = {
  pagebreak(weak: true)
  nohead
  place(hide(heading(level: 1, outlined: true, [#num. #title])))
  align(center, move(dy: -4mm, pic(head, 833)))
  v(21mm)
  align(center, { set par(justify: false); set text(font: modern, hyphenate: false); [#pg(orig)#text(size: 17pt)[#num.]]; v(4mm); text(size: 13.2pt, title); v(5mm); rule(13mm) })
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
        // foreword and introduction have a roman figure at the side, the rest — 2 —
        if roman { align(if calc.odd(here().page()) { right } else { left }, pad(x: 5mm, counter(page).display("I"))) }
        else { align(center)[#box(baseline: -0.25em, rule(4.6mm))#h(0.5em)#counter(page).display()#h(0.5em)#box(baseline: -0.25em, rule(4.6mm))] }
      }
    },
    footer: none)
  set text(font: serif, size: body-size, lang: "en", hyphenate: true, number-type: "old-style")
  set par(justify: true, leading: lead(body-size, pitch), spacing: lead(body-size, pitch),
    first-line-indent: (amount: 7mm, all: true))
  set footnote.entry(separator: line(length: 27mm, stroke: 0.3pt), gap: 0.45em, clearance: 1.1em)
  show footnote.entry: set text(size: small-size)
  show footnote.entry: set par(leading: lead(small-size, small-pitch))
  show footnote: it => {
    let own = it.at("label", default: none) == <starred>
    show super: s => if own [#sym.wj#s.body] else { raised(s.body) }
    it
  }
  show footnote.entry: it => {
    let loc = it.note.location()
    let mark = if it.note.at("label", default: none) == <starred> { fn-star(loc) } else { raised(fn-letter(loc)) }
    par(first-line-indent: 0pt, [#h(7mm)#mark#h(0.35em)#it.note.body])
  }
  // Typst's widow/orphan control can leave the note of a moved line behind
  show par: it => {
    if has-note(it.body) { set text(costs: (widow: 0%, orphan: 0%)); it } else { it }
  }
  body
}
