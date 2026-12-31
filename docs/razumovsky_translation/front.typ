#import "common.typ": *

// title page, set after the print's
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt, leading: 0.5em)
  #set text(hyphenate: false)
  #set align(center)
  #v(2mm)
  #scale(x: 50%, reflow: true, text(size: 54pt, weight: "bold", tracking: 0.03em)[CHURCH SINGING])
  #v(8mm)
  #scale(x: 72%, reflow: true, text(size: 25pt, tracking: 0.05em)[IN RUSSIA.])
  #v(10mm)
  #text(font: condensed, weight: "bold", size: 9.4pt, tracking: 0.03em)[(AN ESSAY IN HISTORICAL AND TECHNICAL EXPOSITION.)]
  #v(8mm)
  #image("img/wave.png", width: 15.5mm)
  #v(10mm)
  #block(width: 98mm, text(size: 6.8pt, tracking: 0.07em)[#set par(leading: 0.75em)
    FROM THE LESSONS GIVEN AT THE CONSERVATORY OF THE MOSCOW MUSICAL SOCIETY BY A PROFESSOR OF THE CONSERVATORY AND MEMBER OF THE MUSICAL SOCIETY OF CONSTANTINOPLE,])
  #v(9mm)
  #text(size: 15pt, style: "italic")[Dim. Razumovsky.]
  #v(15mm)
  #image("img/orn.png", width: 28mm)
  #v(7mm)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
  #v(1fr)
  #text(size: 11pt, tracking: 0.1em)[MOSCOW.]
  #v(2mm)
  #text(size: 6.4pt, tracking: 0.04em)[PRINTING HOUSE OF T. RIS, NEAR THE MYASNITSKY GATE, HOUSE OF VOEIKOV.]
  #v(2mm)
  #text(size: 9pt, weight: "bold")[1867.]
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt)
  #set text(size: small-size)
  #set par(leading: lead(small-size, small-pitch))
  #v(28mm)
  #h(6mm)Approved by the Council of Professors of the Conservatory of the Russian Musical Society in Moscow, and adopted as the textbook for the chair of the history of the liturgical singing of the Orthodox Graeco-Russian Church in the classes of the same Conservatory. 8~April 1867.
  #align(right)[Director _N.~Rubinstein._#h(8mm)]
  #v(24mm)
  #align(center)[PRINTING IS PERMITTED]
  #v(1mm)
  on condition that after printing, before issue from the press, the lawful number of copies be presented to the Censorship Committee. 18~March 1867. Moscow Theological Academy.
  #align(right)[Censor, Archimandrite _Mikhail._#h(8mm)]
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #set align(center)
  #v(16mm)
  #text(size: 11.5pt, tracking: 0.05em)[TO THE RUSSIAN]
  #v(5mm)
  #text(size: 15pt, tracking: 0.08em)[MUSICAL SOCIETY]
  #v(5mm)
  #text(size: 10pt, weight: "bold", tracking: 0.05em)[IN MOSCOW,]
  #v(5mm)
  which opened the first chair of the history of Russian \ church singing at the Moscow Conservatory,
  #v(14mm)
  #text(size: 7.6pt, tracking: 0.1em)[THIS WORK IS DEDICATED BY]
  #v(12mm)
  #align(right)[#text(size: 7pt, tracking: 0.08em)[PROF. OF THE CONSERVATORY]#h(16mm) \ #v(5mm) #text(size: 12pt, style: "italic")[Dimitry Razumovsky.]#h(6mm)]
]
#pagebreak()

#nohead
#[
  #set text(size: 12pt)
  #set par(leading: lead(12pt, 15.6pt), spacing: lead(12pt, 15.6pt))
  #v(16mm)
  #align(center, scale(x: 80%, reflow: true, text(size: 12.5pt, weight: "bold", tracking: 0.1em)[IN PLACE OF A PREFACE.]))
  #v(2mm)
  #align(center, line(length: 8mm, stroke: 0.4pt))
  #v(4mm)
  #pg[I]The present edition has a purely pedagogical aim. In September of last year the Russian Musical Society opened a Conservatory in Moscow, and with it the first chair of church singing in Russia. The novelty of the subject, and the lack of works that could serve as a textbook or a guide to a first acquaintance with church singing, could not but cause difficulty to the students of the Conservatory.

  The present edition enables the students to follow the lectures on the history of Russian church singing with greater ease, and to enter with more success into the very details, which sometimes explain much in the essence of the matter itself.

  Thus one must not expect from _Church Singing in Russia_ 1)~final judgements on church singing, or 2)~many details of its history.

  To explain the many peculiarities of the notations of Russian church singing, a good number of examples had to be given. These examples are taken partly from the books in staff notation #pg[II]published by the Holy Synod, partly from staffless notated manuscripts kept in many Russian libraries. Among them are many specimens from manuscripts in the Imperial Public Library: these specimens were communicated by His Excellency V.~V.~Stasov, who handed over to me all the materials he had collected for the history of Russian church singing. N.~M.~Potulov set the melody of the examples for voices in the perfect triad. I count it my duty to express to them my gratitude for their ardent love for a new subject, and their sympathy with it, when its scholarly treatment is only beginning in Russia.

  Prince V.~F.~Odoevsky,#tr-fn[Vladimir Fyodorovich Odoevsky (1804–1869), writer, music critic and collector of old singing manuscripts. His remarks stand in the notes, signed with his name.] so well known for his works on music and his lively part in church singing, graciously took upon himself the labour of reading the present work in manuscript, and made some remarks. These remarks are preserved here without any change, out of respect for the Prince's observations over many years on the character of Russian singing in general and of church singing in particular.

  #v(3mm)
  #set text(size: small-size)
  #set par(first-line-indent: 0pt)
  #h(10mm)Moscow. \ #h(6mm)16 March 1867.
]
