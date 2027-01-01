#import "common.typ": *

// title page, set after the print's
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt, leading: 0.5em)
  #set text(hyphenate: false)
  #set align(center)
  #v(-6mm)
  #scale(x: 50%, reflow: true, text(size: 33pt, weight: "bold", tracking: 0.02em)[THE EIGHT-TONE CHANTS])
  #v(6.5mm)
  #scale(x: 78%, reflow: true, text(size: 11.5pt, weight: "bold", tracking: 0.05em)[OF THE LAST THREE CENTURIES])
  #v(6.5mm)
  #scale(x: 50%, reflow: true, block(width: 196mm, text(size: 24pt, tracking: 0.04em)[OF THE ORTHODOX RUSSIAN CHURCH.]))
  #v(6mm)
  #image("img/orn1.png", width: 24.5mm)
  #v(5.5mm)
  #text(size: 15pt, weight: "bold")[I.]
  #v(5.5mm)
  #text(size: 19pt, tracking: 0.04em)[KIEVAN CHANT]
  #v(5.5mm)
  #scale(x: 80%, reflow: true, text(size: 10.4pt, weight: "bold", tracking: 0.03em)[AND THE DAILY STICHERON NAPEVY FOR \ #v(1.5mm) #ru[„ГОСПОДИ ВОЗЗВАХЪ“] ("LORD, I HAVE CRIED")])
  #v(5mm)
  #text(size: 8.4pt, tracking: 0.14em)[(TECHNICAL CONSTRUCTION).]
  #v(4.5mm)
  #image("img/wave.png", width: 15.5mm)
  #v(6mm)
  #text(font: grotesque, weight: "bold", size: 8pt, tracking: 0.05em)[I. VOZNESENSKY]
  #v(9mm)
  #image("img/orn2.png", width: 48.5mm)
  #v(5mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(1fr)
  #grid(columns: (auto, 1fr, auto), align: horizon + center,
    image("img/medL.png", width: 7.6mm),
    [#text(size: 9pt, weight: "bold", tracking: 0.12em)[KIEV.]
      #v(1.3mm)
      #text(size: 6.4pt)[Printing house of S.~V.~Kulzhenko, Novo-Yelisavetinskaya St., own house.]
      #v(1.3mm)
      #text(size: 8pt, weight: "bold", tracking: 0.05em)[1888.]],
    image("img/medR.png", width: 7.6mm))
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #v(42mm)
  #align(center, text(size: small-size)[Offprint from the journal "Guide for Village Pastors" \ (#ru[„Руководство для сельскихъ пастырей“]) for 1888.])
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt)
  #set text(hyphenate: false)
  #v(5mm)
  #align(center, text(size: 15pt, tracking: 0.08em)[CONTENTS.])
  #v(1mm)
  #align(center, line(length: 8mm, stroke: 0.4pt))
  #v(1mm)
  #align(right, text(size: 7pt, tracking: 0.05em)[PAGE])
  // the page numbers are those of the print, which stand in the margin of the translation
  #let row(n, body, p) = block(above: 9.5pt, below: 9.5pt, grid(columns: (9.5mm, 1fr, 9mm), align: (left, left, right + bottom),
    [§~#n.], par(hanging-indent: 4.5mm, justify: false, [#body #box(width: 1fr, repeat(gap: 4pt)[.])]), [#p]))
  #set text(size: 10.2pt)
  #set par(leading: lead(10.2pt, 13.2pt))
  #row(1)[The transformation of church singing in Russia in the second half of the 17th century; its causes and consequences][1]
  #block(above: 12pt, below: 12pt, width: 100%, align(center)[I.])
  #row(2)[_The eight tones of Kievan chant_ and the common _daily_ napevy for #ru[„Господи воззвахъ“] (technical construction)][44]
  #row(3)[The parts of the melodies of the tones, or melodic lines, and their members in the _daily_ sticheron napevy][56]
  #row(4)[The properties of the melodic movement in the _daily_ sticheron napevy][68]
  #row(5)[The distribution of the _daily_ eight-tone melodies for #ru[„Господи воззвахъ“]: 1)~by kinds of napevy, 2)~by the eight tones and by place in the hymns, 3)~by kinds of hymns][80]
  #row(6)[The agreement of the movement of the melody with the text of the hymns, and the _verbal rhythm_ in the daily sticheron napevy][99]
  #row(7)[_The daily_ napevy for #ru[„Господи воззвахъ“] of _Kievan chant_ with its branches, compared with the napevy of _Lesser Znamenny_ chant (a supplement of music with an explanatory text)][106]
  #row(8)[The original form of the _daily_ napevy for #ru[„Господи воззвахъ“] of _Kievan chant_, and _Great Kievan chant_][138]
  #v(6mm)
  #align(center, line(length: 16mm, stroke: 1pt))
]
#pagebreak(to: "odd")

#nohead
#[
  #set text(size: 9.4pt)
  #set par(leading: lead(9.4pt, 11.9pt), spacing: lead(9.4pt, 11.9pt))
  #align(center, text(font: condensed, weight: "medium", size: 11pt)[Note on this translation])
  #v(2mm)
  Fr.~Ioann Voznesensky was born in 1838, the son of a church reader, in the village of Voznesenskoye in the province of Kostroma, and taught Greek and church singing at the Kostroma Seminary from 1864 to 1883.#tr-fn[These facts are from the page on him at azbyka.ru.] _The Eight-Tone Chants_ came out in Kiev in parts; this is the first, on Kievan chant. It takes the melodies to which #ru[„Господи воззвахъ“] and the stichera are sung every day, compares the printed books and the oral tradition of his time line by line, and asks how they are built.

  _Terms._ #ru[_Роспѣвъ_] is rendered "chant" (Znamenny, Kievan, Bulgarian), and #ru[_напѣвъ_], a particular way of singing a hymn or tone within a chant, or that of a place, is kept as _napev_, plural _napevy_. A "line" (#ru[_строка_]) is a melodic line, the phrase to which one line of the text is sung; a "zapev" is both the verse sung before a sticheron and the opening intoned by one singer. "Dominant" is the note on which a line chiefly dwells (#ru[_господствующій звукъ_]), not the fifth degree of a scale.

  _Layout._ It follows the print of 1888. The numbers in the outer margin and in the table of contents are its pages. The table counts the supplement as § 7 and the last section as § 8; in the text the last section is § 7. Voznesensky's own notes have his marks, #super[1]) and #super[2]), beginning again on each page; the notes lettered a, b, c are the translation's, and so is everything in square brackets.

  _Music._ The staves are taken from the print, with its words under the notes; only the headings over them have been replaced by English ones. A black note is a quarter, a white one a half; the breve carries the recitative. The two thick strokes at the beginning are the C clef: _do_ is on the line between them.

  _Quotations_ keep the original too, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note. Hymns are named by their first words in the original, with the English at the first mention.

  _Corrections._ The two pages of corrections at the end of the print have been worked into the text, and, on pp.~64, 110 and 136, into the music. Other small misprints are corrected silently; where the print is plainly mistaken in a fact, a note says so.
]
#pagebreak(to: "odd")
