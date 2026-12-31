#import "common.typ": *

// The tables of signs and the irmos: unnumbered pages, which the print has inside the covers of its
// first two issues (scan pp. 2, 152, 155, 280)
#let sign(name, orig, img, high) = {
  box[#name (#ru[#orig])]; h(3mm); box(width: 1fr, repeat(gap: 3.2mm)[.]); box(width: 13mm, align(center, zn(img, high, drop: 22%))); parbreak()
}
#let signpage(title, body, top: 0mm, spacing: 4.6mm) = [
  #pagebreak(weak: true)
  #nohead
  #set par(first-line-indent: 0pt, justify: false, spacing: spacing)
  #v(top)
  #align(center, block(width: 92mm, title))
  #v(5mm)
  #body
]
#let stitle(body) = text(weight: "bold", size: 11pt, hyphenate: false, body)

#signpage(top: 4mm, spacing: 3.4mm)[#stitle[Staffless signs of Znamenny chant.#tr-fn[#ru[Безлинейные знаки знаменнаго роспѣва.] This table, in the print two pages inside the covers of the first issue, and the irmos and the table after it, inside those of the second, are the only specimens of this kind in the scan used here, which lacks the appendices (see the list at the end). The English glosses are the translation's.]]][
  #sign([Stopitsa, "little foot"], "Стопица", "zt1", 210)
  #sign([Chelyustka, "little jaw"], "Челюстка", "zt2", 210)
  #sign([Perevodka, "carrying over"], "Переводка", "zt3", 196)
  #sign([Chashka malaya, "small cup"], "Чашка малая", "zt4", 90)
  #sign([Chashka polnaya, "full cup"], "Чашка полная", "zt5", 99)
  #sign([Khamilo], "Хамило", "zt6", 128)
  #sign([Derbitsa], "Дербица", "zt7", 197)
  #sign([Palka, "stick"], "Палка", "zt8", 156)
  #sign([Slozhitie, "putting together"], "Сложитіе", "zt9", 67)
]

#signpage(top: 4mm, spacing: 3.4mm)[#stitle[Staffless signs of Znamenny chant.]][
  #sign([Kryuk prostoy, "simple hook"], "Крюкъ простой", "zt10", 200)
  #sign([Kryuk mrachny, "dark hook"], "Крюкъ мрачный", "zt11", 192)
  #sign([Kryuk svetly, "bright hook"], "Крюкъ свѣтлый", "zt12", 193)
  #sign([Kryuk tresvetly, "thrice-bright"], "Крюкъ тресвѣтлый", "zt13", 197)
  #sign([Dva v chelnu, "two in a boat"], "Два въ челну", "zt14", 203)
  #sign([Kryuk klyuchevoy, "key hook"], "Крюкъ ключевой", "zt15", 190)
  #sign([Pauk, "spider"], "Паукъ", "zt16", 159)
  #sign([Paraklit], "Параклитъ", "zt17", 215)
  #sign([Skameitsa, "little bench"], "Скамейца", "zt18", 156)
]

#signpage[#stitle[Of Znamenny chant, 1st tone. #linebreak() Irmos of the Nativity of Christ.#tr-fn[#ru[Христосъ раждается, славите: Христосъ съ небесъ, срящите: Христосъ на земли, возноситеся. Пойте Господеви вся земля, и веселіемъ воспойте людіе, яко прославися], "Christ is born, give glory; Christ comes from heaven, go to meet Him; Christ is on earth, be lifted up. Sing unto the Lord, all the earth, and in gladness sing His praise, O ye people, for He is glorified": the irmos of the first ode of the canon of St~Cosmas.]]][
  #mus("irm", 2574, gap: 0pt, width: 77mm, mid: true)
  #v(3.5mm)
  #align(center, text(size: small-size)[Taken from a Collection with staffless notes, 17th c., 4°, of the Library of Count A.~S.~Uvarov, no.~741 (Tsarsky, no.~692).])
]

#signpage(top: 4mm, spacing: 5mm)[#stitle[The staffless signs now used by the Church of Constantinople.#tr-fn[#ru[Безлинейные знаки, нынѣ употребляемые Константинопольскою церковію]: signs of the reformed Greek notation of 1814.]]][
  #sign("Ison", "Исонъ", "cs1", 56)
  #sign("Oligon", "Олигонъ", "cs2", 30)
  #sign("Petaste", "Петасти", "cs3", 52)
  #sign("Kentemata", "Кентимата", "cs4", 46)
  #sign("Kentema", "Кентима", "cs5", 46)
  #sign("Apostrophos", "Апострофъ", "cs6", 55)
  #sign("Elaphron", "Елафронъ", "cs7", 52)
  #sign("Klasma", "Класма", "cs8", 36)
  #sign("Gorgon", "Горгонъ", "cs9", 54)
  #sign("Argon", "Аргонъ", "cs10", 54)
  #sign("Psephiston", "Псифистонъ", "cs11", 50)
]

#pagebreak(weak: true)
#nohead
#[
  #set par(first-line-indent: 0pt, leading: lead(small-size, small-pitch), spacing: lead(small-size, small-pitch))
  #set text(size: small-size)
  #show link: it => it
  #let D(num, first: false, title) = block(width: 100%, above: if first { 0pt } else { 6mm }, below: 4mm, sticky: true, align(center, { set par(justify: false); set text(hyphenate: false); text(size: 12.5pt)[DIVISION #num.]; v(2.4mm); text(size: 10.4pt, weight: "bold", tracking: 0.02em, title) }))
  #let C(num, body) = { block(width: 100%, above: 3.5mm, below: 1.7mm, sticky: true, align(center, text(tracking: 0.16em)[CHAPTER #num.])); par(hanging-indent: 8mm, body) }
  #v(16mm)
  #hide(place(heading(level: 1, outlined: true)[Contents of the print]))
  #align(center, text(font: condensed, weight: "bold", size: 15pt, tracking: 0.25em)[CONTENTS.])
  #v(1mm)
  #align(center, line(length: 8mm, stroke: 0.5pt))
  #v(4mm)
  #D("I", first: true)[The liturgical singing of the ancient Christian Church.]
  #C("I")[*The technical construction of the liturgical singing of the Christian Church* (p.~#pr(1)). The importance of ancient Greek singing at the beginning of Christianity. The musical theory of the ancient Hellenes (p.~#pr(3)). — Tetrachords; the difference of the tetrachords: diatonic, chromatic and enharmonic tetrachords; the joining of tetrachords. — The pentachord (p.~#pr(5)). — The octachord; the antiphon. The lesser and greater perfect systems of the ancient Hellenes. The immutable system (p.~#pr(6)). The ancient Greek modes; their disposition on the immutable system (p.~#pr(7)). Traces of Greek folk singing in the liturgical singing of the ancient Christian Church. The musical genera and modes of the ancient Church (pp.~#pr(8)–11). Singing in the 4th–7th centuries of the Christian Church (p.~#pr(12)). A definite law of church singing. The Octoechos; the church tone (p.~#pr(13)). Ambrosian singing (p.~#pr(15)). The system of Gregorian singing (p.~#pr(17)). Melody. Rhythm (p.~#pr(19)).]
  #C("II")[*Semeiography in the ancient Christian Church* (p.~#pr(21)). Alphabetic semeiography; its use (p.~#pr(22)). Kryuk semeiography; its origin and use. Remarks on kryuk semeiography (p.~#pr(23)).]
  #C("III")[*The performance of liturgical singing in the ancient Christian Church* (p.~#pr(25)). The human voice; its physical perfection; the testimonies of the Fathers of the Church on this (p.~#pr(26)). The text for singing. The influence of vocal performance on the soul of the hearer (p.~#pr(27)). The universal oneness of soul of the ancient Christian Churches in the performance of liturgical singing; the performance of singing in the Roman Church (p.~#pr(28)). The performers of singing in the ancient Church. The people. Separate church singers. The choir; the difference of choirs (p.~#pr(29)). Performance in unison, antiphonal, symphonic (p.~#pr(31)). The church laws for liturgical singing (p.~#pr(34)).]
  #C("IV")[*St~John of Damascus as a church hymnographer* (p.~#pr(40)). A short biography of the Damascene. The labours of the Damascene in singing (p.~#pr(43)). The musical system of the Damascene (p.~#pr(47)). The pentachord; the theoretical construction of the tones; the upper and lower tones; the musically akin tones (pp.~#pr(45)–46). A practical guide to the use of the church tones (p.~#pr(48)). The Octoechos; its musical signs and contents (p.~#pr(49)). Were all the contents of the Octoechos set to notes by the Damascene? (p.~#pr(51)). The notion of the stichera _samoglasny_ and _podobny_. The difference of the hymns called podobny (pp.~#pr(52)–54).]
  #D("II", first: false)[On the melodic singing of the Orthodox Graeco-Russian Church.]
  #C("I")[*General history of liturgical singing in Russia* (p.~#pr(57)). The account of the chronicles of the beginning of singing in Russia. *The period of the old true speech* (p.~#pr(58)). The first notated books of the Russian Church; their musical signs. The kondakarian znamya; the stolp znamya (p.~#pr(59)). Schools of singing, private and public. The knowledge of church singing in Russia. The text of the first notated books (p.~#pr(62)). *The period of divided speech* (p.~#pr(64)). The origin and establishment of divided speech in Russia. The care for improvements in church singing (p.~#pr(66)). Two-voicedness and three-voicedness in singing. The ordinances of the Stoglav Council concerning church singing (p.~#pr(67)). The multiplying of schools of singing (p.~#pr(69)). The choir of the Tsar's singing clerks and under-clerks (p.~#pr(70)). The choir of the Patriarch's singing clerks and under-clerks (p.~#pr(71)). The singers of the Metropolitans, Archbishops and Bishops. The labours of the Russian singers. The Obikhod. The Trezvon (p.~#pr(73)). The demestvennoe znamya; the Kazan znamya (p.~#pr(74)). The ending of divided speech (pp.~#pr(74)–78). *The period of the new true speech.* The first commission for the correction of church singing (p.~#pr(78)). The second commission (p.~#pr(79)). The appearance of linear musical signs in the South Russian Church (p.~#pr(81)). The Kievan znamya. The introduction and final establishment of linear signs in Great Russia (p.~#pr(82)). The church, square, notes (p.~#pr(84)). The teaching of singing by the linear system (p.~#pr(87)). The multiplying of choirs of singers: their establishments. The character of the first linear manuscripts (p.~#pr(88)). The printing of the notated church books; their character (p.~#pr(89)). The supervision of the performance of liturgical singing (p.~#pr(90)). Church singing as a subject of teaching in the schools of the clergy (p.~#pr(91)). The class-book of notes: the Abridged Obikhod. The certificates of the schools of the clergy; the certificates of the Kapella for the right to teach the simple church napev. The difference between them. Singing as a subject of teaching in the elementary schools of the people. The Commission confirmed by the Sovereign. The rights of the clergy to teach singing in the schools of the people (pp.~#pr(92)–95).]
  #C("II")[*General properties of the liturgical singing of the Orthodox Graeco-Russian Church* (p.~#pr(96)). The account of the Book of Degrees on church singing in Russia. Angel-like singing; demestvenny singing. The properties of angel-like singing (p.~#pr(97)). The Octoechos. The inscription of the tones. The church use of the tones: simple, compound (p.~#pr(99)). The numerical system of the melodies of the tones, and that by musical kinship (p.~#pr(100)). Threefold sweet-singing (p.~#pr(102)). Melody: the musical systems of the melody (pp.~#pr(103)–104).]
  #C("III")[*The text of the notated books* (p.~#pr(105)). The relation of the text of the sacred hymns to their melody. The additions to the text in the notated books of the Greek Church: anagrammatismoi (p.~#pr(106)), kratemata (p.~#pr(107)), inserted words (p.~#pr(109)). The additions to the text in the notated books of the Great Russian Church: _khavua_, _nenena_ (p.~#pr(109)). The church performance of the popevki (p.~#pr(110)).]
  #C("IV")[*The Greek chant of the Orthodox Graeco-Russian Church* (p.~#pr(111)). The original epoch of Greek chant. The kondakaria: their melody; the churchliness of the kondakarian melody. The ending of kondakarian singing (p.~#pr(113)). The new epoch of Greek chant in Russia (p.~#pr(114)). Greek chant in the South-Western Church; the beginning and establishment of Greek chant in the Great Russian Church. The first linear manuscripts of Greek chant (p.~#pr(115)). The Octoechos of Greek chant. The technical construction of its tones (p.~#pr(118)).]
  #C("V")[*Znamenny chant, or the Graeco-Slavonic singing, of the Russian Church* (p.~#pr(121)). The notion of Znamenny chant. The Octoechos of this chant; the technical construction and difference of its tones (p.~#pr(127)). *The staffless semeiography of Znamenny chant* (p.~#pr(145)). The signs in ink: the constant znamena. The degree of the sound in the ink znamena: the priznaki. The variable znamena, the fity. The signs in cinnabar. The pomety of degree. The indicative pomety. *The history of Znamenny chant in Russia* (p.~#pr(153)). The first notated books of Znamenny chant. The character of the znamenny notes. Opinions on the origin of Znamenny chant. The hand of the znamenny notes in the epoch of divided speech. _The first group_ of the znamenny manuscripts of divided speech (p.~#pr(157)). _The second group_ of them. The first traces of the pedagogical activity of the Russian singers. _The third group_ of the manuscripts of divided speech. The pedagogy of Znamenny chant. _The fourth group_ of the znamenny manuscripts of divided speech. Additions to the semeiography of Znamenny chant. Shaidurov. The cinnabar pomety: _of degree, indicative, of the eight tones_ (p.~#pr(159)). A guide to the study of the staffless znamena. The changes in the melody of Znamenny chant: _little znamya, middle znamya, another znamya, another chant, another version, great znamya, great chant, the chant of the put_ (p.~#pr(164)). The church use of the new melodies. The kokizy. The lines of the razvod. The existence of divided speech in Znamenny chant today. The hand of the znamenny notes in the epoch of the new true speech. The labours of the second Commission over the staffless semeiography of Znamenny chant. The priznaki in ink (p.~#pr(168)). Aids to the study of the staffless semeiography of the last hand. The kryuk grammar of the monk Alexander Mezenets. The present use of the staffless semeiography of Znamenny chant. The relation of the znamenny manuscripts of the last hand to the like manuscripts of the old hand, and to the printed notated books of the Russian Church (p.~#pr(171)).]
  #C("VI")[*Slavonic singing in the Russian Church* (p.~#pr(174)). Serbian chant: historical remarks on it; its Octoechos. Bulgarian chant: historical remarks on it; its Octoechos; the technical construction of the tones in Bulgarian chant (p.~#pr(176)). Demestvenny singing: the notion of it (p.~#pr(179)). The history of demestvenny singing. The secondary importance of demestvenny singing in the Church. The introduction of _psalmy_. A general conclusion on demestvenny singing (p.~#pr(186)).]
  #C("VII")[*Russian singing* (p.~#pr(187)). The abundance of Russian chants. The incomplete Russian chants. *Kievan chant* (p.~#pr(190)). Its Octoechos; the technical make-up of its tones. *South Russian chant* (p.~#pr(191)). Its monument, _the Lvov Irmologion_. *The Simonov chant. The chant of the great Dormition Cathedral of Moscow* (p.~#pr(194)).]
  #C("VIII")[*The notated books of the liturgical singing of the Russian Church* (p.~#pr(196)). The Alphabet of the beginning of the teaching, in the C-fa-ut clef. Its contents: the fundamental row of sounds, the syllabic names of the sounds in the Alphabet, the solmization of the Alphabet, its clef. The Church Obikhod of notated singing: its contents. The Irmologion of notated singing: its contents. The Octoechos of notated singing: its contents. The Feasts of notated singing: their contents. The Abridged Obikhod of notated singing: its contents.]
  #D("III", first: false)[On part singing in the Russian Church.]
  #C("I")[*The beginning of part singing in Russia* (p.~#pr(207)). The part singing of the South-Western Church. The appearance of part singing in Great Russia. The calling of singers from Kiev: the consequences of the calling. Makarievsky; his compositions.]
  #C("II")[*Strochny staffless singing* (p.~#pr(213)). The strochny notated books. The performance of strochny singing in the temple. The harmonic make-up in the four-line and three-line manuscripts. The abolition of strochny singing.]
  #C("III")[*The first part singing in the Russian Church* (p.~#pr(219)). The first arrangements of the church melody. The score of the arrangements, its merits and defects. The first Russian composers. The care for the spread of part singing, and in general for the development of musical education in Russia.]
  #C("IV")[*The many-voiced singing of the Russian Church under the foreign Kapellmeisters* (p.~#pr(224)). The operatic and dramatic composers in Russia. Their influence on church music. Concertos; their performance. The indisputable merit of the foreign Kapellmeisters. The Russian composers: Berezovsky, Vedel. Their sacred musical compositions; the direction in their compositions.]
  #C("V")[*Part singing in the Russian Church in the time of Bortniansky* (p.~#pr(232)). The sacred musical compositions of Bortniansky, Davydov, Biardi, Heine, Markov, Makarov. Opinions on them. Arrangements: the difference of directions in the arrangements. The direction of Bortniansky. The direction of Turchaninov. A judgement on these directions. Ordinances that guard the integrity of musical compositions.]
  #C("VI")[*Part singing in the Russian Church after Bortniansky* (p.~#pr(239)). The sacred musical compositions of A.~F.~Lvov and of the hieromonk Victor. Other composers of the time. M.~I.~Glinka. The Court napev. The Cycle of simple church singing. The lithographed editions of the Kapella. The setting of the Court napev to notes. The training in the Court napev. The arrangements of the Kapella. The cares for the preservation of the integrity of the ancient church melodies.]
  #C("VII")[*The new attempts to set for voices the ancient melody of the Russian Church* (p.~#pr(253)). Historical remarks on the setting of the Gregorian melody for voices. The present direction among the classicists of musical art. The labours of N.~M.~Potulov.]
  #v(4mm)
  #align(center, line(length: 17mm, stroke: 0.5pt))
]

#pagebreak(weak: true)
#nohead
#[
  #set par(first-line-indent: 0pt, justify: false)
  #v(34mm)
  #align(center, text(size: 17pt, tracking: 0.22em)[APPENDICES:#tr-fn[#ru[Приложенія.] They made up the greater part of the third and last issue of the book (1869, pp.~259–368). The scan used for this translation ends with this list and has not the appendices themselves.]])
  #v(4mm)
  #align(center, image("img/wave.png", width: 12mm))
  #v(9mm)
  #let A(num, body) = grid(columns: (11mm, 1fr), column-gutter: 2.4mm, row-gutter: 0pt, align(right)[#num.], par(hanging-indent: 6mm, body))
  #set block(spacing: 4mm)
  #A("I")[The azbuka of the stolp, staffless, signs of Znamenny chant (p.~269).]
  #A("II")[The kokizy of Znamenny chant (p.~289).]
  #A("III")[The fitnik of Znamenny chant (p.~305).]
  #A("IV")[Specimens of singing from the staffless signs of Znamenny chant (pp.~322–323).]
  #A("V")[The azbuka of the demestvennoe znamya (p.~325).]
  #A("VI")[A specimen of singing from the staffless demestvenny signs (p.~365).]
]
