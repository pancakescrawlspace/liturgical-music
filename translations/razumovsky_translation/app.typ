#import "common.typ": *

// The six appendices (the third issue, 1869, pp. 267-368). The neumes and staves are crops of the print
// (400 dpi, black and red); its Russian names, captions and headings are cut out of them and set here in
// English at the same places. Each #plate is one page of the print. Coordinates are in pixels of the crop.

#let plate-u = state("plate-u", 0.0425mm)
// #plate(name, w, h, u, dx: …, at: n)[labels]: at = the page of the print, u = the size of a pixel, dx, dy = room left of the crop for the names, and above it
#let plate(name, w, h, u, dx: 0, dy: 0, at: none, body) = {
  plate-u.update(u)
  block(width: 100%, above: 0pt, below: 0pt, breakable: false, { if at != none { place(top + left, dy: 2pt, box(pg(at))) }; align(center, block(width: (w + dx) * u, height: h * u, {
    set align(left)
    set par(first-line-indent: 0pt, justify: false, leading: 0.45em, spacing: 0.45em)
    set text(size: small-size, hyphenate: false)
    place(top + left, dx: dx * u, dy: dy * u, image("img/" + name + ".png", width: w * u))
    body
  })) })
}
// a label whose left end (lt) or middle (ct) stands at x, its middle at the height y
#let lt(x, y, body) = context { let u = plate-u.get(); let b = box(body); place(top + left, dx: x * u, dy: y * u - measure(b).height / 2, b) }
#let ct(x, y, body) = context { let u = plate-u.get(); let b = box(body); let m = measure(b); place(top + left, dx: x * u - m.width / 2, dy: y * u - m.height / 2, b) }
#let grey = luma(85)
#let cinnabar = rgb(214, 38, 30)
#let red(c) = text(fill: cinnabar, c)
// Appendix I: the name of a sign, its first letter red as in the print; beneath it the print's own words, and the meaning
#let nm(y, mark, en, ru-name, gloss, note: none) = context {
  let u = plate-u.get()
  let b = block(width: 42.4mm, if ru-name != none {
    [#en]; note; linebreak()
    set text(size: 7.4pt)
    text(fill: grey, { ru(ru-name); if gloss != [] [, #gloss] })
  })
  let h = measure(b).height
  place(top + left, dy: y * u - h / 2, { place(top + left, dy: -0.05em, mark); place(top + left, dx: 3.4mm, b) })
}
// Appendix III: the name of a fita under its signs: on one line if there is room, or on two
#let fita(x, y, en, ru-name, gloss, note: none, max: 50mm) = context {
  let u = plate-u.get()
  let small = text(size: 7.4pt, fill: grey, { [(#ru(ru-name))]; if gloss != [] [, #gloss] })
  let one = box([#en#note #small])
  let b = if measure(one).width <= max { one } else { box(align(center, [#en#note \ #small])) }
  let first = measure(box(en)).height
  place(top + left, dx: calc.max(0mm, x * u - measure(b).width / 2), dy: y * u - first / 2, b)
}
// "и 1 кон.": the melody goes on with the first of the endings on p. 305
#let ending(x, y, n) = lt(x, y, block(width: 12mm, { set par(leading: 0.3em); text(size: 7.4pt)[and \ ending~#n] }))
#let ordinal(body) = text(size: 10.5pt, weight: "bold", body)
#let plate-head(body) = scale(x: 80%, reflow: true, text(size: 11pt, weight: "bold", hyphenate: false, body))
// neumes in the line of a note; h = their height in pixels
#let nz(name, h) = box(baseline: 38%, inset: (x: 1.5pt), image("img/" + name + ".png", height: h * 0.034mm))

// the title page of an appendix; what follows it
#let appendix(num, title, note, page: none, first: false) = { pagebreak(weak: true, to: "odd"); [#metadata(none)<nohead>]
  if page != none { pg(page) }
  if first { place(hide(heading(level: 1, outlined: true)[Appendices])) }
  v(52mm); place(hide(heading(level: 2, outlined: true, [Appendix #num. #title.])))
  align(center, { set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    text(size: 14pt, tracking: 0.04em)[APPENDIX #num.]; v(7mm); text(font: condensed, weight: "bold", size: 11.5pt, hyphenate: false, tracking: 0.02em, { upper(title); [.]; note }) }) }
// the heading of its first page of tables
#let first-head(num, title) = align(center, { set par(first-line-indent: 0pt, justify: false, leading: 0.55em); set text(hyphenate: false)
  v(2mm); [#num.]; v(4mm); block(above: 0pt, below: 0pt, text(weight: "bold", size: 11.4pt, title)); v(6mm) })

#appendix("I", page: 267, first: true)[The azbuka of the stolp, staffless, signs of Znamenny chant][#tr-fn[#ru[Азбука столповыхъ, безлинейныхъ, знаковъ знаменнаго роспѣва.] An _azbuka_ is an alphabet, and hence a primer. The names of the signs are given here in Latin letters, with the words of the print under them, abbreviated as they stand there; the literal meaning of a word, in quotation marks, is the translation's, and is given where the word first comes. A row without a name has none in the print.]]

#pagebreak()
#nohead
#[
  #set par(first-line-indent: 6mm)
  #v(44mm)
  #pg(268)_Note._ Each page of the _azbuka_ consists of _three_ divisions. In the _first_ (left) division is placed the _name_ of the staffless signs, given to them by the Russian singers. In the _second_ (middle) division is found the _drawing_, or _representation_, of the staffless signs of Znamenny chant. In the _third_ (right) division is shown the _meaning for singing_ of the staffless signs, in square notes. With this one must have in view the meaning of the square notes in the liturgical singing of the Orthodox Graeco-Russian Church. The relation of the square notes to the generally accepted musical signs is pointed out on pp.~#pr(85) and~#pr(86).

  #v(3mm)
  #block(inset: (left: 10mm), { set par(first-line-indent: 0pt); [\* signifies the _different znamena_ (#ru[_знамена различныя_]). \ + signifies the _znamena without marks_ (#ru[_знамена безпризначныя_]).] })
  #v(26mm)
  #set text(size: small-size)
  #set par(first-line-indent: 0pt, leading: lead(small-size, small-pitch))
  #align(center, text(size: body-size)[PRINTING IS PERMITTED])
  #v(1mm)
  on condition that after printing, before issue from the press, the lawful number of copies be presented to the Censorship Committee. 18~March 1867. Moscow Theological Academy.
  #align(right)[Censor, Archimandrite _Mikhail._#h(8mm)]
]

#pagebreak()
#first-head("I")[The azbuka of the stolp, staffless, signs \ of Znamenny chant.]
#plate("app269", 1286, 3213, 0.04250mm, dx: 1115, at: 269)[
  #nm(214, "", [#red[Z]apyataya], "Запятая", ["comma"], note: [])
  #nm(571, "", [#red[Z]apyataya with kryzh], "Запятая съ крыжемъ", ["comma with a cross"], note: [])
  #nm(932, "+", [#red[G]olubchik tikhy], "Голубчикъ тихій", ["quiet little dove"], note: [])
  #nm(1290, "+", [#red[G]olubchik borzy], "Голубчикъ борзый", ["quick little dove"], note: [])
  #nm(1649, "*", [#red[C]hashka malaya], "Чашка малая", ["small cup"], note: [])
  #nm(2008, "*", [#red[C]hashka with lomka], "Чашка съ ломкою", ["cup with a break"], note: [])
  #nm(2354, "*", [], none, [])
  #nm(2727, "*", [#red[C]hashka polnaya], "Чашка полная", ["full cup"], note: [])
  #nm(3086, "*", [#red[K]hamilo], "Хамило", [], note: [])
]
#pagebreak()
#plate("app270", 1315, 3844, 0.04250mm, dx: 1108, at: 270)[
  #nm(196, "", [#red[D]erbitsa], "Дербица", [], note: [])
  #nm(577, "", [#red[S]topitsa], "Стопица", ["little foot"], note: [])
  #nm(960, "", [#red[S]topitsa with otseka], "Стопица съ отсѣкою", [otseka: "cut-off"], note: [])
  #nm(1346, "", [#red[S]topitsa with ochko], "Стопица съ очкомъ", [ochko: "little eye"], note: [])
  #nm(1732, "*", [#red[C]helyustka], "Челюстка", ["little jaw"], note: [])
  #nm(2118, "+", [#red[P]erevodka], "Переводка", ["carrying over"], note: [])
  #nm(2894, "*", [#red[P]erevodka with lomka], "Переводка съ ломкою", [], note: [])
  #nm(3280, "*", [#red[P]alka], "Палка", ["stick"], note: [])
  #nm(3664, "", [#red[P]alka with podvertka], "Палка съ подверткою", [podvertka: "turn-under"], note: [])
]
#pagebreak()
#plate("app271", 1291, 3614, 0.04250mm, dx: 1113, at: 271)[
  #nm(159, "*", [#red[P]alka tikhaya], "Палка тихая", ["quiet stick"], note: [#n[Otherwise: _palka with zaderzhka_ (#ru[_палка съ задержкою_]).]])
  #nm(548, "*", [#red[P]alka vozdyornutaya], "Палка воздернутая", ["stick pulled up"], note: [])
  #nm(931, "*", [#red[S]lozhitiya malaya], "Сложитія малая", ["small putting-together"], note: [#n[Otherwise: _slozhitie prostoe_ (#ru[_сложитіе простое_], "simple").]])
  #nm(1297, "", [#red[S]lozhitie with zaderzhka], "Сложитіе съ задержкою", [zaderzhka: "holding-back"], note: [])
  #nm(1657, "*", [#red[S]lozhitiya malaya with chashka], "Сложитія малая съ чашкою", [], note: [])
  #nm(2023, "*", [#red[S]lozhitiya srednyaya with zapyataya], "Слож. средняя съ запятою", ["middle"], note: [])
  #nm(2517, "", [#red[S]lozhitiya with zapyataya and a quiet pometa], "Сл. съ зап. и тихою помѣтою", [], note: [])
  #nm(2862, "", [#red[S]lozhitiya with zapyataya and otseka], "Слож. съ запятою и отсѣкою", [], note: [])
  #nm(3315, "*", [#red[S]lozhitiya bolshaya with zapyataya and chashka], "Сложитія большая съ запятою и чашкою", ["great"], note: [])
]
#pagebreak()
#plate("app272", 1488, 3864, 0.03994mm, dx: 1116, at: 272)[
  #nm(562, "", [#red[S]tatya prostaya], "Статія простая", ["simple article"], note: [])
  #nm(897, "", [#red[S]tatya prostaya with zapyataya], "Стат. пр. съ запятою", [], note: [])
  #nm(1288, "", [#red[S]tatya prostaya with kryzh], "Ст. прост. съ крыжемъ", [], note: [])
  #nm(1730, "", [#red[S]tatya prostaya with podvertka], "Ст. пр. съ подверткою", [], note: [])
  #nm(2086, "*", [#red[S]tatya zakrytaya malaya], "Статія закрытая малая", ["small closed"], note: [])
  #nm(2496, "*", [#red[D]uda], "Дуда", ["pipe"], note: [])
  #nm(2900, "*", [#red[N]emka], "Нѣмка", [], note: [#tr-fn[The word set upright between the two forms of the sign, #ru[_или_], is "or".]])
  #nm(3281, "", [#red[S]tatya mrachnaya], "Статія мрачная", ["dark"], note: [])
  #nm(3659, "", [#red[S]tatya srednyaya zakrytaya], "Статія сред. закрытая", ["middle closed"], note: [])
]
#pagebreak()
#plate("app273", 1299, 3635, 0.04237mm, dx: 1111, at: 273)[
  #nm(134, "", [#red[S]tatya srednyaya zakrytaya with sorochya nozhka], "Ст. ср. закр. съ сор. ножкою", [sorochya nozhka: "magpie's foot"], note: [])
  #nm(548, "", [#red[K]rikella], "Крикелла", [], note: [#n[Otherwise: _fotiza_ (#ru[_фотиза_]).]])
  #nm(954, "", [#red[S]tatya svetlaya], "Статія свѣтлая", ["bright"], note: [])
  #nm(1302, "", [#red[S]tatya svetlaya with sorochya nozhka], "Ст. свѣтл. съ сороч. ножкою", [], note: [])
  #nm(1715, "", [#red[S]tatya svetlaya with sorochya nozhka and zevok], "Статія свѣтл. съ сорочьею ножкою и зѣвкомъ", [zevok: "yawn"], note: [])
  #nm(2122, "", [#red[S]tatya svetlaya with podvertka], "Стат. свѣтл. съ подверткою", [], note: [])
  #nm(2583, "", [#red[S]tatya svetlaya with oblachko], "Статія свѣтл. съ облачкомъ", [oblachko: "little cloud"], note: [])
  #nm(2962, "*", [#red[K]ulizma bolshaya], "Кулизма большая", ["great"], note: [#n[Otherwise: _kulizma polnaya_ (#ru[_кулизма полная_], "full").]])
  #nm(3374, "*", [#red[K]ulizma srednyaya], "Кулизма средняя", ["middle"], note: [])
]
#pagebreak()
#plate("app274", 1332, 3848, 0.04250mm, dx: 1095, at: 274)[
  #nm(130, "*", [#red[P]olkulizmy bolshaya], "Полкулизмы большая", ["great half-kulizma"], note: [])
  #nm(491, "*", [#red[P]olkulizmy malaya], "Полкулизмы малая", ["small"], note: [])
  #nm(854, "*", [#red[Z]meitsa with statya], "Зміица со статьею", ["little snake"], note: [])
  #nm(1264, "", [#red[S]trela prostaya], "Стрѣла простая", ["simple arrow"], note: [])
  #nm(1667, "*", [#red[S]trela prostaya with sorochya nozhka and zevok], "Стрѣла простая съ сорочьею ножкою и зѣвкомъ", [], note: [])
  #nm(2136, "", [#red[S]trela prostaya with podvertka], "Стр. простая съ подверткою", [], note: [])
  #nm(2490, "*", [#red[S]trela prostaya with podchashie], "Стр. прост. съ подчашіемъ", [podchashie: "under-cup"], note: [])
  #nm(2886, "", [#red[S]trela prostaya with oblachko], "Стр. прост. съ облачкомъ", [], note: [])
  #nm(3294, "", [#red[S]trela mrachnaya], "Стрѣла мрачная", ["dark"], note: [])
  #nm(3702, "", [#red[S]trela mrachnotikhaya], "Стрѣла мрачнотихая", ["dark and quiet"], note: [])
]
#pagebreak()
#plate("app275", 1307, 3832, 0.04250mm, dx: 1118, at: 275)[
  #nm(524, "", [#red[S]trela mrachnotikhaya with oblachko], "Стрѣла мрачнотихая съ облачкомъ", [], note: [])
  #nm(1046, "", [#red[S]trela svetlaya], "Стрѣла свѣтлая", ["bright"], note: [])
  #nm(1457, "", [#red[S]trela svetlaya with otseka], "Стрѣла свѣтлая съ отсѣкою", [], note: [])
  #nm(1868, "", [#red[S]trela svetlaya with ottyazhka], "Стрѣла свѣтл. съ оттяжкою", [ottyazhka: "drawing-out"], note: [])
  #nm(2359, "", [#red[S]trela svetlaya with sorochya nozhka], "Стр. свѣт. съ сороч. ножкою", [], note: [])
  #nm(2690, "", [#red[S]trela svetlaya with oblachko and ottyazhka], "Стрѣла свѣтлая съ облачкомъ и оттяжкою", [], note: [])
  #nm(3264, "", [#red[S]trela svetlaya with podchashie], "Стр. свѣтл. съ подчашіемъ", [], note: [])
  #nm(3616, "", [#red[S]trela svetlaya with podchashie and zaderzhka], "Стрѣла свѣтлая съ подчашіемъ и задержкою", [], note: [])
]
#pagebreak()
#plate("app276", 1288, 3841, 0.04250mm, dx: 1114, at: 276)[
  #nm(133, "", [#red[S]trela svetlaya with podvertka], "Стр. свѣтлая съ подверткою", [], note: [])
  #nm(544, "", [#red[S]trela svetlotikhaya], "Стрѣла свѣтлотихая", ["bright and quiet"], note: [])
  #nm(873, "", [#red[S]trela svetlotikhaya with a quiet pometa], "Стрѣла свѣтлотихая съ тихою помѣтою", [], note: [])
  #nm(1334, "", [#red[S]trela tresvetlaya], "Стрѣла трисвѣтлая", ["thrice-bright"], note: [])
  #nm(1742, "", [#red[S]trela poyezdnaya], "Стрѣла поѣздная", ["travelling"], note: [])
  #nm(2121, "", [#red[S]trela poyezdnaya with oblachko], "Стр. поѣздн. съ облачкомъ", [], note: [])
  #nm(2532, "", [#red[S]trela povodnaya], "Стрѣла поводная", ["leading"], note: [])
  #nm(2860, "", [#red[S]trela povodnaya with ottyazhka], "Стр. поводн. съ оттяжкою", [], note: [])
  #nm(3238, "", [#red[S]trela povodnaya with podvertka], "Стр. поводн. съ подверткою", [], note: [])
  #nm(3646, "", [#red[S]trela povodnaya with sorochya nozhka], "Стр. пов. съ сор. ножкою", [], note: [])
]
#pagebreak()
#plate("app277", 1315, 3816, 0.04250mm, dx: 1116, at: 277)[
  #nm(122, "", [#red[S]trela povodnaya with oblachko], "Стр. пов. съ облачкомъ", [], note: [])
  #nm(524, "", [#red[S]trela kryzhevaya], "Стр. крыжевая", ["arrow of the cross"], note: [])
  #nm(928, "", [#red[S]trela kryzhevaya with otseka], "Стр. крыж. съ отсѣкою", [], note: [])
  #nm(1330, "", [#red[S]trela kryzhevaya with ottyazhka], "Стр. крыж. съ оттяжкою", [], note: [])
  #nm(1734, "", [#red[S]trela kryzhevaya with podvertka], "Стр. крыж. съ подверткою", [], note: [])
  #nm(2139, "", [#red[S]trela kryzhevaya with sorochya nozhka], "Стр. крыж. съ сор. ножкою", [], note: [])
  #nm(2542, "", [#red[S]trela kryzhevaya with oblachko], "Стр. крыж. съ облачкомъ", [], note: [])
  #nm(2942, "", [#red[S]trela svetlaya kryzhevaya with oblachko], "Стр. свѣтл. крыж. съ облачк.", [], note: [])
  #nm(3342, "", [#red[S]trela gromnaya], "Стрѣла громная", ["thunder"], note: [])
  #nm(3745, "", [#red[S]trela gromnaya with podvertka], "Стр. громн. съ подверткою", [], note: [])
]
#pagebreak()
#plate("app278", 1322, 3635, 0.04250mm, dx: 1080, at: 278)[
  #nm(130, "+", [#red[S]trela gromomrachnaya], "Стрѣла громрачная", ["thunder-dark"], note: [#n[Otherwise: _strela vozvodnaya_ (#ru[_стрѣла возводная_], "leading up").]])
  #nm(603, "", [#red[S]trela gromomrachnaya with ottyazhka], "Стр. громомр. съ оттяжкою", [], note: [])
  #nm(1078, "+", [#red[S]trela gromomrachnaya with podvertka], "Стр. громомр. съ подвертк.", [], note: [])
  #nm(1550, "+", [#red[S]trela gromomrachnaya with oblachko], "Стр. громомр. съ облачкомъ", [], note: [])
  #nm(2052, "", [#red[S]trela gromomrachnaya with kryzh and sorochya nozhka], "Стр. громомр. съ крыжемъ и сороч. ножкою", [], note: [])
  #nm(2524, "+", [#red[S]trela gromomrachnaya with kryzh and oblachko], "Стр. громомр. съ крыжемъ и облачкомъ", [], note: [])
  #nm(2996, "", [#red[S]trela gromosvetlaya], "Стрѣла громосвѣтлая", ["thunder-bright"], note: [])
  #nm(3472, "", [#red[S]trela gromosvetlaya with zaderzhka], "Стр. громосв. съ задержкою", [], note: [])
]
#pagebreak()
#plate("app279", 1302, 3668, 0.04250mm, dx: 1120, at: 279)[
  #nm(133, "", [#red[S]trela gromosvetlaya with podvertka], "Стр. громосв. съ подвертк.", [], note: [])
  #nm(592, "", [#red[S]trela gromosvetlaya with chashka], "Стр. гросв. съ чашкою", [], note: [])
  #nm(994, "", [#red[S]trela gromosvetlaya with sorochya nozhka], "Стр. гром. съ сор. ножкою", [], note: [])
  #nm(1399, "", [#red[S]trela gromosvetlaya with oblachko], "Стр. громосв. съ облачкомъ", [], note: [])
  #nm(1803, "", [#red[S]trela gromosvetlaya tikhaya], "Стр. громосв. тихая", ["quiet"], note: [])
  #nm(2206, "", [#red[S]trela gromosvetlaya tikhaya with zaderzhka], "Стр. громосв. тихая съ задержкою", [], note: [])
  #nm(2642, "", [#red[S]trela gromosvetlaya with kryzh], "Стр. громосв. съ крыж.", [], note: [#n[Otherwise: _polukryzhevaya_ (#ru[_полукрыжевая_], "half of the cross").]])
  #nm(3046, "", [#red[S]trela polukryzhevaya with zaderzhka], "Стр. полукрыжевая съ задержкою", [], note: [])
  #nm(3455, "", [#red[S]trela gromosvetlaya with kryzh and podvertka], "Стр. громосв. съ крыжемъ и подверткою", [], note: [])
]
#pagebreak()
#plate("app280", 1332, 3611, 0.04250mm, dx: 1058, at: 280)[
  #nm(162, "", [#red[S]trela gromosvetlaya with kryzh and oblachko], "Стр. громосв. съ крыжемъ и облачкомъ", [], note: [])
  #nm(589, "+", [#red[S]trela gromotresvetlaya], "Стр. громотрисвѣтлая", ["thunder-thrice-bright"], note: [])
  #nm(1008, "+", [#red[S]trela gromotresvetlaya with podvertka], "Стр. громотр. съ подвертк.", [], note: [])
  #nm(1428, "+", [#red[S]trela gromotresvetlaya with oblachko], "Стр. громотр. съ облачкомъ", [], note: [])
  #nm(1846, "*", [#red[T]ruba], "Труба", ["trumpet"], note: [#n[Otherwise: _ochevidnaya_ (#ru[_очевидная_], "evident").]])
  #nm(2272, "", [#red[T]ruba with oblachko and a dot], "Труба съ облачк. и точкою", [], note: [])
  #nm(2694, "", [#red[O]soka], "Осока", ["sedge"], note: [])
  #nm(3117, "*", [#red[M]echik], "Мечикъ", ["little sword"], note: [])
  #nm(3513, "*", [#red[S]trela tryasoglasnaya], "Стр. трясогласная", ["shaking-voiced"], note: [#n[Otherwise: _tryaska_ (#ru[_тряска_], "shaking").]])
]
#pagebreak()
#plate("app281", 1244, 3734, 0.04250mm, dx: 1124, at: 281)[
  #nm(144, "", [#red[S]trela tryasoglasnaya with podvertka], "Стр. трясогл. съ подвертк.", [], note: [])
  #nm(527, "*", [#red[S]trela tryasostrelnaya], "Стр. трясострѣльная", ["shaking-arrowed"], note: [])
  #nm(912, "*", [#red[S]trela tryasopovodnaya], "Стр. трясоповодная", ["shaking-leading"], note: [])
  #nm(1308, "", [#red[S]kameitsa], "Скамейца", ["little bench"], note: [])
  #nm(2066, "", [#red[S]kameitsa tikhaya], "Скамейца тихая", ["quiet"], note: [])
  #nm(2449, "", [#red[S]kameitsa svetlaya], "Скамейца свѣтлая", ["bright"], note: [])
  #nm(2832, "+", [#red[S]kameitsa tresvetlaya], "Скамейца трисвѣтлая", ["thrice-bright"], note: [])
  #nm(3210, "", [#red[P]odchashie prostoe], "Подчашіе простое", ["simple under-cup"], note: [])
  #nm(3594, "", [#red[P]odchashie mrachnoe], "Подчашіе мрачное", ["dark"], note: [])
]
#pagebreak()
#plate("app282", 1336, 3855, 0.04250mm, dx: 1100, at: 282)[
  #nm(156, "", [#red[P]odchashie svetloe], "Подчашіе свѣтлое", ["bright"], note: [])
  #nm(552, "", [#red[P]odchashie tresvetloe], "Подчашіе трисвѣтлое", ["thrice-bright"], note: [])
  #nm(948, "", [#red[P]araklit], "Параклитъ", ["Paraclete"], note: [])
  #nm(1341, "", [#red[P]araklit with zaderzhka], "Параклитъ съ задержкою", [], note: [])
  #nm(1736, "", [#red[P]araklit with otseka], "Параклитъ съ отсѣкою", [], note: [])
  #nm(2128, "", [#red[P]araklit with podvertka], "Параклитъ съ подверткою", [], note: [])
  #nm(2536, "", [#red[P]araklit with podchashie], "Параклитъ съ подчашіемъ", [], note: [])
  #nm(2932, "", [#red[K]ryuk prostoy], "Крюкъ простый", ["simple hook"], note: [])
  #nm(3322, "", [#red[K]ryuk with podvertka], "Крюкъ съ подверткою", [], note: [])
  #nm(3714, "", [#red[K]ryuk with podchashie], "Крюкъ съ подчашіемъ", [], note: [])
]
#pagebreak()
#plate("app283", 1333, 3875, 0.04250mm, dx: 1107, at: 283)[
  #nm(149, "", [#red[K]ryuk mrachny], "Крюкъ мрачный", ["dark"], note: [])
  #nm(594, "", [#red[K]ryuk mrachny with zaderzhka], "Кр. мр. съ задержкою", [], note: [])
  #nm(1040, "", [#red[K]ryuk mrachny with podvertka], "Кр. мр. съ подверткою", [], note: [])
  #nm(1482, "", [#red[K]ryuk mrachny with podchashie], "Кр. мр. съ подчашіемъ", [], note: [])
  #nm(1926, "", [#red[K]ryuk svetly], "Крюкъ свѣтлый", ["bright"], note: [])
  #nm(2386, "", [#red[K]ryuk svetly with zaderzhka], "Кр. свѣтл. съ задержкою", [], note: [])
  #nm(2829, "", [#red[K]ryuk svetly with podvertka], "Кр. свѣтл. съ подверткою", [], note: [])
  #nm(3274, "", [#red[K]ryuk svetly with podchashie], "Кр. свѣтл. съ подчашіемъ", [], note: [])
  #nm(3717, "", [#red[K]ryuk svetly with zametka], "Кр. свѣтл. съ замѣткою", [that is, the sorochya nozhka], note: [])
]
#pagebreak()
#plate("app284", 1323, 3818, 0.04250mm, dx: 1124, at: 284)[
  #nm(158, "+", [#red[K]ryuk tresvetly], "Крюкъ трисвѣтлый", ["thrice-bright"], note: [])
  #nm(596, "*", [#red[K]ryuk klyuchevoy, or simply klyuch], "Крюкъ ключевый, или просто — ключь", ["key hook", "key"], note: [])
  #nm(1051, "*", [#red[D]va v chelnu], "Два въ челну", ["two in a boat"], note: [])
  #nm(1488, "*", [#red[D]va v chelnu with zaderzhka], "Два въ челну съ задержкою", [], note: [])
  #nm(1924, "*", [#red[D]va v chelnu with podvertka], "Два въ челну съ подверткою", [], note: [])
  #nm(2358, "*", [#red[D]va v chelnu with chashka], "Два въ челну съ чашкою", [], note: [])
  #nm(2794, "*", [#red[P]auk maly], "Паукъ малый", ["small spider"], note: [])
  #nm(3232, "*", [#red[P]auk bolshoy], "Паукъ большой", ["large"], note: [])
  #nm(3687, "*", [#red[P]auk veliky], "Паукъ великій", ["great"], note: [])
]
#pagebreak()
#plate("app285", 1299, 1129, 0.04250mm, dx: 1119, at: 285)[
  #nm(140, "*", [#red[R]og], "Рогъ", ["horn"], note: [#n[In an old manual it is remarked of the _rog_: _the rog is set by fity for the sake of ornament, and at the end we sing it for a statya on one degree of the voice_ (#ru[_рогъ ставится при ѳитахъ украшенія ради, а на концѣ поемъ за статію во единъ гласъ_]), that is, for one whole, round, note.]])
  #nm(517, "*", [#red[F]ita], "Ѳита", [], note: [])
  #nm(892, "", [#red[K]ryzh], "Крыжъ", ["cross"], note: [])
]

#appendix("II", page: 287)[The kokizy, or litsa, of Znamenny chant][#tr-fn[#ru[Кокизы или лица знаменнаго роспѣва.] _Litsa_ (#ru[_лица_], singular _litso_), literally "faces": signs written together for a whole turn of the melody, which must be known by heart. The syllables of the hymns from which the examples are taken stand under the staves as in the print.]]
#pagebreak()
#nohead
#pagebreak()
#first-head("II")[Kokizy, or litsa, common to many tones \ of Znamenny chant.]
#plate("app289", 2393, 3294, 0.04250mm, dy: 68, at: 289)[
  #lt(1220, 30)[Tones 1, 5.]
  #lt(1220, 359)[Tones 2, 6, in the middle.]
  #lt(1220, 686)[Tones 2, 6, at the end.]
  #lt(1226, 1015)[Tones 3, 4.]
  #lt(1226, 1342)[Tone 7.]
  #lt(1226, 1671)[Tone 8.]
  #lt(1226, 2018)[Tone 4.]
  #lt(1226, 2344)[Tone 5.]
  #lt(1232, 2674)[Tones 6, 8, in the middle.]
  #lt(1232, 2994)[Tones 6, 8, at the end.]
]
#pagebreak()
#plate("app290", 2315, 3707, 0.04250mm, at: 290)[
  #lt(1194, 50)[Tones 1, 4.]
  #lt(1191, 497)[Tones 2, 6.]
  #lt(1191, 973)[Tone 1.]
  #lt(1191, 1285)[Tone 5.]
  #lt(1191, 1606)[Tone 8.]
  #lt(1191, 2067)[Tones 1, 5.]
  #lt(1191, 2385)[Tones 2, 6.]
  #lt(1191, 2700)[Tones 4, 8.]
  #lt(1191, 3111)[Tones 1, 3, 5, 7.]
  #lt(1191, 3429)[Tones 2, 4, 8.]
]
#pagebreak()
#plate("app291", 2367, 3453, 0.04112mm, at: 291)[
  #lt(1308, 81)[Tones 2, 6.]
  #lt(1308, 448)[Tones 2, 6.]
  #lt(1308, 845)[Tones 3, 5.]
  #lt(1314, 1248)[Tones 3, 7.]
  #lt(2226, 1254)[#h(0pt)#n[The melody has this degree in the 3rd tone; in the 7th tone it is a fourth lower; in the 1st tone it is also a fourth lower, and is represented so: #nz("app291n", 266).]]
  #lt(1323, 1651)[Tones 3, 4.]
  #lt(1323, 2098)[Tones 4, 6, 8.]
  #lt(1246, 2466)[Tones 1, 2, 4, 5, 7, 8.]
  #lt(1329, 2863)[Tones 3, 4.]
  #lt(1329, 3184)[Tones 5, 7.]
]
#pagebreak()
#plate("app292", 2345, 3743, 0.04250mm, at: 292)[
  #lt(1270, 57)[Tones 2, 6, 8.]
  #lt(1605, 524)[Tones 2, 6.]
  #ct(1190, 1018)[#plate-head[Litsa of the first tone.]]
]
#pagebreak()
#plate("app293", 2469, 3595, 0.04212mm, dy: 265, at: 293)[
  #ct(1282, 50)[#plate-head[Litsa of the second tone.]]
]
#pagebreak()
#plate("app294", 2390, 3691, 0.04250mm, dy: 257, at: 294)[
  #ct(1182, 50)[#plate-head[Litsa of the third tone.]]
  #ct(1168, 1667)[#plate-head[Litsa of the fourth tone.]]
]
#pagebreak()
#plate("app295", 2390, 3843, 0.04250mm, at: 295)[
  #ct(1201, 973)[#plate-head[Litsa of the fifth tone.]]
]
#pagebreak()
#plate("app296", 2382, 3836, 0.04250mm, at: 296)[
  #ct(1212, 1352)[#plate-head[Litsa of the sixth tone.]]
]
#pagebreak()
#plate("app297", 2303, 3721, 0.04250mm, at: 297)[]
#pagebreak()
#plate("app298", 2262, 3797, 0.04250mm, at: 298)[
  #ct(1080, 1427)[#plate-head[Litsa of the seventh tone.]]
]
#pagebreak()
#plate("app299", 2439, 3846, 0.04250mm, at: 299)[
  #ct(1207, 1920)[#plate-head[Litsa of the eighth tone.]]
]
#pagebreak()
#plate("app300", 2333, 3767, 0.04250mm, at: 300)[]
#pagebreak()
#plate("app301", 2374, 3598, 0.04250mm, at: 301)[]
#pagebreak()
#plate("app302", 2258, 1298, 0.04250mm, at: 302)[]
#endrule

#appendix("III", page: 303)[The fitnik of Znamenny chant][#tr-fn[#ru[Ѳитникъ знаменнаго роспѣва], a collection of the fity. First come the eight endings, then the fity themselves; "and ending~1" (#ru[_и 1 кон._]) after a staff means that the melody goes on with the first of the eight endings. Many fity are named after the word over which they are sung: _uteshitelnaya_ after #ru[_Утѣшителю_], _troichna_ after #ru[_Троицѣ_], _snedna_ after #ru[_Снѣди ради_], _obraznaya_ after #ru[_Образомъ_]; others after a sign in them, as the _dvoyechelnaya_ after the "two in a boat" (#ru[_два въ челну_]), or after their character. The meanings in quotation marks are the translation's; where a name has none, it is obscure, or is made up of names met with before.]]
#pagebreak()
#nohead
#pagebreak()
#first-head("III")[Endings of the melodies of Znamenny chant \ represented by fita litsa.]
#plate("app305", 2006, 3036, 0.03854mm, dy: 96, at: 305)[
  #lt(59, 36)[In all the tones.]
  #lt(1868, 30)[#h(0pt)#n[It is called the _final fita_ (#ru[_ѳита конечная_]). It was represented by the staffless signs #nz("app305n", 276). In the lesser Znamenny chant this whole melody is replaced by one round, or whole, note _re_.]]
  #ct(-135, 194)[#ordinal[1st]]
  #ct(-135, 585)[#ordinal[2nd]]
  #ct(-135, 974)[#ordinal[3rd]]
  #ct(-135, 1368)[#ordinal[4th]]
  #ct(-135, 1756)[#ordinal[5th]]
  #ct(-135, 2147)[#ordinal[6th]]
  #ct(-135, 2538)[#ordinal[7th]]
  #ct(-135, 2927)[#ordinal[8th]]
  #lt(59, 430)[Tones 1, 4, 5, 6, 7, 8.]
  #lt(59, 800)[Tones 2, 6, 8.]
  #lt(59, 1233)[Tones 2, 6.]
  #lt(59, 1597)[Tones 2, 6.]
  #lt(59, 1980)[Tones 3, 7.]
  #lt(59, 2397)[Tones 6, 8.]
  #lt(59, 2762)[Tone 8.]
]
#pagebreak()
#plate("app306", 2446, 3710, 0.04250mm, dy: 175, at: 306)[
  #ct(1218, 50)[#plate-head[Fita litsa common to many tones of Znamenny chant.]]
  #lt(1238, 232)[Tones 2, 6.]
  #lt(1220, 688)[Tones 2, 6.]
  #lt(115, 1635)[Tones 2, 6, 8.]
  #lt(1215, 2129)[Tones 1, 4, 5, 6, 7, 8.]
  #lt(1215, 2620)[Tones 1, 2, 4, 5, 7.]
  #lt(1288, 3091)[Tones 2, 6, 8.]
  #ending(2187, 379, 1)
  #ending(2120, 856, 1)
  #ending(2179, 1788, 1)
  #ending(2126, 2279, 2)
  #ending(2082, 3532, 3)
  #fita(620, 541, [Krasnaya], "Красная", ["beautiful"], note: [])
  #fita(632, 1003, [Uzhasna], "Ужасна", ["terrible"], note: [])
  #fita(1223, 1509, [Uteshitelnaya], "Утѣшительная", ["of the Comforter"], note: [])
  #fita(620, 2435, [Kudryavaya], "Кудрявая", ["curly"], note: [])
  #fita(623, 2929, [Obychna], "Обычна", ["usual"], note: [])
  #fita(541, 3497, [Zatvor], "Затворъ", ["bolt"], note: [#n[Otherwise: _dvoyechelnaya_ (#ru[_двоечельная_]).]])
]
#pagebreak()
#plate("app307", 2388, 3378, 0.04204mm, at: 307)[
  #lt(1206, 45)[Tones 2, 4, 6, 8.]
  #lt(1206, 595)[Tones 2, 3, 6, 7, 8.]
  #lt(1194, 1145)[Tones 2, 6.]
  #lt(1194, 1695)[Tones 2, 4, 6.]
  #lt(76, 2695)[Tones 2, 6.]
  #ending(2087, 180, 3)
  #ending(2081, 730, 3)
  #ending(2081, 1280, 4)
  #ending(2093, 1830, 4)
  #ending(2105, 3189, 4)
  #fita(612, 359, [Perevodochna], "Переводочна", ["with the perevodka"], note: [])
  #fita(612, 906, [Podchashna], "Подчашна", ["with the podchashie"], note: [#n[In the 3rd tone it was called _spusknaya_ (#ru[_спускная_], "descending"), had the form #nz("app307n", 279), and over the last syllable of the word #ru[_отверзшаго_] began _mi, mi-re, mi-fa, sol_, and so on.]])
  #fita(600, 1459, [Zilotna], "Зилотна", [], note: [])
  #fita(603, 2009, [Zelnaya], "Зѣльная", ["vehement"], note: [])
  #fita(1167, 2589, [Kobyla], "Кобыла", ["mare"], note: [])
]
#pagebreak()
#plate("app308", 2371, 3816, 0.04250mm, dy: 13, at: 308)[
  #lt(1185, 30)[Tones 2, 6.]
  #lt(1185, 615)[Tones 2, 4, 5, 6, 8.]
  #lt(1185, 1204)[Tones 3, 4, 5, 8.]
  #lt(1185, 1774)[Tones 3, 7.]
  #lt(1185, 2324)[Tones 1, 2, 3, 4, 5, 7.]
  #lt(1185, 2901)[Tones 1, 5.]
  #lt(1185, 3454)[Tones 1, 3, 4, 5, 7.]
  #ending(2143, 198, 5)
  #ending(2061, 768, 5)
  #ending(2061, 1365, 5)
  #ending(2061, 1909, 6)
  #fita(435, 343, [Skovorodnaya], "Сковородная", ["of the frying-pan"], note: [])
  #fita(588, 929, [Polkovka], "Полковка", [], note: [])
  #fita(565, 1518, [Troichna], "Троична", ["of the Trinity"], note: [])
  #fita(591, 2091, [Zelnoserdna], "Зѣльносердна", ["vehement of heart"], note: [])
  #fita(591, 2644, [Fita with zmeitsa], "Ѳита со змѣйцею", ["with a little snake"], note: [])
  #fita(588, 3212, [Snedna], "Снѣдна", ["of the eating"], note: [])
  #fita(576, 3771, [Gromnaya], "Громная", ["thunder"], note: [])
]
#pagebreak()
#plate("app309", 2421, 3808, 0.04250mm, at: 309)[
  #lt(1249, 52)[Tones 1, 4, 5.]
  #lt(1252, 687)[Tones 2, 6.]
  #lt(1067, 1613)[Tones 2, 6, 8.]
  #lt(1067, 2249)[Tones 2, 6.]
  #lt(1270, 2878)[Tones 2, 6.]
  #lt(1267, 3484)[Tones 2, 4.]
  #fita(588, 366, [Pyatoglasna], "Пятогласна", ["of five voices"], note: [])
  #fita(590, 1149, [Perevyazka], "Перевязка", ["binding"], note: [])
  #fita(493, 1928, [Tresvetla], "Тресвѣтла", ["thrice-bright"], note: [])
  #fita(493, 2563, [Polukrasnaya], "Полукрасная", ["half-beautiful"], note: [])
  #fita(590, 3169, [Gromnaya], "Громная", ["thunder"], note: [])
  #fita(593, 3781, [Svetlaya], "Свѣтлая", ["bright"], note: [])
]
#pagebreak()
#plate("app310", 2428, 3771, 0.04250mm, at: 310)[
  #lt(1262, 69)[Tones 2, 4, 6.]
  #lt(1262, 410)[Tones 1, 2, 4, 5.]
  #lt(1262, 819)[Tones 2, 5.]
  #lt(1256, 1487)[Tones 7, 8.]
  #ct(1266, 2307)[#plate-head[Fita litsa of the first tone.]]
  #ending(2138, 2618, 2)
  #ending(2138, 3106, 2)
  #ending(2138, 3594, 2)
  #fita(674, 358, [Mrachna], "Мрачна", ["dark"], note: [])
  #fita(677, 802, [Mrachna], "Мрачна", ["dark"], note: [])
  #fita(680, 1285, [Khabuva], "Хабува", [], note: [])
  #fita(688, 1988, [Dvoyechelnaya vysokaya], "Двоечельная высокая", ["high"], note: [])
  #fita(633, 2799, [Povodna], "Поводна", ["leading"], note: [])
  #fita(688, 3294, [Tryasovodka], "Трясоводка", ["shaking-leading"], note: [])
  #fita(688, 3782, [Fita with curls], "Ѳита съ кудрьми", [], note: [])
]
#pagebreak()
#plate("app311", 2418, 3670, 0.04250mm, dy: 196, at: 311)[
  #ct(1197, 50)[#plate-head[Fita litsa of the second tone.]]
  #ending(2071, 356, 1)
  #ending(2071, 900, 5)
  #ending(2062, 1433, 5)
  #ending(2112, 1968, 5)
  #fita(439, 574, [Iudeiska], "Іудейска", ["Jewish"], note: [])
  #fita(442, 1118, [Krasnaya], "Красная", ["beautiful"], note: [])
  #fita(451, 1650, [I my], "И мы", ["and we"], note: [])
  #fita(437, 2186, [Kachevka], "Качевка", ["rocking"], note: [])
  #fita(448, 2721, [Skamna], "Скамна", ["of the bench"], note: [])
  #fita(457, 3165, [Mrachnaya], "Мрачная", ["dark"], note: [])
  #fita(445, 3703, [Svetlaya], "Свѣтлая", ["bright"], note: [])
]
#pagebreak()
#plate("app312", 2377, 3774, 0.04250mm, at: 312)[
  #fita(452, 320, [Tikhaya], "Тихая", ["quiet"], note: [])
  #fita(476, 764, [Another tikhaya], "Тихая же", [], note: [])
  #fita(405, 1256, [Obraznaya], "Образная", ["of the image"], note: [])
  #fita(485, 1744, [Zelnoskamna], "Зѣльноскамна", [], note: [])
  #fita(482, 2232, [Umilna], "Умильна", ["tender"], note: [])
  #fita(496, 2820, [Spusknaya], "Спускная", ["descending"], note: [], max: 40mm)
  #fita(1143, 3423, [Dvoyechelnaya], "Двоечельная", [], note: [])
]
#pagebreak()
#plate("app313", 2376, 3815, 0.04250mm, at: 313)[
  #ct(1191, 756)[#plate-head[Fita litsa of the third tone.]]
  #ending(2107, 1062, 2)
  #fita(619, 465, [Trisolnechnaya], "Трисолнечная", ["of three suns"], note: [])
  #fita(590, 1244, [Dvoyestrelnaya], "Двоестрѣльная", ["two-arrowed"], note: [])
  #fita(578, 1712, [Dvoyechelna], "Двоечельна", [], note: [])
  #fita(587, 2183, [Svetla], "Свѣтла", ["bright"], note: [])
  #fita(587, 2653, [Chelyustnaya], "Челюстная", ["with the chelyustka"], note: [])
  #fita(528, 3127, [Gromosvetlaya], "Громосвѣтлая", ["thunder-bright"], note: [])
  #fita(578, 3709, [Otmetnaya], "Отмѣтная", ["marked out"], note: [])
]
#pagebreak()
#plate("app314", 2392, 3754, 0.04250mm, at: 314)[
  #ct(1180, 574)[#plate-head[Fita litsa of the fourth tone.]]
  #ending(1966, 1157, 3)
  #ending(2046, 1580, 5)
  #fita(452, 365, [Vysokaya], "Высокая", ["high"], note: [])
  #fita(526, 1212, [Baran], "Баранъ", ["ram"], note: [])
  #fita(555, 1807, [Svetlozvezdna], "Свѣтлозвѣздна", ["bright-starred"], note: [])
  #fita(582, 2295, [Mrakovidna], "Мраковидна", ["of dark look"], note: [])
  #fita(591, 2783, [Svetlozelna], "Свѣтлозѣльна", [], note: [])
  #fita(596, 3274, [Svetlaya], "Свѣтлая", ["bright"], note: [])
  #fita(596, 3762, [Khoteva], "Хотѣва", [], note: [])
]
#pagebreak()
#plate("app315", 2324, 3754, 0.04250mm, at: 315)[
  #ct(1119, 1459)[#plate-head[Fita litsa of the fifth tone.]]
  #ct(1114, 3294)[#plate-head[Fita litsa of the sixth tone.]]
  #ending(1953, 1735, 5)
  #ending(1962, 3567, 1)
  #fita(542, 462, [Zilotnaya], "Зилотная", [], note: [])
  #fita(531, 1164, [Slozhitnaya], "Сложитная", ["with the slozhitie"], note: [])
  #fita(525, 1941, [Prosvetna], "Просвѣтна", ["luminous"], note: [])
  #fita(531, 2426, [Pyatoglasnaya], "Пятогласная", ["of five voices"], note: [])
  #fita(516, 3009, [Kudryava], "Кудрява", ["curly"], note: [])
  #fita(519, 3779, [Kudryavaya], "Кудрявая", ["curly"], note: [])
]
#pagebreak()
#plate("app316", 2429, 3674, 0.04250mm, at: 316)[
  #ending(2069, 167, 3)
  #ending(2069, 656, 3)
  #ending(2069, 1147, 3)
  #ending(2105, 1844, 4)
  #ending(2084, 2314, 5)
  #ending(2084, 3061, 7)
  #fita(608, 367, [Vozvodna], "Возводна", ["leading up"], note: [])
  #fita(617, 856, [Borzovozvodna], "Борзовозводна", ["quickly leading up"], note: [])
  #fita(614, 1347, [Osva], "Осва", [], note: [])
  #fita(617, 1932, [Khamiloslozhna], "Хамилосложна", [], note: [])
  #fita(617, 2517, [Plachevna], "Плачевна", ["tearful"], note: [])
  #fita(614, 3106, [Perevyazka], "Перевязка", ["binding"], note: [])
  #lt(2205, 3353)[#h(0pt)#n[In its ending it is like the _spusknaya_ of the 2nd tone.]]
  #fita(620, 3691, [Khamilnaya], "Хамильная", ["with the khamilo"], note: [])
]
#pagebreak()
#plate("app317", 2399, 3576, 0.04250mm, at: 317)[
  #lt(2228, 87)[#h(0pt)#n[In its ending it is like the _dvoyechelnaya_ of the 2nd tone.]]
  #fita(628, 387, [Kryzhnaya], "Крыжная", ["with the kryzh"], note: [])
  #fita(607, 975, [Roditelna], "Родительна", ["of the birth-giver"], note: [])
  #fita(613, 1654, [Slozhitelna], "Сложительна", [], note: [])
  #fita(619, 2337, [Treslozhna], "Тресложна", ["thrice compounded"], note: [])
  #fita(1192, 3072, [Trestrelnaya], "Трестрѣльная", ["three-arrowed"], note: [])
]
#pagebreak()
#plate("app318", 2386, 3743, 0.04250mm, dy: 158, at: 318)[
  #ct(1205, 50)[#plate-head[Fita litsa of the seventh tone.]]
  #ct(1205, 2562)[#plate-head[Fita litsa of the eighth tone.]]
  #ending(2081, 277, 6)
  #ending(2087, 3153, 1)
  #ending(2087, 3556, 1)
  #fita(608, 495, [Vysokoglasna], "Высокогласна", ["high-voiced"], note: [])
  #fita(605, 986, [Khamilna], "Хамильна", ["with the khamilo"], note: [])
  #fita(611, 1477, [Svetlotikhaya], "Свѣтлотихая", ["bright and quiet"], note: [])
  #fita(611, 1965, [Dvoyestrelnaya], "Двоестрѣльная", ["two-arrowed"], note: [])
  #fita(611, 2453, [Slozhitna], "Сложитна", [], note: [])
  #fita(1225, 2971, [Nepostoinaya], "Непостойная", ["inconstant"], note: [])
  #fita(611, 3774, [Tikhostrelnaya], "Тихострѣльная", ["with the quiet strela"], note: [])
]
#pagebreak()
#plate("app319", 2439, 3787, 0.04250mm, at: 319)[
  #ending(2102, 383, 7)
  #ending(2111, 798, 7)
  #ending(2172, 1548, 7)
  #ending(2269, 2218, 7)
  #ending(2099, 2886, 8)
  #ending(2102, 3612, 8)
  #fita(626, 407, [Svetlaya], "Свѣтлая", ["bright"], note: [])
  #fita(629, 998, [Sedrakhma], "Седрахма", [], note: [])
  #fita(629, 1577, [Postnaya], "Постная", ["Lenten"], note: [])
  #fita(770, 2248, [Oblaya], "Облая", ["round"], note: [])
  #fita(635, 2901, [Prelozhitelnaya], "Преложительная", ["changing over"], note: [])
  #fita(629, 3627, [Skovorodna], "Сковородна", ["of the frying-pan"], note: [])
]
#pagebreak()
#plate("app320", 2312, 3509, 0.04246mm, dy: 9, at: 320)[
  #fita(545, 375, [Dvachelna], "Двачелна", ["two in a boat"], note: [#n[Otherwise: _bodra_ (#ru[_бодра_], "brisk").]])
  #lt(2139, 30)[#h(0pt)#n[See the fita _dvoyechelnaya_ of the 3rd tone.]]
  #fita(486, 866, [Siyatelna], "Сіятельна", ["radiant"], note: [])
  #lt(2177, 989)[#h(0pt)#n[Written a fourth lower.]]
  #fita(489, 1351, [With chelyustka], "Съ челюсткою", [], note: [])
  #fita(486, 1842, [Khamilovidna], "Хамиловидна", ["like the khamilo"], note: [])
  #lt(2168, 2001)[#raised[(3)]]
  #fita(474, 2330, [Vysokaya], "Высокая", ["high"], note: [])
  #fita(474, 2819, [Mrachnaya], "Мрачная", ["dark"], note: [])
  #fita(477, 3404, [Blagovestnaya], "Благовѣстная", ["of good tidings"], note: [])
]
#pagebreak()
#plate("app321", 2405, 2149, 0.04250mm, at: 321)[
  #fita(590, 463, [Perevyazka bolshaya], "Перевязка большая", ["great"], note: [])
  #lt(2199, 307)[#h(0pt)#n[The first half of this melody is like the _prelozhitelnaya_ of the same 8th tone.]]
  #fita(590, 1051, [Mrakovidna], "Мраковидна", ["of dark look"], note: [])
  #fita(1170, 1639, [Vysokaya with a sword], "Высокая съ мечемъ", [], note: [])
  #lt(2231, 1827)[#h(0pt)#n[Written a fourth lower.]]
]
#endrule

#pagebreak(weak: true)
#nohead
#pg(322);#place(hide(heading(level: 2, outlined: true)[Appendix IV. A specimen of singing from the staffless signs of Znamenny chant.]))
#align(center, { set par(first-line-indent: 0pt, justify: false, leading: 0.7em); set text(hyphenate: false)
  text(size: 14pt, tracking: 0.2em)[APPENDIX IV.]; v(3mm)
  text(font: condensed, weight: "bold", size: 11.5pt, tracking: 0.02em)[A SPECIMEN OF SINGING FROM THE STAFFLESS SIGNS OF ZNAMENNY CHANT.]
  v(3mm)
  [*5th tone, irmos of the 3rd ode.*#tr-fn[#ru[Силою креста Твоего, Христе, утверди мое помышленіе, во еже пѣти и славити спасительное Твое вознесеніе], "By the power of Thy Cross, O Christ, make firm my mind, that I may sing and glorify Thy saving Ascension."]]
})
#v(5mm)
#plate("app322", 1583, 1600, 0.06550mm)[]
#v(5mm)
#align(center, { set par(first-line-indent: 0pt, justify: false); [Taken from a Collection with staffless notes of the 2nd half of the 17th century, of the Library of Count A.~S.~Uvarov, no.~741.] })

#pagebreak()
#pg(323);#v(4mm)
#align(center, plate-head[or, in translation into linear notes:])
#v(8mm)
#plate("app323", 1639, 1190, 0.06550mm)[]

#appendix("V", page: 325)[The azbuka of the demestvennoe znamya][#tr-fn[#ru[Азбука демественнаго знамени.] On each page the demestvenny signs stand in the left column, here in red; beside them are the same melodies in the signs of Znamenny chant and in square notes. The print gives no names.]]
#pagebreak()
#nohead
#v(58mm)
#pg(326)_Note._ The high degrees of the staffless demestvenny signs are expressed in the linear notes a fourth lower.
#pagebreak()
#first-head("V")[The azbuka of the demestvennoe znamya.]
#plate("app327", 2388, 3273, 0.04250mm, at: 327)[]
#pagebreak()
#plate("app328", 2353, 3872, 0.04250mm, at: 328)[]
#pagebreak()
#plate("app329", 2248, 3853, 0.04250mm, at: 329)[]
#pagebreak()
#plate("app330", 2267, 3829, 0.04250mm, at: 330)[]
#pagebreak()
#plate("app331", 2292, 3846, 0.04250mm, at: 331)[]
#pagebreak()
#plate("app332", 2313, 3879, 0.04250mm, at: 332)[]
#pagebreak()
#plate("app333", 2281, 3829, 0.04250mm, at: 333)[]
#pagebreak()
#plate("app334", 2256, 3858, 0.04250mm, at: 334)[]
#pagebreak()
#plate("app335", 2267, 3820, 0.04250mm, at: 335)[]
#pagebreak()
#plate("app336", 2389, 3848, 0.04250mm, at: 336)[]
#pagebreak()
#plate("app337", 2383, 3832, 0.04250mm, at: 337)[]
#pagebreak()
#plate("app338", 2449, 3837, 0.04247mm, at: 338)[]
#pagebreak()
#plate("app339", 2330, 3841, 0.04250mm, at: 339)[]
#pagebreak()
#plate("app340", 2399, 3843, 0.04250mm, at: 340)[]
#pagebreak()
#plate("app341", 2406, 3866, 0.04250mm, at: 341)[]
#pagebreak()
#plate("app342", 2394, 3840, 0.04250mm, at: 342)[]
#pagebreak()
#plate("app343", 2336, 3868, 0.04250mm, at: 343)[]
#pagebreak()
#plate("app344", 2293, 3824, 0.04250mm, at: 344)[]
#pagebreak()
#plate("app345", 2235, 3863, 0.04250mm, at: 345)[]
#pagebreak()
#plate("app346", 2337, 3848, 0.04250mm, at: 346)[]
#pagebreak()
#plate("app347", 2392, 3801, 0.04250mm, at: 347)[]
#pagebreak()
#plate("app348", 2387, 3850, 0.04250mm, at: 348)[]
#pagebreak()
#plate("app349", 2399, 3763, 0.04250mm, at: 349)[]
#pagebreak()
#plate("app350", 2322, 3688, 0.04250mm, at: 350)[]
#pagebreak()
#plate("app351", 2405, 3781, 0.04250mm, at: 351)[]
#pagebreak()
#plate("app352", 2400, 3814, 0.04250mm, at: 352)[]
#pagebreak()
#plate("app353", 2395, 3852, 0.04250mm, at: 353)[]
#pagebreak()
#plate("app354", 2406, 3797, 0.04250mm, at: 354)[]
#pagebreak()
#plate("app355", 2357, 3785, 0.04250mm, at: 355)[]
#pagebreak()
#plate("app356", 2388, 3783, 0.04250mm, at: 356)[]
#pagebreak()
#plate("app357", 2451, 3804, 0.04243mm, at: 357)[]
#pagebreak()
#plate("app358", 2403, 3849, 0.04250mm, at: 358)[]
#pagebreak()
#plate("app359", 2413, 3793, 0.04250mm, at: 359)[]
#pagebreak()
#plate("app360", 2390, 3819, 0.04250mm, at: 360)[]
#pagebreak()
#plate("app361", 2393, 3810, 0.04250mm, at: 361)[]
#pagebreak()
#plate("app362", 2422, 2511, 0.04250mm, at: 362)[]
#endrule

#appendix("VI", page: 365)[A specimen of singing from the staffless demestvenny signs][#tr-fn[The troparion of Pascha: #ru[Христосъ воскресе изъ мертвыхъ, смертію смерть поправъ, и сущимъ во гробѣхъ животъ даровавъ], "Christ is risen from the dead, trampling down death by death, and upon those in the tombs bestowing life." _Pochin_, "beginning", and _zakhvat_, "seizing", are the two kinds of halts of demestvenny singing: see p.~#pr(183).]]
#pagebreak()
#pg(366);#align(center)[*Troparion of Pascha, 17th century.*]
#v(3mm)
#plate("app366", 2438, 3743, 0.03847mm)[
  #lt(118, 243)[#text(size: 9.4pt)[Pochin in demestvo]]
  #lt(10, 1273)[#text(size: 9.4pt)[Zakhvat in demestvo]]
  #lt(4, 2443)[#text(size: 9.4pt)[Pochin in demestvo]]
]
#v(2.5mm)
#align(center, text(size: small-size)[Taken from a Demestvennik of the Library of Prince V.~F.~Odoevsky, now of the Moscow Public Museum.])

#pagebreak()
#pg(367);#align(center, plate-head[The same troparion in translation into linear notes:])
#v(4mm)
#plate("app367", 2425, 3237, 0.04250mm)[
  #lt(11, 98)[#text(size: 9.4pt)[Pochin in demestvo]]
  #lt(11, 1111)[#text(size: 9.4pt)[Zakhvat in demestvo]]
  #lt(11, 2092)[#text(size: 9.4pt)[Pochin in demestvo]]
]
#endrule
