#import "common.typ": *

#nohead
#{
  set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
  set text(hyphenate: false)
  // y: the middle of the line, in pixels of the scan
  let at(y, body) = context { let m = measure(body); place(top + center, dy: (y - 190) * 0.0857mm - m.height / 2, body) }
  let black-ink = luma(0)
  let black = "UnifrakturMaguntia"
  // the first line and the year are cut in horizontal stripes
  let stripes = tiling(size: (6pt, 1.02pt), place(rect(width: 6pt, height: 0.62pt, fill: luma(0))))
  at(228, text(font: black, size: 37pt, tracking: 0.09em, fill: stripes)[Notes])
  at(380, scale(x: 62%, reflow: true, text(font: "Abril Fatface", size: 15.5pt)[for the History of]))
  at(532, {
    let t(c, s: none) = text(font: "Bungee Inline", size: 21.5pt, tracking: 0.1em, fill: c, stroke: s)[CHURCH SINGING]
    // black letters with a white line, on a deep shadow
    box({ for i in range(1, 13) { place(top + left, dx: i * 0.17pt, dy: i * 0.19pt, t(black-ink, s: 0.9pt + black-ink)) }; place(top + left, t(white, s: 0.9pt + white)); t(black-ink) })
  })
  at(697, text(font: black, size: 25pt, tracking: 0.05em)[in Russia,])
  at(935, text(font: script, size: 21pt, tracking: 0.16em)[V. Undolsky.])
  at(1411, image("img/lyre.png", width: 44mm))
  at(1815, text(font: black, size: 23pt, tracking: 0.05em)[Moscow.])
  at(1928, scale(x: 62%, reflow: true, text(font: "Abril Fatface", size: 15.5pt)[At the University Press.]))
  at(2047, text(font: black, size: 25pt, tracking: 0.06em, fill: stripes)[1846.])
  place(bottom + center, dy: 7mm, text(size: 8.4pt, style: "italic")[Translated from the Russian])
}
#pagebreak()

#nohead
#[
  #set text(size: 9.4pt)
  #set par(leading: lead(9.4pt, 11.4pt), spacing: lead(9.4pt, 11.4pt))
  #v(8mm)
  #align(center, text(weight: "bold", size: 10.6pt)[Note on this translation])
  #v(3mm)
  Vukol Mikhailovich Undolsky (1816–1864), bibliographer and collector of manuscripts, was librarian of the Imperial Society of Russian History and Antiquities. His _Notes_ were printed in its journal, the _Readings_ (#ru[_Чтенія_]), in 1846, and separately in the same year. They are among the first works on the history of Russian church singing to be drawn from manuscripts and archives, and Smolensky and Metallov still cite them. The essay is short; the greater part of the book is its appendices, the sources themselves.

  _Layout._ It follows the print. The numbers in the outer margin give its pages. The numbered notes are Undolsky's; those lettered a, b, c are the translation's, and so is everything in square brackets.

  _Quotations_ keep the original, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note, and a text given in full has its English beneath it, in grey. The sources in the appendices are all given in full, long paragraphs being divided so that the two stay side by side. Plain misprints are corrected silently.

  _Terms._ #ru[_Напѣвъ_], the particular way in which a hymn or a tone is sung, is kept as _napev_, plural _napevy_. Hooked notes (#ru[_крюковыя ноты_]) are the staffless signs, or neumes, of Znamenny chant.
]
