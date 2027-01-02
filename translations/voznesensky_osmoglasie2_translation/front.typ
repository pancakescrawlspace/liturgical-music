#import "common.typ": *

// title page, set after the print's
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt, leading: 0.5em)
  #set text(hyphenate: false)
  #set align(center)
  #v(-6mm)
  #scale(x: 50%, reflow: true, text(size: 30pt, tracking: 0.05em)[THE EIGHT-TONE CHANTS])
  #v(6.5mm)
  #scale(x: 80%, reflow: true, text(size: 10.5pt, weight: "bold", tracking: 0.05em)[OF THE LAST THREE CENTURIES])
  #v(6.5mm)
  #scale(x: 62%, reflow: true, block(width: 150mm, text(font: condensed, size: 18pt, weight: "regular", tracking: 0.1em)[OF THE ORTHODOX RUSSIAN CHURCH.]))
  #v(6.5mm)
  #image("img/orn1.png", width: 33mm)
  #v(6.5mm)
  #text(size: 13pt)[II.]
  #v(6mm)
  #text(size: 20pt, weight: "bold", tracking: 0.03em)[BULGARIAN CHANT]
  #v(4mm)
  #set par(leading: 0.65em)
  #text(size: 10.4pt)[or the napevy for #ru[„Богъ Господь“] ("God is the Lord") \ of the South-Western Orthodox Church.]
  #v(6mm)
  #text(size: 8.8pt, tracking: 0.06em)[(Technical construction).]
  #v(6mm)
  #image("img/orn2.png", width: 20mm)
  #v(6mm)
  #text(font: grotesque, weight: "bold", style: "italic", size: 10pt, tracking: 0.03em)[I. Voznesensky.]
  #v(10mm)
  #image("img/orn3.png", width: 61mm)
  #v(5mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(1fr)
  #grid(columns: (auto, 1fr, auto), align: horizon + center,
    image("img/medL.png", width: 7.6mm),
    [#text(size: 7.6pt, weight: "bold", tracking: 0.1em)[KIEV]
      #v(1.3mm)
      #text(size: 6.8pt)[Printing house of S.~V.~Kulzhenko, Novo-Yelisavetinskaya St., own house.]
      #v(1.3mm)
      #text(size: 7.6pt)[1891.]],
    image("img/medR.png", width: 7.6mm))
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, text(size: small-size)[Printing permitted by the Kiev Committee of Spiritual Censorship. \ Kiev, 24~June 1891.])
  #align(right, text(size: small-size)[Censor, Archpriest _M.~Bogdanov_.#h(8mm)])
]
#pagebreak(to: "odd")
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
  // the print has no table of contents; the page numbers are those of the print, which stand in the margin
  #let row(n, body, p) = block(above: 10pt, below: 10pt, grid(columns: (13.5mm, 1fr, 9mm), align: (left, left, right + bottom),
    [[§~#n.]], par(hanging-indent: 4.5mm, justify: false, [#body #box(width: 1fr, repeat(gap: 4pt)[.])]), [#p]))
  #set text(size: 10.2pt)
  #set par(leading: lead(10.2pt, 13.2pt))
  #row(9)[The application in Bulgarian chant of the Byzantine eight tones of the Church][1]
  #row(10)[The properties and the forms of melodic movement in Bulgarian chant][13]
  #row(11)[The parts of the tone melodies, or the melodic periods and lines of Bulgarian chant, their construction and modifications][21]
  #row(12)[The variety of the melodic movement according to 1)~the forms of the chant; 2)~the tones; 3)~the kinds of hymns, and 4)~the place in the hymns][44]
  #row(13)[The rhythmic properties of Bulgarian chant][52]
  #row(14)[Practical ways of studying the hymns of Bulgarian chant and of singing them][61]
  #row(15)[The eight tones of the lesser or daily Bulgarian chant][64]
  #row(16)[On the origin of Bulgarian chant][67]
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
  This is the second part of Voznesensky's _Eight-Tone Chants_. The first, on Kievan chant, came out in 1888, and the third, on Greek chant, in 1893. It treats the melodies to which the troparia, kontakia and sedalny were sung in South-Western Rus' in the 17th and 18th centuries, asks by the same method as the first part how they are built, and ends with a long section on where Bulgarian chant came from. What is said there of the peoples and confessions of his time is the author's own view, and is given as it stands.

  _Terms_ are those of the translation of the first part. #ru[_Роспѣвъ_] is "chant" (Znamenny, Kievan, Bulgarian), and #ru[_напѣвъ_], a particular way of singing a hymn or a tone within a chant, is kept as _napev_, plural _napevy_. A "line" (#ru[_строка_]) is a melodic line, the phrase to which one line of the text is sung; two lines, the "antecedent" and the "consequent", make a "period". "Dominant" is the note on which a line chiefly dwells (#ru[_господствующій звукъ_]), not the fifth degree of a scale.

  _Layout._ It follows the print of 1891; the numbers in the outer margin and in the table of contents are its pages. The print has no table of contents, and its sections are not numbered, but the author refers to them by numbers that continue those of the first part (§§~9#sym.wj;–#sym.wj;16). Voznesensky's own notes have his marks, #super[1]) and #super[2]), beginning again on each page; the notes lettered a, b, c are the translation's, and so is everything in square brackets.

  _Music._ The staves are traced from the print, with its words under the notes; only the headings and captions have been replaced by English ones. A black note is a quarter, a white one a half. The two thick strokes at the beginning are the C clef: _do_ is on the line between them. The author several times refers to a musical supplement; the copy translated has none.

  _Quotations_ keep the original too, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note. Hymns are named by their first words in the original, with the English at the first mention.

  _Corrections._ Small misprints are corrected silently; where a correction touches the sense, or the print is plainly mistaken in a fact, a note says so.
]
#pagebreak(to: "odd")
