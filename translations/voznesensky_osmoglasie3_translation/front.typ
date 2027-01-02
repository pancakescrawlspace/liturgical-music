#import "common.typ": *

// title page, set after the print's
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt, leading: 0.5em)
  #set text(hyphenate: false)
  #set align(center)
  #v(-6mm)
  #scale(x: 60%, reflow: true, text(size: 27pt, weight: "bold", tracking: 0.05em)[THE EIGHT-TONE CHANTS])
  #v(6.5mm)
  #text(size: 12.5pt, tracking: 0.07em)[OF THE LAST THREE CENTURIES]
  #v(6.5mm)
  #scale(x: 62%, reflow: true, block(width: 150mm, text(font: condensed, size: 18pt, weight: "regular", tracking: 0.1em)[OF THE ORTHODOX RUSSIAN CHURCH.]))
  #v(6mm)
  #image("img/orn1.png", width: 26mm)
  #v(6mm)
  #text(size: 13pt)[III.]
  #v(6mm)
  #scale(x: 88%, reflow: true, text(size: 20pt, weight: "bold", tracking: 0.05em)[GREEK CHANT IN RUSSIA])
  #v(6mm)
  #text(size: 10pt, tracking: 0.03em)[(A historical and technical exposition).]
  #v(6mm)
  #image("img/orn2.png", width: 20mm)
  #v(7mm)
  #text(font: grotesque, weight: "bold", style: "italic", size: 10pt, tracking: 0.03em)[I. Voznesensky.]
  #v(9mm)
  #image("img/orn3.png", width: 12mm)
  #v(4mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(1fr)
  #grid(columns: (auto, 1fr, auto), align: horizon + center,
    image("img/medL.png", width: 7.6mm),
    [#text(size: 8.6pt, tracking: 0.1em)[KIEV.]
      #v(1.3mm)
      #text(size: 6.8pt)[Printing house of S.~V.~Kulzhenko, Novo-Yelisavetinskaya St., house No.~4.]
      #v(1.3mm)
      #text(size: 8pt, tracking: 0.06em)[1893.]],
    image("img/medR.png", width: 7.6mm))
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, text(size: small-size)[Printing permitted by the Kiev Committee of Spiritual Censorship. \ Kiev, 14~January 1893.])
  #align(right, text(size: small-size)[Censor, Archpriest _M.~Bogdanov_.#h(8mm)])
]
#pagebreak(to: "odd")

#nohead
#[
  #set par(first-line-indent: 0pt)
  #set text(hyphenate: false)
  #v(5mm)
  #align(center, text(size: 15pt, tracking: 0.08em)[CONTENTS.])
  #v(3mm)
  #align(right, text(size: 7pt, tracking: 0.05em)[PAGE])
  // the page numbers are those of the print, which stand in the margin of the translation
  #let row(n, body, p, ind: 0mm) = block(above: 9pt, below: 9pt, grid(columns: (9.5mm + ind, 1fr, 9mm), align: (left, left, right + bottom),
    if n != none [§~#n.], par(hanging-indent: 4.5mm, justify: false, [#body#if p != none [ #box(width: 1fr, repeat(gap: 4pt)[.])]]), if p != none [#p]))
  #set text(size: 10.2pt)
  #set par(leading: lead(10.2pt, 13.2pt))
  #row(1)[Preliminary information][1]
  #row(2)[The application of the theory of the Byzantine eight tones to Greek chant in Russia][13]
  #row(3)[The parts of the tone melodies of Greek chant. The make-up of the melodic lines and periods][21]
  #row(4, [The properties of the melodic movement in Greek chant:], none)
  #row(none, ind: 4mm)[I.~The particular forms of melodic movement][31]
  #row(none, ind: 4mm)[II.~The ways of modifying the melodies in Greek chant: 1)~the extension or shortening of the melodies, 2)~the varying of the melodic lines][34]
  #row(none, ind: 4mm)[III.~Melodic ornaments][53]
  #row(5)[The distribution of the melodic lines and variants of Greek chant: 1)~by the forms of the chant, 2)~by the eight tones, 3)~by the kinds of hymns, 4)~by the place in the hymns and periods][58]
  #row(6)[The rhythmic properties of Greek chant][74]
  #row(7)[Practical exercises in the study of Greek chant][86]
  #row(8)[A comparison of Meletius's translation with genuine Greek singing\; its merits and defects. The general character of Greek chant in Russia][95]
  #row(none)[Conclusion][114]
  #v(6mm)
  #align(center, line(length: 16mm, stroke: 1pt))
]
#pagebreak(to: "odd")
#nohead
#[
  #set par(first-line-indent: 0pt, spacing: 8.6pt, leading: lead(9pt, 11.7pt))
  #set text(size: 9pt)
  #v(-4mm)
  #align(center, text(font: condensed, weight: "medium", size: 11pt)[Note on this translation])
  #v(2mm)
  This is the third part of Voznesensky's _Eight-Tone Chants_. The first, on Kievan chant, came out in 1888, and the second, on Bulgarian chant, in 1891. It treats the "Greek" chant which singers from the Christian East, the hierodeacon Meletius above all, taught in Moscow in the third quarter of the 17th century: how it came to Russia, how its melodies are built, how it was simplified in the use of the choirs, and how far it keeps to the singing of the Greeks. What is said there of Byzantine and ancient Greek music, and of the Western church, is the author's own view and that of his time, and is given as it stands.

  _Terms_ are those of the first two parts. #ru[_Роспѣвъ_] is "chant" (Znamenny, Kievan, Bulgarian, Greek), and #ru[_напѣвъ_], a particular way of singing a hymn or a tone within a chant, is kept as _napev_, plural _napevy_. A "line" (#ru[_строка_]) is a melodic line, the phrase to which one line of the text is sung\; its "rise" and "fall" (#ru[_повышеніе, пониженіе_]) are here the two halves of a melodic period. "Dominant" is the note on which a line chiefly dwells (#ru[_господствующій звукъ_]), not the fifth degree of a scale. The "marks" of a tone (#ru[_примѣты_]) are its dominant and final notes. "Common singing" (#ru[_обычное пѣніе_]) is what the choirs sang by custom, mostly without notes.

  _Layout._ It follows the print of 1893\; the numbers in the outer margin and in the table of contents are its pages. Voznesensky's own notes have his marks, #super[1]) and #super[2]), beginning again on each page\; the notes lettered a, b, c are the translation's, and so is everything in square brackets.

  _Music._ The staves are traced from the print, with its words under the notes\; only the headings and captions have been replaced by English ones. A black note is a quarter, a white one a half. The two thick strokes at the beginning are the C clef: _do_ is on the line between them. The author several times refers to a musical supplement\; the copy translated has none.

  _Quotations_ keep the original too, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note. Hymns are named by their first words in the original, with the English at the first mention\; the words under a group of staves are translated in a lettered note.

  _Corrections._ The list of errata at the end of the print has been worked into the text, and into the music of p.~47. Other small misprints are corrected silently\; where a correction touches the sense, a note says so.
]
#pagebreak(to: "odd")
