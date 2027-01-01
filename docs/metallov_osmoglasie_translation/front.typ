#import "common.typ": *

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0pt)
  #set text(font: modern, hyphenate: false, number-type: "lining")
  #set align(center)
  #v(-5mm)
  #align(right, box(inset: (right: 3mm), align(center, stack(spacing: 2mm, text(size: 17pt, style: "italic", tracking: 0.05em)[Fr.~V.~Metallov.], line(length: 68mm, stroke: 0.9pt)))))
  #v(15mm)
  #scale(x: 92%, reflow: true, text(size: 23pt, tracking: 0.09em)[THE EIGHT TONES])
  #v(4mm)
  #text(size: 11pt, tracking: 0.12em)[OF]
  #v(5mm)
  #scale(x: 58%, reflow: true, text(size: 35pt, weight: "bold", tracking: 0.07em)[ZNAMENNY CHANT.])
  #v(6mm)
  #line(length: 11mm, stroke: 0.4pt)
  #v(5.5mm)
  #scale(x: 66%, reflow: true, block(width: 98mm / 0.66, { set par(leading: 0.55em); text(size: 16.5pt, weight: "bold", tracking: 0.02em)[An attempt at a guide to the study of the eight tones \ of Znamenny chant by the popevki of the tones.] }))
  #v(6mm)
  #line(length: 11mm, stroke: 0.4pt)
  #v(6mm)
  #block(width: 98mm, { set par(justify: true, leading: 0.48em); set text(size: 8pt); set align(left)
    [By the decision of the Educational Committee, confirmed by the Chief Procurator of the Most Holy Synod on 21 January 1899, the work is approved for use in the theological seminaries as a teaching aid, and by the ruling of the Most Holy Synod of 29 January – 7 February 1899, No.~352, it is awarded the prize of the Most Reverend Macarius, Metropolitan of Moscow.] })
  #v(8mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(6mm)
  #grid(columns: 3, align: horizon, line(length: 17mm, stroke: 0.4pt), pic("title-orn", 135), line(length: 17mm, stroke: 0.4pt))
  #v(1fr)
  #text(size: 8.4pt, weight: "bold", tracking: 0.4em)[MOSCOW.]
  #v(1.6mm)
  #text(size: 6.8pt, tracking: 0.12em)[Synodal Printing House.]
  #v(1.6mm)
  #text(size: 9pt)[1899.]
  #v(2mm)
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(size: 9.6pt)
  #v(48mm)
  Printing is permitted by the Moscow Committee of Ecclesiastical Censorship. Moscow, the 3rd day of May 1899.
  #v(1mm)
  #align(right)[Censor, Archpriest #it[Alexander Smirnov].#h(8mm)]
]
#pagebreak()

#nohead
#[
  #set text(size: 9.1pt)
  #set par(leading: lead(9.1pt, 11pt), spacing: lead(9.1pt, 11pt))
  #place(hide(heading(level: 1, outlined: true)[Note on this translation]))
  #align(center, text(font: modern, weight: "bold", size: 11pt)[Note on this translation])
  #v(3mm)
  Fr.~Vasily Metallov (1862–1926), the author of the _Outline of the History of Orthodox Church Singing in Russia_, wrote this book for the first class of the theological seminaries. Its thought is simple: a tone of Znamenny chant is known by its popevki, the short melodic figures out of which its hymns are put together, and whoever has these in the ear knows the tone. The text goes through them tone by tone, and says where in a hymn each has its place and how it changes there; two hymns are then taken apart into their popevki; and the tables give the music, over five hundred numbers in all, with the fity after them. Tables and text are meant to be used together, and sung.

  _Its age._ In §§~1–3 Metallov writes against those who explained the Russian tones by the modes of ancient Greek theory. What he says there of the Greek tones, and of the way they came to Russia, is that of his time. The popevki themselves he took from the chant books, chiefly of the 17th century.

  _Terms._ #ru[_Роспѣвъ_] is "chant"; #ru[_напѣвъ_], the particular way in which a hymn or tone is sung, is kept as _napev_, plural _napevy_. _Popevka_ and _fita_ (plural _popevki, fity_) are kept too, and so are the names of the popevki, of which many are old words whose sense is no longer sure; where the sense is fairly clear, it is given in square brackets at the first place. Only the plain words in the names are translated: small, lesser, middle, great, grand (#ru[великій]), full, lower, high, bright, dark, closed, final, last; and "with a stroke" (#ru[съ ударкой]), "a sway" (#ru[съ качкой]), "a break" (#ru[съ ломкой]), "a shake" (#ru[съ тряскою]), "a support" (#ru[съ поддержкой]).

  _The tables._ The staves are taken from the print. The sign at the beginning is the C clef: #it[do] is on the middle line. Over each staff stand the name as it is printed, with its abbreviations, and under it the English. A Roman figure in the index is the tone, an Arabic one the number of the popevka in the list and the table of that tone; in the PDF a click on the number leads to the music.

  _Layout._ It follows the print, and the numbers in the outer margin are its pages. The tables take more pages here than there, since the English needs a line of its own. Metallov's own notes have his marks, \*), \*\*), beginning again on each page; the notes lettered a, b, c are the translation's, and so is everything in square brackets.

  _Quotations_ keep the original too, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note or above its English.

  _Corrections._ The lists, the tables and the index have been set against each other. Small misprints are corrected silently; where a name or a number differs from one place to another, a note says so. The copy reproduced has some corrections by an unknown hand, in the names and in the music; these are left, and a note points them out.
]
#pagebreak()
#nohead
#pagebreak()

#counter(page).update(1)
#nohead
#[
  #set text(font: modern, size: 10.6pt, number-type: "lining")
  #set par(leading: 12.4pt - 0.7 * 10.6pt, spacing: 12.4pt - 0.7 * 10.6pt)
  #place(hide(heading(level: 1, outlined: true)[Introduction]))
  #v(-8mm)
  #align(center, pic("head-intro", 1300))
  #v(12mm)
  #align(center, text(size: 15.5pt, tracking: 0.2em)[INTRODUCTION.])
  #v(4mm)
  #align(center, line(length: 12mm, stroke: 0.4pt))
  #v(4mm)
  #pg("I")The book here offered has for its aim to give a guide to the study of the eight tones of Znamenny chant by the popevki#tr-fn[_Popevka_ (#ru[попѣвка], plural _popevki_), from #ru[пѣть], "to sing": a short melodic figure with a name of its own, of which the melodies of a tone are put together.] of its tones, and in this sense to satisfy the requirements of the programme of the first class of the theological seminaries. Another aim of it is to serve as a preparation for the study of the kryuk writing, with a view to the _Azbuka of Kryuk Singing_ compiled by the author,#n[#ru[«Азбука крюкового пѣнія. Опытъ систематическаго руководства къ чтенію безлинейной семіографіи пѣснопѣній знаменнаго роспѣва, періода киноварныхъ помѣтъ»] [_The Azbuka of Kryuk Singing: An Attempt at a Systematic Guide to the Reading of the Staffless Semeiography of the Hymns of Znamenny Chant, of the Period of the Cinnabar Marks_]. Moscow 1899.] since with such a course of the work the study of the kryuki is made twice as easy, and the student comes to see consciously the close, unbroken bond that exists between the napevy in notes and those in kryuki; and there is made clear, too, the very structure, rhythmic and melodic, and also, from the side of form, artistic, of the old Znamenny chant, which is for the Orthodox Russian Church a priceless treasure. The foundation of the present work has been chiefly the kryuk manuscripts, the azbuki and the collections of popevki of the time of the reign of Alexei Mikhailovich and of #pg("II")Feodor Alexeevich, and even of the time of the reign of Mikhail Feodorovich,#tr-fn[Tsars of Russia: Mikhail Feodorovich reigned from 1613 to 1645, Alexei Mikhailovich to 1676, Feodor Alexeevich to 1682.] and then the notated liturgical books, chiefly the Oktoikh and the Irmologion, of the Synodal edition, as the more ancient books by the time of their final compilation in kryuki, in comparison with the Triodia and the Prazdniki, which were finally worked out in kryuki only in the 16th century, in the reign of Ivan Vasilievich the Terrible.#n[See #ru[«Очеркъ исторіи православнаго церковнаго пѣнія въ Россіи»] [_Outline of the History of Orthodox Church Singing in Russia_], 2nd ed., Moscow 1896, p.~43 and note, and p.~59.]

  #v(1fr)
  #align(center, pic("tail-intro", 320))
  #v(1fr)
]
#pagebreak(to: "odd")
