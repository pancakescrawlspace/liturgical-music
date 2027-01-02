#import "common.typ": *
#let S(k) = g("e56-" + (if k < 10 { "0" } else { "" }) + str(k))
#print-page(56)#[
#set par(leading: lead(body-size, 14.6pt), spacing: lead(body-size, 14.6pt))
The main forms are the following: #S(1) paraklit, #S(2) kryuk, #S(3) stopitsa, #S(4) palka, #S(5) statiya prostaya, #S(6) slozhitiya malaya, #S(7) zapyataya, #S(8) chashka, #S(9) strela prostaya (that is, a statiya with a stroke), #S(10) gromnaya strela (that is, two zapyatye with a stroke), #S(11) kryzh, #S(12) zmiitsa, #S(13) skameitsa, #S(14) podchashie,#n[This podchashie is a separate znamya, which is distinct from the additional sign (see below) that is attached to a znamya and is also called podchashie.] #S(15) pauk and #S(16) fita.#tr-fn[#ru[«Крюкъ»], "hook"; #ru[«палка»], "stick"; #ru[«статія простая»], "simple station"; #ru[«сложитія малая»], "lesser joining"; #ru[«запятая»], "comma"; #ru[«чашка»], "cup"; #ru[«стрѣла»], "arrow"; #ru[«громная»], "thunderous"; #ru[«крыжъ»], "cross"; #ru[«змійца»], "little snake"; #ru[«скамейца»], "little bench"; #ru[«подчашіе»], "what is under the cup"; #ru[«паукъ»], "spider"; #ru[«ѳита»], the letter ѳ.] Some of these main forms are joined together and make independent znamena. For example #S(17) — zmiitsa with a statiya, #S(18) zmiitsa with a slozhitiya, #S(19) — the greater pauk, #S(20) statiya prostaya with a zapyataya, #S(21) slozhitiya with a zapyataya, #S(22) — chelyustka (so is called the znamya made of a stopitsa with a zapyataya; in the old time it was written #S(23) and was called "chelyusti"), #S(24) zapyataya with a kryzh, #S(25) khamila (so is called the znamya made of two zapyatye and a chashka), #S(26) derbitsa (so is called the znamya made of two zapyatye and a palka), #S(27) — osoka (that is, a stopitsa and a stroke), #S(28) strela tryasoglasnaya, or tryaska (that is, a slozhitiya malaya and a stroke); #S(29) klyuch and #S(30) dva v chelnu — forms which came about from a change of the kryuk.#tr-fn[#ru[«Челюстка», «челюсти»], "little jaw", "jaws"; #ru[«хамила»] and #ru[«дербица»] have no plain meaning; #ru[«осока»], "sedge"; #ru[«стрѣла трясогласная, или тряска»], "the arrow of the shaking voice, or the shake"; #ru[«ключъ»], "key"; #ru[«два въ челну»], "two in a boat".]

Besides such a composition of the znamena, their forms are supplemented by signs which indicate the _dark_ concord, that is, the region of sounds by the marks _ut re mi_, #g("m-g") #h(1em) #g("m-n") #h(1em) #g("m-t")\; the _bright_ concord, that is, the sounds by the marks _fa sol la_, #g("m-m") #h(1em) #g("m-p") #h(1em) #g("m-v")\; and the _thrice-bright_ concord, that is, the highest sounds, by the marks with tufts #g("m-mt") #h(1em) #g("m-pt") #h(1em) #g("m-vt").
]

The znamena of the lower concord, by the marks #g("m-xgn") #h(1em) #g("m-xn") #h(1em) #g("m-ts"), have no such marking, and are therefore sometimes called _simple_. _Dark_ znamena are defined by the sign #S(31), placed at the top of the znamya, and sometimes also at some other side of it. _Bright_ znamena are defined by two signs of the dark, #S(32), and _thrice-bright_ ones by three signs: #S(33). The light and the three lights, like the dark, are placed in one place of the znamya. It is understood that these markings cannot be joined in one znamya.

It should be noticed that not all znamena are marked with the dark, the light and the three lights. For clearness the chief ones are enumerated here.#marked("56b")[Hence, at the statii the dark and the light are placed to the right, above.]#marked("56c")[To the same marking is subject the greater part of the strely.]#tr-fn[#ru[«Простыя, мрачныя, свѣтлыя, тресвѣтлыя знамена»]: simple, dark, bright (light) and thrice-bright signs. The names of the signs are kept in Russian: _prostoi_ (_prostaya_, _prostoe_), simple; _mrachny_, dark; _svetly_, bright; _tresvetly_, thrice-bright.]
#v(1.5mm)
#canvas(50, 862, 855, 222, (at, put) => {
  for k in ("k", "k0", "s", "t") { put("n56-" + k) }
  let l(x, y, c) = at(x, y, left-on(lab(c)))
  for (x, c) in ((90, [Simple znamena.]), (295, [Dark znamena.]), (499, [Bright znamena.]), (701, [Thrice-bright znamena.])) { l(x, 882, text(weight: "bold", c)) }
  at(85, 888, rule(800 * px))
  l(90, 947, [kryuk prostoi]); l(291, 947, [kryuk mrachny]); l(497, 947, [kryuk svetly]); l(701, 947, [kryuk tresvetly])
  l(90, 1013, [statiya prostaya]); l(294, 1013, [statiya mrachnaya #nref("56b")]); l(502, 1013, [statiya svetlaya #nref("56b")]); l(706, 1000, [_There are no thrice-_])
  l(706, 1013, [_bright statii._])
  l(90, 1075, [strela prostaya #nref("56c")]); l(294, 1075, [strela mrachnaya #nref("56c")]); l(502, 1075, [strela svetlaya #nref("56c")]); l(708, 1075, [strela tresvetlaya #nref("56c")])
})
#print-page(57)
#v(2mm)
#canvas(40, 92, 855, 226, (at, put) => {
  for k in ("str1", "str2", "str3", "str4", "sk1", "sk2", "sk3", "pd1", "pd2", "pd3", "pd4") { put("n57-" + k) }
  let l(x, y, c) = at(x, y, left-on(lab(c)))
  l(80, 169, [strela gromnaya]); l(283, 169, [str. gromomrachnaya #nref("57a")]); l(488, 169, [str. gromosvetlaya]); l(692, 169, [str. gromotresvetlaya])
  l(283, 229, [skameitsa #nref("57b")]); l(488, 229, [skameitsa svetlaya #nref("57b")]); l(692, 229, [skameitsa tresvetlaya #nref("57b")])
  l(80, 307, [podchashie prostoe]); l(283, 307, [podchashie mrachnoe]); l(488, 307, [podchashie svetloe]); l(692, 307, [podchashie tresvetloe])
})
#let U = g("n57-u")
Apart from these znamena (counting here the various kinds of strely#tr-fn[_Strela_, "arrow"; _gromnaya_, "thunderous"; the "dark" (_mrak_) is one dot, the "light" (_svet_) two, the "three lights" (_tresvet_) three. ] as well), the dark, the light and the three lights are not used.#marked("57a")[Hence, in the gromomrachnaya strely the "dark" is marked _below_ and _twice_.]#marked("57b")[From these forms it is seen that the (simple) skameitsa belongs by its region of sounds to the dark concord: #g("n57-r2", s: .8)#h(.5em)#g("m-n", s: .7)#h(.5em)#g("m-t", s: .8)\; the bright skameitsa is marked with the "dark" above, keeping its distinguishing "light" under the stroke; the thrice-bright skameitsa loses the sign above and has the "three lights" beneath.]

Then follow the additional signs, which indicate a movement of the voice added to the znamya; they are the following:

1) _podchashie_ and 2) _vospyatoglasnaya kavychka_, or more simply: _podvertka_.#tr-fn[#ru[«Воспятогласная кавычка»], "the little hook of the returning voice"; #ru[«скоровоспятная»], "quickly returning"; #ru[«подвертка»], "a turning under".] Both signs are written thus: #U, but they are distinguished by their place under the znamya. If #U is placed _under the middle_ of the znamya, it is called _podchashie_, and means that to this znamya is added one sound, a degree lower and of the same slow duration as the znamya. Usually the podchashie lasts nearly as long as a half note. But if the sign #U is placed under the znamya at the _right_ side, it is called _podvertka_, or _vospyatoglasnaya_, or _skorovospyatnaya kavychka_. The podvertka too is sung downwards, but quickly, briskly, and means a step down, by one degree, with a note of about a quarter. For example:#marked("57c")[The explanation of the simple kryuki with podchashie and podvertka cannot be called wholly correct here, for the survey of the znamena has not yet come to the examination of the tokens; the example given is only to make clear the movement of the voice in these cases.]#marked("57d")[Paraklity have no marking of dark, light and so on.]
#canvas(40, 609, 855, 372, (at, put) => {
  for k in ("k1", "k2", "k3", "k4", "j1", "j2", "j3", "j4", "pa", "pb", "r1", "r2", "r3", "r4", "q1", "q2", "q3", "q4", "p1", "p2") { put("n57-" + k) }
  let a = 12 * px
  at(286, 679, staff(560 * px, a, px, (("G2", 46), ("F2", 62), ("c2", 195), ("B2", 211), ("f2", 344), ("e2", 360), ("-b2", 494), ("a2", 508))))
  at(286, 781, staff(560 * px, a, px, (("G4^", 47), ("F4^", 62), ("c4", 194), ("B4", 209), ("f4", 343), ("e4", 359), ("-b4", 492), ("a4", 507))))
  at(280, 895, staff(430 * px, a, px, (("f2", 139), ("e2", 155), ("f4", 287), ("e4", 303))))
  let t(x, y, c) = at(x, y, left-on(c))
  t(40, 712, [Kryuki with podchashie:]); t(40, 813, [Kryuki with podvertka:]); t(88, 926, [Paraklit: #nref("57d")])
  let c(x, y, b) = at(x, y, centred(lab(b)))
  c(345, 850, [simple #nref("57c").]); c(490, 850, [dark.]); c(632, 850, [bright.]); c(784, 850, [thrice-bright.])
  t(395, 980, lab(box(align(left, par(leading: .45em, first-line-indent: 0pt)[Paraklit with \ podchashie.])))); t(548, 980, lab(box(par(leading: .45em, first-line-indent: 0pt)[paraklit with \ podvertka.])))
})

#print-page(58)
#v(1mm)
#canvas(50, 108, 855, 130, (at, put) => {
  put("n58-1")
  st(at, 293, 168.1, 215, 11.68, "f4@374 e4@390")
  at(367, 144, left-on(text(size: 10pt, style: "italic")[or:]))
  at(53, 197, left-on[Palka with podvertka.])
  at(520, 136, box(width: 385 * px, { set par(first-line-indent: 0pt); [This podvertka, at palki as well as at paraklity and perevodki, is very often written in cinnabar. The palka with podchashie is not used.] }))
})
#canvas(50, 246, 855, 132, (at, put) => {
  put("n58-2")
  st(at, 298, 306.5, 384, 12.07, "c2@358 B2@373 f2@462 e2@479 -b2@627 a2@642")
  at(53, 322, left-on[Statii with podvertki: #nref("58a")])
  at(700, 302, box(width: 205 * px, { set par(first-line-indent: 0pt, justify: false); [Statii with podchashiya are not used.] }))
  labs(at, 361, (373, [prostaya.]), (481, [mrachnaya.]), (625, [svetlaya.]))
})
#v(1mm)
Besides these znamena,#marked("58a")[By virtue of the drawn-out performance of the statii their podvertki too are slow.] which are shown as an example, the podchashie and the podvertka are set at various strely and at the dva v chelnu, changing them in the movement of the voice on the grounds shown above.

3) Another additional sign to the znamena is called _ottyazhka_, or _zaderzhka_.#tr-fn[#ru[«Оттяжка»], "the drawing off"; #ru[«задержка»], "the holding back".] The ottyazhka has the same form as the dark (#g("e58-1")), and is set at the right side, near the end of the znamya. The ottyazhka increases the duration of the _last_ sound in the znamya; it is set at strely of various kinds, at paraklity, kryuki, the dva v chelnu and slozhitii. For example:#n[As an exception the ottyazhka is also set at the skameitsa (see in the Azbuka f.~12, and for example the note to line No.~14).]
#v(1mm)
#canvas(50, 572, 862, 172, (at, put) => {
  put("n58-3"); mk(at, "b", 164, 602)
  st(at, 56, 636, 855, 11.5, "d4@103 e4@118 f2@147 d4@193 e4@208 f1@240 |@282 f2@311 f1@389 |@446 f2@477 f1@540 |@596 f4@612 e4@627 f2@641 f4@687 e4@702 f1@719 |@747 f4@778 e4@793 f4@853 e2@868")
  labs(at, 692, size: 7.3pt, (113, [strela \ povodnaya.]), (208, [the same \ strela with \ ottyazhka.]), (306, [para- \ klit.]), (388, [parakl. with \ ottyazhka.]), (476, [kryuk \ svetly.]), (554, [kr. svetl. with \ ottyazhka.]), (634, [dva v \ chelnu.]), (709, [dva v ch. \ with ott.]), (786, [slozhitiya \ malaya.]), (866, [slozhit. \ malaya with \ zaderzhka.]))
})
4) The reverse form, the _otseka_,#tr-fn[#ru[«Отсѣка»], "the cutting off".] depicted by a thin upright line in ink at the right side of the znamya, lessens the duration of its last sound. The otseka is met with most often at stopitsy, especially when they are repeated many times on one degree of sound (for example in the "reading" kind of singing), then at zapyatye, slozhitii with zapyataya, strely, paraklity, the dva v chelnu and kryuki, and so on. For example:
#v(1mm)
#canvas(50, 866, 862, 184, (at, put) => {
  put("n58-4")
  st(at, 51, 919.9, 860, 11.95, "f2@100 f2@132 f2@162 f2@192 f4@224 f4@254 f4@284 f4@314 |@328 c2@358 c4@390 |@419 f4@465 e4@481 d2@494 f4@555 e4@571 d4@585 |@631 e2@660 f2@673 e4@735 f4@750 |@779 f2@809 f4@869")
  labs(at, 977, size: 7.3pt, (148, [stopitsy.]), (268, [stopitsy with \ otseka.]), (354, [zapya- \ taya.]), (401, [zap. \ with \ otseka]), (488, [slozhitiya \ with zap. and \ the quiet \ mark.]), (583, [slozhitiya \ with zapya- \ taya, with \ otseka.]), (670, [strela \ kryzhe- \ vaya.]), (745, [the same \ with \ otseka.]), (812, [para- \ klit.]), (874, [parakl. \ with \ otseka]))
})
5)#tr-fn[The print has "3)", by mistake.] _A dot_ is set at the stopitsa, which is therefore called _stopitsa with an ochko_.#tr-fn[#ru[«Стопица съ очкомъ»], "the stopitsa with a little eye".] This znamya thereby becomes one of two degrees downwards, that is, down by one step, and sometimes, in dependence on the znamena that follow, down by two steps, which is #print-page(59)called a _lomka_ and is marked with the mark #g("m-lo"). Two dots at the stopitsa make a special znamya, the so-called _perevodka_,#tr-fn[#ru[«Переводка»], "the leading over".] which is likewise sung in two degrees, but upwards. The perevodka is sometimes sung in three degrees (see the note to line No.~5, and the references there to other lines). The perevodka serves as a melodic passage from one line to another, and is therefore sung without words. Serving as a _leading over_, or passage, into a singing line of a higher concord, the perevodka, in its resolution (that is, when it is written out with a separate znamya for each sound), is not marked with a cinnabar mark, and depends on the height of the znamya that follows the perevodka. For example:
#v(1mm)
#canvas(34, 322, 855, 160, (at, put) => {
  put("n59-1"); mk(at, "pv", 847, 351)
  st(at, 36, 381.9, 841, 11.95, "c2@87 c4@162 B4@177 |@221 f4@268 f4@344 e4@359 |@418 f4@449 d4@463 e2@492 |@507 f2@537 e4@599 f4@614 g2@658 |@688 e4@719 f4@734 d4@748 |@778 d4@808 f4@824 d4@839 |@870")
  labs(at, 438, size: 8pt, (88, [stopitsa.]), (168, [stop. with \ ochko.]), (268, [stop. with \ otseka.]), (350, [stop. with \ ochko.]), (455, [stop. with \ lomka.]), (541, [stopitsa.]), (629, [perevodka.]), (776, [three-voiced rospev \ of the perevodka.]))
})
The same _dot_ is set at the palka. One dot at the palka makes the znamya "palka tikhaya", or with a zaderzhka, and two dots the "palka vozdernutaya".#tr-fn[#ru[«Палка тихая»], "the quiet stick"; #ru[«палка воздернутая»], "the stick pulled up".] For example:
#v(1mm)
#canvas(34, 528, 855, 166, (at, put) => {
  put("n59-2")
  st(at, 179, 587.9, 566, 11.62, "f2@244 f1@382 f4@513 e4@529 f4@544 e4@559 |@603 f1@680")
  at(604, 541, place(center, box({ set par(leading: .45em, first-line-indent: 0pt, justify: false); set align(center); lab[another \ meaning:] })))
  labs(at, 645, (257, [palka \ prostaya.]), (382, [palka \ tikhaya.]), (538, [palka \ vozdernutaya.]), (680, [palka \ vozdernutaya.]))
})
From these indications it is seen how the singing meaning of the palka is changed.#n[Mezenets shows yet another meaning of the palka #g("e59-1", s: .8), not in use now (see f.~16 in the Azbuka of Mezenets, and cf.~below, in the Azbuka of the 16th century).]

The same _dot_ is set at the _chashka_, which is sung in two degrees upwards, but in the 8th tone downwards, and sometimes with a lomka; the chashka with a dot is called _chashka polnaya_#orig[чашка полная], "the full cup"; it is sung in three degrees downwards, and is marked "quietly":
#v(1mm)
#canvas(34, 802, 855, 148, (at, put) => {
  put("n59-3")
  st(at, 191, 843.3, 556, 12.03, "d4@257 e4@273 c4@333 e4@348 |@406 e2@467 d4@482 c4@497 |@555 d4@617 c4@632 e4@692 c4@706")
  labs(at, 902, (253, [chashka \ malaya.]), (351, [chashka with \ lomka.]), (484, [chashka \ polnaya.]), (655, [chashka malaya \ in the 8th tone.]))
})
The same _dots_ are set at the strela prostaya and the strela tryasoglasnaya, changing essentially the forms, the singing meaning and the names of the znamena. For example:
#v(1mm)
#canvas(34, 995, 855, 164, (at, put) => {
  put("n59-4"); mk(at, "b", 246, 1016)
  st(at, 133, 1057.6, 675, 11.7, "d1@200 d4@274 e4@289 f2@302 c4@379 d4@394 e4@410 d4@424 |@467 a8@511 g8@529 f4@558 g2@573 a8@632 g8@649 f4@679 g2@693 c4@724 d4@738 e4@754 d4@768 e1@799", beam: 3.5)
  labs(at, 1113, (203, [Strela \ prostaya.]), (290, [Strela \ povodnaya.]), (400, [Strela \ poezdnaya.]), (553, [Strela \ tryasoglasnaya.]), (695, [Strela \ tryasopovodnaya.]))
})
#print-page(60)6) The _oblachko_ #g("e60-1") is set above statii, strely and the truba, and is either _prostoe_ #g("e60-2"), or _protyagnennoe_ #g("e60-3")\;#tr-fn[#ru[«Облачко»], "the little cloud", "simple" («простое») and "drawn out" («протягненное»); #ru[«труба»], "the trumpet".] the simple oblachko indicates a lengthening of the last sound in the znamya and the adding to it of one short sound, a step down. For example:
#v(1mm)
#canvas(52, 214, 860, 168, (at, put) => {
  put("n60-1")
  st(at, 55, 278.3, 856, 11.37, "g1@108 g2@167 g4@183 f4@198 |@242 e1@289 e2@361 e4@378 d4@408 |@452 e2@497 f2@511 e2@572 f2@586 f.@603 e4@617 |@661 d2@691 e4@707 f4@723 g2@737 d2@796 e4@813 f4@828 g2@842 g4@858 f4@873")
  labs(at, 334, size: 7.6pt, (105, [statiya \ svetlaya.]), (197, [st. svetlaya \ with oblachko.]), (293, [strela \ prostaya.]), (392, [str. prostaya \ with oblachko.]), (500, [strela \ kryzhevaya.]), (605, [str. kryzhevaya \ with oblachko.]), (714, [truba.]), (838, [truba with \ drawn-out oblachko.]))
})
The oblachko with a dot #g("e60-4") sometimes adds to the znamya two passing melodic notes: the first upwards, higher than the last note that was in the znamya, and the second downwards. Mezenets shows the meaning of this oblachko (see article~10). For example:
#v(1mm)
#canvas(52, 460, 855, 182, (at, put) => {
  put("n60-2")
  st(at, 271, 517.7, 405, 11.58, "e2@322 f4@337 e4@352 |@471 g2@516 a4@531 g4@547")
  labs(at, 575, (370, [Strela prostaya \ with drawn-out \ oblachko.]), (570, [Strela kryzhevaya \ with drawn-out \ oblachko.]))
})
7) The _sorochya nozhka_,#tr-fn[#ru[«Сорочья ножка»], "the magpie's foot".] in the explanation of D.~V.~Razumovsky, is the clipped letter #text(font: serif)[ψ] (psi).#n[From the word ὕψος, "height".] This sign is set at statii, kryuki and strely. If the sorochya nozhka stands, moreover, together with the mark #g("m-z") (_zevok_), then one more sound upwards is added to the znamya; but if the sorochya nozhka stands without the zevok, then the znamya with the sorochya nozhka means the highest sound of the concord it marks. Therefore the sorochya nozhka is set mainly at the bright znamena, and especially at the thrice-bright ones. In Mezenets, because all the znamena are given _tokens_, which take the place of the marks, the sorochya nozhka is shown even at znamena of the lower concord. One may suppose in the sense of this sign a special shade of performance, for example a certain lengthening of the znamya and then a sound in the manner of a so-called Vorschlag, an anticipation of the following znamya, performed without a stress on the sorochya nozhka. I have had occasion to observe the sorochya nozhka performed even in sounds of about a quarter of a tone. For example:
#v(1mm)
#canvas(52, 925, 855, 212, (at, put) => {
  put("n60-3")
  st(at, 53, 1019.6, 851, 11.55, "a1@120 a1@239 a2@310 a.@328 -b4@357 |@416 -b2@476 -b2@551 b.@568 -b2@640 b.@657 C4@670 |@714 f1@762 f2@833 f.@851 g4@864")
  labs(at, 1076, (229, text(tracking: .2em)[statiya svetlaya]), (553, text(tracking: .2em)[kryuk tresvetly]), (768, [strela \ prostaya.]), (862, [— with sor. \ nozhka and \ zevok.]))
  labs(at, 1095, size: 7.8pt, (229, [with sor. \ nozhka.]), (340, [with sor. nozhka \ and zevok.]), (553, [with sor. \ nozhka.]), (662, [with sor. nozhka \ and zevok.]))
})
#print-page(61)
#canvas(36, 102, 860, 190, (at, put) => {
  put("n61-1")
  st(at, 44, 169.4, 849, 11.77, "d4@95 e4@110 f2@124 d4@214 e4@229 f2@242 f.@260 g4@274 |@317 e4@349 f4@364 g2@379 e4@468 f4@482 g2@497 f.@514 a4@527 |@570 f4@617 g4@632 a2@646 f4@765 g4@781 a2@793 a.@812 -b4@841")
  labs(at, 225, (101, [strela \ povodnaya.]), (238, [strela povodnaya \ with sor. nozhka \ and zevok.]), (362, [strela \ svetlaya.]), (490, [str. svetlaya with \ sor. nozhka and \ zevok.]), (633, [strela \ gromo- \ svetlaya.]), (798, [str. gromosvetlaya \ with sor. nozhka and \ zevok.]))
})
8) The _quiet ink stroke_#tr-fn[#ru[«Тихій тушевый отчеркъ»].] is set at skameitsy and at strely. At the skameitsa it means a slower movement of the voice, and at strely it changes the rospev itself, and even the rhythm of the znamena. For example:
#v(1mm)
#canvas(36, 360, 860, 170, (at, put) => {
  put("n61-2")
  st(at, 42, 425.7, 851, 11.37, "e4@94 f4@108 e2@167 f2@181 |@241 d2@285 e2@316 g2@391 f.@408 f4@436 |@464 e4@496 f4@511 g2@525 e2@600 f4@615 g4@630 |@659 f4@705 g4@720 a2@748 f2@822 g2@838 a2@852")
  labs(at, 480, size: 7.6pt, (100, [skameitsa]), (188, [skameitsa \ tikhaya.]), (303, [strela \ mrachnaya.]), (410, [strela \ mrachnotikhaya.]), (508, [strela \ svetlaya.]), (605, [str. svetlo- \ tikhaya.]), (712, [strela \ gromosvetlaya.]), (833, [strela gromo- \ svetlotikhaya.]))
})
9) The _rozseka_#tr-fn[#ru[«Розсѣка»], "the cutting apart"; #ru[«голубчикъ тихій»], "the quiet little dove".] is set at two znamena: in cinnabar at the slozhitiya, #g("e61-1"), and in ink at the golubchik tikhy, #g("e61-2"). This sign indicates a certain separateness in the performance of each of the two sounds that are performed by these znamena.

From the survey of the types of the Znamenny forms and of all the signs attached to them it is easy to convince oneself that the _names_ of the znamena are for the greatest part a retelling of the form of their type and of the supplementary signs. Many znamena, of course, have their own special names, for example the golubchiki, the perevodka, the nemka, the duda, the truba, the kulizma, the polukulizma, the strely povodnaya, poezdnaya and so on, which do not follow from their forms; but the names of the rest must be clear of themselves. For example the kryuk svetly with a podchashie, the strela svetlaya with a zaderzhka, the strela gromosvetlaya with an oblachko, the strela gromotresvetlaya with a sorochya nozhka, the strela gromomrachnaya with a podvertka, the strela svetlotikhaya, the strela kryzhevaya with a zaderzhka, or with an otseka, the statiya with a kryzh, and many others. In these names there is defined both the region of the sounds and the structure of the znamya and, finally, the modification of the main type by whatever signs are attached. The ease of mastering these names is evident.

10) Lastly, the last special forms are the "tokens" («признàки») given to the znamena by the second commission. As the build of the napevs usually consists of a melodic movement of the voice in three degrees of sounds, and many znamena can stand above each of these, the commission resolved to leave such znamena for the lower degrees without any change in their forms; to denote the middle, the second degree, to add a little sign, or "token", in the _middle_ or at the _left_ side of the znamya; and to denote the upper, the third degree, to set the token _above_, at the _right_ side of the znamya. As not all the znamena are used to denote all three degrees, the commission laid down that they should not all be marked with tokens, but that only the following should be so defined: the paraklity, kryuki, stopitsy, palki, statii, zapyatye, strely, zmiitsy, skameitsy, podchashiya, dva v chelnu and chelyustki.

The remaining znamena, having either an exactly established rospev, or a conventional meaning according to their place, were left without tokens.

From the table below it can be seen how the znamena with tokens are distinguished among themselves, and in what places of the znamena, in keeping with their form, the tokens are placed. The marking with tokens is done in the same way at the simple, the bright and the dark znamena.
#pagebreak()
#print-page(62)
#v(3mm)
#canvas(36, 120, 900, 1046, (at, put) => {
  put("n62")
  for x in (257, 471, 684) { at(x, 130, line(angle: 90deg, length: 1036 * px, stroke: .4pt)) }
  let f = 1902 / 1623 / 2 // the places below were read from a picture of this scale
  let hd(x, y, c) = at(x * f, y * f, centred({ set par(leading: .5em, first-line-indent: 0pt, justify: false); set align(center); c }))
  hd(618, 300, [First degrees of \ the concords:]); hd(985, 300, [Second degrees of \ the concords:]); hd(1352, 300, [Third degrees of \ the concords:])
  hd(618, 445, lab[(Znamena without \ tokens.)]); hd(985, 445, lab[(Tokens in the middle, \ or at the left.)]); hd(1352, 445, lab[(Tokens above, \ or at the right.)])
  for (n, x, y) in (("xg", 483, 342), ("g", 607, 338), ("m", 720, 340), ("xn", 857, 340), ("n", 987, 338), ("p", 1084, 336), ("ts", 1222, 342), ("t", 1337, 348), ("v", 1438, 338)) { mk(at, n, x * f, y * f) }
  for (n, x, y) in (("g", 560, 508), ("n", 931, 511), ("t", 1325, 516), ("xg", 430, 603), ("xn", 795, 603), ("ts", 1183, 603), ("g", 534, 684), ("n", 931, 686), ("t", 1320, 692),
    ("m", 655, 768), ("p", 1023, 772), ("v", 1447, 776), ("g", 521, 836), ("m", 633, 840), ("n", 900, 845), ("p", 1016, 845), ("t", 1323, 862), ("v", 1425, 862),
    ("g", 534, 930), ("m", 650, 932), ("n", 898, 933), ("p", 1033, 938), ("t", 1326, 956), ("v", 1448, 953), ("g", 527, 1008), ("n", 893, 1008), ("g", 618, 1097), ("n", 979, 1097), ("t", 1374, 1095),
    ("m", 690, 1185), ("p", 1070, 1181), ("v", 1474, 1182), ("g", 583, 1266), ("n", 948, 1271), ("t", 1344, 1273), ("g", 539, 1341), ("n", 912, 1351), ("t", 1323, 1351),
    ("m", 630, 1418), ("p", 1007, 1427), ("v", 1430, 1420), ("m", 639, 1518), ("p", 1012, 1522), ("v", 1468, 1511), ("g", 534, 1590), ("n", 916, 1586), ("t", 1331, 1586),
    ("g", 532, 1682), ("n", 905, 1684), ("t", 1310, 1694), ("g", 543, 1768), ("n", 912, 1758), ("t", 1328, 1765), ("m", 648, 1846), ("p", 1020, 1848), ("v", 1443, 1846), ("g", 553, 1943), ("n", 917, 1950), ("t", 1336, 1946)) { mk(at, n, x * f, y * f, s: .72) }
  let l(y, c) = at(41, y * f, left-on(c)); let d = [#h(6mm)—#h(4mm)]
  for (y, c) in ((530, [Paraklit:]), (613, [Kryuk prostoi:]), (698, [Kryuk mrachny:]), (780, [#d svetly:]), (867, [Stopitsa:]), (949, [Palka:]), (1030, [Statiya prostaya:]), (1114, [#d mrachnaya:]), (1200, [#d svetlaya:]),
    (1282, [Zapyataya:]), (1366, [Strela prostaya:]), (1450, [— gromosvetlaya #nref("62a"):]), (1534, [Zmiitsa:]), (1617, [Skameitsa:]), (1700, [Skameitsa tikhaya:]), (1785, [Podchashie prostoe:]), (1868, [#d svetloe #nref("62a"):]), (1953, [Dva v chelnu:])) { l(y, c) }
})
#h(-8mm)#marked("62a")[The example of the strela gromosvetlaya and of the podchashie svetloe shows a special placing of the token of the second degree.]
