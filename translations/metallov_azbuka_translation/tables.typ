// The tables are set on the coordinates of the print: one page of the table for one page of the book, in pixels
// of the scan, from the left edge of its text (x0) and the top (y0). Rows of neumes are traced from the print as
// a whole (img/rows.json has their places), the cinnabar marks named as for #zz; staves and dashes are drawn.
#import "common.typ": *

#let rows = json("img/rows.json")
#let sans = "Oswald"
#let tpage(y0, y1, body) = block(width: 100%, height: calc.min(y1 - y0, 1010) * px, above: 0pt, below: 0pt, body)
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
        if n == "ink" { let p = places.at(i); at(x + p.at(0), y + p.at(1), rect(width: (p.at(2) - p.at(0) - .4) * px, height: (p.at(3) - p.at(1)) * px, fill: black)); continue }
        // a red line at absolute places: "line@x0,y,x1", a slanting one "sl@x0,y0,x1,y1"
        if n.starts-with("line@") or n.starts-with("sl@") {
          let c = n.split("@").at(1).split(",").map(float); let (x0, y0, x1, y1) = if c.len() == 3 { (c.at(0), c.at(1), c.at(2), c.at(1)) } else { c }
          at(x0, y0, line(end: ((x1 - x0) * px, (y1 - y0) * px), stroke: .6pt + mark-red)); continue
        }
        // "g@521,563": a mark that the tracing did not find, with its centre
        let (n, at-xy) = if "@" in n { let (k, c) = n.split("@"); (k, c.split(",").map(float)) } else { (n, none) }
        let p = if at-xy == none { places.at(i) } else { (0, 0, 0, 0) }
        let (cx, cy) = if at-xy == none { (x + (p.at(0) + p.at(2)) / 2, y + (p.at(1) + p.at(3)) / 2) } else { at-xy }
        if n == "line" { at(x + p.at(0), cy, line(length: (p.at(2) - p.at(0)) * px, stroke: .6pt + mark-red)) }
        else if n == "s" { at(cx, cy, place(top + left, dx: -1.9pt, dy: 1.5pt, text(fill: mark-red, style: "italic", size: 9.5pt, lang: "ru", bottom-edge: "baseline", top-edge: "baseline")[с])) }
        else {
          // "gn", "kgn": two and three signs of the font, side by side
          let parts = if n == "gn" { (("g", -4.5), ("n", 3.5)) } else if n == "kgn" { (("kg", -11), ("n", 5)) } else if n == "k-n" { (("kn", if at-xy == none { -6.5 } else { -5 }),) } else { ((n, 0),) }
          for (k, d) in parts {
            let (c, l, bo, r, t) = marks.at(k); let s = z-size.at(k, default: 17.5pt)
            at(cx + d, cy, place(top + left, dx: -(l + r) / 2000 * s, dy: (bo + t) / 2000 * s, text(font: neumes, size: s, bottom-edge: "baseline", top-edge: "baseline", str.from-unicode(c))))
          }
        }
      }
    },
    // a staff from xa to xb, its top line at y, its lines g pixels apart; bars: x …; open: "l", "r": no bar at that end; notes: "384:G1 431:A1", x: the left edge of the head
    staff: (xa, xb, y, notes, bars: (), clef: none, g: 10, open: "") => {
      let G = g * px
      for i in range(5) { at(xa, y + i * g, line(length: (xb - xa) * px, stroke: .045 * G)) }
      for x in (..if "l" not in open { (xa + .8,) }, ..bars, ..if "r" not in open { (xb - .8,) }) { at(x, y - .05 * g, line(angle: 90deg, length: 4.1 * G, stroke: .2 * G)) }
      let cl(x) = at(x, y, {
        place(top + left, dy: 1.75 * G, rect(width: .72 * G, height: .5 * G, fill: black))
        place(top + left, dx: .62 * G, dy: 1.8 * G, line(angle: 90deg, length: 2.1 * G, stroke: .12 * G))
        place(top + left, dx: .62 * G, dy: 3.9 * G, diamond(G, r: .27)) })
      if clef != none { cl(clef) }
      // "f2." a dotted half; "_b4" with a flat; "380:[a 400:g]" two notes joined at the foot; "800:e/c" two heads on one stem; "769:K" a second clef
      let foot = none
      for t in notes.split(" ").filter(t => t != "") {
        let (x, q) = t.split(":"); let x = float(x)
        if q == "K" { cl(x); continue }
        let open = q.starts-with("["); let close = q.ends-with("]"); let q = q.trim("[").trim("]")
        let flat = q.starts-with("_"); let u = q.trim("_", at: start); let dot = u.ends-with("."); u = u.trim(".", at: end)
        let d = u.match(regex("[0-9]+$")); let v = if d == none { 4 } else { int(d.text) }
        let ps = u.replace(regex("[0-9]+$"), "").split("/").map(k => pitches.at(k))
        let p = ps.at(0); let online = calc.rem(p, 2) == 0; let yy = y + (4 - p / 2) * g
        for l in range(10, calc.max(p, 9) + 1, step: 2) { at(x - .2 * g, y + (4 - l / 2) * g, line(length: 1.1 * G, stroke: .045 * G)) }
        if flat { at(x - 1.25 * g, yy - 1.05 * g, image("img/flat.svg", height: 1.65 * G)) }
        if ps.len() > 1 {
          let y2 = y + (4 - ps.at(1) / 2) * g; let h = (y2 - yy) * px
          at(x, yy, polygon(fill: black, (0 * G, -.2 * G), (.8 * G, -.32 * G), (.78 * G, h), (.44 * G, h), (.47 * G, .2 * G), (.04 * G, .36 * G)))
          at(x + .44 * g, y2, quarter(G, online: calc.rem(ps.at(1), 2) == 0))
        } else { at(x - if v == 1 { .03 * g } else { 0 }, yy, if v == 1 { whole(G) } else if v == 2 { half(G, online: online) } else { quarter(G, online: online) }) }
        if open { foot = (x + .6 * g, yy + 2.1 * g) }
        if close and foot != none {
          let (x1, y1) = foot; let (x2, y2) = (x + .66 * g, yy + 2.1 * g)
          at(x1, y1, polygon(fill: black, (-.08 * G, -.12 * G), ((x2 - x1) * px + .06 * G, (y2 - y1) * px - .12 * G), ((x2 - x1) * px + .06 * G, (y2 - y1) * px + .28 * G), (-.08 * G, .28 * G)))
        }
        if dot { at(x + 1.4 * g, yy, diamond(G, r: .22)) }
      }
    },
  )
}
#let agr = ([Simple agreement.], [Dark agreement.], [Bright agreement.], [Thrice-bright agr.])

// ---- in the line of the text (Part II) ---------------------------------------------------------------------
// #zr("64.0"): a string of neumes of the scan's page 64 with its marks (img/strings.json has their names and places);
// #sf("64.0"): a staff, its notes where they stand in the print (img/staves.json)
#let strings = json("img/strings.json")
#let staves = json("img/staves.json")
#let zr(id, names: auto, dy: 0) = {
  let names = if names == auto { strings.at(id) } else { names }
  let (x, y) = rows.at("p" + id); let (w, h0, b, places, ink) = zmeta.at("p" + id)
  let x0 = x + ink.at(0); let x1 = x + ink.at(2); let top = y + ink.at(1)
  for n in names.split(" ").filter(t => "@" in t) {
    let (k, c) = n.split("@"); let c = c.split(",").map(float)
    let half = if k == "line" { 0 } else if k in ("s", "r") { 6 } else if k in ("kg", "kn") { 12 } else if k in ("m", "mt", "b") { 12 } else { 8 }
    x0 = calc.min(x0, c.at(0) - half); x1 = calc.max(x1, if k == "line" { c.at(2) } else { c.at(0) + half }); top = calc.min(top, c.at(1) - 5)
  }
  let base = y + ink.at(3) - 9 + dy // the feet stand a little below the line, as in the print
  x1 += 3
  // its height counts for the line, but for the topmost pixels
  let h = calc.max(0, base - top - 4)
  box(width: (x1 - x0) * px, height: h * px, place(std.top + left, dy: h * px, (on(x0, base).row)(id, names)))
}
// the same as a block, with its full height
#let zrb(id) = { let (w, h0, b, places, ink) = zmeta.at("p" + id); box(height: (ink.at(3) - ink.at(1) + 14) * px, baseline: 9 * px, align(bottom, pad(bottom: 9 * px, zr(id)))) }
// up, down: room above and below, in pixels; above: words over the staff, (x, [words])
#let sf(id, dy: 0, up: 0, down: 0, above: ()) = {
  let (x0, x1, y, g, clef, bars, notes, open) = staves.at(id)
  box(width: (x1 - x0) * px, height: (41 + up + down) * px, baseline: (9 + down) * px, place(top + left, dy: up * px, {
    for (x, t) in above { (on(x0, y - 2 + dy).txt)(x, y - 14, size: 7pt, t) }
    (on(x0, y - 2 + dy).staff)(x0, x1, y, notes, bars: bars, clef: clef, g: g, open: open)
  }))
}
// the left edge of the text on the scan's pages whose staves do not begin there
#let lefts = ("76": 134)
// a staff on a line of its own, where it stands in the print; the words that follow it, without an indent
#let sfl(id, up: 4, down: 3, above: ()) = {
  let (x0, x1) = (staves.at(id).at(0), staves.at(id).at(1)); let left-edge = lefts.at(id.split(".").at(0), default: x0)
  block(above: 6pt, below: 7pt, breakable: false, sticky: false, { set par(first-line-indent: 0pt, leading: 0pt); h((x0 - left-edge) * px); sf(id, up: up, down: down, above: above) })
}
#let noindent(body) = par(first-line-indent: 0pt, body)

// ---- Tables One and Two -------------------------------------------------------------------------------------
// One page for one page of the print, on its coordinates; img/tabs.json has for every staff what stands over it:
// (x, number, string of neumes, name of the fita, x of the name, names of the marks). Where the notes at the foot
// need the room, the staves stand a little closer.
// tones: staff -> tone that begins with it; ab: "a": the letter of the note on the names, set after the first of them
#let tabs = json("img/tabs.json")
#let tab-rule = line(length: 27mm, stroke: 0.3pt)
#let tone-head(t) = scale(x: 165%, reflow: true, text(font: modern, weight: "bold", size: 9.5pt, tracking: .22em, number-type: "lining", hyphenate: false)[Tone #text(tracking: 0pt)[#t.]])
#let tab-page(p, orig, first: none, head: none, head-h: 0, tones: (:), notes: (), names: none, tail: none) = {
  pagebreak(weak: true)
  let ids = tabs.keys().filter(k => k.starts-with(str(p) + ".")).sorted(key: k => int(k.split(".").at(1)))
  let S = ids.map(i => tabs.at(i)); let lf = calc.min(..S.map(s => s.at(0))); let y0 = S.at(0).at(2)
  let foot = if notes == () and names == none { none } else { block(width: 100%, {
    set text(size: small-size); set par(leading: lead(small-size, small-pitch), spacing: lead(small-size, small-pitch), first-line-indent: (amount: 7mm, all: true))
    tab-rule; v(2pt)
    for n in notes { par(n) }
    if names != none { par([#raised[a]#h(0.35em)#names]) }
  }) }
  block(width: 100%, height: 159.6mm, above: 0pt, below: 0pt, breakable: false, layout(size => {
    let fh = if foot == none { 0pt } else { measure(block(width: size.width, foot)).height }
    let off = head-h + if ids.at(0) in tones { 98 } else { 52 }
    let room = size.height / px - fh / px - off - 41 - 14; let span = S.last().at(2) - y0
    let s = calc.min(1, room / calc.max(span, 1))
    if head != none { place(top + left, block(width: 100%, head)) }
    place(top + left, pg(orig))
    let lettered = false
    for (id, r) in ids.zip(S) {
      let (x0, x1, y, g, clef, bars, notes, open, row) = r
      let Y = off + (y - y0) * s
      let o = on(lf, y)
      if id in tones { place(top + left, dy: (Y - 77) * px, box(width: 100%, align(center, place(center + bottom, tone-head(tones.at(id)))))) }
      place(top + left, dy: Y * px, {
        (o.staff)(x0, x1, y, notes, bars: bars, clef: clef, g: g, open: open)
        for (i, (x, num, sid, name, nx, marks, b)) in row.enumerate() {
          if not num.starts-with("=") {
            if i > 0 { (o.at)(x - 1.5, y + b - 32, rect(width: 3.4 * px, height: 38 * px, fill: black)) }
            (o.txt)(x + if i > 0 { 7 } else { 0 }, y + b, size: 11pt, text(font: modern)[#num.])
          }
          if sid != "" { (o.row)(sid, marks) }
          if name != "" {
            let st = name.len() - name.trim("*", at: end).len()
            (o.txt)(nx, y + b, size: 9.9pt, text(lang: "ru", font: serif, name.trim("*", at: end)) + if st > 0 { box(height: 0pt, text(size: 9pt, baseline: -1pt, "*" * st)) } + if not lettered and names != none { raised[a] })
            lettered = true
          }
        }
      })
    }
    if tail != none { place(top + left, dy: (off + span * s + 41) * px, box(width: 100%, height: room * px - span * s * px, align(center + horizon, tail))) }
    if foot != none { place(top + left, dy: size.height - fh, foot) }
  }))
}
#let tab-title(pic-name, w, title, sub, gap: 19mm) = {
  nohead
  align(center, move(dy: -4mm, pic(pic-name, w)))
  v(gap)
  place(hide(heading(level: 1, outlined: true, [#title])))
  align(center, { set par(justify: false, leading: 0.6em); set text(font: modern, hyphenate: false); text(size: 19pt, tracking: .16em, upper(title) + "."); v(4.5mm); text(size: 13.6pt, font: serif, sub) })
}
