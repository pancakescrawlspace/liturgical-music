#import "common.typ": *

// title page, set after the print's
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
  #set text(hyphenate: false)
  #set align(center)
  #let rule(w) = box(baseline: -1.4mm, line(length: w, stroke: 0.45pt))
  #v(9mm)
  #text(size: 27pt, weight: "bold", tracking: 0.04em)[OUTLINE]
  #v(9mm)
  #narrow(17pt)[OF THE HISTORY OF ORTHODOX] 
  #v(3mm)
  #narrow(17pt)[CHURCH SINGING]
  #v(8mm)
  #text(size: 15pt, tracking: 0.12em)[IN RUSSIA.]
  #v(6mm)
  #rule(13mm)#h(1mm)#box(image("img/title-rule.png", height: 3.2mm))#h(1mm)#rule(13mm)
  #v(6mm)
  #text(size: 8.5pt, tracking: 0.05em)[COMPILED BY]
  #v(3mm)
  #text(size: 12pt)[Fr.~V.~Metallov.]
  #v(8mm)
  #image("img/title-ornament.png", width: 33mm)
  #v(9mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(1fr)
  #text(size: 11pt)[SARATOV.]
  #v(2mm)
  #text(size: 8pt)[Printing House of the Provincial Zemstvo.]
  #v(2mm)
  #text(size: 10pt)[1893.]
  #v(4mm)
]
#pagebreak()

// verso: where the text first appeared, between wavy rules in the print
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #v(42mm)
  #line(length: 100%, stroke: 0.5pt)
  #align(center, text(size: small-size)[Reprinted from the "Saratov Diocesan Gazette" (#ru[«Саратовскія Епархіальныя Вѣдомости»]), \ 1892, nos. 10, 11, 15, 22, and 1893, nos. 7, 11, 16.])
  #line(length: 100%, stroke: 0.5pt)
  #v(1fr)
  #set text(size: small-size)
  #set par(leading: lead(small-size, small-pitch))
  Title of the original: #ru[Священникъ В. Металловъ, «Очеркъ исторіи православнаго церковнаго пѣнія въ Россіи». Саратовъ, Типографія Губернскаго Земства, 1893.]
]
#pagebreak()

// contents, as in the print: the parts centred, the sections with dotted leaders
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, leading: 4.6pt, spacing: 4.6pt)
  #set text(hyphenate: false, size: 9.2pt)
  #align(center, text(size: 13pt, tracking: 0.06em)[CONTENTS.])
  #v(1mm)
  #context {
    for h in query(heading) {
      let pn = counter(page).at(h.location()).first()
      if h.level == 1 {
        let parts = h.body.children
        block(above: 10pt, below: 6pt, width: 100%, breakable: false, sticky: true, align(center, {
          text(size: 10.5pt)[#h.body.children.first().]
          linebreak()
          link(h.location(), text(size: 10.5pt)[#h.body.children.slice(3).join().])
        }))
      } else {
        link(h.location(), grid(columns: (9mm, 1fr, 7mm), align: (left, left, right + bottom),
          h.body.children.slice(0, 4).join(),
          [#h.body.children.slice(5).join() #box(width: 1fr, repeat(gap: 0.35em)[.])],
          [#pn]))
      }
    }
  }
]
#pagebreak(to: "odd", weak: true)

#nohead
#[
  #set text(size: 9.6pt)
  #set par(leading: lead(9.6pt, 11.4pt), spacing: lead(9.6pt, 11.4pt))
  #align(center, text(font: grotesque, weight: "bold", size: 8.6pt)[Note on this translation])
  #v(2mm)
  Vasily Mikhailovich Metallov (1862–1926) taught church singing at the Saratov Theological Seminary from 1890 to 1895, and compiled this book from his lessons there. It appeared first in the diocesan gazette, and in 1893 as a book, which is translated here in full. A fourth edition came out in 1915.

  The layout follows the print of 1893. The numbers in the outer margin give its pages, whose text begins on p.~3. Metallov's own notes have his marks, \*) and \*\*), beginning again on each page; the notes lettered a, b, c are the translation's, and so is everything in square brackets.

  Quotations keep the original too, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note, and the longest are set off, the original first and the English beneath it in grey. Hymns and titles are given in the original first. What Metallov puts in quotation marks without naming a source is taken from Razumovsky's _Church Singing in Russia_ (1867–69), as he says in his note on p.~15 of the print.

  Bold italics are the print's emphasis. Small misprints are corrected silently; where the print is plainly mistaken in a fact, or contradicts itself, a note says so. Otherwise the book is left to speak for its own time: its account of the Greek modes, of early Christian singing and of the lives of the composers is that of 1893, and later research has changed much in it.
]
#pagebreak(to: "odd", weak: true)
