#import "common.typ": *

// contents of this translation (the print has none, only the summaries at the head of each part)
#pagebreak(weak: true)
#nohead
#place(hide(heading(level: 1, outlined: true)[Contents]))
#runhead("Contents")
#v(4mm)
#align(center, text(size: 14pt, tracking: 0.14em)[CONTENTS.])
#v(2mm)
#align(center, line(length: 8mm, stroke: 0.6pt))
#v(3mm)
#context {
  set text(size: 9.4pt, hyphenate: false)
  set par(first-line-indent: 0pt, justify: false)
  let skip = ("Contents",)
  for h in query(heading) {
    let t = h.body.at("text", default: "")
    if t in skip { continue }
    let p = counter(page).at(h.location()).first()
    let row(body) = link(h.location(), grid(columns: (1fr, 8mm), align: (left, right + bottom),
      [#body#box(width: 1fr, inset: (left: 0.3em), repeat(gap: 0.35em, justify: false)[.])], [#p]))
    if h.level == 1 { block(above: 8pt, below: 5pt, sticky: true, row(strong(h.body))) }
    else {
      let m = t.match(regex("^(\d+(?:–\d+)?\.) (.*)$"))
      let b = if m == none { [#box(width: 12mm)#h.body] } else { [#box(width: 12mm, m.captures.at(0))#m.captures.at(1)] }
      block(above: 0pt, below: 4.6pt, row(b))
    }
  }
}
