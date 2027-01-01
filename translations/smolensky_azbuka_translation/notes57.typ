#import "common.typ": *
#pagebreak(weak: true)
#print-page(57)
#let lab(c) = text(size: 8.4pt, tracking: .02em, c)
#canvas(40, 92, 855, 226, (at, put) => {
  for k in ("str1", "str2", "str3", "str4", "sk1", "sk2", "sk3", "pd1", "pd2", "pd3", "pd4") { put("n57-" + k) }
  let l(x, y, c) = at(x, y, left-on(lab(c)))
  l(80, 169, [strela gromnaya]); l(283, 169, [str. gromomrachnaya #n-mark(1)]); l(488, 169, [str. gromosvetlaya]); l(692, 169, [str. gromotresvetlaya])
  l(283, 229, [skameitsa #n-mark(2)]); l(488, 229, [skameitsa svetlaya #n-mark(2)]); l(692, 229, [skameitsa tresvetlaya #n-mark(2)])
  l(80, 307, [podchashie, simple]); l(283, 307, [podchashie, dark]); l(488, 307, [podchashie, bright]); l(692, 307, [podchashie, thrice-bright])
})
#let U = g("n57-u")
#let marked(body) = [#metadata(none)<n-mark>#footnote(numbering: (..n) => none, body)<numbered>]
Apart from these znamena (counting here the various kinds of strely#tr-fn[_Strela_, "arrow"; _gromnaya_, "thunderous"; the "dark" (_mrak_) is one dot, the "light" (_svet_) two, the "three lights" (_tresvet_) three. _Skameitsa_, "little bench"; _podchashie_, "what is under the cup".] as well), the dark, the light and the three lights are not used.#marked[Hence, in the gromomrachnaya strely the "dark" is marked _below_ and _twice_.]#marked[From these forms it is seen that the (simple) skameitsa belongs by its region of sounds to the dark concord: #g("n57-r2", s: .8)#h(.5em)#g("m-n", s: .7)#h(.5em)#g("m-t", s: .8)\; the bright skameitsa is marked with the "dark" above, keeping its distinguishing "light" under the stroke; the thrice-bright skameitsa loses the sign above and has the "three lights" beneath.]

Then follow the additional signs, which indicate a movement of the voice added to the znamya; they are the following:

1) _podchashie_ and 2) _vospyatoglasnaya kavychka_, or more simply: _podvertka_.#tr-fn[#ru[«Воспятогласная кавычка»], "the little hook of the returning voice"; #ru[«скоровоспятная»], "quickly returning"; #ru[«подвертка»], "a turning under".] Both signs are written thus: #U, but they are distinguished by their place under the znamya. If #U is placed _under the middle_ of the znamya, it is called _podchashie_, and means that to this znamya is added one sound, a degree lower and of the same slow duration as the znamya. Usually the podchashie lasts nearly as long as a half note. But if the sign #U is placed under the znamya at the _right_ side, it is called _podvertka_, or _vospyatoglasnaya_, or _skorovospyatnaya kavychka_. The podvertka too is sung downwards, but quickly, briskly, and means a step down, by one degree, with a note of about a quarter. For example:#marked[The explanation of the simple kryuki with podchashie and podvertka cannot be called wholly correct here, for the survey of the znamena has not yet come to the examination of the tokens; the example given is only to make clear the movement of the voice in these cases.]#marked[Paraklity have no marking of dark, light and so on.]
#canvas(40, 609, 855, 372, (at, put) => {
  for k in ("k1", "k2", "k3", "k4", "j1", "j2", "j3", "j4", "pa", "pb", "r1", "r2", "r3", "r4", "q1", "q2", "q3", "q4", "p1", "p2") { put("n57-" + k) }
  let a = 12 * px
  at(286, 679, staff(560 * px, a, px, (("G2", 46), ("F2", 62), ("c2", 195), ("B2", 211), ("f2", 344), ("e2", 360), ("-b2", 494), ("a2", 508))))
  at(286, 781, staff(560 * px, a, px, (("G4^", 47), ("F4^", 62), ("c4", 194), ("B4", 209), ("f4", 343), ("e4", 359), ("-b4", 492), ("a4", 507))))
  at(280, 895, staff(430 * px, a, px, (("f2", 139), ("e2", 155), ("f4", 287), ("e4", 303))))
  let t(x, y, c) = at(x, y, left-on(c))
  t(40, 712, [Kryuki with podchashie:]); t(40, 813, [Kryuki with podvertka:]); t(88, 926, [Paraklit: #n-mark(4)])
  let c(x, y, b) = at(x, y, centred(lab(b)))
  c(345, 850, [simple #n-mark(3).]); c(490, 850, [dark.]); c(632, 850, [bright.]); c(784, 850, [thrice-bright.])
  t(395, 980, lab(box(align(left, par(leading: .45em, first-line-indent: 0pt)[Paraklit with \ podchashie.])))); t(548, 980, lab(box(par(leading: .45em, first-line-indent: 0pt)[paraklit with \ podvertka.])))
})
