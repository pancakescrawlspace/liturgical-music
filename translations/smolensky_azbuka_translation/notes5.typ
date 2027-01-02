// The notes to the lines from the irmoi, pp. 97–132
#import "common.typ": *
#let canvas = canvas.with(above: 1.4mm, below: 1.9mm)
#let no(k) = [No.~#k)]
// a few notes on a staff within a line of text
// the brace that joins two staves
#let brc(at, x, y0, y1) = at(x, y0, { let h = (y1 - y0) * px; let w = 6 * px
  for k in (0, 1) { let f(y) = if k == 0 { y } else { h - y }
    place(top + left, curve(stroke: 1pt, curve.move((w, f(0pt))), curve.cubic((.1 * w, f(1mm)), (.1 * w, f(1.6mm)), (.1 * w, f(3mm))), curve.line((.1 * w, f(h / 2 - 2mm))), curve.quad((.1 * w, f(h / 2 - .6mm)), (-.7 * w, f(h / 2))))) } })
// a line of No. 75: the khomovoe text above, the Joseph text beneath; each (x, y, w, a, notes), (foot, syllables)
#let pair(x0, y0, h, k, ks, j, js) = canvas(x0, y0, 861, h, (at, put) => {
  for (l, s, c) in ((k, ks, [Khom.~t.]), (j, js, [Jos.~t.])) {
    st(at, ..l); syl(at, ..s); lbl(at, x0, l.at(1) + 30, size: 8.8pt, c) }
  brc(at, k.at(0) - 10, k.at(1) - 2, j.at(1) + 50)
})
#let ist(w, a, notes, ..o) = box(width: w * px, height: 4 * a * px, baseline: 1.45 * a * px, st((x, y, c) => place(top + left, dx: x * px, dy: y * px, c), 0, 0, w, a, notes, ..o))

#pagebreak(weak: true)
#nohead
#print-page(97)
#v(20mm)
#align(center, scale(x: 74%, reflow: true, text(size: 21pt, weight: 500, tracking: .05em)[NOTES TO THE LINES FROM THE IRMOI.]))
#v(7mm)
The tables appended to Mezenets's Azbuka have for their aim to set side by side the expositions of the same popevki in different epochs of Russian church singing. Already from a cursory survey of the tables it is seen that our church napevs have suffered changes in the exposition of the texts and of the napevs, and especially in the system of the musical signs. The last of these changes, however, can be called only a gradual perfecting of the Znamenny system, expressed in a more finely divided meaning of the znamena, which shows the separate details of the napevs more clearly, and in a more graceful and systematic manner of writing, which gives each znamya a clearer figure.

Above (p.~30) the sources were explained from which the first 4 sections of the tables are taken.

The 5th, 6th and 7th sections of the tables are the continuation of the text of Alexander Mezenets's "Singing Azbuka"#orig[Азбуки пѣвчей], which presents at first the indications and references that make clear the sense and the aim of the examples, then the examples themselves (see "Part 1: in this part, then, the litsa"#orig[Часть #sl(size: 10pt)[а҃]: въ сей оубо части лица]), and, finally, the interpretations of these examples by easier znamena, or by znamena of the same meaning (see "Part 2: in this same one the rozvody"#orig[Часть #sl(size: 10pt)[в҃]: въ сей же розводы]). In these three sections it is very important to follow first of all the system of the examples in relation to the explanatory text that goes before, and then certain cases in the manner of the "rozvody", that is, of the replacing of some znamena by others.

The system of the examples points at once to the most prominent parts of the napevs of the tones, by the development of the voice in them and by the manner of setting them out in znamena. The rozvody indicate the cases in which the replacing of some znamena by others, and the elucidation of the worth of a Znamenny exposition of the napevs, may be admitted with success in just this way, and not otherwise.

The 8th section is an approximate translation of Mezenets's lines into five-line notes, intended for the reading of those lovers of singing who find it hard to sing by znamena, and for a comparison of Mezenets's singing lines with the exposition of the same lines in the printed "Irmologion with Notes"#orig[Ирмологіи нотномъ] published by the Holy Synod. In this same 8th section runs the numbering of the lines, from No.~1 to No.~83.

For greater clearness I think it necessary to point out that the references "in the margin"#orig[на брезѣ] which Mezenets makes in the Azbuka are headed by the beginnings of the irmoi, although in the "lines" there are often adduced a few words from the middle or the end of the irmoi. So the references that stand in the text of the Azbuka must be understood as indications of the following lines, which answer to them below:
#v(1mm)
#let li(t, o, a, e, st, l, pp: none) = ([#t], [#o], par(first-line-indent: 0pt, hanging-indent: 4mm, justify: false)[#pp#ru(a), _#{e}_ (#st)#box(width: 1fr, inset: (left: 1.5mm), repeat(gap: 2.2mm)[.])], [#l])
#[
#set text(size: 10pt)
#set par(first-line-indent: 0pt, leading: lead(10pt, 11.2pt))
#grid(columns: (15mm, 13mm, 1fr, 35mm), row-gutter: 4.6pt, column-gutter: 1mm, align: (left, left, left, left + bottom),
  ..li([Tone 1.], [Ode 1.], [Христосъ раждается], [Christ is born], [see], [in the Azbuka, ff.~20, 21.]),
  ..li([], [], [Столпомъ огненнымъ], [By a pillar of fire], [arts.~1, 4, 15], [lines Nos.~1 and 2.]),
  ..li([], [], [Поимъ пѣснь новую Богу], [Let us sing a new song to God], [art.~5], [Nos.~3 and 4.]),
  ..li([], [Ode 3.], [Оутверждей словомъ небеса], [Thou who madest firm the heavens by a word], [arts.~5, 21], [Nos.~11 and 12.], pp: print-page(98)),
  ..li([], [Ode 4.], [Рода человѣча], [Of the race of man], [art.~21], [Nos.~13, 14 and 15.]),
  ..li([Tone 2.], [Ode 1.], [Шествуетъ морскую], [He marches through the sea's], [arts.~2, 5, 13], [Nos.~20 and 21.]),
  ..li([], [Ode 1.], [Поимъ Господеви], [Let us sing to the Lord], [art.~4], [No.~22.]),
  ..li([], [Ode 2.], [На камени], [On the rock], [art.~5], [No.~26.]),
  ..li([Tone 3.], [Ode 1.], [Оземленивый море жезломъ], [Who made the sea dry land with the rod], [arts.~3, 12], [No.~40.]),
  ..li([Tone 4.], [Ode 1.], [Явишася источницы бездны], [There appeared the springs of the deep], [art.~15], [No.~44.]),
  ..li([Tone 5.], [Ode 2.], [Вонми небо], [Attend, O heaven], [art.~2], [No.~54.]),
  ..li([Tone 6.], [Ode 3.], [Тебѣ на водахъ], [Thee, who upon the waters], [art.~3], [No.~64.]),
)
]
#v(1.5mm)
To this it must be added that such references to whole irmoi refer sometimes not to the lines placed in the Azbuka, but simply to the parts of the napevs which fit the indications given.

Mezenets's references back, which stand in the tables before the lines, indicate the corresponding chapters in the explanatory text of the Azbuka. (See "Another account"#orig[ино сказаніе], ff.~10–19.)

The numbering of the notes that follow answers to the order of Mezenets's lines, which is shown by the running row of figures in the 8th section, at the translations of each line into five-line notes.

#no(1) The exposition of the Joseph text at the end of the line differs in substance from the one Mezenets indicates, as is seen from the following translation into notes:#tr-fn[The words of the lines are translated with the tables. _Khomovye_ texts are those of the older singing, in which the vowels #ru[о] and #ru[е] are sung in place of #ru[ъ] and #ru[ь] (see p.~35).]
#canvas(56, 655, 865, 92, (at, put) => {
  lbl(at, 150, 678, [Joseph]); lbl(at, 150, 706, [text.])
  st(at, 236, 664.9, 464, 11.60, "e4@301 d4@316 f2@345 e4@376 f4@390 e4@406 d4@420 c4@451 d4@466 e4@481 d4@495 e1@527 e4@556 f4@571 g2@601 f2@630 e1@663", end: true)
  syl(at, 742, "Стол@272 –@312 помъ@322 ѻ҆г@374 —@412 нен@442 –@478 нымъ@496 и@554 ѻ҆б@574 –@608 ла@618 –@642 комъ.@652")
})
The closed middle statiya #g("n98-a"), which ends Mezenets's line (see the reference to article~4), is set out rightly, but is not met with in any of the other redactions. The reference to art.~9 concerns the strela poezdnaya (over the syllable #ru[«ог#emph[нен]нымъ»]), as a returning znamya of four voices.

The exposition of the 15th c.~and of the time of Patriarch Filaret points to a shortening of this popevka, which is set out only in the words #ru[«Столпоме огненыиме»]. And indeed the continuation, in the words #ru[«и облакоме»], answers wholly to the napev of the further words of this irmos, #ru[«израиля наставлей»], "Thou who didst guide Israel" (see the Syn.~Irm., No.~12, f.~4 verso).

The khomovye lines are read alike, in the following way:
#canvas(56, 996, 865, 90, (at, put) => {
  st(at, 234, 1006.3, 515, 11.55, "e2@300 c4@331 d4@346 e4@361 d4@376 e1@408 c4@437 B4@451 c4@467 d4@481 e2@511 f4@541 e4@556 d1@587 d2@614 e2@645 d2@675 d2@705 d2@735")
  syl(at, 1081, "Стол@262 –@300 по@310 —@344 ме@378 ѻ҆г@412 –@442 не@450 –@472 ны@480 –@510 и@519 –@538 ме@551 и҆@594 ѻ҆б@611 –@642 ла@651 –@676 ко@685 –@708 ме.@717")
})
The endings of the napev (#ru[«огненыи#emph[ме]»]) have no closed statiya, and consequently not the movement #ist(91, 11.9, "d1@23 d2@37 c2@67", bar: false, cl: false), which agrees with the exposition in the Syn.~Irmologion.

The zmiitsa (see #ru[«#emph[ог]неннымъ»]) is indicated and set out in Mezenets without a lomka, which is more correct (see the Syn.~Irm.); this zmiitsa, however, is not met with in the old texts.

#print-page(99)#no(2) The lomka of the bright kryuk #ist(73, 12, "e4@20 g4@50", bar: false, cl: false) in the word #ru[«колес#emph[ни]цы»], "chariots", is a characteristic part of this popevka, which in the old collections of litsa is called "rafatka polnaya"#orig[рафатка полная]. It is to just this lomka that the reference in the 2nd article of the Azbuka (f.~10) belongs: "in Tones 1 and 5 the bright kryuk in a certain litso is sung on two degrees of the voice, with an intention of its own"#orig-fn[въ 1-мъ же и 5-мъ гл. свѣтлый крюкъ въ нѣкоемъ лицѣ поется во двѣ гласовныя степени, своимъ намѣреніемъ]\; and the indications in the margin have in view, besides the line now examined, also line No.~54, from the irmos of Tone~5 #ru[«Вонми небо»], "Attend, O heaven", adduced in the words #ru[«насъ ради отъ Дѣвы воплотившагося»], "for our sake made flesh of the Virgin".

The khamila in the Joseph exposition is nowhere confirmed (see #ru[«Фарао#emph[не]»]).

The middle kulizma #g("n99-a") (cf.~Nos.~22, 39, 52, 59, 66), kept in all the old redactions, but after all retained as a rozvod in the Jos.~and Mez.~expositions and in the Syn.~Irm., is set out in an interesting way by kryuki in the words #ru[«#emph[по]крывъ»] and #ru[«#emph[по]кры»], "covered". (Cf.~the #ru[«Кругъ ц.~др.~зн.~пѣнія»] published by the Society of Lovers of Ancient Literature, f.~453 verso.)

#no(3) In the old texts, because of the superfluous syllable in #ru[«#emph[вос]поемъ»] (in the new: #ru[«поимъ»], "let us sing") and of the want of a syllable in the word #ru[«нову»] (see #ru[«новую»], "new"), the napev is changed thus:
#canvas(38, 534, 855, 200, (at, put) => {
  lbl(at, 88, 576, [Khomovye texts:]); lbl(at, 88, 679, [Joseph text:])
  st(at, 289, 545.9, 422, 11.45, "g2@339 f2@369 e2@399 e4@430 d4@445 f2@503 e2@534 d4@564 c4@579 d4@609 e4@625 f2@638 e1@671 d1@700")
  syl(at, 624, "вос@316 –@345 по@353 –@377 и@387 –@401 мо@412 пѣс@470 –@505 не@513 но@548 —@574 воу@590 Бо@640 –@668 гоу@676")
  st(at, 288, 648.5, 423, 12.12, "e4@339 d4@354 e4@384 f4@400 g2@429 f2@442 e4@473 d4@488 f2@517 e2@532 d4@562 c4@578 d4@608 e4@623 f2@636 e1@669")
  syl(at, 728, "вос@323 –@358 по@371 –@399 емъ@408 пѣснь@442 но@502 —@530 вꙋ@549 Бо@590 —@622 гꙋ@648")
})
Such shiftings of the syllables of the text, under a napev that is sufficiently kept, are met with constantly. The khomovoe exposition, however, is more correct at the end (see the whole notes _mi_, _re_), for this popevka is one of the usual closing endings of the hymns of Tone~1, which as a separate litso was called "pastela"#orig[пасте́ла].

Mezenets's indication "in the 5th article"#orig[въ є статіи] (see also f.~11), "in Tone~1 in place of a skameitsa (that is, a quiet one), Ode~1: Let us sing to the Lord a new song"#orig-fn[въ а гл. вмѣсто скамеицы, (т. е. тихой), пѣснь а: Поимъ Господеви пѣснь нову], belongs to the golubchik tikhy which is met with at the end of this irmos, at the syllable #ru[«наставль#emph[ше]му»], in the popevka called "podkladka vozvodnaya"#orig[подкладка возводная] (see the #ru[«Кругъ»], ff.~451 verso and 452):#tr-fn[#ru[«Ногами немокрыми наставльшему»], "to Him who guided (them) with feet unwetted".]
#canvas(38, 938, 865, 160, (at, put) => {
  put("n99-1")
  syl(at, 1023, "но@222 –@254 га@266 –@296 ми@308 не@354 –@392 мо@404 —@442 кры@468 –@508 ми@517 на@580 –@604 ставль@611 —@682 ше@708 –@740 мꙋ@748")
  at(139, 1062, rotate(-90deg, reflow: true, text(size: 9.6pt)[or:]))
  st(at, 165, 1037.4, 625, 11.90, "e2@246 g2@291 e2@336 e2@380 f4@425 e4@441 d2@454 e2@500 d1@547 c2@605 d2@649 c4@680 B4@694 c2@724 d2@738 e1@770")
})
This popevka, rightly set out here, is however adduced in the Syn.~Irmologion (f.~3) quite otherwise:
#canvas(38, 1150, 855, 94, (at, put) => {
  st(at, 189, 1161.0, 555, 11.75, "e2@254 e4@285 g4@301 e2@329 e2@360 e2@390 d4@420 B4@434 c4@465 e4@480 e4@510 d4@525 d4@555 B4@569 c4@585 B4@599 c4@630 d4@645 e4@660 d4@674 e1@720")
  syl(at, 1239, "но@244 –@274 га@286 –@310 ми@316 не@346 –@370 мо@376 кры@398 –@434 ми@448 на@490 —@516 ставль@536 –@601 ше@614 —@654 мꙋ@690")
})

#print-page(100)#no(4) In the rozvod in Mezenets (#ru[«про#emph[славися]»], "is glorified") the litso, the so-called "dolinka menshaya"#orig[долинка ме́ньшая], "the lesser valley", or, otherwise, "kolybelka"#orig[колыбелка], "the little cradle":
#canvas(38, 174, 855, 64, (at, put) => {
  put("n100-a"); put("n100-b")
  lbl(at, 390, 206, [or in the middle]); lbl(at, 390, 232, [of the hymns:])
})
#par(first-line-indent: 0pt)[is adduced, because of the mark "kachka"#orig[ка́чки] which stands at the small polukulizma, in the following way:]
#canvas(38, 312, 855, 62, (at, put) => {
  lbl(at, 444, 349, [and not so:])
  st(at, 192, 321.3, 225, 11.70, "d8@258 c8@272 B4@303 c4@333 B4@348 A1@380 G1@410", beam: 1.2)
  st(at, 574, 320.0, 185, 11.87, "d4@640 B4@655 c4@670 B4@685 A1@718 G1@748")
})
The latter rozvod is nevertheless used very often, even for the most part, although it does not show itself to be the more correct (see also in Razumovsky, #ru[«Церк.~пѣніе въ~Р.»], p.~290). In place of the kachka the mark "udarka" is very often used in this litso. It is worthy of remark that the original type of this litso, in the word #ru[«прозябшую»], "sprung" (in the theotokion of Tone~1 #ru[«Всемірную славу»], "The glory of all the world"), was set out in the old khomovye manuscripts with a strela kryzhevaya, and with a khamila at the end:#tr-fn[#ru[«отъ человѣкъ прозябшую»], "sprung from among men".]
#canvas(38, 540, 855, 92, (at, put) => {
  put("n100-c"); syl(at, 628, "о@127 то@145 че@181 ло@208 вѣ@237 ко@265 про@307 зя@343 бо@370 шоу@396 ю@440")
  st(at, 489, 550.6, 255, 11.45, "d8@555 c8@570 B4@585 c4@600 B4@614 A2@644 c2@659 B4@675 B4@705 A2@720", beam: 1.2)
  syl(at, 628, "про@526 –@558 зѧб@566 —@610 шꙋ@636 —@668 ю.@698")
})
This popevka, the so-called "dolinka srednyaya"#orig[долинка средняя], "the middle valley", is taken as the best in Potulov's Manual#orig[Руководствѣ] (p.~197), where the polukulizma is likewise set out rightly at the beginning by two eighths. The khamila (#ru[«прозяб#emph[шую]»]) is sung here in an exceptional way, not in agreement with the ordinary rozvod of this znamya in Tones 1 and 5. (Cf.~also the end of line No.~51.)

Mezenets's remarks "on the golubchik for a skameitsa and the strela gromnaya for a statiya"#orig[о голубчикѣ за скамеицу и громной стрѣлѣ за статію] belong to the rozvod of this line. It is worthy of remark how well the notation of this line has been kept in the khomovye expositions and in the 12th century.

#no(5) The Joseph exposition is read thus:
#canvas(38, 878, 855, 96, (at, put) => {
  st(at, 151, 889.4, 635, 11.62, "e4@212 d4@227 e4@257 f4@271 e4@301 d4@316 c4@346 d4@361 e4@376 d4@391 e1@423 d2@450 e4@481 f4@496 g2@510 g2@555 g4@585 f4@600 g2@644 d4@674 f4@689 d4@704 e1@736 d1@766")
  syl(at, 969, "Пре@205 –@243 оу@254 –@282 кра@293 –@328 шен@338 —@382 на@412 бо@440 –@469 же@478 —@508 ствен@526 –@573 но@580 —@611 ю@636 сла@668 —@703 во@722 –@746 ю.@754")
})
#par(first-line-indent: 0pt)[and both the khomovye in this way:]
#canvas(38, 1009, 855, 94, (at, put) => {
  st(at, 167, 1020.6, 615, 11.45, "e2@232 e4@263 f4@278 e4@308 d4@322 c4@352 d4@367 e4@383 d4@398 e1@430 d2@457 e4@488 f4@503 g4@592 f4@608 g2@637 e4@667 f4@683 d4@698 e1@729 d1@760")
  syl(at, 1098, "Пре@210 –@248 оу@256 –@282 кра@292 –@327 шен@336 –@378 на@410 Бо@438 –@469 жі@478 —@512 —@552 е@588 —@604 ю@626 сла@658 —@692 во@713 –@737 ю.@746")
})
In Mezenets's exposition the stress is for some reason carried over to the syllable #ru[«кра́»], and in consequence of this the exposition in kryuki (right in its own way) is changed so that an essential part of the popevka, over the one word #ru[«преукраше́нная»], "richly adorned", the so-called "rutka"#orig[рутка], is lost; for the strela poezdnaya (#ru[«ше́»]) is shut out of the notation, and the leading of the voice that goes before it, made up of a skameitsa and a palka (#ru[«укра»]), is replaced by a zmiitsa alone.

#print-page(101)The two lomki indicated in the S.~Irmologion are not confirmed by the Znamenny expositions. This popevka, the so-called "treslovna"#orig[тресловна], does nevertheless belong to Tone~1, but in a wholly different notation. For example:#tr-fn[#ru[«Твоя побѣдительная десница»], "Thy victorious right hand".]
#canvas(38, 212, 865, 154, (at, put) => {
  put("n101-1"); st(at, 172, 281.9, 615, 11.62, "e4@257 d4@272 f2@316 e2@361 d2@405 e2@451 e2@495 e4@541 c4@556 d4@600 f4@615 e4@660 d4@675 c2@719 d2@734 e1@781")
  syl(at, 361, "Тво@238 —@273 ѧ@296 по@341 –@367 бѣ@381 –@411 ди@424 –@455 тел@463 —@500 на@528 —@557 ѧ@582 дес@642 –@682 ни@706 —@733 ца.@760")
})
The end of this line in Mezenets, with its characteristic triplet (see the Azbuka, f.~11, in the margin at the bottom, and the remark before the line: "a perevodka on three degrees"#orig[переводка въ три степени]), forms a popevka of its own, the so-called "koleso"#orig[колесо], "the wheel", which is signified by just these znamena: #g("n101-a") (see below Nos.~13, 18). Another such leading of the voice by a triplet, the same in its build and likewise with a perevodka on three degrees, but different in the arrangement of the tones, is (see art.~22 in the Azbuka) the sequence of a perevodka, a klyuch and a chelyustka, for example:
#canvas(38, 530, 855, 46, (at, put) => { put("n101-b") })
(Cf.~below Nos.~24, 32 and 65; see also in Raz., #ru[«Церк.~пѣніе въ~Р.»], p.~292, the 3rd line, and p.~291, the 7th line.) Both of these very similar litsa, however, are sung in different tones with certain changes. (For example see below Nos.~41, 47.)

#no(6) This irmos is not met with in the ancient singing manuscripts. The litso is one of the most used at the beginning and in the middle of hymns of Tone~1.

#no(7) The khomovoe exposition begins directly with the strela svetlotikhaya; it is worthy of remark that in place of the palka there stands in both the khomovye redactions a simple strela, answering as it were to a whole note. But all the expositions differ only very slightly.

#no(8) This popevka, "zadevets"#orig[задѣвецъ] or "koloda"#orig[колода], "the log" (cf.~#ru[«Се исполнися»], "Behold, there is fulfilled", of Tone~1 in the Octoechos), is evidently adduced by Mezenets in order to compare its end with the ending on a khamila in the preceding line.

The strela mrachnotikhaya with an oblachko (#ru[«нивъ»]) is set out rightly here.

Irmos No.~19 of the Syn.~Irmologion is not met with in the ancient singing manuscripts.

#no(9) The beginning of this line repeats line No.~6; unfortunately, in this example, adduced to explain the strela prostaya with an oblachko, which is even set out twice in Mezenets (see #ru[«Богъ»], and in the Jos.~text #ru[«азъ»]), this znamya #g("n101-c") has come out very unclear, as though it were a strela mrachnaya. The rozvod marked "another"#orig[инъ] is not adduced in notes a second time, for the second rozvod repeats the first literally, note for note, and differs only in the explanatory use of the znamena, namely: in place of the bright statiya with an oblachko (#ru[«Богъ»]), by its rozvod in kryuki, and in place of the palka (#ru[«азъ»]), by the use of a stopitsa.

Independently of the shifting of the words (cf.~Jos.~#ru[«азъ есмь Богъ»], "I am God"), the second part of this line in the khomovye expositions, which are like each other, differs considerably from that in the later true-speech ones:
#print-page(102)
#canvas(38, 117, 855, 160, (at, put) => {
  lbl(at, 122, 158, [Filaret:]); lbl(at, 122, 255, [15th c.])
  st(at, 210, 127.6, 525, 11.97, "e2@275 f4@291 g4@306 e2@334 e4@365 d4@380 e2@410 e2@439 d1@472 c2@500 d2@529 c4@560 d4@575 e2@604 d4@634 c4@649 d2@663 e2@694 d1@726")
  syl(at, 207, "Ви@255 —@284 ди@305 –@334 те,@344 ви@385 –@411 ди@418 –@442 те,@450 ꙗ҆@484 –@508 кѡ@516 а@546 —@560 зо@580 є҆сме@610 Бо@668 –@696 го.@704")
  st(at, 211, 226.2, 525, 11.53, "e2@277 f4@292 g4@307 e2@337 e4@368 d4@382 e2@413 e2@443 d1@474 c2@503 d2@532 c4@563 d4@578 e2@608 c2@637 d2@666 e2@697 d1@729")
})
The like conclusions of both halves of this line, #g("n102-a") and #g("n102-b"), cannot be sung otherwise than alike.

#no(10) This line elucidates the performance of the small pauk in Tone~1. The note _mi_ at the beginning of the line in the Syn.~Irm.~with notes, and the bright kryuk in the Filaret exposition (#ru[«вла#emph[ды]ко»], "O Master"), are mistakes.

#no(11) This irmos is not met with in the ancient singing manuscripts. The exceptional rospev of the skameitsa with a lomka, because of the chashka that comes after it, is indicated by Mezenets in the margin at article~5, on the skameitsy; this case is set over against the rospev of line No.~14.

#no(12) This kulizma (cf.~in Razum., #ru[«Церк.~пѣніе въ~Р.»], p.~290, the 1st line) is distinguished by this, that in its rospev the statii are written not after a palka but after a slozhitiya; this kulizma is used only in Tones 1 and 4.

#no(13) The word #ru[«земльна»], "of the earth" (12th c.), is rendered in the khomoniya as #ru[«земена»] (the letter~#ru[л] being left out), and was then replaced by the less expressive #ru[«человѣча»], "of man". It is worthy of remark that the dva v chelnu is replaced in all the later redactions by a khamila. With the end of the line cf.~above No.~5, and with the interpretation of the khamila line No.~7; the whole line bears the name "ometka srednyaya"#orig[оме́тка средняя]. At the perevodka (#ru[«обнов#emph[ле]ніе»], "renewal") a cinnabar podvertka is indicated in Mezenets.

#no(14) In the rozvod of this line the chashka is sung with a lomka, and the skameitsa that comes after it, although it is a znamya "of two degrees of the voice upwards"#orig[двугласостепенное горѣ], is nevertheless performed on one degree. This line, adduced as an example for Tone~1, has been kept exactly in all the expositions, and is a litso performed separately, the so-called "merezha polnaya"#orig[мережа полная], "the full net",
#canvas(38, 850, 855, 124, (at, put) => {
  lbl(at, 40, 886, [which has in Tones 2 and 6 the figure:]); put("n102-c")
  lbl(at, 190, 946, [and in all the others:]); put("n102-d")
})
#par(first-line-indent: 0pt)[(cf.~in Tone~2 No.~20, Jos.~#ru[«сухъ явися»], "was seen to be dry", and No.~21; in Tone~3 No.~43, khom.~#ru[«израиля»]\; No.~59, No.~83; see also in Raz., p.~290 at the foot and p.~291 at the head).]

#no(15) The Joseph exposition is sung thus:
#canvas(38, 1052, 855, 98, (at, put) => {
  st(at, 187, 1067.3, 565, 11.80, "c4@253 A4^@266 B4@297 c4@313 d2@341 c4@372 d4@387 c4@417 B4@432 c2@463 d2@476 e1@510 e4@538 f4@553 g2@583 e1@614 d4@642 e4@658 f2@686 e2@702 d1@734")
  syl(at, 1146, "и҆з@246 го@289 –@315 ры@324 дѣ@356 —@408 вы@454 –@486 ѧ@496 и҆@576 –@590 зы@598 –@626 де@634 лю@676 –@704 демъ.@710")
})
#par(first-line-indent: 0pt)[that is, in the first words, #ru[«изъ горы дѣвыя»], "out of the virgin mountain", the whole popevka is set out in full. Here one may see a case of a rozvod of a stopitsa with an ochko by a lomka; in Mezenets's rozvod the interpretation of the strela is interesting. The old redactions of this line differ very much among themselves.]

#print-page(103)#no(16) I have not found an irmos with these words and this napev, either in the old manuscripts or in the Syn.~Irmologion with Notes. The "difference"#orig[различіе] which Mezenets indicates belongs to the polukulizma over the syllable #ru[«гор#emph[не]ю»] (see in the Azbuka art.~17), and is an example of the last interpretation, where this znamya is sung "elsewhere for a slozhitiya (with a zapyataya) and a podchashie"#orig[индѣ – за сложитію (съ запятою) и подчашіе].

In the #ru[«Знаменія осмогл.~пѣнія»] (f.~18), however, this line is adduced with a brisk rozvod of the _middle_ polukulizma:
#canvas(38, 302, 855, 144, (at, put) => {
  put("n103-1"); st(at, 160, 371.3, 615, 11.78, "g2@209 f4@254 g4@270 a2@313 g2@345 g8@390 f8@405 e4@420 f4@464 d4@479 e4@525 f4@539 g2@584 f4@629 e4@645 d1@691 c1@736", beam: 2.6, end: true)
  syl(at, 442, "Ꙗ@200 —@224 ко@243 гор@302 —@351 не@386 —@433 —@473 ю@514 глꙋ@563 —@598 би@619 —@650 но@670 —@701 ю.@718")
})

#no(17) The rozvod of the small polukulizma is interpreted in this line like the preceding one, but with the addition of a whole statiya, which gives this place a character of completeness. A comparison of Mezenets with the Syn.~Irmologion with Notes points to a division of the statiya (#ru[«ужа#emph[са]ются»], "tremble"), and to a wholly superfluous exposition of this irmos a fourth lower.

It is worthy of remark that this same small kulizma is set out by a rozvod in the Jos.~text, while in the #ru[«Кругъ»] (f.~477 verso) it is adduced with a tryaska (cf.~the khomovye expositions):
#canvas(38, 606, 855, 106, (at, put) => {
  put("n103-2"); syl(at, 701, "Е@208 —@232 го@290 же.@382"); lbl(at, 468, 657, [or:])
  st(at, 542, 631.0, 197, 11.42, "g1@610 a2@637 g2@654 g8@684 f8@700 e4@715 f2@728", beam: 2.4)
  syl(at, 708, "Є҆@589 –@611 го@622 –@650 же.@664")
})
This same place, and with this same rospev, but with an indication of the _middle_ polukulizma, is indicated in the #ru[«Знаменія осмогласнаго пѣнія»] (f.~18 verso).

#[
#set par(leading: lead(body-size, 13pt), spacing: lead(body-size, 13pt))
#no(18) In this line there are two cases of a rozvod by a lomka of a stopitsa with an ochko (#ru[«ви#emph[дѣн]ную»], "seen", and #ru[«іезекі#emph[и]лемъ»], "by Ezekiel"; cf.~line No.~15).

The zmiitsa (#ru[«дверь»], "door") is sung here on three voices; worthy of remark is the use of this znamya in place of those which mean almost the same: the middle polukulizma #g("n103-a") in the khomovye redactions, and the dva v chelnu #g("n103-b") in the Resurrection Irmologion; for this reason the whole note _re_ in the exposition of the Syn.~Irmologion with Notes is wrong. The rozvod of the small polukulizma #g("n103-c") (cf.~the old texts in the word #ru[«Іезекилемъ»]) by a strela kryzhevaya with an oblachko is the 3rd interpretation of this znamya in Tone~1 (see Nos.~16 and 17). The exposition of this line is marked in the Joseph text by a likeness of the napev, but with a shifting of the syllables of the text, and in the khomovye texts by a peculiarity of the napev. For example:
]

Joseph text (cf.~Mez.~and the Syn.~Irm.):
#canvas(38, 1042, 855, 96, (at, put) => {
  st(at, 79, 1056.6, 758, 12.08, "e4@145 f4@160 g2@188 e2@218 f4@234 e4@249 d4@278 B4@293 c4@323 d4@339 e2@368 d4@398 e4@414 d2@427 g2@458 f4@488 g4@503 a2@531 f4@563 g2@578 f4@594 e4@624 d4@639 e4@670 f4@684 g2@713 e4@744 f4@759 d4@774 e1@791 d1@820", end: true)
  syl(at, 1133, "Те@142 –@168 бе@175 ви@212 —@242 дѣ@266 –@297 нꙋ@306 –@341 ю@354 дверь@378 і҆@447 —@463 е@480 —@498 зе@513 –@543 кї@556 —@582 и@609 —@630 лемъ@646 про@692 –@722 ро@729 —@760 комъ.@781")
})
Khomovoi text:
#canvas(38, 1166, 855, 96, (at, put) => {
  st(at, 74, 1179.4, 803, 11.90, "g2@139 f2@169 g2@199 e2@229 e2@259 f4@274 e4@289 d2@318 e2@349 d4@380 e4@395 d2@409 d2@438 e4@469 f4@484 g2@514 f4@543 d4@559 e4@589 f4@604 g2@634 f4@664 g2@679 f4@694 e4@725 d4@739 e4@769 f4@784 d4@799 e1@830 d1@861", end: true)
  syl(at, 1257, "Те@124 –@150 бе@156 ви@182 –@205 дѣ@211 –@241 нꙋ@250 —@281 ю@299 две@322 –@354 ре@362 и@424 —@442 е@462 —@476 зе@493 –@522 ке@536 и@582 —@600 ле@616 –@642 мо@650 про@708 –@742 ро@760 –@787 ко@802 –@826 мо.@834")
})
#print-page(104)The end of these lines is the popevka "koleso", indicated above in the note to line No.~5. The razdelnorechie in the words #ru[«Іезекиле#emph[мо] пророко#emph[мо]»] is evidently wrong.

#no(19) The Joseph text is adduced here separately, in the napev that has become established, which does not agree with the one set out in the #ru[«Кругъ»] (f.~486 verso), where this line is set out in a wholly similar way to Mezenets's redaction, except for the palka (#ru[«глу#emph[би]нѣ»], "to the deep"), which is replaced by a stopitsa with an ochko. The translation into notes of the text placed here is the following:
#canvas(46, 334, 865, 94, (at, put) => {
  st(at, 289, 345.6, 405, 11.53, "f4@355 e4@370 d2@399 e4@416 f4@431 g1@462 f4@491 d4@506 e4@536 f4@551 g2@565 f2@594 e2@610 f4@640 e4@655 d2@669")
  syl(at, 423, "Глꙋ@342 –@378 би@388 —@412 нѣ@436 ѿ@482 –@504 крылъ@512 є҆сть@578 дно.@638")
})
The beginning of such a napev meets with confirmation in the khomovye expositions, which evidently consist of a repetition of the 1st litso. For example, the text of the 15th c.~(cf.~the Filaret t.):
#canvas(46, 490, 865, 92, (at, put) => {
  st(at, 225, 506.4, 535, 11.98, "f4@276 d4@291 e4@321 f4@336 g1@367 e2@410 e2@440 f2@484 f2@514 e2@545 e2@575 f4@605 d4@620 e4@650 f4@665 g2@710")
  syl(at, 577, "Глꙋ@268 –@304 би@314 –@338 нѣ@346 о@400 –@415 то@424 кры@460 –@493 ло@500 е@536 –@552 сте@558 де@594 –@622 но@636")
})
In Mezenets's rozvod, in the word #ru[«#emph[от]крылъ»], "uncovered", the bright podchashie is sung with a lomka. All the lines of the Syn.~Irmologion in Tone~2 are set out a fourth lower.

#no(20) The Josephite text is sung thus:
#canvas(46, 690, 865, 334, (at, put) => {
  st(at, 60, 706.1, 795, 11.98, "f4@127 e4@143 f4@173 g4@188 f4@218 e4@233 d2@261 e4@293 f4@307 g1@338 a2@380 g1@413 a2@440 a4@472 g4@487 f2@515 e2@546 d1@578 f4@607 g4@622 a2@650 f4@682 a4@697 g4@758 e4@773 f1@804 g1@833")
  syl(at, 785, "Пꙋ@111 —@142 ть@164 мор@192 –@229 скі@236 —@282 и@316 вол@352 –@384 нꙋ@390 –@420 ѧ@426 –@443 сѧ@454 пѣ@484 –@515 на@521 –@546 ми@553 сꙋ@626 –@655 хъ@665 ѧ@751 —@772 ви@790 –@814 сѧ@824")
  st(at, 61, 822.0, 850, 11.58, "f4@142 e4@158 f4@188 g4@203 a2@231 a2@265 f4@292 a4@307 g4@337 e4@352 f1@383 g1@413 f4@442 e4@457 f4@487 e4@502 d1@533 e2@561 f2@575 g1@607 g2@636 a2@664 g4@696 f4@711 g2@740 a2@754 g2@785 g4@816 -b4@845 a1@873 g1@901")
  syl(at, 902, "из@141 –@170 ра@186 —@219 иль@246 ты@284 прї@330 –@360 ем@366 –@392 лѧ@400 си@449 —@480 нѧ@522 же@556 пꙋ@588 –@617 чи@624 —@660 —@702 на@738")
  st(at, 61, 938.0, 465, 11.50, "g4@113 f4@128 g4@158 a4@173 -b2@203 a4@233 g4@248 f2@262 a2@306 g4@338 a4@353 g4@383 e4@398 f2@427 e4@459 f4@474 g2@503")
  syl(at, 1018, "три@97 –@132 ста@146 —@188 ты@217 є҆@292 —@309 ги@328 —@366 пет@400 –@436 скі@446 –@479 ѧ@490")
})
This exposition differs very little from the one found in the #ru[«Кругъ»], on f.~486 verso. The part of the napev in the words #ru[«Путь морскій волнуяся пѣнами»], "the path of the sea, that surged with foam", is the popevka called "odnokolets"#orig[одноколецъ]\; in the words #ru[«сухъ явися»], "was seen to be dry", and #ru[«ты пріемля»], "taking thee", the litso "merezha" is repeated twice (cf.~above No.~14), in the interpretation for Tone~2. It is understandable that this litso, while keeping the napev, is set out (see Mez.) under another text by other znamena. The khomovye expositions repeat this popevka exactly (see further on No.~43). In the words #ru[«синя же пучина»], "and the blue deep", there are the so-called "lower curls"#orig[кудри нижнія] (#ru[«#emph[синя]»]), and the "ploshchadka"#orig[площадка] (see #ru[«пучина»]), or "pont"#orig[понтъ], "the sea". The "palka vozdernutaya" (#ru[«синя»]), which justifies the name of the popevka "lower #print-page(105)curls", is found in the exposition of the 12th century; here there has also been kept the zapyataya with a kryzh, to which Mezenets points at the end of the 2nd article.

The "pont" is the ordinary popevka "ploshchadka", the essence of which consists in the rospev of the bright statiya in such a manner:
#canvas(38, 228, 855, 60, (at, put) => {
  st(at, 314, 237.2, 315, 11.87, "c2@391 d2@420 e2@451 d2@479 d.@497 f4@526 e1@558 d1@588")
})
This popevka is ordinarily set out in Tones 2 and 6 in the following manner:
#canvas(38, 334, 855, 44, (at, put) => {
  lbl(at, 88, 359, [Tone~2.]); put("n105-a"); lbl(at, 478, 359, [Tone~6.]); put("n105-b")
})
Here, as is understandable, the performance in Tone~6 is indicated by the marks one soglasie higher. (See article~3 in the Azbuka, "Of the bright statiya"#orig[о свѣтлой статіи].)

The references from Mezenets's Azbuka point to the zmiitsa (#ru[«явль#emph[шу]юся»], "that was made manifest") and to the strela gromotresvetlaya (without a token, in the word #ru[«три#emph[ста]ты»], "the captains"). The difference between the exposition in Mezenets and in the Syn.~Irmologion is insignificant. It deserves attention that in the Filaret exposition the popevka over the word #ru[«пѣнами»], "with foam" (with a khamila), is repeated with the same znamena over the word #ru[«крѣпокою»], "mighty", in line No.~21.

#no(21) The Joseph text presents at the end of this line an essential difference from the exposition in Mezenets and from the old redactions (cf.~also the #ru[«Кругъ»], f.~487):#tr-fn[#ru[«Десницею владычнею»], "by the Master's right hand".]
#canvas(38, 611, 855, 96, (at, put) => {
  st(at, 236, 622.3, 466, 11.68, "e4@289 f4@304 g2@333 f2@363 e4@394 d4@409 e2@423 f4@453 e4@469 d4@498 c4@513 d2@542 d4@573 B4@588 c4@619 d4@634 e2@648 d1@679")
  syl(at, 702, "дес@284 –@316 ни@324 —@357 це@395 —@424 ю@454 вла@490 –@518 дыч@526 —@574 не@618 —@645 ю.@670")
})
But the litso "merezha polnaya", set out rightly in Mezenets, must stand in just this place; it is one of the most used in Tones 2 and 6:
#canvas(38, 778, 855, 56, (at, put) => { put("n105-c") })
The characteristic end of this litso, _ut, ut, re, mi, re_, is also the chief mark of the litsa "svyazni"#orig[связни] (see the note to line No.~22) and of the so-called "kichigi"#orig[кичиги] (see in Raz., #ru[«Церк.~П.~въ~Р.»], p.~297, the 2nd line above). In the "merezha" there is used a skameitsa with an ottyazhka (see #ru[«вла#emph[ды]чнею»]), which is performed, in Mezenets's words, "with an intention and rozvod of its own, together with the other znamya"#orig[своимъ намѣреніемъ и розводомъ, со прочимъ знаменемъ вкупѣ] (see in the Azbuka f.~12; see also line No.~59). See also the variant readings and the analysis of the napev of this irmos in D.~V.~Razumovsky, #ru[«Теорія и практика ц.~пѣнія»], _The Theory and Practice of Church Singing_, pp.~20–21.

#no(22) This line has been kept very exactly in all the expositions. By comparing the beginning, which differs in the number of syllables, it is easy to see the manner that was used of applying the napev to the text:#tr-fn[#ru[«(Отъ) работы»], "out of bondage".]
#canvas(38, 1084, 855, 170, (at, put) => {
  st(at, 253, 1095.9, 286, 11.62, "g2@318 g4@350 f4@364 g4@395 a4@409 g4@440 f4@454 e4@484 f4@498 g2@513")
  syl(at, 1176, "О@321 –@340 то@352 ра@400 —@423 бо@442 —@468 ты@489 —@520"); lbl(at, 556, 1176, [Filaret text.])
  syl(at, 1211, "Ѿ@321 ра@354 —@378 бо@398 —@424 ты@445 —@484 —@511"); lbl(at, 556, 1211, [Joseph text.])
  syl(at, 1246, "Ра@352 —@380 бо@404 —@429 ты@449 —@490 —@516"); lbl(at, 556, 1246, [Mezenets.])
})

#print-page(106)In the Znamenny exposition there deserve attention (in the word #ru[«#emph[рабо]ты»]) the replacement of a skameitsa and a chashka (15th c.), and of a skameitsa and a stopitsa with an ochko (Filaret t.), by a zmiitsa (Jos.~and Mez.); the reverse replacement, of a zmiitsa by a skameitsa and a chashka, is found in the word #ru[«му#emph[чащы]я»], "the tormentors" (Jos.~and Mez.), and #ru[«му#emph[чаща]я»] (15th~c.~and Fil.~t.).

The middle kulizma #g("n106-a") in Tones 2 and 6 is sung _in the middle of the napev_ just as the translation of this line into notes indicates, in the word #ru[«избавивъ»], "having delivered". The singing of the same kulizma _at the end of the napev_ is indicated by Mezenets in lines Nos.~60 and 66, of Tone~6.

The litso #g("n106-b") is the most used in Tones 2 and 6, the so-called "closed povertka"#orig[повертка закрытая]\; in it the closed statiya, or "fotiza"#orig[фотиза], or "krikella"#orig[крикелла] (Raz., #ru[«Церк.~п.~въ~Р.»], pp.~273 and 293), is sung out "on eight _soli_"#orig[на восемь соле́й] (that is, notes). This exposition belongs to the "Usolye master singing"#orig[Усольскому мастеропѣнію]. Characteristic in this rozvod is the separate succession of the two quarters _re ut_, and then of the quarter _re_ with the whole note _mi_, which are indicated by Mezenets in the slozhitiya and then in the strela kryzhevaya with an ottyazhka. Therefore this popevka must be divided into two parts, with an unsymmetrical stress in the second half upon the sound _re_:
#canvas(38, 549, 855, 78, (at, put) => {
  st(at, 354, 559.0, 286, 11.55, "f2@420 e1@453 d2@480 d4@511 c4@526 d4@570 e1@588 d1@617")
  labs(at, 611, size: 9pt, (514, [_a_]))
})
The absence of a syllable of the text at the note _re_ (see the letter _a_) does not, however, permit one to join this note to the preceding half note _re_, as for example #h(1mm)#ist(115, 11.8, "d2@46 d.@63 c4@92")#h(1mm), since both these notes must be separate, for they are expressed by different znamena. Such cases of a separate repetition of the same note (without syllables upon them) are very frequent. For example:
#canvas(38, 766, 855, 142, (at, put) => {
  put("n106-c"); st(at, 218, 826.1, 545, 11.70, "e2@283 d2@297 c4@329 c4@359 d4@374 e4@389 d1@405 |@449 c2@494 B4@509 B4@540 A2@554 |@598 B4@644 c4@660 d4@674 e4@690 e4@721 d1@737")
  let w(x, c) = at(x, 903, centred(text(size: 9pt, c)))
  w(335, ["skazni"]); w(518, ["khamila", in Tones 2 and 6]); w(706, ["derbitsa"])
})
The second rozvod of #g("n106-d", s: .88) (see #ru[«враги»], "the enemies") is probably an interpretation of this litso in Christianin's rospev.

The meaning of the strela kryzhevaya with an ottyazhka indicated above is kept in this rozvod also. (See also line No.~58.)

#no(23) In this line the chashka is set out, by a lomka, with a skameitsa (see #ru[«возоп#emph[ій]»], "cry out"), and the skameitsa is sung on one degree, wholly as above in line No.~14. The great pauk (which must stand here; cf.~all the other expositions) is set out in accordance with its napev in Tone~2. The marks in the rozvod of this line are given a soglasie lower.

#no(24) This irmos is not met with in the Znamenny manuscripts; the rozvod of the truba (#ru[«Поя»], "singing") consists here of 4 degrees. The klyuch is interpreted in the rozvod by a dark statiya. The popevka "koleso" #g("n106-e", s: .88), consisting of a perevodka, a klyuch and a chelyustka (see above the note to No.~5, and lines Nos.~32 and 41), is performed here with the triplet _mi, fa, re_.

#print-page(107)#no(25) This irmos is not in the Syn.~Irmologion with Notes. The rozvod of the pauk is wholly like the one indicated in No.~23; the aim of this example is to indicate the distribution of the sounds of the statiya that goes before the pauk, when there are superfluous syllables in the text. To this same line belongs the reference to the quiet skameitsa in the word #ru[«#emph[тай]на»], "mystery" (see art.~5 in the Azbuka, p.~12). The pauk is kept in all the expositions except the Joseph one (cf.~the #ru[«Кругъ»], f.~490). The khomovye texts differ somewhat at the end from the text indicated by Mezenets and the Jos.~one:#tr-fn[#ru[«Паки тайна»], "again a mystery".]
#canvas(38, 290, 855, 98, (at, put) => {
  st(at, 250, 302.9, 435, 11.62, "g2@317 f2@346 f4@377 g4@393 f4@422 e4@437 f1@469 |@481 g2@527 f2@556 e4@588 f4@603 g1@634 f1@665")
  syl(at, 383, "Па@304 –@328 ки@338 та@370 —@398 и@419 —@436 на@456 Па@512 –@536 ки@546 та@584 –@607 и@625 –@641 на@652")
})
#no(26) It is interesting to note the beginnings of this irmos at various times:#tr-fn[12th c., "Who givest strength to our tsars, O Lord"; 15th c., "… to our princes"; Filaret, "… to our tsar". In the Joseph text, "Who givest strength to our tsar, O Lord"; in Mezenets, "… to our tsars".]
#pad(y: 1mm, grid(columns: (29mm, 1fr), row-gutter: lead(body-size, pitch),
  [12th c.:], ru[Крѣпость дая цьсаремъ нашимъ господи.],
  [15th c.:], ru[Крѣпосте дая княземо нашимо господи.],
  [Filaret t.:], ru[Крѣпосте дая царю нашему господи.],
  [Joseph t.:], ru[Крѣпость даяи царю нашему господь.],
  [Mezenets:], ru[Крѣпость даяй царемъ нашимъ господь.],
))
This line, according to Mezenets's indication (see the Azbuka, f.~12, in the margin: #ru[«на камени»], "on the rock"), ought to be taken from the irmos #ru[«На камени мя вѣры утвердивъ»], "Having established me on the rock of faith" (Irm.~with Notes, Tone~2, No.~27), but on verification by the litsa and their rozvody it is from the irmos #ru[«Крѣпость даяй»]\; these two irmoi, however, end alike. Two quiet skameitsy are found in the words #ru[«Нѣ-сть»], "there is not", and #ru[«Б#emph[о]гъ»], "God" (see the Azbuka, f.~12). The mark #g("n107-a") answers in Mezenets to the ordinarily used #g("n107-b"), which signifies the upper sound _si_ flat, or the upper _fa_ by the tsefaut clef.#tr-fn[#ru[«Нѣсть святъ якоже Богъ нашъ»], "there is none holy as our God".]
#canvas(38, 704, 855, 110, (at, put) => {
  lbl(at, 58, 748, [The Joseph exposition of this line:])
  st(at, 403, 728.5, 435, 11.53, "a2@467 g2@498 a2@527 -b2@558 a1@591 g1@621 g2@650 g4@680 e4@695 f4@725 g4@740 a1@771 g1@786 f1@816")
  syl(at, 809, "нѣсть@456 свѧтъ@586 ꙗ҆@646 –@665 ко@678 же@724 Богъ@751 нашъ@801")
})
#par(first-line-indent: 0pt)[not counting its being set out a fourth higher, is wholly like the Syn.~Irmologion with Notes; some difference has arisen only from the superfluous word #ru[«же»].]

#no(27) This irmos is not met with in the ancient Znamenny manuscripts. The line is placed here for the interpretation of the strela kryzhevaya with an oblachko (see in Raz., #ru[«Церк.~п.~въ~Р.»], p.~277).

#no(28) This irmos likewise is not met with in the ancient Znamenny manuscripts. The translation into notes, set out in the Syn.~Irmologion with Notes a fourth lower, of necessity admits a low note on the 1st line;#n[On the notes that go down and up beyond the limits of the gamut of the tsefaut scale according to the #ru[«Азбука начальнаго обученія простаго нотнаго пѣнія»], _Azbuka for the Elementary Teaching of Plain Singing by Notes_ (see in the #ru[«Обиходъ нотный»], _Obikhod with Notes_), indications may be found in I.~I.~Voznesensky, #ru[«О церковномъ пѣніи православной Грекорос.~церкви»], _On the Church Singing of the Orthodox Greco-Russian Church_ (pp.~30, 31), and in the article of Archpriest Ivanov, #ru[«Попытки къ возстановленію древне-церковнаго пѣнія»], "Attempts at the Restoration of the Ancient Church Singing" (_Tula Diocesan Gazette_, November 1884, p.~7).] besides this, that translation is wrong in the word #ru[«нѣсть»].

In Mezenets's rozvod the two ottyazhki at the simple and the dark kryuk in the word #ru[«пѣснь»], "song", and at the simple kryuk in the word #ru[«нѣсть»], are likewise wrong; besides this, the lomka shown at the chashka (in the word #ru[«принесу»], "I shall bring") is not set out in the rozvod and ought not to be in this #print-page(108)place. The ending of this line is a litso, the so-called "skachek maly"#orig[скачекъ малый], "the little leap", which is met with in Tones 2, 6 and 8 (cf.~in Raz., #ru[«Церк.~п.~въ~Р.»], p.~292, the 1st litso above):
#canvas(38, 172, 855, 66, (at, put) => {
  put("n108-a"); lbl(at, 440, 212, [or:])
  st(at, 490, 183.9, 316, 11.70, "c4@572 e4@587 d4@631 c4@677 d1@693 B4@736 c4@752 d1@798")
})
In this litso, indeed, the perevodka, which is best of all rendered here by a skameitsa, is sung "with an intention of its own"#orig[своимъ намѣреніемъ], that is, with a lomka upwards, forming as it were a triplet with the beginning of the following strela prostaya, which is likewise sung in a way of its own, while the text is pronounced outside the rhythm (cf.~Nos.~65, 69). The palka vozdernutaya, ordinarily sung in Tones 2 and 6 as #h(1mm)#ist(106, 11.5, "c4@17 B4@32 c4@62 B4@77", cl: false)#h(1mm) (cf.~above, for example, No.~20, in the word #ru[«чермный»], "red"), is sung here in the litso for a kryuk with an ottyazhka (see #ru[«нашъ»], "our").

The mark #g("m-z"), or "zevok"#orig[зѣвокъ], "the yawn", which stands in the word #ru[«пѣснь»] at the strela prostaya with a sorochya nozhka, signifies in general a prolonging of the last, high sound by as it were one quarter, and the addition to it of yet one sound more, likewise of the duration of a quarter, and one degree upwards. This mark is put only at strely and statii with sorochi nozhki. For example:
#canvas(38, 530, 855, 128, (at, put) => {
  put("n108-b"); st(at, 272, 603.4, 426, 11.83, "e4@339 f4@354 g2@384 |@413 e4@445 f4@459 g2@489 g.@506 a4@519 |@548 f1@581 |@607 f1@640 f4@654 g4@669")
})
"If there be #g("m-z") at a sorochya nozhka, then toss up with the voice"#orig[аще при сорочьей ножкѣ будетъ …, то заметнути гласомъ], it is said in the "directions on the marks"#orig[указахъ о помѣтахъ]. It seems to me, however, that it is hardly possible to set out quite faithfully by staff notes the singing meaning of the sorochya nozhka, either with a zevok or without it. In Mezenets the sorochya nozhka is given a very frequent use, which is not met with now. I have happened to observe the performance of this sign in the form of chromatic auxiliary notes, even of 1/4 of a tone.

#no(29) The rozvod in the word #ru[«#emph[перв]озданнаго»], "the first-formed", is right (cf.~the Irm.~with Notes and Mezenets; cf.~the exposition in the Syn.~Irmologion and in the #ru[«Учебный Обиходъ»], _School Obikhod_, p.~58; in the latter the error indicated is corrected). In this line there is indicated a particular rozvod, by a lomka, of the "zmiitsa on 3 degrees"#orig[зміицы въ 3 степени] (cf.~above No.~20), and of the pauk, which is sung so in Tone~2 (cf.~above Nos.~23 and 25). The khomovoe exposition of this line coincides with the reading of line No.~14, in which there is performed "a chashka for a skameitsa, and a skameitsa for a stopitsa"#orig[чашка за скамеицу, скамеица же за стопицу]. For example:
#canvas(38, 964, 855, 128, (at, put) => {
  put("n108-c"); st(at, 200, 1039.0, 565, 12.03, "f4@266 g4@282 a2@310 f4@356 e4@372 f4@417 g4@432 a2@475 f4@521 a4@536 g2@580 f2@624 f.@642 d4@655 e4@701 f4@716 g2@730 f1@747")
})
Such an exposition coincides wholly also with the litso indicated in Raz., #ru[«Церк.~п.~въ~Р.»], p.~290 at the foot, although it is not indicated for Tone~2. This litso is met with in the popevka "merezha polnaya", which exists in all the tones, #g("n108-d", s: .88), and is performed with some difference.

#no(30) The strela tryasoglasnaya (cf.~Nos.~31 and 34) is adduced here in its quiet rozvod, which takes place when there does not stand at it the mark #g("m-u"), the so-called udarka. It is worthy #print-page(109)of remark that this strela, otherwise "tryaska"#orig[тря́ска], is adduced on the last syllable (see #ru[«умъ»], "the mind", and #ru[«окаянное»], "wretched", in Nos.~31 and 34), and in this way forms of itself the rhythmic conclusion of this part of the napev, for which reason the word #ru[«умъ»] (see No.~31 in the khomovye expositions) is set out even without razdelnorechie; at the same time, in the word #ru[«очищаетъ»], "cleanseth", a part of the meaning of the tryaska, namely its last sound (_sol_), is carried over to the syllable #ru[«очища#emph[етъ]»] and is signified separately by a statiya. It is likewise worthy of remark that the tryaska in the exposition of the 12th~c.~is written twice (Nos.~30 and 34) #g("n109-a"), and in line No.~31: #g("n109-b")\; the use of this znamya, and in part also the want of a form #ru[«оу#emph[мо]»] in the khomovye texts, indicate a case in which the letter #ru[ъ] could not be replaced by the letter #ru[о], and was perhaps even pronounced like the present-day #ru[ъ].

The khomovoe exposition of the line under consideration is distinguished by a shifting of the same napev to other syllables, so that the tryaska comes over the last syllable. For example:
#canvas(38, 410, 855, 126, (at, put) => {
  lbl(at, 236, 488, [Filaret text.])
  put("n109-1"); st(at, 363, 459.3, 335, 11.70, "f2@442 f2@487 f4@534 e4@551 f4@579 g4@595 a4@624 g4@640 f2@653 g1@670")
  syl(at, 531, "О@436 –@457 ци@471 –@508 ща@529 –@569 є@583 –@615 те.@639")
})
See also the interpretation of the tryasoglasnaya on the last syllable (Raz., #ru[«Ц.~п.~въ~Р.»], p.~291), in the litso:#tr-fn[#ru[«Пойте»], "sing ye".]
#canvas(38, 590, 855, 70, (at, put) => {
  put("n109-2"); syl(at, 652, "пой@219 —@262 —@284 те.@330"); lbl(at, 463, 629, [or:])
  st(at, 516, 602.3, 165, 11.53, "g1@569 a4@598 g4@613 f4@628 g1@659", cl: false)
})
#no(31) The word #ru[«оумъ»] has been explained above; the shifting of the napev from the word #ru[«преимоущь»], "surpassing" (12th~c., Joseph~t.~and Mez.), to #ru[«преимоуще#emph[ѡмоу]»] deserves attention.#n[In the copy of Mezenets's Azbuka which is in the Imp.~Public Library in St~Petersburg (Q, XII, No.~1), the omission made in the exposition of the 1st part, from the 5th to the 28th chapter, is written out here, between the litsa Nos.~30–31.]

#no(32) The litso #g("n109-c"), set out in Mezenets without a lomka at the perevodka (cf.~above Nos.~5, 24, 65), is excellently preserved in the khomovye expositions of the 15th~c., with which the exposition of the Joseph text is plainly not in agreement. Neither this exposition nor the exposition in the #ru[«Кругъ»] (f.~505)#tr-fn[#ru[«Якѡ струя хотяше»], "as a stream it would …".]
#canvas(38, 796, 865, 150, (at, put) => {
  lbl(at, 62, 840, [Joseph text.]); lbl(at, 372, 890, ru[«Кругъ»:])
  st(at, 38, 862.9, 285, 11.53, "g2@105 g2@134 g2@164 g2@194 f2@208 a2@238 g1@271 f1@302")
  syl(at, 940, "ꙗ҆@94 –@108 кѡ@116 стрꙋ@146 –@184 ѧ@192 хо@228 –@248 тѧ@256 –@278 ше@287")
  put("n109-3"); st(at, 463, 863.5, 435, 11.53, "g2@544 g2@589 g2@634 g2@679 f4@724 g4@739 a2@782 g1@830 f1@875")
  syl(at, 940, "ꙗ҆@534 —@552 кѡ@575 стрꙋ@615 –@660 ѧ@671 хо@770 —@793 тѧ@816 –@846 ше@861")
})
#par(first-line-indent: 0pt)[will stand criticism; in the latter exposition, moreover, there is an elementary mistake in the placing of a golubchik borzy #g("n109-d") instead of a perevodka, for a golubchik can stand only over a separate syllable. (Cf.~also the extract from the #ru[«Кругъ»] in the note to line No.~63.)]

#no(33) This line is adduced for the elucidation of the middle polukulizma #g("n109-e", s: .9) and of the zmiitsa #g("n109-f", s: .84) in the word #ru[«зи#emph[жди]теля»], "the Maker". Mezenets's exposition, which agrees with the Joseph #print-page(110)text, differs essentially from both khomovye redactions, especially in the exposition in znamena; the two podchashiya change the napev of this line essentially.#tr-fn[In the figure: #ru[«Крести мя зиждителя»], "baptize me, the Maker".]
#canvas(38, 190, 855, 138, (at, put) => {
  lbl(at, 166, 264, [Filaret t.])
  put("n110-1"); st(at, 255, 243.7, 496, 11.78, "f4@321 e4@337 f4@382 g4@397 a4@443 g4@458 f2@502 f4@547 e4@563 f2@606 f.@624 e4@638 f4@683 g4@698 f4@712 e4@728")
  syl(at, 321, "Кре@306 –@345 сти@366 –@403 мѧ@430 зи@486 –@515 жди@530 —@574 те@600 —@637 лѧ@676")
})
The exposition of the 15th century, which differs in that the second podchashie is likewise a bright one, ends with a middle polukulizma, performed like a zmiitsa.

#no(34) Of the strela tryasoglasnaya see above, in the note to No.~30; cf.~also the khomovye expositions of this line with the translation into notes of #ru[«оцищаете»]\; see the figure of the tryasoglasnaya in the exposition of the 12th~c.

#no(35) Mezenets's rozvod is marked a fourth lower in the first two znamena; this line indicates the rozvod of the closed middle statiya. With the rozvod of the latter cf., for example, that in line No.~1.

The exposition of the Jos.~text is distinguished by other degrees and by another measure of the initial sounds:#tr-fn[#ru[«Оустрашися»], "was affrighted".]
#canvas(38, 574, 865, 138, (at, put) => {
  lbl(at, 72, 656, [Jos.~t.]); lbl(at, 468, 638, ru[«Кругъ»]); lbl(at, 443, 662, size: 9.4pt, [(f.~507 verso)])
  put("n110-2"); st(at, 132, 625.6, 305, 11.70, "e4@199 d4@213 c2@257 d2@301 e2@317 f1@364 f2@392 e2@408")
  syl(at, 706, "Оу@200 –@234 стра@248 –@292 ши@302 —@332 сѧ@360")
  put("n110-3"); st(at, 578, 626.3, 296, 11.70, "e2@659 d4@705 c4@720 d2@763 e2@779 f1@825 f.@840 e2@853")
  syl(at, 706, "Оу@638 –@671 стра@685 —@728 ши@748 —@786 сѧ@812")
})
In the khomovye expositions of this line the use of a palka in place of a golubchik tikhy is very characteristic. This line is indicated in the #ru[«Знам.~Осм.~п.»], on p.~13.

#no(36) The difference at the beginning of this line (cf.~the Jos.~t.~and the Syn.~Irm.~with Mez.):#tr-fn[#ru[«Понеже»], "forasmuch as"; in the next but one figure #ru[«Понеже превозможе»], "forasmuch as … hath prevailed".]
#canvas(38, 820, 855, 118, (at, put) => {
  lbl(at, 312, 835, [Jos.~t.]); lbl(at, 494, 835, [Syn.~Irm.])
  st(at, 293, 850.0, 346, 11.95, "f4@361 g4@376 a2@404 g4@436 e4@451 |@480 c4@541 d4@556 e2@585 d2@614"); at(497, 850, clef(11.95 * px))
  syl(at, 931, "По@352 –@376 не@384 –@418 же@431 По@533 –@559 не@574 –@596 же@604")
})
#par(first-line-indent: 0pt)[points to a difference which exists in the ending, or conclusion, of the preceding popevka in this irmos, since in comparison with Mezenets's exposition these beginnings are adduced in the greater soglasie "fa, sol, la" (or a fourth lower: "ut, re, mi"). A litso that answers to it, with a rospev of the strela gromnaya on the same 4 degrees, is shown in Raz.~(#ru[«Церк.~П.~въ~Р.»], p.~293, No.~3 from above).]
#canvas(38, 1062, 855, 124, (at, put) => {
  put("n110-4"); st(at, 235, 1131.7, 395, 11.70, "f4@316 g4@331 f4@375 e4@391 d4@436 e4@451 f4@466 g4@482 f2@540 e4@557 f4@572 g1@603")
  lbl(at, 645, 1160, [(see the next line).])
})
In the line under consideration the rospev is developed by an ending on a zmiitsa. In both the khomovye expositions, in place of the strela gromnaya there is adduced a strela svetlaya, and at the #print-page(111)end of the exposition of the 15th~c.~the zmiitsa is replaced by a middle polukulizma. Consequently both the one and the other are read thus:
#canvas(38, 200, 855, 98, (at, put) => {
  st(at, 156, 209.9, 425, 11.53, "e4@223 f4@238 g2@268 f4@298 g4@314 f4@344 d4@359 e4@389 f4@404 g2@418 f2@447 f.@465 e4@478 f4@509 g4@524 f4@539 e4@554")
  syl(at, 289, "По@222 –@248 не@260 –@286 же@299 пре@341 –@375 воз@389 —@426 мо@449 —@482 же@512")
  lbl(at, 596, 226, [(cf.~Nos.~33 and 35 at the]); lbl(at, 596, 250, [end of the khom.~redactions).])
})
This line points, besides, to a peculiar rospev of the closed statiya. A particular interpretation of this line is indicated in the #ru[«Знам.~Осм.~п.»], on f.~13 verso.

#no(37) In this line there is given the same rozvod of the strela gromnaya on 4 degrees, with the ending of the chief form of this litso on two statii (see the litso in the preceding note, to No.~36). This time the strela gromnaya is found in the khomovye expositions; the Joseph exposition, especially at the beginning of the line, differs essentially from Mezenets's redaction. For example:#tr-fn[#ru[«Дѣти»], "the children".]
#canvas(38, 444, 865, 138, (at, put) => {
  lbl(at, 118, 508, [Joseph]); lbl(at, 118, 533, [text:]); lbl(at, 428, 508, [Cf.~#ru[«Кругъ»],]); lbl(at, 428, 533, [(f.~508 verso)])
  st(at, 224, 495.6, 195, 11.53, "d1@288 e2@316 d2@330 e2@361 f2@375 g1@392")
  syl(at, 575, "Дѣ@264 —@314 ти.@350")
  put("n111-1"); st(at, 572, 496.0, 215, 11.62, "d1@650 e2@692 d2@706 e2@752 f2@766 g1@783")
  syl(at, 575, "Дѣ@622 —@686 ти@743")
})
Neither the one nor the other of these expositions is confirmed by the rest of the redactions. In the same way the exposition of the Syn.~Irm.~in the words #ru[«не опалишася»], "were not burned", is wrong. In the #ru[«Знам.~осм.~п.»] (see f.~12 verso) this line is adduced further as an example of the rospev of the small closed statiya.

Properly speaking, to lines Nos.~36 and 37 there should be added yet one line more, showing the same performance of the strela gromnaya, but with a pauk at the end. In the #ru[«Знам.~осм.~п.»] a like example (f.~13 verso) is indicated thus:#tr-fn[#ru[«Неизреченно родила еси»], "ineffably hast thou given birth".]
#canvas(38, 758, 855, 138, (at, put) => {
  put("n111-2"); syl(at, 826, "не@217 из@253 –@283 рѣ@297 –@324 чен@340 –@372 но@382 ро@429 –@456 ди@470 –@506 ла@520 є@619 –@650 си.@677")
  st(at, 183, 840.3, 585, 12.03, "c2@229 c4@260 B4@275 c4@306 d4@321 e2@350 d4@396 B4@410 c4@440 d4@455 c4@485 B4@500 A4^@530 B4@545 c4@576 d4@591 c2@621 B.@637 A4^@651 B4@681 c4@696 d2@710 c1@742")
})
#no(38) The beginnings of all the expositions of this line are different:#tr-fn[#ru[«Хвалити тя достойно»], "to praise thee worthily"; #ru[«Благохвалити по достоянію»], "to laud according to worth".]
#canvas(38, 934, 865, 200, (at, put) => {
  lbl(at, 38, 968, [Joseph t.]); lbl(at, 38, 1066, [Filaret t.])
  st(at, 136, 944.7, 516, 11.78, "e4@203 d4@218 e4@249 f4@263 g2@294 e4@324 d4@339 f2@368 d4@398 e4@414 d4@443 B4@458 c2@488 c.@505 B4@517 c4@549 d4@563 e4@579 d4@593 c2@623 d1@640")
  syl(at, 1023, "Хва@192 –@236 ли@246 —@280 ти@319 тѧ@356 до@440 –@466 стой@478 —@523 но.@549")
  st(at, 135, 1042.8, 516, 12.2, "d4@201 e4@217 f2@275 d4@322 e4@338 f2@366 d4@397 e4@413 d2@442 c2@487 c.@504 B4@517 c4@548 d4@563 e4@578 d4@593 c2@622 d1@639")
  syl(at, 1122, "Хва@192 –@241 ли@266 –@298 ти@319 тѧ@352 до@386 сто@413 —@453 и@482 –@523 но.@549")
  para(at, 664, 1052, 226, size: 9.4pt, p: 11pt)[#set par(justify: false)
("a chashka for a skameitsa, and a skameitsa for a stopitsa", cf.~Nos.~14 and 29).]
})
In the Syn.~Irmologion with Notes (p.~78) we read:
#canvas(38, 1164, 855, 98, (at, put) => {
  lbl(at, 64, 1202, [(cf.~the beginning of Joseph)]); lbl(at, 655, 1206, [etc.])
  st(at, 346, 1175.6, 286, 11.95, "e2@411 e2@441 e4@472 d4@487 e4@517 f4@532 g2@546 e2@577 d2@606")
  syl(at, 1254, "Бла@387 –@419 го@428 –@452 хва@460 –@493 ли@506 —@529 ти.@555")
})

#print-page(112)Consequently, to a text of 11 syllables (#ru[«благохвалити по достоянію»]) there has been fitted a napev that was disposed for 7 syllables only. For such an extension, from the oral tradition of the singers and a certain knack in singing, there was made up the following exposition (with the "great pauk" kept unchanged and, be it said by the way, written not a fourth lower, as in all the other irmoi of Tone~2, but _loco_):
#canvas(38, 270, 865, 130, (at, put) => {
  st(at, 176, 281.6, 645, 11.45, "e2@242 e2@272 e4@302 d4@316 e4@347 f4@362 g2@376 e2@406 d2@420 e2@452 e4@483 c4@498 d4@527 e4@543 f2@571 d4@602 e4@617 d2@631 c2@662 c.@679 B4@692 c4@722 d4@738 e4@753 d4@767 c2@797 d1@813")
  syl(at, 359, "Бла@219 –@251 го@259 –@280 хва@287 –@322 ли@336 —@370 ти@402 по@443 до@477 –@505 сто@513 –@549 ѧ@564 —@608 ні@663 —@692 ю.@720")
  for (x0, x1) in ((292, 410), (508, 664)) { let w = (x1 - x0) * px; at(x0, 369, curve(stroke: .7pt, curve.move((0pt, 0pt)), curve.quad((.3mm, .8mm), (1.6mm, .8mm)), curve.line((w - 1.6mm, .8mm)), curve.quad((w - .3mm, .8mm), (w, 0pt)))) }
  labs(at, 380, size: 9.6pt, (351, [Joseph text.]), (586, [Filaret text.]))
})
At the first bracket there is evidently a borrowing from the Jos.~text, and at the second from the Fil.~text; while the first syllables, #ru[«благо»], for want of parts of the napev that would fit this text, are set out as a recitative.#n[In the rozvod of this line in Mezenets it seems to me that in the middle of the line the two ottyazhki, at the dark and the simple kryuk, are superfluous, while the two last kryuki, the dark and the simple one, need otseki.]

The "great" pauk, that is, one with two statii before it, is for some unintelligible reason signified in Mezenets's line with one statiya #g("n112-a", s: .84), and not with two, as it ought to be, #g("n112-b", s: .84) (cf.~the other expositions).

#no(39) The khomovye expositions of this line are read in the following manner:#tr-fn[#ru[«И раздѣлиже море израилетескимо людемо»], "and He divided the sea for the people of Israel".]
#canvas(38, 628, 865, 112, (at, put) => {
  st(at, 126, 656.5, 715, 11.45, "g2@177 f2@206 f4@238 g4@252 a1@283 a4@311 -b4@342 C2@355 -b2@386 a2@414 a2@445 a2@476 a2@506 a4@566 g4@582 f2@610 g4@641 a4@656 -b2@686 a4@716 g4@732 a2@745 g2@776 f2@790 g1@822")
  syl(at, 736, "и@172 раз@196 дѣ@226 –@257 ли@269 –@290 же@298 мо@345 –@372 ре@381 из@412 ра@436 –@460 и@471 –@486 ле@495 –@526 –@538 те@556 —@584 ски@622 –@651 мо@666 лю@716 –@752 де@770 –@795 мо.@803")
})
Some difference in these expositions is found in the reading of the palka (15th~c.) over the syllable #ru[«раз#emph[дѣ]ли»].

The reading of this kulizma is the same in Tones 3 and 4, and for this reason there is no such kulizma in Mezenets's lines of Tone~4.

The second rozvod of this kulizma, left by mistake without marks and belonging, probably, to the "Usolye master singing", ought to have the following form:#tr-fn[#ru[«Людемъ»], "for the people".]
#canvas(38, 902, 855, 84, (at, put) => {
  put("n112-1"); syl(at, 980, "Лю@280 —@364 —@431 —@500 —@566 демъ.@645")
})
#no(40) It seems to me that this rozvod with a derbitsa ought to be in the 1st section (for there is an indication of Mezenets to this at the line), while the first line, with the exposition of the rospev of the derbitsa by a strela gromosvetlaya with a sorochya nozhka, ought to be together with "another"#orig[инъ] in the 2nd section. To the interpretation by a strela there should be added further the mark #g("m-z"). The last statiya is set out in Mezenets without an ink podvertka, #print-page(113)as though it were a small polukulizma; and yet the very usual litso "derbitsa" (see in Raz., #ru[«Церк.~п.~въ~Р.»], p.~291; see above in the note to line No.~22), #g("n113-a", s: .88), always ends in just this way, and may therefore be set out in notes only as is indicated in the rozvod (see the ottyazhka) and in the translation of Mezenets's line into notes.

This irmos is not met with in the ancient manuscripts.

#no(41) The Joseph text of this line (cf.~above Nos.~5, 24), by reason of the 2 last statii, is sung thus:#tr-fn[#ru[«Бездну изсушивый»], "who driedst up the deep".]
#canvas(38, 334, 855, 98, (at, put) => {
  st(at, 294, 344.6, 306, 11.78, "e1@364 d2@390 d2@421 d4@451 c4@466 d4@496 f4@511 d4@525 e1@558 d1@587")
  syl(at, 424, "Безд@324 нꙋ@380 из@408 –@430 сꙋ@438 —@464 ши@498 —@529 вы@550 –@573 и.@582")
})
#par(first-line-indent: 0pt)[that is, this litso ("koleso") has been altered only in order to perform at the end of the word an #ru[«#emph[и]»], and not the #ru[«#emph[й]»] which the Old Believers reject (cf.~the forms #ru[«иссоуши»] in the old redactions). It deserves attention that this irmos, #ru[«Дивенъ въ славахъ»], "Wonderful in glories", is set out in the #ru[«Кругъ»] (f.~516 verso), although more exactly as to the znamena and the rospev, yet with the introduction of a perevodka with a lomka and a _podvertka_\; this znamya is three times explained in the Azbuka appended to the #ru[«Кругъ»] (f.~2, on the last line) as a movement in a triplet, while the cinnabar mark "lomka" is not indicated. In the #ru[«Кругъ»] this line is set out in the following manner (cf.~the _cinnabar_ podvertka at the perevodka, for example in lines Nos.~5, 13, 18, 24, 65):]
#canvas(38, 664, 855, 74, (at, put) => {
  put("n113-1"); syl(at, 731, "Без@290 днꙋ@338 изъ@398 сꙋ@444 ши@478 —@537 вый.@588")
})
The khomovye Znamenny expositions are much more like the exposition in Mezenets; the mark lomka at the perevodka, which is proper to the "koleso", is not, however, indicated in the rozvod; nor is it in the exposition of the Synodal Irmologion.

#no(42) The cinnabar podvertka at the initial paraklit, both in this line and in the following one (No.~43), which is used sometimes in the same way as the podvertka at a palka of two degrees, is not justified by any of the old expositions, nor by the redaction in notes of the Syn.~Irmologion. At the beginning of line No.~43 in the Joseph text, however, a paraklit with a podvertka is used (cf.~also the #ru[«Кругъ»], f.~534 verso). Cf.~also the words #ru[«благочестія»], "of piety" -- #ru[«богочестія»], "of godliness". The Joseph text is read thus:#tr-fn[#ru[«В' непостояннѣмъ огни совокупльшеся иже благочестія предстояще юноши»], "joined together in the intolerable fire, the youths who championed piety".]
#canvas(38, 1000, 862, 240, (at, put) => {
  st(at, 38, 1026.7, 855, 11.62, "g2@104 g4@135 e4@150 f4@179 g4@195 a2@222 a4@254 g4@270 f4@299 g4@315 a2@343 g1@376 e2@404 e4@435 d4@450 f4@480 g4@495 a2@508 g4@540 f4@555 g1@586 a2@614 g2@645 a4@675 g4@690 a4@720 -b4@750 C2@778 -b2@825 a2@854")
  syl(at, 1106, "В’@72 не@108 по@131 –@159 сто@171 –@205 ѧн@217 —@251 нѣмъ@285 ог@340 –@361 ни@369 со@397 –@420 во@431 –@455 кꙋпль@469 –@524 ше@538 –@564 сѧ@576 и@608 –@622 же@635 бла@670 –@702 го@715 чес@769 –@800 ті@815 –@838 ѧ@850")
  st(at, 39, 1151.6, 356, 11.53, "a4@91 g4@106 a4@136 -b4@166 C2@194 -b2@240 a1@272 g1@301 a4@330 g4@346 f4@360 g1@377")
  syl(at, 1231, "пред@68 –@108 сто@123 —@160 ѧ@191 –@207 ще@221 ю@264 –@281 но@291 –@314 ши.@322")
})

#print-page(114)However, the last part of this line is set out differently in the Josephite singing books, for example thus:#tr-fn[#ru[«Юноши»], "the youths".]
#canvas(38, 170, 855, 152, (at, put) => {
  put("n114-a"); put("n114-b")
  lbl(at, 145, 250, ru[«Кругъ»,]); lbl(at, 118, 274, [f.~530 verso:]); lbl(at, 518, 250, [or]); lbl(at, 510, 274, [thus:])
  st(at, 246, 235.8, 235, 11.80, "a1@324 a2@366 a4@412 g4@428 f4@442 g1@459")
  st(at, 572, 235.5, 257, 11.90, "a1@624 a2@668 a4@716 g4@731 f2@746 g1@790", bar: false, cl: false)
  syl(at, 316, "ю@316 —@332 но@355 —@383 ши@409 ю@622 —@638 но@660 –@687 ши.@699")
})
From a comparison of these expositions one must for the present conclude that the text is wrongly disposed in the redaction of the Syn.~Irmologion.

The khomovoe exposition of this line is read thus:
#canvas(38, 400, 855, 218, (at, put) => {
  st(at, 49, 427.0, 805, 11.88, "g2@110 a2@154 g2@185 a2@230 a4@260 g4@276 f2@305 f2@335 g1@367 f2@395 f4@425 e4@441 f4@471 g4@486 a2@514 g4@546 f4@561 g1@592 g2@621 f2@650 f4@680 e4@696 f4@726 g4@742 a2@771 g2@802 f4@832 e4@848")
  syl(at, 507, "В’@84 не@105 –@124 по@132 –@157 сто@170 –@199 ѧ@213 –@238 не@259 –@284 ни@293 огни@329 со@389 –@412 во@428 –@455 кꙋ@469 –@495 пле@504 –@529 ше@537 сѧ@582 и@612 –@626 же@637 бла@666 –@699 го@714 –@741 че@759 сті@784 –@818 ѧ@832")
  st(at, 51, 533.6, 315, 11.78, "f4@98 g4@114 a2@142 g2@173 g2@204 g2@233 f2@262 a4@292 g4@308 f4@323 g1@339")
  syl(at, 612, "пред@74 –@114 сто@126 –@158 ѧ@172 –@187 ща@196 ю@232 –@248 но@259 –@281 шѧ.@290")
})
From such a reading (cf.~the exposition of the 12th~c.) one may conclude to a gradual development of the napev, both in the melodic respect and in that of the znamena. There is also a peculiar use of the tryasoglasnaya in a particular litso for Tones 3 and 7:#n[See Raz., #ru[«Церк.~п.~въ Россіи»], p.~291, the 4th litso from above, and the note at the foot.]
#canvas(38, 692, 855, 146, (at, put) => {
  put("n114-1"); lbl(at, 464, 742, [Tone~3.]); lbl(at, 464, 813, [Tone~7.])
  st(at, 552, 713.1, 175, 11.87, "a1@600 g1@629 a4@658 g4@674 f4@688 g1@705")
  st(at, 553, 784.9, 175, 11.65, "e1@600 d1@630 e4@660 d4@674 c4@690 d1@706")
})
The same litso, with the latter meaning, is represented in Tone~1 thus:
#canvas(38, 860, 855, 54, (at, put) => { put("n114-2") })
#no(43) In the Joseph text the napev is observed exactly (as also in the Syn.~Irmologion), but with a shifting of the syllables of the text:#tr-fn[#ru[«Благословенъ Господь Богъ израилевъ, воздвигнувый рогъ спасенія намъ»], "Blessed is the Lord God of Israel, who hath raised up a horn of salvation for us".]#marked("114-2")[Cf.~the exposition (p.~115) in the words #ru[«Го#emph[сподь] Богъ Изра#emph[и]левъ, воздвигнут#emph[ый рогъ]»]. In the #ru[«Кругъ»] (f.~534 verso) this place is correspondingly set out thus:
  #infn(canvas(66, 988, 862, 138, above: 0pt, below: 0pt, (at, put) => {
    put("n115-1"); syl(at, 1053, "Богъ@95 —@168 и@219 зра@264 —@326 и@375 –@400 левъ@419 воз@476 –@510 двиг@520 —@583 нꙋ@627 вый@669 рогъ@732 спа@800 –@850 се@882 –@908")
    put("n115-2", dx: 36); syl(at, 1121, "ні@90 –@122 ѧ@143 на@181 ше@216 —@258 го@299")
  }))
  Here in the word #ru[«нашего»], "our", the ancient exposition (see the khom.~texts) is faithfully observed over all the syllables, while in Mezenets (see also the Jos.~text), because it was replaced by the word #ru[«намъ»], "for us" (1 syllable), the same napev has been moved to the preceding syllables; but the statiya at the word #ru[«рогъ»], "horn", before the tryasoglasnaya (see the khom.~texts and Mezenets), which is wholly necessary here for the fullness of the rhythm, is left out both in the Jos.~text and in the #ru[«Кругъ»].]
#canvas(38, 970, 855, 232, (at, put) => {
  st(at, 120, 1001.7, 715, 11.85, "g4@182 f4@196 g4@227 a4@242 g4@272 f4@287 g2@317 a2@346 -b1@378 -b4@407 a4@422 -b4@453 C4@468 -b4@499 a4@513 g4@543 a4@558 -b2@588 g4@618 a4@633 g4@664 f4@678 g1@725 g2@753 f1@786 f4@814 g4@829")
  syl(at, 1081, "Бла@172 –@210 го@222 сло@259 –@291 венъ@306 Го@391 —@419 сподь@442 Богъ@552 из@666 ра@704 –@729 и@742 –@754 левъ@762 воз@801 –@832")
  st(at, 119, 1114.0, 715, 12.07, "a2@165 g4@197 f4@212 g4@242 f4@257 e1@289 f4@317 g4@332 a8@360 g8@376 f4@407 g1@438 g4@468 f4@483 g4@543 a4@558 g4@588 f4@602 e4@632 f4@647 g2@662 f4@693 e4@708 f2@721 e1@755 f4@783 g4@799")
  syl(at, 1192, "двиг@140 –@179 нꙋ@187 –@219 вы@228 –@267 и@283 рогъ@353 спа@450 –@503 се@538 —@578 ні@623 —@655 ѧ@690 намъ@736"); at(402, 1192, left-on(text(size: 9.7pt, nref("114-2"))))
})

#print-page(115)In the word #ru[«Израилевъ»], "of Israel", there ought to be just that notation which is set out in the khomovye texts, that is, the litso "merezha polnaya": #g("n115-a", s: .88) (cf.~above No.~14, and No.~20: #ru[«сухъ явися»]), adduced here to explain its rospev in Tone~3.

Mezenets's explanations of the polukulizma and of the strela gromnaya belong to the litso which is found at the end of this line: #g("n115-b") (cf.~above No.~4; see Raz., p.~290, the 3rd litso from above). This litso is sung in Tone~3 in just this way, which is proved also by its similar rozvod in the Jos.~text. (Cf.~the exposition of this line in the #ru[«Знам.~осм.~п.»], f.~13 verso, at the foot.)

#no(44) The Joseph exposition differs considerably from the one adduced by Mezenets, by reason of the difference in the syllables of the text. It is read thus:#tr-fn[#ru[«Явишася источницы бездны югу непричастни, и открышася морю волнящуся основанія бурею; маніемъ бо запрети ему, изрядныя люди спасе, поюща побѣдную пѣснь Ти, Господи»], "There appeared the springs of the deep, that knew not the south wind, and the foundations of the surging sea were uncovered by the storm; for with a nod Thou didst rebuke it, and didst save the chosen people, who sing to Thee, O Lord, the song of victory". The bracket in the second line, #ru[«инъ»], "another", gives another rozvod. Note~9 stands on p.~117.]
#canvas(50, 436, 876, 494, (at, put) => {
  st(at, 59, 449.6, 856, 11.87, "d2@110 e2@141 e4@171 d4@185 e4@215 f4@230 g2@244 f4@275 e4@290 d2@304 d2@334 e4@366 f4@381 g2@395 g2@425 g4@455 f4@470 g2@500 f4@514 e4@530 d2@559 e4@591 f4@605 g4@636 f4@650 g2@681 f4@725 e4@740 d2@769 f4@800 g2@815 f4@830 e2@861 d4@891 c4@906")
  syl(at, 528, "ѧ@103 –@119 ви@131 –@156 ша@167 –@195 сѧ@210 (1)@239 ис@327 –@354 точ@369 –@403 ницы@413 без@492 –@524 дны@535 ю@629 –@649 гꙋ@662 (2)@688 не@720 –@743 при@753 –@780 част@789 —@864")
  st(at, 59, 544.3, 865, 11.37, "d2@109 e2@124 f1@141 e4@184 d4@199 |@228 f4@349 g2@364 f4@379 e2@409 d2@423 e2@454 f2@468 g2@498 f4@530 d4@545 |@559 e4@575 f4@590 g4@621 f4@636 e4@667 f4@681 g2@711 f1@744 f2@801 f4@832 e4@848 f4@878 g4@894")
  syl(at, 623, "ни,@99 (3)@133 и@175 (инъ:@242 при@300 —@331 част@356 –@395 —@434 ни@484 и)@525 ѿ@574 –@602 кры@616 –@669 ша@692 –@721 сѧ@733 (4)@759 мо@790 –@818 рю@828 вол@869 –@900")
  st(at, 58, 646.7, 855, 11.87, "a2@108 g2@139 f2@168 f2@198 f4@228 e4@244 g2@273 f2@303 f2@333 c4@364 d4@379 e2@393 d1@426 c1@470 e4@513 f4@528 g1@560 f4@588 e4@604 d2@633 e4@664 f4@679 g2@724 f8@751 e8@768 d4@783 f4@813 g2@828 f4@843")
  syl(at, 725, "нѧ@90 –@111 щꙋ@120 –@147 сѧ@156 о@192 –@208 сно@224 –@256 ва@268 ні@291 –@315 ѧ@327 бꙋ@362 —@388 ре@413 —@438 ю@456 (5)@477 ма@543 –@569 ні@580 –@604 емъ@613 бо@648 (6)@679 за@711 –@738 пре@752 —@784 ти@812")
  st(at, 57, 747.6, 855, 11.70, "e1@110 d1@140 d4@182 e4@198 f1@229 e2@256 e2@287 e2@317 e4@348 d4@363 e2@407 d4@437 c4@453 B2@466 e2@496 e2@527 d2@541 e4@573 f4@587 g2@602 f4@632 e4@648 d2@661 d2@691 e4@723 f4@738 g2@752 g2@797 g4@843 f4@858")
  syl(at, 828, "е@100 –@110 мꙋ@117 (7)@147 из@182 –@202 рѧд@210 ны@248 –@271 ѧ@281 лю@304 –@328 ди@336 спа@386 се@427 по@482 –@507 ю@519 —@538 ща@563 (8)@601 по@678 –@702 вѣд@719 –@764 нꙋ@783 –@818 ю@838")
  st(at, 56, 842.3, 285, 12.13, "g2@106 f2@121 e2@166 d4@211 e4@226 f2@240 e1@273 d1@303")
  syl(at, 922, "пѣснь@96 ти@155 (9)@185 го@220 –@243 спо@259 –@290 ди.@299")
})

#print-page(116)1) This beginning is wholly right in the melodic respect; in place of the dark kryuk (#ru[«я#emph[ви]шася»], cf.~the khom.~t.) there stands in Mezenets a statiya, and in the #ru[«Кругъ»] (f.~537) a strela prostaya, which is more expressive. The pauk is adduced here in its rozvod. The shortening of the napev in the Syn.~Irmologion is not justified by any of the preceding redactions.

Mezenets's reference to the article "on the pauki"#orig[о паукахъ] belongs to the rospev of this znamya in Tone~4 (see #ru[«явиша#emph[ся]»] and further on #ru[«поющ#emph[ія]»]\; see in Tone~1 line No.~10, in Tone~2 Nos.~23, 25, 29).

2) The perevodka, inserted for a more convenient passage to the bright soglasie, forms, in connection with the following podchashie (#ru[«югу»], "the south wind"), a movement which is signified precisely by the strela poezdnaya. This movement of the voice, which serves as the most usual means of modulation (see, for example, below in the word #ru[«бурею»], "by the storm"), is confirmed on the one hand by the khomovoe exposition (#ru[«югу»]), and on the other by the rozvod in Mezenets, precisely by a perevodka (#ru[«#emph[вла]ги»], "moisture"). In the rozvod in Mezenets the two middle znamena in the word #ru[«вла – – ги»] (a bright kryuk and a stopitsa), which answer to the bright podchashie (see the Jos.~t.), ought in my opinion to be marked with otseki.

3) The strela povodnaya with an ottyazhka (see Mez.), on the syllable #ru[«прича#emph[стны]»], "partaking", is distinguished by the quiet mark and is therefore set out at first by a golubchik tikhy. The simple kryuk with a podchashie that stands before it (Mez.), which answers to the podchashie on the syllable #ru[«прича#emph[сте]ни»] (Fil.~t.), is confirmed also by the Joseph "other" rozvod#orig[инъ]. These two half notes (_mi, re_) are left out in the Syn.~Irmologion. In the #ru[«Кругъ»] (f.~537 verso) this part is sung in the same way, but is set out in the following manner:#marked("116-1")[Cf.~the peculiarities of the exposition of this napev in the #ru[«Знам.~осм.~п.»], f.~12 verso.]
#canvas(38, 676, 855, 80, (at, put) => {
  put("n116-1"); syl(at, 750, "не@335 при@376 –@415 част@429 —@498 ни@575"); at(607, 750, left-on(text(size: 9.7pt, nref("116-1"))))
})
4) #ru[«Открышася»], "were uncovered", is set apart here in a separate line, which is not right (cf.~the khom.~expositions, Mez.~and the 12th~c., and likewise the differences from the Syn.~Irmologion). See also the wrong use of a golubchik without a syllable (the same in the #ru[«Кругъ»], f.~537 verso).

5) The popevka #ru[«основанія бурею»], "the foundations … by the storm", is a separate litso of Tone~4, the so-called "grunka with a roznos"#orig[грунка съ розносомъ]. In the rozvod of the napev (#ru[«бурею»]) in Mezenets, the ottyazhka at the dark kryuk appears superfluous.

6) In the word #ru[«маніемъ»], "with a nod" (see the Jos.~t.~and cf.~in Mez.~#ru[«маніемъ бо»]), the napev is needlessly shortened, the rhythmic stress being referred to the golubchik borzy (Jos.~#ru[«#emph[бо]»]).

7) #ru[«Запрети ему»], "Thou didst rebuke it" (cf.~the extension of the rospev: #ru[«запретилъ еси ему»]), is the middle kulizma with a "very brisk"#orig[вельми борзымъ] rospev of the slozhitiya on three degrees (see chapter~15 in the Azbuka). Its rospev in Tone~1, with the quiet mark of the slozhitiya, is indicated at line No.~12 (see in Raz., p.~290, above). The strela kryzhevaya with an oblachko and _a brisk mark_, set out in the margin in Mezenets, is "another" rozvod, belonging to the interpretation of the slozhitiya on three degrees. Cf.~also the #ru[«Знам.~осм.~п.»], f.~16.

8) The pauk is adduced here in its rozvod. The extension of the napev #ru[«спасе, поюща»], "didst save … who sing" (5 syllables), to the text #ru[«спаслъ еси поющія»] (7 syllables) deserves attention. Cf.~#ru[«ес#emph[и]»] in the exposition of the Syn.~Irmologion. This napev is a particular popevka, the so-called "pastela with a pauk"#orig[пастела съ паукомъ].

#print-page(117)9) Cf.~#ru[«пѣснь ти»], "a song to Thee", and #ru[«пѣснь тебѣ»]. The ottyazhki at the kryuki (see in the rozvod in Mezenets on the words #ru[«те#emph[бѣ] го–споди»]) appear superfluous.

NB. Mezenets's remark "this irmos is set in a moderate (?) znamya"#orig[сей ирмосъ положенъ умѣреннымъ (?) знаменемъ] is unintelligible, for the exposition of this irmos is wholly usual and is borne out by the preceding redactions.

#no(45) The indication "Tone~4"#orig[гласъ #sl(size: 10pt)[д҃]] ought to be referred higher, before line No.~44. The napev #ru[«Поражей Египта»], "Who smote Egypt", is a particular popevka, the so-called "udol"#orig[удо́ль], "the vale". In the Jos.~t.~there deserve attention the adducing of a zmiitsa in the word #ru[«погру#emph[жь]»], "having drowned" (cf.~the exposition #ru[«погрузивый»] in Mezenets#n[The stopitsa with an ochko (see #ru[«#emph[по]грузивый»]), indicated in the litso, probably by a mistake of the scribe, is set out in Mezenets with a simple kryuk.]), and the distribution of the napev:#tr-fn[#ru[«Мучителя погружь в' мори»], "having drowned the tormentor in the sea".]
#canvas(38, 380, 855, 94, (at, put) => {
  st(at, 190, 389.9, 405, 11.50, "d4@236 e4@252 f2@280 e2@311 d4@342 c4@357 B4@387 c4@402 d2@430 c4@461 d4@477 c4@492 B4@506 A1@538 G1@568")
  syl(at, 468, "мꙋ@233 –@262 чи@274 –@298 те@306 –@330 лѧ@342 по@383 –@404 грꙋ@410 –@444 жь@459 в’@510 мо@527 –@551 ри@559")
  lbl(at, 612, 410, [(cf.~both the khomovye]); lbl(at, 612, 434, [expositions).])
})
#no(46) The beginning of this line is the same popevka "udol" as in the preceding line No.~45. See the difference of the napev in the words #ru[«и всю»], "and all", in the Jos.~and in the old texts. Mezenets's indication "see the litsa"#orig[зри ли́ца] refers to the strela prostaya with a podchashie, which is met with here for the first time (see #ru[«в' мо#emph[ре]»], "into the sea"), and which is rightly sung on three degrees (cf.~the exposition of the Syn.~Irm.). In the khom.~expositions this strela is indicated with a sorochya nozhka. (Cf.~the exposition of this line in the #ru[«Знам.~осм.~п.»], ff.~14 verso and 15.) The word #ru[«же»] in the 1st exposition in Mezenets is written into the manuscript by mistake, and is left in the 2nd exposition without a rozvod.

#no(47) The beginning of this line, usually set out thus (for example, the #ru[«Кругъ»], f.~540 verso):#tr-fn[#ru[«Вонми небо, и возглаголю»], "Attend, O heaven, and I will speak".]
#canvas(38, 728, 855, 94, (at, put) => {
  put("n117-1"); syl(at, 811, "Вон@202 –@250 ми@272 не@337 –@373 бо@393"); lbl(at, 446, 768, [or:])
  st(at, 501, 738.1, 225, 11.70, "d4@568 e4@584 f1@615 e4@645 f4@659 e2@673 d1@705")
  syl(at, 817, "Вон@545 –@575 ми@596 не@631 —@658 бо@690")
})
#par(first-line-indent: 0pt)[that is, with a zmiitsa on three degrees (cf.~the khomovye texts), is a separate litso, the so-called "romtsa"#orig[ро́мца]. Here there is a shifting of the napev from the word #ru[«вонеми»] to #ru[«вонми»]. At the ending of this line there is the popevka "koleso" (see in the note to lines Nos.~5, 24, 41). According to Mezenets's rozvod the klyuch is sung here on two steps; in the #ru[«Кругъ»] (f.~540 verso) this place is set out thus:]
#canvas(38, 926, 855, 76, (at, put) => {
  put("n117-2", dx: -210); syl(at, 998, "и@376 воз@415 –@454 гла@469 –@502 го@513 –@541 лю@554")
})
#par(first-line-indent: 0pt)[that is, in the same way as in Mezenets as to the succession of the sounds of the napev. In the khomovye expositions, however, and in the Jos.~t., this napev is adduced likewise with a "koleso", but in the form of a perevodka, a small closed statiya and a simple statiya (cf.~lines Nos.~13 and 18), which appears more correct and more fitting. In the #ru[«Знам.~осм.~п.»] this line is adduced for the interpretation of the middle polukulizma (#ru[«Вонми небо»], f.~18 verso) and of the chelyustka (#ru[«возглаголю»], f.~19). This irmos is not met with in the Syn.~Irmologion with Notes.]

#no(48) This line is adduced for the interpretation of the middle polukulizma. In the khomovoe exposition there is a shifting of the napev:#tr-fn[#ru[«Христосо приходяи»], "Christ that cometh".]
#print-page(118)
#canvas(38, 138, 855, 92, (at, put) => {
  st(at, 318, 147.2, 325, 11.70, "c2@364 e2@394 e2@425 e4@455 d4@470 e4@501 f4@515 g2@544 f4@574 g4@590 f4@604 e4@620")
  syl(at, 225, "хри@350 –@378 сто@386 –@411 со@419 при@456 –@488 хо@500 –@525 дѧ@540 –@565 и@576")
})
#no(49) This line is likewise adduced for the interpretation of the middle polukulizma and of the pauk. The latter is set out in the same way as the two pauki in line No.~44 (#ru[«явиша#emph[ся]»] and #ru[«поющ#emph[ія]»]), and as in Christianin's rospev in line No.~50 (see the second exposition of the word #ru[«#emph[ти]»], "to Thee"). The rozvod of the polukulizma, however, differs essentially in Mezenets from the Jos.~and Filar.~expositions. The latter, being alike, are read thus:#tr-fn[#ru[«Пророкъ древле рече»], "the prophet said of old".]
#canvas(38, 366, 855, 98, (at, put) => {
  st(at, 271, 378.2, 425, 11.87, "d4@322 e4@338 f2@366 e4@383 d4@398 f4@428 g4@444 f4@458 e4@474 d1@505 e4@533 d4@548 e4@578 f4@593 g2@607 f4@638 e4@653 d2@667")
  syl(at, 457, "про@309 —@342 рокъ@363 древ@418 —@465 ле@490 ре@529 —@551 че@572")
})
This exposition is confirmed both by the zmiitsa with a statiya, indicated in place of the polukulizma in the exposition of this line in the 15th~c., and likewise in line No.~48 (see 12th~c., #ru[«приходя#emph[и]»]), and by a like exposition in the #ru[«Кругъ»]\;#n[See the #ru[«Кругъ»], f.~546 and verso:
  #infn(canvas(316, 1194, 602, 70, above: 0pt, below: 0pt, (at, put) => {
    put("n118-1"); syl(at, 1259, "при@340 –@379 хо@393 –@419 дѧ@432 —@464 й.@489 про@574 –@614 рокъ@627 —@680 древ@724 –@771 ле@784 ре@830 –@855 че@865")
  }))] therefore the exposition of this polukulizma (#ru[«#emph[древ]ле»]) a tetrachord lower (see the Irm.~with Notes), and in more drawn-out notes (see Mezenets's rozvod), appears hard to explain. The exposition of the napev #ru[«глаголетъ»], "saith", in the Irmologion with Notes appears wrong (cf.~the explanation in the following No.~50).

#no(50) The first exposition of the pauk (see #ru[«#emph[ти]»] in Mezenets's rozvod) belongs to the "Usolye master singing"#orig[усольскому мастеропѣнію], and the second is "Christianin's translation"#orig[Христіаниновъ переводъ], or the Moscow one. The latter is evidently adopted everywhere in the Joseph text. The beginnings of this line are read differently:#tr-fn[#ru[«Пожру»], "I will sacrifice".]
#canvas(38, 756, 855, 94, (at, put) => {
  lbl(at, 74, 785, [Khom.]); lbl(at, 74, 809, [text:]); lbl(at, 372, 785, [Joseph]); lbl(at, 372, 809, [text:]); lbl(at, 654, 795, [Mezenets:])
  st(at, 161, 766.7, 155, 11.73, "e2@221 e2@251 e4@281 d4@296"); st(at, 455, 766.7, 145, 11.70, "e2@520 e2@550 d2@579"); st(at, 767, 765.5, 116, 12.07, "g2@813 e2@842 d2@856")
  syl(at, 844, "По@209 –@233 же@242 –@266 рꙋ@278 по@510 –@531 жрꙋ@539 по@798 –@824 жру@836")
})
Consequently this part of the napev (cf.~12th~c.) is wholly left out in the Irm.~with Notes, in which the exposition consists only of the rozvod (Christ.) of the pauk under the whole text. Some likeness to the Usolye rozvod of the pauk is seen in the exposition of #ru[«глаголетъ»] (see No.~49) in the Irmologion with Notes; but here the whole note _re_ at the end of the napev is superfluous, and then the napev ought to be set out in conformity with the character of the pauk on the last syllable, in the following way:
#canvas(38, 1014, 855, 94, (at, put) => {
  st(at, 355, 1025.6, 246, 11.70, "d2@420 e2@452 d2@481 e4@512 f4@527 g2@541 f2@555 e1@573")
  syl(at, 1103, "гла@408 –@433 го@441 —@472 летъ@503")
})
#no(51) This line, like No.~54, shows a repeated use of the stopitsa. A part of the line, which has been well preserved in the napev (cf.~the khomovye texts), #print-page(119)presents, in consequence of the shortening of the newly corrected text (cf.~#ru[«ни#emph[ко]гда-же»], "never" -- #ru[«когда»], "ever"), the following shifting of the napev and alteration of it, not for the better:#tr-fn[#ru[«Ни видѣ солнце никогдаже»], "nor hath the sun ever seen".]#marked("119-1")[The exposition of the napev of the Jos.~t.~in line No.~51 will not stand criticism in the word #ru[«видѣ»]\; for the comparison of the lines the exposition from the #ru[«Кругъ»] has been taken, where it is shown rightly.]
#canvas(38, 186, 865, 134, (at, put) => {
  lbl(at, 88, 204, [#ru[«Кругъ»], f.~576 verso:#h(.6mm)#nref("119-1")]); lbl(at, 498, 204, [Mezenets:])
  st(at, 66, 234.2, 375, 12.08, "f4@127 g4@142 a2@170 g2@201 f4@231 d4@246 e4@277 f4@292 g2@322 f4@352 e4@367 d1@398 c1@429")
  st(at, 494, 234.4, 375, 12.15, "f4@555 g4@570 a2@599 g2@630 f4@660 d4@675 e4@705 f4@720 g4@750 e4@765 f2@793 e2@824 d1@856")
  syl(at, 313, "ни@116 ви@159 –@178 дѣ@186 солн@221 –@260 це@270 ни@308 –@335 ко@347 –@370 гда@377 –@405 же@413 ни@547 ви@585 —@614 дѣ@648 солн@697 –@749 це@780 ко@807 –@829 гда@836")
})
The exposition in the Syn.~Irm.~holds the middle place between these redactions. Very characteristic here is the omission of the note _ut_ (#ru[«же»]). The ending of this line (cf.~the khom.~expositions) is a part of the popevka "dolinka menshaya", indicated above in line No.~4. In Mezenets's rozvod the ottyazhka at the dark kryuk in the word #ru[«ви—дѣ»] appears superfluous.

NB. In the Irmologion with Notes the irmoi of Tone~5 are set out a fourth higher.

#no(52) The napev in the word #ru[«людіе»], "people", is the popevka "dolinka menshaya" in its exposition for Tone~5 (cf.~above No.~4), and in the words #ru[«избавль#emph[шему Богу]»], "to God who delivered", a middle kulizma, performed like the middle kulizma in Tone~1, but a soglasie higher (cf.~above No.~2). Both these litsa are fully preserved in all the expositions.

#no(53) This line is adduced for the interpretation of the "zmiitsa with a slozhitiya"#orig[зміицы со сложитіею] (#ru[«по#emph[я]ше»], "sang"). The rospev of the Irmologion with Notes in this place is wrong. This irmos is not met with in the ancient manuscripts.

#no(54) This irmos likewise is not met with in the ancient manuscripts. In this line the repeated use of stopitsy is shown, just as in line No.~51. Mezenets's reference to the 2nd article belongs to the bright kryuk (#ru[«#emph[ра]ди»], "for the sake"), which is performed here "with an intention of its own"#orig[своимъ намѣреніемъ] (cf.~above in line No.~2). The exposition of the napev #ru[«воплотившагося»], "made flesh", in the Syn.~Irmologion is not in the least confirmed by the znamena.

#no(55) This irmos likewise is not met with in the ancient manuscripts. The aim of this line is to indicate the rozvod on two degrees of the strela povodnaya with the quiet mark. The rozvod indicated (cf., for example, #ru[«непричаст#emph[ны]»] in line No.~44) is hardly right, and in general this strela is hardly a suitable znamya here.

#no(56) The fundamental form of this line and its rozvod by Christianin are set out in Raz.~(#ru[«Церк.~П.~въ~Р.»], p.~163) in the following manner:#tr-fn[#ru[«Водрузивый»], "who didst establish".]
#canvas(38, 960, 855, 96, (at, put) => {
  put("n119-1"); lbl(at, 448, 998, [or:])
  st(at, 497, 972.2, 245, 11.88, "f2@548 f4@579 e4@595 f2@623 g2@639 e4@669 f4@684 d1@715")
  syl(at, 1050, "во@534 –@557 дрꙋ@565 —@596 зи@621 –@647 вый@658")
})
The exposition of the Usolye rozvod is like the one indicated here. Comparing our Znamenny exposition, one cannot fail to see that this popevka, the so-called "zavertka"#orig[завертка],
#canvas(38, 1116, 855, 58, (at, put) => { put("n119-2") })
#par(first-line-indent: 0pt)[is not in Mezenets's exposition, but there are only two interpretations of it, expressed by rozvody.]

#print-page(120)It is worthy of attention that the last middle polukulizma is replaced in the khomovye expositions by a zmiitsa with a statiya. In the #ru[«Кругъ»] (f.~578 verso) this litso is left out altogether, and replaced thus:#tr-fn[#sl[Оутвержеи], "Thou who madest firm".]
#canvas(38, 150, 855, 102, (at, put) => {
  put("n120-1"); lbl(at, 472, 194.6, [or:])
  syl(at, 240.5, "Оу@202 -@233 твер@247 -@300 же@321 -@373 и@407")
  st(at, 531, 165.2, 177, 11.98, "f2@578 e4@608 f4@623 g1@655 f1@685")
  syl(at, 240.5, "Оу@568 -@593 твер@600 -@640 же@647 -@672 и@680")
})
#par(first-line-indent: 0pt)[Such a napev, and likewise the one indicated from the Irmologion with Notes, have no foundation in the preceding expositions. See also the peculiar exposition of this line in the #ru[«Знам.~осм.~п.»], f.~18 verso. In the rozvody added here to the Joseph text one can see the exposition of Christianin's and of the Usolye rospevs.]

#no(57) This irmos is not met with in the ancient Znamenny manuscripts. In this line there deserve attention the slowed rospev of the slozhitiya with a zapyataya and with the quiet mark, and the rozvod of the litso "dolinka srednyaya" in the words #ru[«Повелѣ#emph[ній твоихъ]»], "of Thy commandments" (cf.~above #ru[«людіе»], "people", in line No.~52), with a pauk at the end. The exposition of the Irmologion with Notes is evidently incorrect.

#no(58) The "fotiza" (that is, #g("n120-a", s: .7)\) was indicated in the note to line No.~22 and in that to article~4 (see above, "Another account"). The difference of this line consists in this, that before the fotiza in Tone~6 there stand no golubchik borzy and palka. The rozvod of the Usolye and of Christianin's rospev is here the same as the one indicated in line No.~22. It is worthy of attention that in the litsa of both the lines under examination there stand palki in the khomovye expositions.

#no(59) The napev in the words #ru[«бывши прошествіе»], "having become a way through" (see the Jos.~t.), is ordinarily set out thus:
#canvas(38, 688, 855, 55, (at, put) => {
  put("n120-2"); lbl(at, 592, 723.5, [(cf. #ru[«Кругъ»], f.~592 verso)])
})
#par(first-line-indent: 0pt)[and, being a separate popevka, is called "merezha dvoechelnaya s podderzhkoi"#orig[мережа двоечельная съ поддержкой], "the two-boat net with a support".#tr-fn[Named after the sign "dva v chelnu", "two in a boat", which is found in it.]]

In the Jos.~text the dva v chelnu is set out by a rozvod, while in Mezenets a golubchik borzy is inserted (#ru[«быв#emph[ши]»]). In the performance of this litso in Tone~6 too (see above the notes to lines Nos.~14, 21 and 23) the chashka is sung on two degrees, and the skameitsa on one. This litso has been very well preserved in the khomovye expositions\; but the napev in the Irmologion with Notes, on the syllables #ru[«#emph[бывши про]ходима»], "having become passable", is not confirmed by the Znamenny exposition.

The napev in the words #ru[«и всеоружнымъ гробъ»], "and to the men in full armour a tomb", is also a separate litso, similar to the preceding one, the so-called "merezha s paukom"#orig[мережа съ паукомъ], "the net with a spider" (see also the khomovye expositions of lines Nos.~29 and 38). The rospev of the "great" pauk is the same as in Tone~2 (see Mezenets's indication at line No.~38). In this litso the chashka is performed with a lomka upwards (cf.~line No.~14), and the skameitsa on one degree. The last two znamena are evidently wrongly replaced in the Jos.~text by a skameitsa and a palka with a podvertka\; here the leading of the voice does remain the same, but the litso is no longer kept up (cf.~the khomovye expositions).

The further exposition differs in the division of the singing lines, because of the change of the text in the syllables #ru[«богу красная»] and #ru[«богокрасная»].#tr-fn[#ru[«Пѣснь же Богу красная воспѣвашеся»], "and to God a fair song was sung"\; #ru[«Пѣснь же богокрасная воспѣвашеся»], "and a song made fair by God was sung".] The Jos.~text reads thus:
#print-page(121)
#canvas(38, 50, 855, 112, (at, put) => {
  lbl(at, 70, 105.8, [Jos. t.])
  st(at, 147, 75.8, 689, 11.98, "d4@212 e4@227 d4@258 c4@272 d2@345 e4@378 f4@393 g1@423 f4@526 g4@541 a2@556 g2@602 g4@631 f4@646 e4@675 f4@690 g2@722 f2@751 e2@766 d1@797 c1@828")
  syl(at, 157.2, "пѣснь@195 же@251 Бо@327 —@374 гꙋ@411 крас@508 -@562 на@588 -@612 ѧ@624 вос@668 -@695 пѣ@706 -@736 ва@746 -@769 ше@781 -@807 сѧ@814")
})
#par(first-line-indent: 8mm)[This same napev is applied to the new text in the following way:]
#canvas(38, 199, 855, 108, (at, put) => {
  lbl(at, 187, 252.0, [Mezen.])
  st(at, 269, 222.6, 566, 11.98, "d2@342 e4@373 f4@388 g1@421 g4@464 e4@480 f4@524 g4@539 a2@568 g2@599 g4@631 f4@646 e4@675 f4@692 g2@722 f2@750 e2@766 d1@797 c1@828")
  syl(at, 302.9, "пѣснь@331 же@407 Бо@457 -@501 го@519 -@546 красна@557 -@612 ѧ@624 вос@668 -@695 пѣ@706 -@736 ва@746 -@769 ше@781 -@807 сѧ@814")
})

From this it is seen that the alteration of the end of the rospev, #ru[«воспѣвашеся»], "was sung", in the Irmologion with Notes is not confirmed in any case, all the more because this popevka is the usual rozvod of the middle kulizma _in the middle_ of the hymns of Tones 2 and 6 (cf.~the khomovye expositions\; cf.~No.~22\; cf.~the kulizma in the word #ru[«избавивъ»], "having delivered").

#no(60) This line is the interpretation of the same middle kulizma _at the end_ of the hymns of Tones 2 and 6 (cf.~No.~68). The kulizma in this line begins from the second syllable: #ru[«Хри#emph[стосъ]»], "Christ". The other translation into notes is indicated as Christianin's rospev.

#no(61) The strela gromomrachnaya indicated here by Mezenets stands over the syllable #ru[«зем#emph[лею]»], "the earth", and is sung here with its own rozvod. The ending of this line is the so-called "svyazni": #g("n121-a", s: .9) (cf.~Raz., #ru[«Церк.~п.~въ~Р.»], p.~291, the 2nd litso from the top\; cf.~the other expositions and the note to line No.~22).

#no(62) This line, with the rozvod of the strela gromnaya on 4~degrees (#ru[«про#emph[сла]вися»], "is glorified"), is a separate popevka, the so-called "khrabritsa"#orig[храбри́ца], "the brave one" (cf.~line No.~36\; cf.~the Jos.~t.~and the khomovye expositions\; cf.~Raz., #ru[«Церк.~п.~въ~Р.»], p.~293, the 3rd litso from the top).

#no(63) The Jos.~text of this line reads as follows:#tr-fn[#ru[«И воспою Христа»], "and I will hymn Christ".]
#canvas(38, 744, 855, 101, (at, put) => {
  put("n121-1")
  syl(at, 832.3, "и@147 воспо@204 -@265 ю@272 Христа@351")
  st(at, 491, 752.5, 319, 11.98, "c2@559 d4@589 B4@604 c4@635 d4@650 e4@681 d4@695 e2@710 d2@740 f2@755 e2@785 d2@800")
  syl(at, 832.3, "и@559 вос@582 -@614 по@629 —@653 ю@676 хри@734 -@766 ста@781")
})
#par(first-line-indent: 8mm)[In the #ru[«Кругъ»], however (f.~594), the napev over this text is set out thus:]
#canvas(38, 884, 855, 94, (at, put) => {
  put("n121-2")
  syl(at, 962.1, "и@124 вос@155 -@192 по@208 —@232 ю@258 хри@328 -@359 ста@366")
  st(at, 485, 887.7, 330, 11.98, "c2@553 c4@581 B4@596 c4@626 d4@641 e4@671 d4@687 c4@717 d4@732 e2@763 d1@792")
  syl(at, 970.6, "и@553 вос@583 -@616 по@626 —@650 ю@673 хри@741 -@770 ста@777")
})
#par(first-line-indent: 0pt)[In neither exposition is the strela gromnaya kept up, the most characteristic part of this popevka, the so-called "kachalki"#orig[качалки], "the swings", which is adduced in the collections of litsa in the following form:#tr-fn[#ru[«И прославлю Его»], "and I will glorify Him"\; the irmos begins: "A helper and protector".]]
#canvas(38, 1068, 855, 80, (at, put) => {
  put("n121-3")
  syl(at, 1140.2, "и@254 про@293 -@326 слав@335 —@375 лю@404 е@457 -@476 го@492")
  para(at, 582, 1075.3, 300, size: 8.6pt, p: 9.7pt, [(From Ode~1 of the Great Canon, Tone~6: #ru[«Помощникъ и покровитель»]\; cf.~No.~5 in the Syn.~Irm.)])
})

In this litso, which is adduced in Mezenets with another text but with the same #print-page(122)znamena, the strela gromnaya (kept in the khomovye expositions and even in the exposition of the 12th century) is accompanied by the mark "kachka", and in the litso indicated also by a cinnabar podvertka (cf.~the podvertki at the paraklity in the beginnings of lines Nos.~24 and 43; cf.~the same podvertki at the palki; see the interpretation of the strela gromnaya with a podvertka in Raz., #ru[«Церк.~п.~въ~Р.»], p.~277, at the foot).

In the exposition of the Syn.~Irmologion the two eighths ought evidently to be replaced by two quarters on the same degrees. Cf.~the exposition of this line in the #ru[«Знам.~осм.~п.»], ff.~13 verso and 14.

#no(64) The new interpretation of the strela gromnaya (#ru[«содра#emph[га]шеся»], "shuddered", and in the khomovye expositions #ru[«одер#emph[жи]ма»], "possessed"), although it is kept in the napev in the Jos.~text, is again adduced without the strela gromnaya, which is replaced here by the rozvod #g("n122-a", s: .85). The same line is set out in the #ru[«Кругъ»] in the following way:#tr-fn[#ru[«Одержима бѣ»], "was possessed".]
#canvas(38, 448, 855, 74, (at, put) => {
  put("n122-1"); syl(at, 515, "о@362 —@376 дер@401 жи@432 –@485 ма@518 бѣ@581")
})
#par(first-line-indent: 0pt)[that is, the interpretation by a dva v chelnu has been preferred to the original. Besides this, the last small polukulizma by no means expresses the leading of the voice that is required, and ought to be replaced either by a simple statiya with a podvertka, that is, #g("n122-b", s: .85), as an indication of the musical and rhythmic completeness of this line among the others, or else by a simple statiya which forms, in connection with what goes before, the popevka "podvertka" (see article~3 in the Azbuka).]

#no(65) The napev #ru[«во еже пѣти»], "that we may sing", with its unsymmetrical disposition of the text, is an ordinary popevka in Tones 2, 6 and 8, the so-called "skachek maly", represented in the following manner:
#canvas(38, 740, 855, 66, (at, put) => { put("n122-2") })
#par(first-line-indent: 0pt)[(cf.~Raz., #ru[«Церк.~п.~въ~Р.»], p.~292, the 1st litso above). The characteristic part of this popevka is the referring of three sounds of the napev (but not in a triplet) to one syllable of the text, and of the 4th sound of this group (see the stopitsa with an otseka) to another syllable, which therefore falls unsymmetrically on the light beat of the bar, and in connection with the following one, which begins without the pronouncing of a word (cf.~No.~28). At the end of the line there is the popevka "koleso" (cf.~above Nos.~24, 32, 41, 47), with the rospev of the perevodka in a triplet.]

This irmos is not met with in the ancient Znamenny manuscripts.

#no(66) This irmos likewise is not met with in the ancient Znamenny manuscripts. At the beginning of the line, in the word #ru[«Господи»], "O Lord", there is the popevka "skachek maly" (cf.~Nos.~65, 69 at the end, and in the middle of No.~75); therefore the exposition of the napev in the Syn.~Irmologion is evidently wrong. At the end of the line there is a "middle kulizma", set out with the rospev that is used in the middle of hymns of Tones 2 and 6 (cf.~No.~59, in the word #ru[«воспѣвашеся»], "was sung"). The rozvod of the truba (cf.~No.~24) in the exposition of the Irmologion with Notes is wrong, because the note _sol_ ought to be a whole one (a bar), and the following note _fa_ is superfluous. If the truba in this napev had an oblachko and a dot (Raz., #ru[«Церк.~п.~въ~Р.»], p.~280), then too the exposition of the Syn.~Irmologion ought to be presented thus:
#print-page(123)
#canvas(38, 132, 855, 82, (at, put) => {
  put("n123-1"); lbl(at, 480, 190, [or:])
  st(at, 530, 160.2, 195, 11.70, "d2@596 e4@628 f4@643 g1@659 g4@688 f4@702")
})
#no(67) The indication of this line by Mezenets through a palka with a khamila is inexplicable, because the ordinary popevka of Tones 4, 6 and 8, #g("n123-a", s: .85), the so-called "nakidka"#orig[накидка] (cf.~the khomovye expositions, likewise No.~69 at the beginning and No.~70; the variant reading in No.~77; cf.~also Raz., #ru[«Церк.~п.~въ~Р.»], p.~291, the sixth litso from above), is adduced further on in its genuine form. Cf.~also the shifting of the napev in the syllables #ru[«#emph[расши]ришася»], "were enlarged", in the Joseph text and the Syn.~Irmologion.

#no(68) This line indicates the rospev of the middle kulizma _at the end_ of Tones 2 and 6 (cf.~No.~60). In the Joseph text the rozvod of this kulizma is set out in cinnabar above. The rozvod of the 15th century presents in this line an inexplicable contradiction. The znamya that precedes the kulizma, the dva v chelnu, is sung here "on four degrees, as though a zmiitsa with a statiya #g("n123-b", s: .9), or a middle polukulizma #g("n123-c", s: .9)"#orig[въ четыре степени, аки бы зміица со статіею …, или полукулизмы средняя …] (see art.~24 in the Azbuka).

#no(69) The Joseph text of this line is read in the following manner:#tr-fn[#ru[«Оудивися твой разумъ отъ мене, оуслышавшу преславная велѣнія»], "Thy knowledge is become wonderful to me, who have heard the most glorious decrees".]
#canvas(38, 578, 865, 210, (at, put) => {
  st(at, 46, 597.7, 845, 11.58, "e2@112 f4@142 g4@157 d4@186 e4@202 d4@217 d.@233 c/A@246 B4@262 c4@292 d1@308 e4@352 f4@367 g2@382 e4@412 d4@427 f2@441 e4@471 d4@486 c4@531 d4@546 e2@576 d1@608 e4@637 c4@652 d2@681 d.@698 e4@712 f1@728 f4@756 g4@772 a2@785 d2@815 c4@846 e4@861")
  syl(at, 675, "Оу@100 –@130 ди@141 –@166 ви@181 —@229 сѧ@283 (1)@314 твой@340 ра@404 —@427 зꙋмъ@447 (2)@498 ѿ@524 ме@557 –@580 не@588 оу@623 —@643 слы@665 —@738 шав@796 –@830 шꙋ@838 (3)@870")
  st(at, 45, 701.9, 375, 11.78, "d4@111 c4@141 d2@155 B4@185 c4@201 d1@232 c4@261 d4@275 e2@305 e2@336 e4@366 d4@380")
  syl(at, 780, "пре@94 –@118 слав@126 –@164 на@176 –@207 ѧ@223 ве@249 –@273 лѣ@285 –@316 ні@325 –@345 ѧ@357"); lbl(at, 436, 730, [(cf.~in the #ru[«Знам.~осм.~пѣнія»], f.~17).])
})
1) Here the litso "nakidka" #g("n123-d", s: .85) (cf.~Nos.~67, 70) is adduced in its rozvod; in the #ru[«Кругъ»] all these three litsa (ff.~596, 598 verso and 599) are set out rightly. The zmiitsa with a statiya in this litso is in all three cases replaced in the expositions of the 12th century by a small polukulizma.

2) This variant from Mezenets (cf.~the #ru[«Кругъ»], f.~598 verso, where the napev #ru[«твой разумъ»], "Thy knowledge", is wholly like the one indicated in Mezenets) is unlike the khomovoe exposition also, which may be read thus:
#canvas(38, 982, 855, 96, (at, put) => {
  st(at, 270, 994.9, 405, 11.62, "d1@338 e4@367 f4@381 g2@411 e4@441 f4@456 g2@485 d4@516 c4@531 d4@546 e4@561 f2@589 e2@620 d1@653")
  syl(at, 1073, "тво@322 –@353 и@363 ра@402 –@423 зꙋ@433 –@462 мо@473 о@513 —@540 то@576 ме@612 –@635 не@643")
})
3) The napev in the words #ru[«услышавшу преславная велѣнія»] contains in itself, according to Mezenets, a separate litso, the so-called "nemka with a skachek"#orig[нѣмка со скачкомъ], that is, the znamya "nemka" in conjunction with the popevka "skachek maly" indicated above (Nos.~65, 66). The same popevka is set out in the Jos.~text only over the words #ru[«услышавшу преславная»]. Without touching upon a certain variant reading of this litso, one should first of all point out that the genuine litso "nemka" is absent from it, for the initial znamya, in agreement with Mezenets's reference, is a "duda"#orig[дуда] #g("n123-e"), although the litso is sung with a nemka.

#print-page(124)Fr.~Razumovsky (#ru[«Церк.~п.~въ~Р.»], p.~272) gives the following indications:
#canvas(42, 164, 872, 76, (at, put) => {
  lbl(at, 42, 211, size: 10pt, [Duda:]); put("n124-a"); st(at, 212, 186.7, 165, 11.80, "d2@262 d.@280 e4@293 f2@322 f.@339 e4@353")
  lbl(at, 408, 211, size: 10pt, [Nemka:]); put("n124-b"); lbl(at, 612, 211, size: 10pt, [or:]); put("n124-c"); st(at, 759, 184.9, 145, 11.82, "f4@825 g4@840 a1@871")
})
Therefore, and on the ground of the rozvod, it is more correct to call this litso "a duda with a skachek", the more so as it is precisely this znamya that is indicated in the old expositions, although with different figures. In the "singing grammars" of the Joseph text this litso, signified as "nemka with a skachek", is set out in the following manner:#n[The rozvod in the #ru[«Кругъ»] (f.~598 verso) is wholly like the one indicated here in the Jos.~text; the znamya "duda" itself is not put in the #ru[«Кругъ»].]
#canvas(38, 354, 855, 156, (at, put) => {
  put("n124-1"); syl(at, 435, "оу@212 –@239 слы@256 —@305 шав@344 шꙋ@377"); lbl(at, 463, 386, [or:])
  put("n124-2"); st(at, 526, 424.6, 356, 11.62, "e4@592 c4@607 d2@650 d4@696 e4@712 f1@758 f2@800 f4@845 d4@860")
  syl(at, 502, "оу@585 —@606 слы@628 —@683 —@738 шав@774 —@812 шꙋ@834")
})
#par(first-line-indent: 0pt)[that is, in a wholly similar way to the rozvod of the duda in Mezenets. But the litso "skachek maly" (see #ru[«велѣнія»], "decrees", in Mezenets), which is sung in the Jos.~text, as also in the khomovye expositions, over the word #ru[«преславная»], "most glorious", seems to be more fitting, as to the grammatical sense and the rhythm, precisely in Mezenets's exposition (cf.~the Syn.~Irm.). The beginning of the new singing line (see #ru[«велѣнія»] in the Jos.~t.) does not agree in its exposition either with the old redactions or with the further exposition of this irmos in the Znamenny manuscripts with the newly corrected text.]

The characteristic movement of a fifth downwards (#ru[«пре#emph[славная]»]) is left out in the exposition of the Synod.~Irm., in consequence of which the beginning of the litso "skachek maly" (#ru[«велѣнія»]) is set out wrongly.

#no(70) For the interpretations of the pauk see in the note to line No.~67 and to the beginning of No.~69; cf.~also the shifting of the word #ru[«#emph[же]»].

#no(71) Cf.~the interpretation of the pauk in Tone~4 in the Christ.~and Usol.~rospevs, indicated in the note to line No.~50.

#no(72) The Joseph text of this line, which is adduced for the interpretation of the strela prostaya with a podchashie, is read thus:#tr-fn[#ru[«Честнѣйшую херувимъ»], "more honourable than the cherubim".]
#canvas(38, 906, 855, 94, (at, put) => {
  lbl(at, 138, 936, [(Cf.~in the]); lbl(at, 138, 960, [#ru[«Знам.~осм.~п.»], f.~15).])
  st(at, 396, 916.9, 405, 11.70, "c2@447 d2@476 c2@506 e1@538 c4@567 d4@581 e2@610 e4@641 d4@656 c2@685 B2@714 c2@745 d1@777")
  syl(at, 994, "чест@438 нѣй@473 —@517 шꙋ@552 —@588 ю@619 хе@673 –@696 рꙋ@705 –@730 вимъ@738")
})
Cf.~also Mezenets's exposition with the khomovoe one of the 15th century. In the best Joseph expositions, however, this line is adduced thus:
#canvas(40, 1060, 875, 94, (at, put) => {
  put("n124-3"); syl(at, 1144, "чест@73 –@118 нѣй@132 —@178 шꙋ@215 –@249 ю@264 хе@318 –@348 рꙋ@360 –@392 вимъ@413"); lbl(at, 494, 1102, [or:])
  st(at, 536, 1071.5, 375, 11.53, "c2@587 B2@616 c2@646 d1@678 c4@707 d4@722 e2@751 c4@782 B4@797 A2@826 B2@854 c2@871 d1@887")
  syl(at, 1148, "чест@574 —@615 нѣй@639 –@686 шꙋ@700 –@732 ю@744 хе@779 –@801 рꙋ@818 –@843 вимъ@851")
})
#par(first-line-indent: 0pt)[(cf.~the #ru[«Кругъ»], f.~609 verso; cf.~also the khomovoe Filar.~exposition; cf.~the #ru[«Знаменія осм.~пѣнія»], f.~18, the 2nd line).]

#print-page(125)#no(73) The litso found at the end of this line (see the indication in art.~23 of the Azbuka, on f.~18) is adduced in Mezenets without "otseki", that is, with a quiet rozvod of the slozhitiya with a zapyataya, and in the given place with a peculiar one besides. The ordinary, brisk rospev of this slozhitiya (see the exposition from the Syn.~Irm.) is a litso with a characteristic movement of a fourth downwards, the so-called "trukhlo"#orig[тру́хло] or "tuzhlivaya"#orig[тужливая], "the mournful one", which is set out thus: #g("n125-a", s: .85), or in the rozvod: #g("n125-b", s: .8). With just this litso, for example, there begins the 1st sticheron for the Ascension of the Lord (_Feasts with Notes_#orig[Праздники нотные], f.~113). Cf.~also the exposition of this line in the #ru[«Знам.~осм.~п.»], f.~19, at the foot. The irmos #ru[«Слыши дщи»], "Hearken, O daughter", is not met with in the ancient Znamenny manuscripts.

#no(74) The Joseph text is read thus:#tr-fn[#ru[«Маніемъ ти на земенъ образъ преложися первіе разливаемое водное естество, Господи: тѣмже немокрено шествовавъ израиль поетъ тебѣ пѣснь побѣдную»], "At Thy nod, O Lord, the nature of water, which before flowed freely, was changed into the likeness of earth; wherefore Israel, having walked unwetted, sings to Thee a song of victory".]
#canvas(38, 410, 865, 306, (at, put) => {
  st(at, 45, 423.3, 855, 11.53, "e1@113 c2@141 d2@170 e1@217 e4@260 f4@275 g2@305 f2@334 e2@364 e2@409 e2@468 f4@498 e4@513 d1@545 c1@590 e1@635 d2@662 d2@692 d2@722 d4@752 c4@768 d4@797 e4@813 e4@843 d4@858")
  syl(at, 501, "Ма@96 –@119 ні@128 –@144 емъ@153 ти@197 (1)@228 на@256 зе@285 –@306 менъ@315 о@359 –@371 бразъ@378 (2)@431 пре@462 –@487 ло@497 –@519 жи@531 –@558 сѧ@572 (3)@595 пер@617 –@646 ві@655 –@672 е@682 раз@703 –@733 ли@744 —@765 ва@791 —@835")
  st(at, 46, 528.6, 855, 11.80, "c2@97 d2@126 e1@159 e4@187 f4@201 g2@231 f2@260 e2@291 e4@322 d4@336 e4@367 f4@381 g2@396 e4@427 d4@441 e2@456 d1@487 c1@518 g1@592 f2@620 g2@636 a8@664 g8@679 f4@695 g4@710 f4@725 e4@770 f4@785 g2@815 f2@844 e2@875")
  syl(at, 606, "е@94 –@102 мо@110 –@134 е@143 (4)@155 вод@181 –@207 но@218 –@241 е@252 ес@280 те@298 —@326 ство@358 Го@412 —@435 спо@462 –@490 ди@500 (5)@531 тѣм@562 —@618 же@653 (6)@692 не@759 –@784 мо@798 –@819 кре@829 –@855 но@865")
  st(at, 45, 633.9, 685, 11.53, "d2@96 d2@141 c4@172 B4@187 c4@217 d4@232 e1@264 d1@294 e1@339 e4@382 f4@397 g2@427 e2@456 f4@486 e4@501 d2@515 e4@546 f4@561 g2@591 e4@621 d4@636 e2@651 d1@682 c1@712")
  syl(at, 709, "ше@84 –@107 ство@115 –@148 вавъ@156 из@212 –@241 ра@251 —@286 иль@324 (7)@356 по@379 –@400 етъ@408 те@444 –@462 бѣ@470 пѣснь@510 по@568 –@593 вѣд@603 –@644 нꙋ@658 –@683 ю@694 (8)@712")
})
1) This popevka, the so-called "vyplavka"#orig[вы́плавка], is replaced in the newly corrected texts by the popevka "podyom"#orig[подъемъ], "the ascent", with the characteristic part _re, mi_ -- _mi, re_. Mezenets's variant in the word #ru[«Ма#emph[ні]емъ»], "at the nod", is in any case more beautiful than that in the Syn.~Irmologion.

2) Cf.~the applying of the napev to the texts #ru[«зе́менъ»] and #ru[«земны́й»], "of earth".

3) #ru[«Преложися»], "was changed", is the popevka called "perekladka"#orig[перекладка] (cf.~Raz., #ru[«Ц.~п.~въ~Р.»], p.~298). The cinnabar podvertka at the palka (#ru[«прело#emph[жи]ся»]) is not indicated in Mezenets, although it is very fitting and in use in this place, as a passing melodic note (cf.~the #ru[«Кругъ»], f.~611 verso); therefore the very usual replacement of the rospev of this palka in the Syn.~Irmologion by the notes _re, ut_ is mistaken. Cf.~also in the #ru[«Знам.~осм.~п.»], f.~21.

4) In the word #ru[«разливаемое»], "flowing freely", there is the same popevka "podyom" which is adduced in Mezenets at the beginning of this irmos. This popevka is not found in the exposition of the 12th~c., while in the exposition of the 15th~c.~it is notated with a palka: #g("n125-c", s: .8), and in the Filar.~exposition with a chashka: #g("n125-d", s: .8) (cf.~#ru[«ти на земено»] and #ru[«разливаемо»]); in this way the popevka "podyom" is kept in the newly corrected texts in the 1st case, and in those of the Old Ritualists in the 2nd. The zmiitsa is sung here on three degrees (cf.~the #ru[«Знам.~осм.~п.»], f.~15).

5) The rospev of #ru[«водное естество Господи»], "the nature of water, O Lord", is wholly like Mezenets's, and _in its napev_ is the middle kulizma of Tone~7, set out in the words #ru[«есте#emph[ство Гос]поди»] and notated #g("n125-e"). It is precisely this kulizma, preceded by a slozhitiya #print-page(126)with a zapyataya, or the popevka "drozha"#orig[дро́жа], "the trembling", that ought to be here (cf.~the khomovye texts, #ru[«водено родо Господи»], and the ending of this irmos in all the expositions).

The exposition #ru[«водное естество»] in the Jos.~text is an altered one, for in the singing manuscripts and in the "singing grammars" of the present century just this litso is often indicated with the words #ru[«воденъ родъ»], "the watery kind".

6) The napev #ru[«тѣмже»], "wherefore", in Mezenets, for want of the mark "udarka" at the strela tryasoglasnaya and because of the absence in the rozvod of an otseka at the bright kryuk, is translated into notes with a quiet rospev. This exposition, however, is hardly right, for the strela tryasoglasnaya in this litso, the so-called "dertitsa"#orig[дерти́ца], is always sung "very briskly"#orig[вельми борзо] and is almost always marked with an udarka. The note _fa_ (the last one) ought to require the presence of a podvertka at the strela tryasoglasnaya (cf.~No.~83, in the word #ru[«#emph[стран]но»], "strangely", in Mezenets), but in this litso it is not put, and is admitted as a passing note (cf.~also the #ru[«Кругъ»], f.~611 verso). The quiet and the brisk exposition of the tryasoglasnaya (cf.~above Nos.~30, 31, 34) presents the following difference in the rhythm and the composition of the napev:
#canvas(38, 490, 855, 74, (at, put) => {
  put("n126-1"); st(at, 351, 508.6, 135, 11.70, "a4@401 g4@417 f2@431 g1@463"); put("n126-2"); st(at, 759, 506.5, 115, 12.08, "a8@787 g8@803 f4@819 g2@848", cl: false)
})
In the Jos.~text the litso under consideration is set out in its rozvod, but in Mezenets (in the first section) it is adduced in its genuine form (cf.~the #ru[«Кругъ»], f.~611 verso). The use (in the khomovye expositions of this litso) of a golubchik borzy in place of a tikhy also deserves attention.

7) The napev #ru[«израиль»] in the Jos.~t.~is now usually set out with a particular popevka, the so-called "povodka"#orig[поводка], in the following manner (cf.~the #ru[«Кругъ»], f.~611 verso):
#canvas(38, 704, 855, 98, (at, put) => {
  put("n126-3"); syl(at, 788, "из@257 —@282 ра@306 —@354 иль@406"); lbl(at, 470, 752, [or:])
  st(at, 513, 716.3, 215, 12.03, "c4@565 d4@580 e2@609 e.@626 d4@640 c2@669 d2@683 e1@717")
  syl(at, 796, "из@556 —@582 ра@603 —@648 иль@692")
})
Such an exposition is of course a better developed melodic conclusion of the line than a conclusion with three whole notes.

8) The ending of this irmos is a middle kulizma; on the slozhitiya with a zapyataya that precedes it see above in point~5.

#no(75) For the comparison of the many variant readings of this irmos in the Joseph text, in the expositions in Mezenets and in the Syn.~Irmologion, a parallel exposition of the khomovoe and the Joseph texts is adduced here (cf.~the #ru[«Кругъ»], f.~629):#tr-fn[#ru[«Посѣченый несѣкомаго пресѣче, и видѣ солнце землю, ея же нѣсть видѣло; лютаго врага вода потопила есть, и непроходимое пройде израиль. Пѣснь же воспѣвашеся: Господеви поимъ, славно бо прославися»], "That which was hewn clove the unhewn, and the sun saw the land which it had not seen; the water drowned the cruel foe, and Israel passed through the impassable. And a song was sung: Let us sing to the Lord, for gloriously is He glorified". What was hewn is the rod of Moses.]
#pair(50, 1024, 202, (136, 1036.7, 775, 12.17, "d4@182 c4@197 d4@227 e4@242 d2@270 c4@316 d4@331 e2@346 d1@378 e2@421 d2@450 f2@480 e4@526 d4@541 c2@570 d2@614 c4@675 d2@689 B4@720 c4@735 d1@766 e4@810 f4@825 g2@854 d4@884 f4@899"),
  (1115, "по@175 —@198 сѣ@222 –@244 че@258 –@294 ны@312 —@347 и@372 (1)@384 не@412 –@430 сѣ@438 –@460 ко@468 –@502 ма@518 —@554 го@588 пре@655 –@689 сѣ@702 –@721 че@729 (2)@755 и@812 ви@848 –@867 дѣ@880"),
  (130, 1141, 781, 11.60, "d4@181 c4@196 d4@226 e4@241 d4@271 B4@285 c4@316 d4@331 e2@345 d1@377 c4@450 d4@466 e2@495 d4@525 c4@540 B2@568 c4@600 e4@615 d4@645 c4@675 d2@689 B4@720 c4@735 d1@766 e4@810 f4@824 g2@853 d4@884 f4@899"),
  (1218, "по@178 —@199 сѣ@223 –@256 че@268 —@288 ны@312 –@344 и@372 (1)@383 не@441 –@467 сѣ@478 –@502 ко@514 —@551 мо@588 –@627 е@645 пре@659 –@694 сѣ@704 –@723 че@731 (2)@754 и@802 ви@839 –@866 дѣ@880"))
#print-page(127)
#pair(22, 124, 216, (109, 149.6, 773, 11.85, "e4@154 f4@168 e4@199 d4@213 e4@244 f4@258 g2@289 f4@318 e4@334 f4@364 f.@380 g/e@393 a4@408 g4@423 f4@438 a2@466 a.@484 g4@498 -b2@558 a2@587 g4@618 f4@633 e4@663 f4@677 g2@707 f4@737 f.@753 e/c@766 d4@796 f4@811 c4@841 d2@856 e4@872"),
  (230, "сол@145 –@180 не@195 —@235 це@274 зем@300 лю@335 (3)@360 е@548 –@564 ѧ@578 –@598 же@612 нѣ@651 –@674 сте@684 ви@727 —@761 дѣ@829 —@853"),
  (108, 253.3, 774, 11.68, "e4@198 d4@213 e4@243 f4@258 g2@288 f4@318 e4@334 f4@363 f.@380 g/e@393 a4@408 g4@423 f4@438 a2@467 a.@484 f4@498 g4@529 a4@543 -b2@573 a2@602 g4@633 f4@648 e4@678 f4@692 g2@707 f4@737 f.@753 e/c@767 d4@797 f4@812 c4@842 d2@856 e4@873"),
  (334, "солн@185 —@243 це@278 зем@307 лю@342 (3)@367 е@520 —@535 ѧ@562 —@601 же@638 нѣсть@678 ви@746 —@784 дѣ@829 —@853"))
#pair(22, 358, 218, (109, 382.3, 774, 12.13, "d4@169 c4@185 d1@201 d4@229 f4@244 e4@275 d4@290 e4@305 f4@320 g2@349 f4@379 e4@395 f4@424 f.@440 g/e@454 a4@484 g4@499 f4@514 a2@542 a.@560 g4@574 e2@603 f2@632 g1@665 e4@738 f4@753 g2@782 f4@813 f.@829 e/c@842 d4@858 f4@873"),
  (463, "ло@162 (4)@186 лю@227 —@250 та@275 —@320 го@342 вра@372 —@403 га@427 (5)@447 во@594 –@619 да@636 –@652 по@663 —@700 то@735 –@757 пи@768 –@790 ла@805"),
  (110, 486.7, 775, 11.65, "d4@170 c4@186 d1@201 d4@230 f4@245 e4@275 d4@290 e4@306 f4@320 g2@349 f4@379 e4@395 f4@424 f.@440 g/e@454 a4@484 g4@500 f4@514 a2@543 a.@560 g4@575 f4@604 d4@619 e4@649 f4@664 g4@679 f4@693 e4@739 f4@753 g2@782 f4@813 f.@829 e/c@842 d4@858 f4@873"),
  (568, "ло@164 (4)@186 лю@229 —@252 та@276 —@310 го@346 вра@382 —@411 га@437 (5)@457 во@603 —@627 да@648 –@694 по@729 –@752 то@764 –@785 пи@796 —@845"))
#pair(22, 590, 218, (111, 615.7, 774, 11.75, "c4@171 d2@184 e4@201 d4@245 c4@261 d4@276 e4@291 f1@307 f4@350 e4@366 d2@394 f4@425 e4@440 f4@470 g4@485 a2@513 g2@544 g2@574 g2@604 a2@633 f4@664 e4@679 d2@708 e4@739 f4@753 g1@785"),
  (697, "е@168 —@193 сте@230 (6)@271 и@355 не@383 –@403 про@415 –@447 хо@461 –@485 ди@499 –@521 мо@535 про@567 –@595 и@605 –@617 де@628 из@659 –@684 ра@701 –@722 и@735 –@758 ле@775 (7)@814"),
  (105, 717.3, 780, 11.87, "c4@171 d2@185 e4@201 d4@245 c4@261 d4@276 e4@291 f1@307 f4@351 e4@366 d2@394 f4@425 e4@440 f4@470 g4@485 a2@513 g2@544 f2@574 f2@604 f.@622 e4@635 f4@664 g4@680 f4@709 e4@725 d2@753 e2@784 f1@816"),
  (800, "ла@182 есть@231 (6)@270 и@358 не@395 –@416 про@430 –@460 хо@470 —@493 ди@521 –@541 мо@554 –@578 е@588 прой@610 —@648 де@677 из@716 –@741 ра@756 –@777 иль@792 (7)@820"))
#pair(22, 818, 218, (107, 844.9, 775, 11.87, "g2@172 g4@203 f4@217 a2@247 f4@278 e4@294 d2@322 f4@353 g2@368 f4@383 e4@428 f4@443 g4@458 f4@472 g1@504 -b2@548 g4@578 a2@592 g4@608 a2@637 a4@667 g4@683 f2@711 e2@742 d4@771 c4@786 d2@815"),
  (926, "пѣ@175 –@197 сне@207 же@244 вос@269 –@300 пѣ@310 –@341 ва@353 ше@424 —@456 сѧ@490 Го@521 –@547 спо@559 де@632 –@655 ви@667 по@731 –@756 и@768 –@781 мо@795 (8)@825"),
  (109, 948.9, 775, 11.62, "e4@175 f4@189 g4@205 f4@219 g2@249 f4@279 e4@295 d2@323 f4@355 g2@369 f4@384 e4@429 f4@444 g4@459 f4@474 g1@505 -b2@548 g4@579 a2@593 g4@609 a2@638 a4@668 g4@684 f2@712 e2@743 d1@790"),
  (1030, "пѣснь@163 же@228 вос@266 –@296 пѣ@305 –@334 ва@345 ше@423 —@452 сѧ@492 Го@524 —@570 спо@625 –@652 де@663 –@686 ви@703 по@736 –@765 имъ@784 (8)@821"))
#pair(22, 1048, 218, (114, 1074.7, 485, 11.62, "d4@179 e4@195 f2@223 e4@255 d4@269 e4@315 f4@330 g2@359 f4@389 f.@405 e/c@419 d4@449 f4@464 c4@494 d2@508 e4@525 d4@554 c4@570 d1@586"),
  (1155, "сла@188 –@213 ве@221 –@240 но@250 (9)@278 во@313 про@343 –@372 сла@383 —@431 ви@483 –@506 сѧ@520 (10)@552"),
  (120, 1177.1, 479, 11.88, "d4@181 e4@196 f2@210 e4@241 d4@255 e4@316 f4@331 g2@360 f4@390 f.@406 e/c@420 d4@450 f4@464 c4@495 d2@509 e4@524 d4@554 c4@570 d1@586"),
  (1259, "слав@175 –@214 но@231 (9)@278 во@323 про@353 –@382 сла@394 —@452 ви@490 —@512 сѧ@532 (10)@556"))

#print-page(128)1) The rospev #ru[«посѣченый»], "that which was hewn", differs in all the expositions. On the syllable #ru[«_по_»] the notes _re, ut_ (Jos.~t.) are confirmed by the podchashie in the Fil.~text, but do not answer to the exposition of the 15th and the 12th c. In consequence of the long performance of the last letter #ru[«_и_»] in the khomovye texts, of the imitative performance of it in the Jos.~text and of its change to #ru[«_й_»] in the newly corrected texts, there resulted the following shifting of the napev:
#canvas(38, 252, 855, 246, (at, put) => {
  st(at, 216, 261.3, 335, 11.53, "d4@276 c4@291 d4@321 e4@337 d4@366 B4@381 c4@412 d4@427 e2@456 d1@488"); lbl(at, 164, 362, [or:])
  st(at, 216, 333.0, 335, 11.62, "d2@275 d4@321 e4@337 d2@366 c4@412 d4@427 e2@456 d1@488")
  syl(at, 405, "по@264 сѣ@314 че@360 ны@409 и@488"); syl(at, 432, "по@264 сѣ@314 че@408 ны@443 и@488"); syl(at, 462, "по@264 сѣ@314 че@408 ный@482"); syl(at, 493, "по@360 сѣ@406 че@452 ный@484")
  lbl(at, 582, 404, [Khom.~text.]); lbl(at, 582, 431, [Jos.~text.]); lbl(at, 582, 461, [Mezenets.]); lbl(at, 582, 492, [Syn.~Irm.])
})
#par(first-line-indent: 0pt)[in the last exposition, on account of the omission of the beginning of the napev, it became necessary to add a second note _mi_ over the syllable #ru[«че»]. The Znamenny exposition in the Jos.~text is adduced here in its rozvod, in place of the indication of the same napev by means of a polukulizma, which is ordinarily used at the present time (cf.~the #ru[«Кругъ»], f.~629):]
#canvas(58, 626, 855, 74, (at, put) => {
  put("n128-1"); lbl(at, 524, 666, [or:])
  st(at, 572, 639.6, 335, 11.70, "d4@632 c4@648 d4@692 e4@707 d4@722 B4@737 c4@782 d4@796 e2@840 d1@887")
})
In view of such a difference of an exposition which is very convenient for the Jos.~text (see above), one should note the preservation in Mezenets's notation of the strela povodnaya over the syllable #ru[«че»]. See also a wholly peculiar exposition of the napev #ru[«посѣченный»] in the #ru[«Знам.~осм.~п.»], f.~14.

2) The correction #ru[«несѣкомое»], "the unhewn", in the Joseph text is not confirmed by a single one of the old expositions. The napev #ru[«несѣкомаго пресѣче»] is the litso "skachek" (cf.~above Nos.~65, 66, 69).

Comparing the exposition in the Syn.~Irm., one cannot but acknowledge that the quarters _re, mi_ (see below) over the syllable #ru[«#emph[не]сѣкомаго»], which are not in the Znamenny exposition, nevertheless harmonize rhythmically wholly with the beginning of this irmos; besides that, a development of the napev is observed also over the syllable #ru[«пресѣ#emph[че]»], although in consequence of the shifting of the napev the popevka "skachek" has lost here its most characteristic part (see above the note to No.~65), the unsymmetrical pronunciation of the text (#ru[«#emph[прес]ѣче»]). For example:
#canvas(38, 1018, 855, 204, (at, put) => {
  lbl(at, 264, 1054, [Mezen.]); st(at, 349, 1028.6, 435, 11.62, "c4@447 d4@461 e2@491 d4@521 c4@536 B2@549 c4@596 e4@611 d4@640 c4@670 d2@684 B4@715 c4@731 d2@774")
  syl(at, 1107, "не@440 –@463 сѣ@474 –@501 ко@513 —@546 ма@580 –@608 го@620 пре@658 –@692 сѣ@704 —@735 че@762")
  lbl(at, 222, 1156, [Syn.~Irm.]); st(at, 349, 1129.8, 436, 11.53, "d4@401 B4@416 c4@446 d4@461 e2@491 d4@521 c4@536 B2@565 c4@596 e4@611 d4@641 c4@656 d4@686 d.@702 c/A@714 B4@732 c4@747 d2@775")
  syl(at, 1208, "не@402 —@424 сѣ@448 –@473 ко@486 –@511 ма@521 –@551 го@566 пре@598 –@631 сѣ@645 че@677")
})
#print-page(129)The last development of the napev (see #ru[«че»], Syn.~Irm.) is by no means a repetition of the popevka "nakidka" (cf.~above Nos.~67, 69, 70 and below No.~77), for the general and especially the initial structure of this line does not point to it.

3) The Znamenny exposition in the 1st section in Mezenets of the napev #ru[«и видѣ солнце землю»], "and the sun saw the land", must be acknowledged to be the most correct, for it answers wholly to a separate popevka, called "povorotka"#orig[поворотка] in the singing grammars (cf.~Raz., #ru[«Церк.~п.~въ~Р.»], p.~299, the first litso of Tone~8):#tr-fn[#ru[«и очищеніе грѣховъ»], "and the cleansing of sins".]
#canvas(38, 306, 855, 86, (at, put) => {
  put("n129-1"); mk(at, "m", 559, 366, s: .7); syl(at, 385, "и@204 о@234 —@256 чи@286 ще@322 —@393 ні@458 —@480 е@503 грѣ@554 ховъ@584")
})
#par(first-line-indent: 0pt)[the last statiya in this popevka is usually set out thus:]
#canvas(38, 374, 855, 68, (at, put) => { put("n129-2", dx: -324) })
The end of the litso, however, is set out in Mezenets with the one note _sol_, in place of #box(inset: (top: 2.2mm), ist(104, 11.9, "a2@45 a.@64 g4@93")). A shifting of the napev is observed in this part of the irmos too. For example:
#canvas(38, 514, 855, 176, (at, put) => {
  st(at, 125, 527.7, 585, 11.45, "d2@185 e4@216 d4@231 e4@262 f4@277 g2@307 d4@337 f4@352 e4@382 d4@397 e4@412 f4@427 g2@457 f4@487 e4@501 f4@531 f.@548 g/e@561 a4@592 g4@607 f4@621 a2@649 a.@668 g4@681")
  syl(at, 600, "и@258 ви@291 дѣ@316 солне@365 –@424 це@440 зем@467 –@508 лю@521"); syl(at, 627, "и@258 ви@291 дѣ@316 солн@365 –@420 це@440 зем@467 –@508 лю@521")
  syl(at, 654, "и@181 ви@204 дѣ@245 солн@292 –@348 це@364 зем@439 –@494 лю@521"); syl(at, 681, "и@181 ви@204 дѣ@245 солнце@287 зем@362 —@424 —@464 лю@518")
  lbl(at, 690, 600, [Khomov.~t.]); lbl(at, 690, 627, [Joseph t.]); lbl(at, 690, 654, [Mezenets.]); lbl(at, 690, 681, [Syn.~Irmologion.])
})
The popevka under consideration is met with once more lower down in this irmos, in the words #ru[«лютаго врага»], "the cruel foe". Though it is the same at the end in both cases, it is set out in the Irmologion with Notes differently:
#canvas(38, 788, 855, 92, (at, put) => {
  st(at, 159, 799.1, 270, 11.78, "f4@225 f.@242 g/e@256 a4@286 g4@302 f8@331 g8@346 a2@376 a.@393 g4@407")
  st(at, 480, 799.9, 265, 11.78, "f4@541 f.@559 g/e@571 a4@601 g4@617 g8@647 f8@662 a2@691 a.@708 g4@722")
  syl(at, 879, "зем@218 –@262 лю@282 вра@534 –@578 га@598")
})
In Potulov (the _Manual_#orig[Руководство], pp.~222–223) this same popevka, met with 6~times in the Theotokion #ru[«Царь небесный»], "The King of heaven", is set out thus:
#canvas(38, 930, 855, 60, (at, put) => { st(at, 337, 940.6, 256, 11.53, "f4@389 f.@406 g/e@421 a4@449 g8@479 f8@494 a2@522 a.@541 g4@555") })
All these expositions, however, cannot be acknowledged to be right, for the quiet mark, which is always indicated at the last statiya of this litso, shows neither an "udarka" nor a "very brisk"#orig[вельми борзаго] movement; the ordinary rospev, on the other hand, is altered in a triplet by the insertion of passing notes in eighths, which are indicated neither by the znamena nor by the marks. In the Octoechos and the Feasts with notes of the Syn.~edition this triplet is kept throughout, but in the Obikhods and the Irmologion the variant readings indicated above occur especially often.

4) The napev #ru[«ея-же»], "which", in place of #ru[«ея же нѣсте видѣло»], "which it had not seen" (eight syllables), is wholly lost in the expositions of Mezenets and in the Syn.~Irmologion, because of the new exposition with the words #ru[«юже не видѣ»] (five syllables), but is preserved in the Jos.~text alike with the khomovoe. In the old expositions with the word #ru[«нѣсть»], and in the new with #ru[«же»], there begins #print-page(130)the middle kulizma #g("n130-a"), which has a peculiar rospev in Tone~8; the rospev of this kulizma is met with 2~times more, in the middle and at the end of this irmos.

5) The strela gromomrachnaya, or vozvodnaya, in the word #ru[«#emph[лю]таго»] (cf.~in Mezenets and in the #ru[«Кругъ»], f.~629) cannot rhythmically replace the skameytsa, which is rightly adduced in the Jos.~text (cf.~the khomov.~t.), the more so as this znamya enters into the composition of the "povorotka" that follows (see the 3rd note to this irmos). Therefore, and in view of the small polukulizma that follows in the litso, the exposition of this place in notes ought to be as follows:
#canvas(38, 328, 855, 98, (at, put) => {
  st(at, 317, 343.4, 215, 11.50, "d4@369 f4@384 e4@415 d4@429 e4@445 f4@460 g1@490"); syl(at, 423, "лю@368 —@391 та@415 —@448 го@479"); lbl(at, 544, 372, [(cf.~the Irm.~with Notes)])
})
6) Without touching upon the variant reading of the old and the new texts in the napev #ru[«вода»], "the water", after which in Mezenets there begins the middle kulizma (in the khom.~texts this kulizma begins with #ru[«по#emph[топи]»], and in the Jos.~t.~with #ru[«#emph[по]топи»]), one should note the ending of the kulizma with a whole row of melodic notes, which are excellently expressed in the rozvod in Mezenets by a strela gromomrachnaya with a sorochya nozhka, and in the litso by a perevodka and a strela with a sor.~nozhka and a zevok#n[This last exposition coincides wholly with those adduced in the Old Ritualist "singing grammars".] (cf.~the Jos.~t.~in the word #ru[«#emph[есть]»]\; see also the note to No.~28). The exposition of the napev #ru[«потопи»], "drowned", in the Syn.~Irmologion is not justified by the Znamenny exposition. The melodic ending of this kulizma is not in the #ru[«Кругъ»] either (f.~629 verso).

7) The development of the napev in the word #ru[«пройде»], "passed through", demanded another conclusion in the word #ru[«израиль»], "Israel". In the exposition of the Syn.~Irmologion the note _re_ (#ru[«#emph[про]ходимое»]) ought to be replaced by the note _fa_, and the whole note _fa_ is inserted superfluously.

8) It is worthy of remark that the ending of popevki of Tones 2, 6 and 8
#canvas(38, 762, 855, 66, (at, put) => {
  put("n130-1", dx: -40); lbl(at, 528, 800, [or:]); st(at, 575, 776.0, 195, 11.53, "a2@624 a4@656 g4@672 f2@701 e2@716 d1@748")
})
#par(first-line-indent: 0pt)[which enters into the composition of many "podyomy", "voznosy" and "peregibki"#tr-fn[#ru[«Подъемовъ», «возносовъ», «перегибокъ»], "ascents", "liftings up", "bendings over".] is notated in many manuscripts of the Filar.~text with a stopitsa without an ochko (after the bright kryuk) and with a khamila at the end, and in the text of the 15th~c.~likewise with a stopitsa without an ochko, but with a statiya at the end (cf.~above No.~20: #ru[«волнуяся пѣнами»], "surging with foam"; No.~21: #ru[«силою крѣпокою»], "with mighty strength"; in the one under consideration, No.~75: #ru[«Господеви поимо»], "let us sing to the Lord"). All these endings are in very many popevki in the khomovoe "Soglasnik"#orig[Согласникѣ] of the Solov.~Library (manuscript No.~752) rightly signified with an ochko at the stopitsa; the litso with the ending on a khamila that is indicated here is the "priglaska with a khamila"#orig[пригласка съ хамилою].]

9) The slozhitiya indicated by Mezenets is adduced in all the old expositions without a zapyataya, and is therefore sung on two degrees. In the Joseph text a slozhitiya with a zapyataya is likewise sung on two degrees, its content depending on the znamena that follow. The first rozvod #ru[«славно»], "gloriously", indicated by Mezenets is now an ordinary line in Tone~8; the 2nd rozvod, with a more extensive interpretation of the same slozhitiya #print-page(131)with a zapyataya, is indicated in the Azbuka (at the end of article~#sl(size: 10pt)[є҃і], f.~15) as Moscow singing, Christianin's translation, in which this slozhitiya is sung with "its own"#orig[своимъ], that is, with a peculiar rozvod. This last, it seems, did not hold its ground either in the Joseph or in the newly corrected singing books.

10) The ending of the irmos is the middle kulizma that was already met with above in the words #ru[«по#emph[топила есть]»] (Jos.~and khom.~t.) and #ru[«во#emph[да потопи]»] (newly corr.~t.), with a peculiar melodic ending for the passage to the following line (see the 5th note to this No.). In the words #ru[«бо прославися»], "for He is glorified", there is the ordinary rospev of this kulizma (see the khom.~and Jos.~t.~in this No., and cf.~the end of No.~77; cf.~Raz., #ru[«Церк.~п.~въ~Р.»], p.~289):
#canvas(38, 352, 855, 112, (at, put) => {
  put("n131-1"); st(at, 338, 409.4, 375, 11.57, "e4@374 f4@389 g2@433 f4@478 f.@495 e/c@508 d4@523 f4@538 c4@583 d2@597 e4@614 d4@658 c4@673 d1@689", cl: false)
})
In Mezenets's rozvod this kulizma is adorned by the insertion of passing notes (see the two pairs of eighths: in the 1st the note _mi_ is inserted, in the 2nd the note _do_). A like rospev is partly kept in the Irmologion with Notes too.

#no(76) The strela gromnaya in this line is twice set out as a dva v chelnu. Since this irmos is not met with in the ancient Znamenny manuscripts, and the interpretation of the strela gromnaya in Tone~8 is peculiar, it is adduced in the "singing grammars" as a separate popevka, the "kachalki"#orig[кача́лки], "the swings", with the following exposition:#tr-fn[#ru[«Пріими всенепорочная»], "Receive, O all-immaculate one"; the example has #ru[«всенепоручная»].]
#canvas(38, 652, 855, 142, (at, put) => {
  put("n131-2"); syl(at, 728, "Прі@240 –@299 и@320 –@338 ми@355 все@434 –@489 не@520 –@557 по@576 –@612 роу@626 –@677 на@700 –@738 ѧ.@752")
  lbl(at, 134, 768, [or:]); st(at, 182, 741.0, 595, 11.62, "d4@264 e4@280 f2@323 e4@369 d4@384 e2@398 d4@458 c4@473 d4@533 e4@549 f2@592 e4@639 d4@653 e2@667 d1@714 c1@759")
})
As to the variant readings see in the Octoechos with Notes the Sunday Theotokion at the Aposticha of Tone~8: #ru[«Безневѣстная Дѣво»], "O Virgin unwedded".

#no(77) The napev in the word #ru[«море»], "the sea", is the popevka "nakidka" (cf.~Nos.~67, 69, 70), which is sung in Tone~8, however, in another disposition of the intervals, although it is likewise set out through a zmiitsa and a khamila. The rozvod of the strela prostaya (#ru[«яко»], "as"), although it is adduced twice (see #ru[«на полѣ»], "in the margin"), nevertheless sets out in notes one and the same succession of sounds. The rozvod by a strela kryzhevaya with an oblachko is indicated by Mezenets in ch.~#sl(size: 10pt)[г҃] of the Azbuka. The end of this line is the middle kulizma of Tone~8. This irmos, like the preceding one, is not met with in the ancient Znamenny manuscripts.

#no(78) This irmos likewise is not met with in the ancient Znamenny manuscripts. The khamila (#ru[«зем#emph[лю]»], "the earth") is adduced here in the ordinary rozvod of Tones 4 and 8, that is, with a movement downwards. The bright statiya with an oblachko (#ru[«осно#emph[ва]вый»], "who didst found"; cf.~in the litso a strela prostaya with an oblachko) is set out with a lomka downwards, on account of the dark kryuk with the mark #g("n131-a") that follows after it. Such an interpretation of the dark strela, however, does not agree with the rospev indicated in just this place in the #ru[«Знаменія осмогл.~пѣнія»] (f.~14), where the znamya under examination is sung:
#canvas(38, 1172, 855, 72, (at, put) => {
  st(at, 300, 1183.0, 85, 11.70, "f4@347 g2@361 f4@377"); put("n131-3", dx: -210)
})
#print-page(132)#no(79) This line is adduced to indicate the strela gromotresvetlaya that is not marked as it should be#orig[неопризна́ченной] (see f.~9 in the Azbuka, "on the znamya that is taken away"#orig[о отъятомъ знамени]). In the #ru[«Кругъ»] (f.~631) this line is adduced thus:#tr-fn[#ru[«Жезлъ во образѣ тайны»], "the rod, in the image of the mystery".]
#canvas(38, 186, 855, 78, (at, put) => {
  put("n132-1"); syl(at, 260, "Жезлъ@277 —@334 во@379 ѡ@427 —@475 бра@513 —@545 зѣ@568 тай@602 —@638 ны@660")
})
#par(first-line-indent: 0pt)[(cf.~the zmiitsa in the khom.~expositions and in Mezenets, and likewise the small polukulizma in the text of the 12th~c.).]

#no(80) In this line there is the quiet rozvod of the strela povodnaya (cf.~No.~72).

#no(80)#tr-fn[So in the print, for No.~81.] The khamila is sung here with the rozvod _upwards_, as in Tones 1 and 5, but in the upper soglasie.

#no(82) This great kulizma is wholly preserved in the exposition of the 15th century.#n[Lines Nos.~82 and 83 are not adduced in the exposition of the 12th century, since the last leaves of the Resurrection Irmologion are lost.] The Jos.~exposition of this kulizma is more like the 2nd rozvod in Mezenets. In the Irmologion with Notes this kulizma is not preserved. (Cf.~also the #ru[«Кругъ»], f.~651 verso.)

#no(83) The khamila in the word #ru[«чужде»], "foreign", is performed as it ordinarily is in Tones 4 and 8, and in the word #ru[«дѣвамъ»], "to virgins", as in Tones 2 and 6; on the tryaska with a podvertka in the word #ru[«#emph[стран]но»], "strange", see above in the 6th note to line No.~74. The ending of this line is the popevka "merezha polnaya" (see the note to line No.~14), which is kept here only in the khomovye texts (cf.~the #ru[«Кругъ»], f.~651 verso). This same "merezha polnaya" is found above in the words (Mez.) #ru[«матеремъ дѣвство»], "to mothers, virginity", and (Jos.~t.) #ru[«дѣвою быти»], "to be a virgin", in its authentic Znamenny exposition.

#v(14mm)
#align(center, canvas(326, 782, 264, 36, (at, put) => {
  put("n132-o"); for x in (326, 542) { at(x, 801, line(length: 46 * px, stroke: .4pt + luma(120))) }
}))
