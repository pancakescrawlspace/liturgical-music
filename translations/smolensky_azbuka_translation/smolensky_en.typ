// English translation of «Азбука знаменнаго пѣнія (Извѣщеніе о согласнѣйшихъ помѣтахъ) старца Александра Мезенца (1668-го
// года). Издалъ съ объясненіями и примѣчаніями Ст. Смоленскій», Kazan 1888 (public domain), made from the print
// (https://azbyka.ru/otechnik/Pravoslavnoe_Bogosluzhenie/azbuka-znamennogo-penija-startsa-aleksandra-mezentsa/).
// Build, in this directory:
//   typst compile --font-path fonts --font-path ../metallov_osmoglasie_translation/fonts --font-path ../metallov_translation/fonts smolensky_en.typ

#import "common.typ": *
#show: edition
#set document(title: "Azbuka of Znamenny Singing by the Elder Alexander Mezenets (ed. S. V. Smolensky, 1888) — English translation")

#nohead
#{
  set align(center)
  set par(first-line-indent: 0pt, justify: false)
  v(12mm)
  text(font: sans, weight: "bold", size: 31pt, tracking: .16em)[AZBUKA]
  v(7mm)
  scale(x: 62%, reflow: true, text(size: 27pt, tracking: .22em)[OF ZNAMENNY SINGING])
  v(6mm)
  [(#sl(size: 15pt)[И҆звѣще́нїе ѡ҆ согласнѣ́йшиⷯ помѣ́таⷯ]: \ "Information on the most concordant marks")]
  v(7mm)
  text(size: 13pt, tracking: .2em)[by the elder]
  v(4mm)
  text(size: 18pt, tracking: .14em)[ALEXANDER MEZENETS.]
  v(5mm)
  text(size: 11pt, tracking: .18em)[(of the year 1668).]
  v(8mm)
  text(size: 9.6pt)[EDITED WITH EXPLANATIONS AND NOTES BY]
  v(4mm)
  scale(x: 80%, reflow: true, text(size: 16pt, weight: "bold", tracking: .12em)[ST. SMOLENSKY.])
  v(14mm)
  rule(45mm)
  v(14mm)
  text(size: 12pt, weight: "bold", tracking: .25em)[KAZAN.]
  linebreak()
  text(size: 9.6pt)[Printing House of the Imperial University \ and typo-lithography of N. Danilov. \ ]
  text(weight: "bold", tracking: .25em)[1888.]
}
#pagebreak()
// the back of the title page, the dedication
#nohead
#{
  set par(first-line-indent: (amount: 8mm, all: true))
  v(8mm)
  align(center, text(size: 9.6pt)[\[On a leaf before the title page:\]])
  v(2mm)
  [The publisher considers it his duty to explain that, to his extreme chagrin, he has been compelled to set a rather high price on this book. Of all the 18 half-sheets of this edition, apart from the unforeseen and extraordinary difficulties of printing and lithography, only two half-sheets were printed at one impression; all the rest were put through the press three times; this circumstance, and the difficulty of reproducing the large tables of facsimiles from the manuscripts, have far exceeded the expense that was foreseen for the edition.

  May the kind readers excuse also the second pagination after the 96th page. This irregularity of the edition came about because the publisher was compelled to print the middle of this book after its end had been printed.]
  v(64mm)
  text(size: 9.6pt)[From the St~Petersburg Committee of Ecclesiastical Censorship: permitted to be printed. St~Petersburg, 17~January 1886. No.~49.]
  v(2mm)
  align(right, pad(right: 8mm, text(size: 9.6pt)[Censor, Archimandrite _Tikhon_.]))
}
#pagebreak()
#nohead
#{
  set par(first-line-indent: 0pt, justify: false)
  v(26mm)
  pad(left: 69mm, text(size: 13pt, tracking: .12em)[DEDICATED])
  v(20mm)
  align(center, pad(right: 14mm, scale(x: 66%, reflow: true, text(size: 23pt)[TO SERGEI ALEXANDROVICH RACHINSKY#tr-fn[S.~A.~Rachinsky (1833–1902), botanist, professor at Moscow University, and founder of the village school of Tatevo, where he taught church singing.]])))
  v(62mm)
  pad(left: 48mm, text(size: 13pt)[as a token of perfect respect \ and sincere devotion.])
}
#include "primer.typ"
#include "preface.typ"
#include "notes1.typ"
#include "notes2.typ"
#include "notes3.typ"

#include "notes4.typ"
#include "notes5.typ"
#include "table1.typ"
#include "table2.typ"
#include "table3.typ"
#include "table4.typ"
#include "table5.typ"
#include "table6.typ"
#include "table7.typ"
#include "table8.typ"
#include "table9.typ"
#include "table10.typ"
#include "table11.typ"
#include "table12.typ"
#include "table13.typ"
#include "table14.typ"
#include "note.typ"
