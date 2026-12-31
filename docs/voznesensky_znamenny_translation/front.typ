#import "common.typ": *

// title page, set after the print's
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt, leading: 0.5em)
  #set text(hyphenate: false)
  #set align(center)
  #v(-4mm)
  #scale(x: 46%, reflow: true, text(size: 43pt, weight: "bold", tracking: 0.03em)[ON CHURCH SINGING])
  #v(6mm)
  #scale(x: 80%, reflow: true, text(size: 13pt, tracking: 0.05em)[IN THE ORTHODOX])
  #v(5.5mm)
  #scale(x: 80%, reflow: true, text(size: 18pt, tracking: 0.05em)[GRAECO-RUSSIAN CHURCH.])
  #v(6mm)
  #line(length: 5mm, stroke: 0.5pt)
  #v(6mm)
  #text(font: condensed, weight: "bold", size: 14.5pt, tracking: 0.03em)[GREAT AND LESSER ZNAMENNY CHANT.]
  #v(6mm)
  #text(size: 12pt, tracking: 0.06em)[FIRST ISSUE.]
  #v(6.5mm)
  #line(length: 25mm, stroke: 0.5pt)
  #v(8mm)
  #text(size: 11pt)[Second edition, corrected and enlarged]
  #v(5mm)
  #text(font: condensed, weight: "medium", size: 13pt)[I. Voznesensky.]
  #v(6mm)
  #text(size: 10pt)[A work which in its first edition was awarded by the Most Holy \ Synod the prize of Metropolitan Macarius of Moscow.]
  #v(9mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(1fr)
  #scale(x: 125%, reflow: true, text(size: 10pt, weight: "bold", tracking: 0.05em)[RIGA 1890.])
  #v(1.5mm)
  #text(size: 8pt)[Printed at the typo-lithography and type foundry of Ernst Plates, \ by the Church of St~Peter, own house.]
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #v(42mm)
  #align(center, text(size: small-size)[Printing permitted by the St~Petersburg Committee \ of Ecclesiastical Censorship. \ 27 April 1890. #h(6mm) Censor, Archimandrite _Grigory_.])
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, leading: lead(9.8pt, 12.3pt))
  #set text(hyphenate: false, size: 9.8pt)
  // the page numbers are those of the print, which stand in the margin of the translation
  #let dots = box(width: 1fr, repeat(gap: 4pt)[.])
  #let row(n, body, p) = block(above: 5.6pt, below: 5.6pt, width: 100%, grid(columns: (10mm, 1fr, 16mm), align: (left, left, right + bottom),
    [§~#n.], par(justify: false, [#body #if p != none { dots }]), if p != none { p }))
  #let sub(n, body, p) = block(above: 4.4pt, below: 4.4pt, width: 100%, grid(columns: (17mm, 1fr, 16mm), align: (right, left, right + bottom), column-gutter: (1.5mm, 0mm),
    n, par(justify: false, [#body #dots]), p))
  #let head(body) = block(above: 10pt, below: 8pt, width: 100%, align(center, text(font: condensed, weight: "medium", size: 10.6pt, body)))
  #v(-3mm)
  #align(center, scale(x: 82%, reflow: true, text(size: 17pt, tracking: 0.04em)[CONTENTS.]))
  #head[Preliminary information on the church singing \ of the Orthodox Graeco-Russian Church.]
  #align(right, text(size: 7.6pt)[Page.])
  #row(1)[The special character of church reading on the ground of church tradition. The peculiarities 1)~of the musical construction, 2)~of the means of expression and 3)~of the performance of church hymns][1–29.]
  #row(2)[The basic principles and laws of ancient church singing][29–79.]
  #sub[1)][The row of sounds, or scale, of church singing][30–47.]
  #sub[2)][The system of the eight church tones][47–59.]
  #sub[3)][A short history of the establishment of the eight church tones, and the services of St~John of Damascus to church singing][59–64.]
  #sub[4)][The significance of the theory of the Byzantine eight tones for the practice of church singing. The admissibility of deviations from the general rules, and of free composition in the melodies][64–79.]
  #row(3)[The church hymns sung in the eight tones; their enumeration, significance and use at the divine service][79–86.]
  #row(4)[The chief older and later chants of the Orthodox Russian Church, and their origin][86–97.]
  #row(5)[The notated books of the Russian Church, their contents, text and notation][97–107.]
  #head[Great Znamenny chant. \ #text(font: serif, weight: "regular", size: 9.8pt)[(Technical construction).]]
  #row(6)[The application of the theory of the Byzantine eight tones in Great Znamenny chant][107–117.]
  #row(7)[The parts of the melodies, or the melodic lines, of Znamenny chant][117–128.]
  #sub[][Lines of the usual construction and their parts: the zapev, the body, the connecting sounds and the pripev][120–128.]
  #row(8, [The properties of the melodic movement in Znamenny chant.], none)
  #sub[1)][The kinds of movement of the melodies][128–138.]
  #sub[2)][The ways of varying the melodies][138–149.]
  #sub[3)][Melodic ornaments][149–152.]
  #row(9)[The complex development of the melodic lines of Znamenny chant, and lines of special construction][152–164.]
  #row(10)[The distribution of the melodic lines of Znamenny chant 1)~by kinds of chant, 2)~by the eight tones, 3)~by kinds of hymns and 4)~by place in each hymn][164–174.]
  #row(11)[The agreement of the movement of the melody with the text of the hymns, and the verbal rhythm of the church melodies][174–188.]
  #row(12)[The short melodies of the old Znamenny chant, and Lesser Znamenny chant][188–195.]
  #row(13)[Practical exercises in the study of Znamenny chant][195–200.]
  #row(14)[The merit, antiquity and integrity of the melodies of Znamenny chant preserved by the Orthodox Russian Church][200–229.]
  #v(3mm)
  #align(center, line(length: 20mm, stroke: 0.5pt))
]
#pagebreak(to: "odd")
