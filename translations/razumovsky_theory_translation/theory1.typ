#import "common.typ": *
#nohead
#v(14mm)
#part-head[\[THEORY OF CHURCH SINGING.\]#tr-fn[The head of this page is cut off in the scan; the title is taken from the library's table of contents.]]

#pg(3)The theory of church singing explains the chief technical foundations upon which the melody of the liturgical singing of the Orthodox Graeco-Russian Church is built. These foundations comprise the _scale_ of liturgical singing and the _laws_ which govern the building of the melody itself.

#section(1)[The scale of church singing.]

The scale of church singing, as it is set out in the printed notated books of the Synodal edition,#n[See the "Azbuka of elementary instruction in plain singing" (#ru[«Азбука начальнаго ученія простаго пѣнія»]), at the beginning of the Abridged Obikhod and as a separate booklet.] is the following:

// the church scale: diamond notes on five lines, the C clef on the middle one
#fig(block(width: 88mm, height: 24.5mm, {
  let g = 1.28mm // between two lines
  let y0 = 3.6mm
  let w = 87mm
  let x(i) = 19mm + i * 7.05mm
  for i in range(5) { place(top + left, dx: 0.8mm, dy: y0 + i * g, line(length: w - 0.8mm, stroke: 0.3pt)) }
  place(top + left, dx: 0.8mm, dy: y0, line(angle: 90deg, length: 4 * g, stroke: 0.6pt))
  place(top + left, dx: w - 0.8mm, dy: y0, rect(width: 0.8mm, height: 4 * g, fill: black))
  // the clef
  for (dx, a, b) in ((3.2mm, 0.4, 3.6), (3.8mm, 0.4, 3.6), (6.5mm, 0.4, 3.6), (7.1mm, 0.4, 3.6)) { place(top + left, dx: dx, dy: y0 + a * g, line(angle: 90deg, length: (b - a) * g, stroke: 0.4pt)) }
  place(top + left, dx: 3.8mm, dy: y0 + 0.95 * g, line(length: 2.7mm, stroke: 0.35pt))
  place(top + left, dx: 3.8mm, dy: y0 + 3.05 * g, line(length: 2.7mm, stroke: 0.35pt))
  place(top + left, dx: 4.5mm, dy: y0 + 1.5 * g, rect(width: 1.3mm, height: 1 * g, fill: black))
  let names = ([sol], [la], [si], [do], [re], [mi], [fa], [sol], [la], [si bem.])
  let letters = ([G], [A], [H], [C], [D], [E], [F], [G], [a], [b])
  for i in range(10) {
    let y = y0 + (3.5 - i / 2) * g
    place(top + left, dx: x(i) - 0.85mm, dy: y - 0.62mm, polygon(fill: black, (0mm, 0.95mm), (0.75mm, 0mm), (1.7mm, 0.3mm), (0.95mm, 1.25mm)))
    at(x(i) + if i == 9 { 1.2mm } else { 0mm }, y0 + 4 * g + 4.6mm, names.at(i), size: 8.5pt)
    at(x(i), y0 + 4 * g + 9.6mm, letters.at(i), size: 10.4pt)
  }
  place(top + left, dx: x(9) - 1.3mm, dy: y0 - 1 * g, line(length: 2.6mm, stroke: 0.3pt))
  at(x(9) - 2.3mm, y0 - 0.6 * g, fl, size: 10pt)
  let iv = ([1], [1], half, [1], [1], half, [1], [1], half)
  for (i, v) in iv.enumerate() { at(x(i) + 3.5mm, y0 + 4 * g + 14.6mm, v, size: 8.5pt) }
  from(0mm, y0 + 4 * g + 4.6mm, text(tracking: 0.12em)[Sounds:])
  from(0mm, y0 + 4 * g + 14.6mm, [Intervals:])
}))

Movement of the scale downwards from _sol_ is hardly met with in church melody, and movement upwards from si#fl is limited, in accordance with the practice of singing, to only two successive degrees (do, re). With these two additional upper sounds the church scale forms a complete and whole #pg(4)system. A further movement of the series, upwards or downwards, answers neither to the practice of singing nor to the natural limits of the human (male) voice.

The church scale has within one octave both si nat. and si#fl, or _tsa_ (za),#tr-fn[_Tsa_ (#ru[_ца_]): the name of the lowered _si_ in church solmisation.] and is, in itself, _neither major nor minor_ in the present meaning of these words. The major series from sol has fa#sh, and the minor series from sol has mi#fl, that is, sounds which are not in the church scale. To read a church melody exclusively according to the _major_ or according to the _minor_ mode inevitably alters it, just as Russian or any other speech is altered when its basic alphabet is altered and it is read according to some other alphabet, even a closely related one,#n[#ru[Зызыкинъ], in the French alphabet Zizikin. As if that were one and the same?] not Russian, or even Russian but somewhat changed.

The church scale consists of three tetrachords, or groups of four sounds, wholly alike among themselves:

#fig(grid(columns: (17mm, 19mm, 6.5mm, 5mm, 6.5mm, 5mm, 6.5mm, 5mm, 7mm), align: (left, left, center, center, center, center, center, center, center), row-gutter: 2.6mm, column-gutter: 0mm,
  [Tetrachord], [the first:], [sol], [], [la], [], [si], [], [do],
  [], [], [], [1], [], [1], [], half, [],
  align(center)[»], [the second:], [do], [], [re], [], [mi], [], [fa],
  [], [], [], [1], [], [1], [], half, [],
  align(center)[»], [the third:], [fa], [], [sol], [], [la], [], [si#fl.],
))

Among the ancient Hellenic musicians such tetrachords were called _diatonic_. Every Greek tetrachord consisted of four strings (#gr[χορδή]) and three intervals, whose sum was always equal to 2#half intervals. The outer strings of the tetrachord were held to be _constant_, and the middle ones _movable_, #pg(5)that is, such that their relations to the outer strings and to each other could change. The changes of these relations were subject to one chief rule: two intervals in each tetrachord must be the same, and the third interval, which differed from the first two by being greater or less, served as the _characteristic_ of the tetrachord.

The intervals of each tetrachord could be divided:

#fig(block(width: 90mm, height: 25mm, {
  let x0 = 8mm; let w = 38mm
  let row(y, word, cuts, labels, sum) = {
    at(3.2mm, y + 1mm, word)
    place(top + left, dx: x0, dy: y, line(length: w, stroke: 0.4pt))
    for x in (0mm, w) { place(top + left, dx: x0 + x - 0.4mm, dy: y - 3mm, rect(width: 0.8mm, height: 6mm, fill: black)) }
    for c in cuts { place(top + left, dx: x0 + c * w / 2.5, dy: y - 1.6mm, line(angle: 90deg, length: 3.2mm, stroke: 0.4pt)) }
    for (c, l) in labels { at(x0 + c * w / 2.5, y - 1.5mm, l) }
    from(x0 + w + 2.4mm, y + 1mm, [\= 2#half. E.g. #sum])
  }
  row(3.5mm, [either], (1, 2), ((0.5, [1]), (1.5, [1]), (2.25, half)), [do-re-mi-fa.])
  row(12.5mm, [or], (1.5, 2), ((0.75, [1#half]), (1.75, half), (2.25, half)), [do-re#sh\-mi-fa.])
  row(21.5mm, [or], (2, 2.25), ((1, [2]), (2.11, quarter), (2.38, quarter)), [do-re#sh#sh\-mi#super[×]-fa.])
}))

The _upper_ division of the tetrachord, with the half interval as its distinguishing one, denoted among the Greeks the _diatonic_ genus of singing; the _middle_ one, with the interval of a minor third as its distinguishing one, the _chromatic_ genus of singing; and the _lower_, with the interval of a major third as its distinguishing one, the _enharmonic_ genus of singing. The tetrachords of the church scale, by their distinguishing half interval, evidently belong to the _diatonic_ genus, and consequently the church scale itself is purely _diatonic_ in the sense of the ancient Hellenic musicians.

The diatonic tetrachords which make up the church scale are wholly _identical_ with, or _similar_ (#gr[ὅμοια]) to, one another in the size and the arrangement of their intervals. In each tetrachord of the church scale there is between the first and the second #pg(6)sound a whole interval; between the second and the third, likewise a whole interval; and lastly, between the third and the fourth, a half interval, or the interval of a minor second. The very joining of the tetrachords in the church scale answers to the rules of Hellenic music. The Greek tetrachords were joined by means either of _linking_ (#gr[συναφή]) or of juxtaposition (#gr[διάζευξις]). Juxtaposed tetrachords (#gr[διεζευγμένοι]) were put together into one system, or into one unbroken series, in such a way that between them there was a _disjoining_ interval, necessarily a whole one (tonus diazeucticus). An example of two _juxtaposed_, or _disjunct_, tetrachords is the major scale now generally accepted: it consists of two similar tetrachords, do-fa and sol-do, and has an interval that disjoins them, fa-sol. In _linked_, or _conjunct_, tetrachords (#gr[συνημμένοι]) the final sound of one tetrachord serves at the same time as the initial sound of the other. An example of such tetrachords is our church scale: in it the final sound of the first tetrachord (_do_) serves as the initial sound of the second tetrachord, and the final sound of the second tetrachord (_fa_) serves as the initial sound of the third tetrachord. The sound _si_ has in the church scale a variable significance: within one octave it appears in the lower tetrachord as si nat., and in the upper tetrachord as si#fl, or _tsa_ (za). Exactly the same variable significance of the sound _si_ is met with also among the ancient Hellenic musicians, in their _model_, or _immutable_, ladder:#tr-fn[_Ladder_ (#ru[лѣствица]) is kept for the Greek system, to tell it from the church _scale_ (#ru[звукорядъ]).] here the sound _si_, following the middle sound, or _mese_, _la_, #pg(7)appeared in the _disjunct_ tetrachord as si nat., and in the _conjunct_ tetrachord as si#fl, or _tsa_ (za).#n[Some investigators have supposed that the variable significance of the sound _si_ belongs to the essence of the church scale, and therefore found that to supplement this scale with other _signs of alteration_ was impossible and not to be borne, since it would contradict the artistic and the historical sense of the scale, and in part even the tradition in church singing. But the scale determined by the Synodal singers, and consisting of three conjunct tetrachords, visibly follows the immutable system of the ancient Hellenes; and in that system, besides the passage into the conjunct tetrachord, there is shown also a passage into the _disjunct_ tetrachord, that is, the sound _si_ appeared not only with the sign of lowering, but also without any sign, in its natural form.]

The very construction of the church scale points to its close relation to the _model immutable ladder_#n[#gr[Σύστημα ἀμετάβολον], système immuable.] of the ancient Hellenic musicians. The church scale occupied in it the place from the added string, or proslambanomenos, _la_, and passed through three tetrachords: the _fundamental_, the _middle_ and the _conjunct_.

#fig({
  text(size: 10.6pt, weight: "bold")[The immutable diatonic ladder.]
  v(1.5mm)
  text(size: 8.5pt, tracking: 0.25em)[TETRACHORDS:]
  v(1mm)
  block(width: 91mm, height: 27.5mm, {
    // the sounds, by the places of the print (1288 pixels = 91 mm)
    let p(x) = x * 91mm / 1290
    for (x, t) in ((363, [fundamental]), (616, [middle]), (908, [disjunct]), (1160, [upper])) { at(p(x), 2.6mm, t, size: 8.2pt) }
    for (a, b) in ((253, 482), (502, 733), (797, 1023), (1053, 1282)) { brace(p(a), p(b), 4.2mm) }
    for (x, t) in ((128, [la]), (252, [si]), (331, [do]), (412, [re]), (492, [mi]), (571, [fa]), (650, [sol]), (735, [la]), (797, [si]), (877, [do]), (955, [re]), (1038, [mi]), (1117, [fa]), (1193, [sol]), (1271, [la])) { at(p(x), 8.2mm, t) }
    at(p(124), 11.6mm, [added sound], size: 7.6pt)
    at(p(124), 14.8mm, gr[προσλαμβανόμενος], size: 7.2pt)
    for (x, t) in ((735, [la]), (818, [si#fl]), (906, [do]), (987, [re])) { at(p(x), 14.4mm, t) }
    brace(p(735), p(992), 17mm, up: false)
    at(p(856), 20.4mm, [conjunct], size: 8.2pt)
    brace(p(124), p(988), 23.4mm, up: false)
    at(p(556), 27mm, [Region of the church scale.])
  })
})

In its present form the scale is only a part of the _model_ system, or that which the ancient Hellenic musicians called the _lesser perfect system_.

In the church scale there is a lower _sol_, but it is not in the immutable ladder of the ancient Hel#pg(8)lenic musicians. The Greek musicians knew of a sound lower than their proslambanomenos, and denoted it by the last letters of the Greek alphabet.#n[Meibom, in his work (Antiquae musicae auctores septem, Amstelodami 1652, lectori benevolo), remarked: "The ancients admitted also, below the proslambanomenos (the added sound), a _special tone_, and denoted it by the final letters, but rarely used it in practice, because it was so weak that the ear could not distinguish it clearly. Guido held it necessary to bring this tone into his system, lest it should seem that he had studied the Greek science carelessly and through his own fault had passed over something in it without attention. He _of necessity_ denoted _this tone_ by the Greek letter Γ, since by the large Latin letter G \[the print seems to have C\] he had already denoted the diatonic _mese_ with which this tone made an octave. Guido, evidently, _did not enlarge_ the musical system of the Greeks, as all the newest musicians assert, but out of particular respect for the Greeks retained in his system a sound almost unused and inaccessible to the ear." Cf. Meibomii not. ad Arist. Quint., ibid., pag. 240, v. 32. — However, Guido himself (1014) asserts that the sound lower than the proslambanomenos was retained in music and denoted by the letter _gamma_ not properly by him, but by other musicians contemporary with him: in primis ponitur Γ graecum, _a modernis adjunctum_ \[first is put the Greek Γ, added by the moderns\]. Microlog. cap.~2. Conf. Lambillotte, Esthétique, théorie et pratique du chant grégorien, Paris 1855, pag. 185, 186. Nouvelle encyclop. théol., l'abbé Migne, 1860 an., tom.~29, Diction. du plain-chant, sub voce: gamma.] Only they used it little, because they held it to be weak and not very accessible to the ear. Later musicians, though long before the 11th century, wishing to preserve the whole compass of sounds used in ancient Hellenic singing, joined to the immutable ladder a sound lower than its _proslambanomenos_, and of necessity denoted it by the letter _gamma_ (Γ). From this initial note Γ of the ancient musical scale all other musical series also came to be called _gammas_,#tr-fn[#ru[Гамма], the ordinary Russian word for a scale; the English "gamut" has the same origin.] from whatever sound they might begin. Therefore the church _series of sounds_ too _may be called_ the church _gamma_, or the church _scale_.
