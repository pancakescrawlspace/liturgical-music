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
#pagebreak()

#nohead
#[
  #set text(size: 9.2pt)
  #set par(leading: lead(9.2pt, 10.9pt), spacing: lead(9.2pt, 10.9pt))
  #v(-6mm)
  #align(center, text(font: condensed, weight: "medium", size: 11pt)[Note on this translation])
  #v(1.5mm)
  Archpriest Dimitry Vasilievich Razumovsky (1818–1889) came of a family of clergy in the province of Tula. He studied at the Kiev Theological Academy, taught physics, mathematics and Hebrew at the Bethany Seminary, and served in Moscow from 1850 to the end of his life. In 1866 the Moscow Conservatory opened the first chair of the history of church singing in Russia, and gave it to him. _Church Singing in Russia_ grew out of his lessons there, and came out in three issues: pp.~1–136 in 1867, pp.~137–258 in 1868, and the contents and appendices in 1869. It was the first full history of the subject, and those who wrote after him, Voznesensky, Metallov and others, build on it.

  _Its age._ The book is more than a century and a half old, and much has been learned since, above all about its earliest chapters. The eight tones are not the work of one man, St~John of Damascus; Byzantine chant did not come straight out of the ancient Greek modes; and the staffless notation of the oldest Russian manuscripts is a Byzantine one, of which Razumovsky could read far less than is read now. The notes do not argue such points.

  _Layout._ It follows the print. The numbers in the outer margin give its pages, and the print's own detailed contents, at the end of the book, refer to them. Notes marked #super[(1)], #super[(2)] are Razumovsky's, or Prince Odoevsky's, which are signed; those lettered a, b, c are the translation's, and so is everything in square brackets.

  _Terms._ #ru[_Роспѣвъ_] is "chant" (Znamenny, Kievan, Greek); #ru[_напѣвъ_], the particular way in which a hymn or tone is sung, or the way of a place, is kept as _napev_, plural _napevy_. "Staffless" (#ru[_безлинейный_]) notation is that of the neumes, "linear" (#ru[_линейный_]) that of the staff; "notated" is said of both. The names of the neumes, and words such as _znamya, pomety, popevka, kokizy_, are kept and explained where they first come.

  _Quotations_ keep the original too, in the spelling of the print: a short one follows the English in parentheses, a longer one stands in a lettered note or above its English. Hymns are named by their first words in the original. Psalms are numbered as in the Slavonic Bible. In Greek quotations the accents, which the print mostly leaves out, are supplied.

  _Music._ The staves and neumes are taken from the print, with their Russian text; only the headings and captions are in English. The colours, red and black, are those of the print. In the tables of the tones F (final) and D (dominant) stand for the #ru[К] and #ru[Г] of the print.

  _The appendices_ (pp.~267–368) come from another scan, as the first lacks them. Specks have been cleaned away, and faded staff lines drawn again where a trace of them is left. The Russian name of each sign stands with the English.

  _Corrections._ Where a broken letter or figure could not be made out with certainty, a note says so. Small misprints are corrected silently, mistakes of fact in a note.
]
#pagebreak()

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  #set text(size: 9.6pt, hyphenate: false)
  #v(2mm)
  #align(center, text(font: condensed, weight: "medium", size: 11pt)[Contents])
  #v(2mm)
  #context for h in query(heading.where(outlined: true)) {
    let where = h.location()
    // the folios begin with the first chapter
    let start = query(<text-start>).first().location().page()
    let page = if where.page() < start { [] } else if where.page() == start { [1] } else [#counter(page).at(where).first()]
    if h.level == 1 {
      block(above: 11pt, below: 6pt, width: 100%, link(where, grid(columns: (1fr, 9mm), align: (left, right + bottom), text(weight: "bold", h.body), page)))
    } else if h.level == 2 {
      block(above: 5pt, below: 0pt, width: 100%, inset: (left: 5mm), link(where, grid(columns: (1fr, 9mm), align: (left, right + bottom), par(hanging-indent: 6mm, h.body), page)))
    }
  }
]
#pagebreak(to: "odd")
