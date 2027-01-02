// The primer, page by page: the print (primer/NN.txt) on the left, the translation on the right
#import "common.typ": *
#import "primer_layout.typ": *

#let src(k) = read("primer/" + if k < 10 { "0" } + str(k) + ".txt")
#let num = ("а҃", "в҃", "г҃", "д҃", "є҃", "ѕ҃", "з҃", "и҃", "ѳ҃", "ї҃", "а҃і", "в҃і", "г҃і", "д҃і", "е҃і", "ѕ҃і", "з҃і", "и҃і", "ѳ҃і", "к҃", "к҃а", "к҃в", "к҃г", "к҃д")
#let cu(k, x, ..a) = { cu-page(k + 4, src(k), x: x, folio: num.at(k - 1), ..a); pagebreak() }
#let odd(k, x, ..a) = cu(k, (x, x + 1240), left: (x, x + 1490), mx: x + 1368, fx: x + 1170, ..a)
#let even(k, x, ..a) = cu(k, (x, x + 1240), left: (x - 250, x + 1240), mx: x - 125, fx: x + 90, ..a)
#let signs-at(put, z, y, ..ms) = for (m, x) in ms.pos() { mark-at(put, z, m, x, y) }

#let dot(z, word) = box(text(fill: red, word(".", slav, 15pt)))
#pagebreak(weak: true, to: "even")
// ---------------------------------------------------------------- 1
#cu(1, (75, 1310), fx: 1245, fy: 1865)
#en-page(1, size: 12.2pt, pitch: 16.6pt)[
  Of the all-powerful, most blessed and beyond all beginning God the Father, by the good will; and of the equal in all, most honourable and only-begotten God the Son, by His furthering; and of the consubstantial and co-enthroned all-holy Spirit, God, by the working – of the one God in Trinity, and Trinity in Unity, by all creation visible and invisible unceasingly glorified and worshipped: it pleased our most pious and great sovereign, the Tsar and Grand Prince Alexei Mikhailovich, autocrat of all Great and Little and White Russia, in the passing time of the year 7163,#tr-fn[From the creation of the world: September 1654 to August 1655.] to set a rule for the church's znamenny singing: that all singing should be singing in true speech,#tr-fn[#sl[вои́стиннорѣ́чноⷨ]: with the words as they are spoken. In the older singing the hard and soft signs were sung as full vowels, «о» and «е» («раздѣльнорѣчіе», "divided speech", mentioned on p.~7); the correctors of the 17th century brought the words under the signs back to true, or "right", speech.] ordered everywhere, in the cities and honourable cloisters and in the villages, in equal order and good sound.

  And at that time, for that divine work of God's holy Church, by his royal command there were gathered together in the great reigning city of Moscow masters#tr-fn[#sl[дида́скалоⷡ҇], from the Greek: "teachers".] for that ordering of the znamenny singing, from various ranks, from the heads of the orders of God's holy Church and from every church rank, chosen people, fourteen men. And from that time there arose wars and battles from the foreign kingdoms round about, and in them there were many great affairs of the realm and of the land. And in those same times, for our sins, there came also the plague. For this reason this work of God and of His holy Church, the correcting of the znamenny singing to right speech, was broken off.

  In those same times, from the years 163 and 164#tr-fn[That is, 7163 and 7164: 1654–1656.] and the years after them, in all the cities of the reigning city of Moscow, and in the monasteries and the villages, masters of little skill in znamenny singing began to correct the singing to right speech, each in his own way, and did not come to one voice: for, being coarse and very little taught, they dared to take on this great work. And from that daring of theirs there
]
#pagebreak()
// ---------------------------------------------------------------- 2
#cu(2, (140, 1380), fx: 250, fy: 1870)
#en-page(2, size: 12.2pt, pitch: 16.4pt)[
  #cont[was everywhere, in all the cities and villages, great disagreement, so that even in one church it became impossible not only for three, or for many, but even for two to sing in concord. Seeing this, our far-sighted great sovereign, the Tsar and Grand Prince Alexei Mikhailovich, autocrat of all Great and Little and White Russia, takes counsel in the Holy Spirit with his father and intercessor, the most holy Joasaph, Patriarch of Moscow and all Russia:#tr-fn[Joasaph II, Patriarch from 1667 to 1672.] and they commanded their intercessor Paul, the most reverend Metropolitan of Sarai and the Don, to gather again masters who know znamenny singing well, and who know the litsa of that znamya and their rozvody and popevki:#tr-fn[_Znamya_, "sign": one sign, or the whole body of the signs; _litso_ (pl. _litsa_), "face": a melodic formula written in abbreviated, "hidden" signs; _rozvod_ (pl. _rozvody_): its writing out in simple signs; _popevka_ (pl. _popevki_): a melodic turn.] the Moscow version, which is called Christianin's,#tr-fn[#sl[Христїа́ниноⷡ҇]: of Fr.~Fyodor Krestyanin (or Khristianin), the Moscow master of singing of the time of Ivan the Terrible. The Usolye masters are those of Sol Vychegodskaya in the north.] and the Usolye versions, and those of other masters in the popevki. And the most reverend Metropolitan Paul, by his royal command and with the blessing of the most holy Patriarch, gathered six masters. And these first corrected these irmoi of the znamenny singing, according to true speech, without the letter-marks of the concords, in the customary Old Slavo-Russian znamya. As for the marks that there were before, they have set them out here in brief, for the sake of showing the intention.]
  #v(5mm)
  #head[Information on the most concordant marks, \ set forth in brief (with an excellent intention), \ for those who need to learn singing.]
  #v(3mm)
  As they rise, then, from the lowest degree to the height, as far as the twelfth degree, they were written in the former singing among the znamya thus:
]
#pagebreak()
// ---------------------------------------------------------------- 3
#cu(3, (70, 1310), fx: 1235, fy: 1868, extra: (put, z, word) => {
  put(70, 337 - 53 * 1.45, box(width: 141mm, scale-up))
  put(70, 615 - 53 * 1.45, box(width: 141mm, scale-down))
  signs-at(put, z, 1385, ("xgn", 590), ("gn", 772), ("m", 922), ("gv", 1045))
  for x in (730, 885, 1000, 1125) { put(x, 1385, dot(z, word)) }
})
#en-page(3, pg: 7, size: 11.6pt, pitch: 15.4pt)[
  #block(height: 6mm, above: 0pt, below: 0pt, pad(left: 17mm, top: 1mm)[Marks:])
  #v(5 * px)
  #scale-up
  #v(5mm)
  From here descend, the voice turning back,#tr-fn[#sl[воспѧтогласо́внѣ]: "with returning voice", that is, downwards. The words under the marks are #sl[Го́споди поми́лꙋй], "Lord, have mercy": one syllable to each of the twelve degrees.] to the lowest concord, as far as the twelfth degree, thus.
  #v(3.5mm)
  #scale-down
  #v(3.5mm)
  And now in our Old Russian znamya, for these marks of the concords with these informing letters to be in printed impression is not feasible; but instead of those indicating letters of the concords we have set out the znamya for singing, with tokens that make known the voice, by degrees in three parts. For all singing rises and falls by three natural concords,#tr-fn[#sl[тре́ми є҆стествогла́сїи]: the three sounds of a concord (_soglasie_), _ut_, _re_, _mi_. The whole scale is made up of four such concords, twelve degrees in all.] as far as the twelfth degree: and, if thou canst, even further.
  #v(3mm)
  #head[Part One: of the znamya without tokens, \ and the names of each znamya.]
  #v(1mm)
  The znamya without tokens, then, is sung by degrees, at these indicating letters of the concords: #h(.4em) #for m in ("xgn", "gn", "m", "gv") [#box[#g("m-" + m, s: .86) .] #h(.5em) ]#tr-fn[The lowest sounds of the four concords; compare the first, fourth, seventh and tenth mark of the scale above.]
  #v(1mm)
  #sub[Names of the znamya of one degree of the voice.]
  #v(1mm)
  #{
    [Paraklit ¤, stopitsa ¤, kryuk ¤, – dark ¤, – bright ¤, thrice-bright ¤, bright with a _sorochya nozhka_#tr-fn[#sl[соро́чьѧ но́жка], "magpie's foot".] ¤, simple kryuk with a sorochya nozhka ¤. The same kryuki with _otyazhki_#tr-fn[#sl[ѿтѧ́жка], "a drawing out", "a lengthening".] ¤ ¤ ¤ ¤ ¤ ¤; zapyataya ¤, – with a small cross ¤.]
  }
]
#pagebreak()
// ---------------------------------------------------------------- 4
#cu(4, (137, 1372), close: .14, top: 235, fx: 250, fy: 1905)
#en-page(4, pg: 8, size: 11.6pt, pitch: 15.6pt)[
  #let sub = sub.with(above: 4.6mm, below: 3.2mm)
  #cont[Statii by their names, from the low concord, and with them the simple strela.#tr-fn[_Statiya_, "a standing"; _strela_, "arrow"; _zapyataya_, "comma"; "little cloud", #sl[ѡ҆́блачко].]]

  Statiya with a zapyataya and a small cross ¤, – with a small cross ¤, with a zapyataya ¤, – simple ¤, – dark ¤, simple strela ¤, bright statiya ¤, with a sorochya nozhka ¤, – dark with a little cloud ¤, – bright with a little cloud ¤.
  #sub[Closed statii.]
  Closed small ¤, – middle ¤, – great ¤, – with a sorochya nozhka: middle ¤, – great ¤.
  #sub[Znamya of two voices.]
  Golubchik:#tr-fn[_Golubchik_, "little dove"; _perevodka_, "a leading across"; _skameitsa_, "little bench"; _podchashie_, "what is under the cup"; _kavychka_, a little hook. The names follow the print, where "slow" is #sl[ти́хїй], literally "quiet".] small ¤, – slow ¤; perevodka ¤; strela: dark ¤, – crossed ¤; skameitsa ¤; with a little cloud ¤, – slow ¤, – with a little cloud ¤, – with a sorochya nozhka ¤.
  #sub[The second znamya of two voices.]
  Stopitsa with an eye ¤; podchashie ¤, – dark ¤, – bright ¤, – thrice-bright ¤, – with a sorochya nozhka ¤.
  #sub[And the third znamya of two voices.]
  Simple kryuk with a podchashie ¤, with a quickly returning kavychka ¤, – dark ¤, – bright ¤, – thrice-bright ¤, with a sorochya nozhka ¤, simple with a sorochya nozhka ¤.
  #sub[Znamya of three degrees of the voice.]
  Strela:#tr-fn[The strely: _povodnaya_, "leading"; _gromnaya_, "thunderous", and with it _gromomrachnaya_, _gromosvetlaya_, _gromotresvetlaya_, "thunderous dark", "bright", "thrice-bright": with one, two or three dots.] povodnaya ¤, – bright ¤, – bright slow ¤, gromnaya ¤, – gromosvetlaya ¤, – gromotresvetlaya ¤,
]
#pagebreak()
// ---------------------------------------------------------------- 5
#cu(5, (78, 1318), close: .12, top: 170, fx: 1240, fy: 1865)
#en-page(5, pg: 9, size: 12pt, pitch: 16.6pt)[
  #let sub = sub.with(above: 5.4mm, below: 3.6mm)
  #cont[– gromomrachnaya ¤, with a small cross: gromosvetlaya ¤, with a small cross: gromotresvetlaya ¤, – dark with a sorochya nozhka ¤, – gromomrachnaya ¤, crossed with a sorochya nozhka ¤.]
  #sub[Znamya of four degrees of the voice.]
  – Povodnaya with a sorochya nozhka ¤, bright ¤, – gromnaya ¤, gromosvetlaya ¤, gromomrachnaya ¤, with a small cross: gromosvetlaya ¤, gromomrachnaya with a small cross ¤.
  #sub[Znamya of four voices, turning back.]
  Povodnaya with a little cloud ¤, – bright with a podchashie ¤, – gromosvetlaya with a podchashie ¤, – gromomrachnaya with a little cloud ¤, gromosvetlaya with a small cross and a podchashie ¤, – gromomrachnaya with a small cross and a little cloud ¤, – gromotresvetlaya with a small cross and a podchashie ¤, gromomrachnaya with a small cross and a drawn-out little cloud ¤.
  #sub[And the strely whose voice turns back.]
  Simple strela with a little cloud ¤, – with a little cloud and a dot ¤, – crossed with a little cloud and a dot ¤.
  #sub[And the znamya of four voices.]
  Two derbitsy ¤ and ¤.
  #sub[Various znamya.]
  Zmiitsa#tr-fn[_Zmiitsa_, "little serpent"; _slozhitiya_, "a putting together"; _chashka_, "cup".] ¤, – with a statiya ¤, – with a slozhitiya ¤; slozhitiya: small ¤, with a chashka ¤, – with a zapyataya ¤, with a chashka and a zapyataya ¤,
]
#pagebreak()
// ---------------------------------------------------------------- 6
#cu(6, (130, 1368), top: 180, fx: 245, fy: 1882)
#en-page(6, pg: 10, size: 12pt, pitch: 16pt)[
  #{
    cont[– with a small cross ¤; kulizma: great ¤ ¤ ¤, – middle ¤ ¤ ¤; polkulizma: great ¤, – small ¤; palka#tr-fn[_Polkulizma_, "half-kulizma"; _palka_, "staff", _vzdernutaya_, "jerked up"; _klyuch_, "key"; _chelyustka_, "little jaw"; _dva v chelnu_, "two in a boat"; _tryasoglasnaya_ and _tryasostrelnaya_, "of the shaking voice" and "of the shaking strela"; _pauk_, "spider"; _duda_, "pipe"; _truba_, "trumpet"; _rog_, "horn"; _fita_, the letter ѳ; _mechik_, "little sword".] ¤, – vzdernutaya ¤, slow palka ¤; slow with a zapyataya ¤; chashka ¤; – full ¤; khamilo ¤, klyuch ¤, chelyustka ¤; dva v chelnu ¤, – with an otyazhka ¤; tryasoglasnaya ¤, tryasostrelnaya ¤; pauk: small ¤, – great ¤; duda ¤, truba ¤; rog ¤; fita ¤; mechik ¤.]
  }
  #v(3mm)
  This mystical znamya, then, that is, hidden and abbreviating, was devised and sought out, and called by these names, by the former Slavo-Russian lovers of church song and makers of znamya, four hundred years and more before this present time: for in many parchment irmologia and in books of other church singing with this znamya we have found dated inscriptions: who wrote which book of znamenny singing, and who applied his wisdom to what is written in it, and in what city or monastery, and at what time, and on what occasion. The first makers of this znamya, then, and lovers of church song, were in the beginning in the capital of the Russian realm, the God-saved city of Kiev. After some years this singing and znamya was brought from Kiev, by certain zealous lovers of it, as far as Great Novgorod. And from Great Novgorod the teaching of this singing, over so long a time, spread and multiplied into all the cities and monasteries of the dioceses of Great Russia, and into all their bounds; and so even until now the fair singing of the church is held by us with this znamya, according to the custom that is in our nation, and by teaching, not poorly, but well and in good order and with good correctness, following our former lovers of church song, under God,
]
#pagebreak()
// ---------------------------------------------------------------- 7
#cu(7, (78, 1318), top: 155, fx: 1240, fy: 1875)
#en-page(7, size: 12.2pt, pitch: 16.8pt)[
  #cont[and the openers of this znamya of many parts. And if in our former books of znamenny singing, of old parchment writing, Slavo-Russian and of divided speech, the znamya, and in it the many various and hidden litsa and popevki, are guided in mystery, and to one who has no grasp of the meaning in that znamya of many hidden faces, and of its power in singing, they seem to be unseemly and not useful and hard to take in, then this opinion of theirs about this znamya, of many parts and secretly locked, and about its litsa, comes from want of skill, that is, from want of learning and from utter ignorance.]

  And now some who have arisen from among the newest seekers of song, small of soul and going astray in this,#tr-fn[The "newest seekers of song" are those who wished to replace the signs with notes on the staff; Mezenets answers them again on p.~22.] without learning, trusting to their own vain wit, not having received the measure and the perfect knowledge in this znamya and in the litsa, carried away beforehand in thought, think to transfer this Old Slavo-Russian singing, in its znamya of secretly hidden faces, into organ-voiced, note-voiced singing, and to correct it well. We know in truth that without learning it is in no way possible to transfer it and correct it. But for us Great Russians, who know directly the voices of this mystically guided znamya, and in it the measure of the many various litsa and of their rozvody, and the power, and every small division and fineness, there is no need at all of that znamya of notes: but through the goodness and love of man of the Giver of understanding, our Saviour God, we use in His holy Church of God, in singing, our customary science of the Old Slavo-Russian znamya, without any doubt or hindrance, with mastery and well.

  Of the mystical litsa and the hidden znamya, of the rozvody and popevki, and of their fineness: how these litsa and znamya and rozvody
]
#pagebreak()
// ---------------------------------------------------------------- 8
#cu(8, (140, 1380), fx: 250, fy: 1812, extra: (put, z, word) => {
  signs-at(put, z, 655, ("xn", 632), ("n", 742), ("p", 824), ("pt", 905))
  for x in (722, 790, 868) { put(x, 655, dot(z, word)) }
  piece(put, z, "p12-tab")
})
#en-page(8, size: 12.2pt, pitch: 16.8pt)[
  #cont[and popevki are sung in all the eight tones, and how they are divided small, and how they are set down, and by how many degrees they move in the running of the voice to the height or to the depth, and turn back in voice: look for information in the showing of the third part of the znamya.]
  #v(8mm)
  #head[Part Two: of the znamya with tokens, \ the znamya that is sung by the voices on the second, fifth, \ eighth and eleventh degree, that is, on #for (i, m) in ("xn", "n", "p", "pt").enumerate() [#box(g("m-" + m, s: .86))#if i < 3 [ . ]#h(.5em) ]]
  #v(6mm)
  #sub[\[Here stand, in seven rows, the znamya shown opposite.\]]
  #v(8mm)
  And with this is the showing of this znamya with these tokens, for the voices of the degrees indicated, and for the marks.#tr-fn[#sl[Призна́ки], "tokens", are the small strokes added to the signs in Indian ink, in place of the red marks. Without a token a sign has the lowest sound of its concord, _ut_; the signs of Part Two have the middle sound, _re_, and those of Part Three the highest, _mi_. So three forms of each sign were enough for the twelve degrees, and a book could be printed in one colour.]
]
#pagebreak()
// ---------------------------------------------------------------- 9
#cu(9, (82, 1322), close: .06, open: ((360, 22), (430, 9), (530, 9), (624, 9), (718, 9), (825, 9)), fx: 1235, fy: 1845, extra: (put, z, word) => {
  signs-at(put, z, 362, ("ts", 1135), ("t", 1212), ("v", 1258), ("vt", 1330))
  for i in range(1, 7) { piece(put, z, "p13-r" + str(i), at: if i == 1 { 370 } else { auto }) }
  signs-at(put, z, 1572, ("xgn", 300), ("gn", 440), ("m", 530), ("gv", 612))
  for (x, t) in ((420, ","), (502, ","), (592, ","), (690, ".")) { put(x, 1572, box(text(fill: red, word(t, slav, 15pt)))) }
})
#en-page(9, pg: 13)[
  #head[Part Three: of the same znamya, and of what is in it \ with other tokens; the znamya that is sung, with these tokens, \ by the voices on the third, sixth, ninth and twelfth degree, \ that is #for (i, m) in ("ts", "t", "v", "vt").enumerate() [#box(g("m-" + m, s: .86))#if i < 3 [ , ]#h(.5em) ].]
  #v(4mm)
  #sub[\[Here stand, in six rows, the znamya shown opposite.\]]
  #v(4mm)
  End of the showing of the third part of the znamya.
  #v(4mm)
  #head[Of the znamya set apart, of the first part, without tokens.]
  #v(2mm)
  #{
    [Strela gromomrachnaya ¤, – with a small cross ¤, – with a little cloud ¤ ¤, – gromotresvetlaya ¤, – with a small cross ¤, – with a podchashie ¤ ¤; quick thrice-bright podchashie ¤; thrice-bright kryuk ¤, – with a podchashie ¤ are sung by the first informing part, at four marks of the concords, by degrees, in the low and the high tones, without change: #for m in ("xgn", "gn", "m", "gv") [#h(.4em)#box(g("m-" + m, s: .86)) ].]
  }
  #v(3mm)
  For this reason this znamya is not written in the second and third part, among the znamya with tokens.
]
#pagebreak()
// ---------------------------------------------------------------- 10
#even(10, 300, hsize: 13.2pt, top: 290, fy: 1990)
#en-page(10, pg: 14, size: 11pt, pitch: 15pt)[
  #head[Another account of the znamya and of the differences in it: which znamya is sung how, and which agree with which, and by how many degrees of the voice they rise, in the highest or in the lowest flow of the voice, or are lowered, or rise again.]
  #art(1, [Of the first znamya, of one degree of the voice, the paraklit ¤.], mar: align(center)[(Article)])[
    The first znamya, the paraklit, is sung in all eight tones, at the beginning of any verse, or of a litso, with tokens or without tokens, in the places where it is fitting, as it falls, on one degree of the voice, without change.
  ]
  #art(2, [Of the znamya of one degree: of the stopitsa, the kryuki and the zapyatye.], mar: [
    Tone 1, Ode 1: #inc[Столпомъ огненнымъ][By a pillar of fire].

    Tone 5, Ode 2: #inc[Вонми небо][Attend, O heaven].

    Tone 2, Ode 1: #inc[Шествуетъ морскую][He marches through the sea's].])[
    The simple stopitsa ¤ and these kryuki: ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ and the zapyataya ¤ are sung in all eight tones, with tokens or without tokens, high or low, with a change of voice; yet in the stepping of the voice they are of one degree, save in the first and the fifth tone. In the first and the fifth tone the bright kryuk in a certain litso (which we will indicate further on, in the singing) is sung on two degrees of the voice, with an intention of its own. But the quickness of this znamya and its slowness, and its very fineness in the tones, in singing and in measure, will be made known further on. And the zapyataya with a small cross is used at times in some litsa, at the beginning of the lowest concords, in place of the statiya with a small cross.
  ]
  #art(3, [Of the znamya of one degree: of the statii and their differences, and of the simple strela.])[
    These statii ¤ ¤ ¤ ¤ ¤ ¤ ¤ and the simple strela have in singing, and in the drawing out of the voice, apart from the degrees, all one measure,
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 11
#odd(11, 65, top: 290, fy: 2000)
#en-page(11, pg: 15, size: 11.6pt, pitch: 15.6pt)[
  #art(none, none, mar: [
    Tone 1, Ode 2: #inc[Видите видите][See, see].

    Tone 3, Ode 1: #inc[Оземленивъ море жезломъ][Having made the sea dry land with the rod].

    Tone 6, Ode 3: #inc[Тебе на водахъ][Thee, who upon the waters].

    Tone 8, Ode 1: #inc[Внезапу древле море][Suddenly of old the sea].])[
    #cont[but in the degrees they have a difference: for the first statii, with small crosses and with a zapyataya, are sung in the lowest concords. The dark statiya with a little cloud ¤, and the other, the bright one, likewise with a little cloud ¤ turn back in voice in the drawing out of the voice. The simple statiya ¤ in the second, third, sixth and eighth tones, in some litsa, is sung on two degrees, the voice turning back. And the bright statiya in the second and sixth and eighth tones, in various litsa, is sung in the znamya with many rozvody, with an intention of its own. There is also in the eighth tone the simple strela ¤ used in a certain litso in place of the crossed strela with a little cloud ¤; and of this, as of everything, we will give the signs at the end.]
  ]
  #art(4, [Of the closed statii.], mar: [
    Tone 1, irmos #inc[Столпомъ огненнымъ][By a pillar of fire].

    In Tone 2, irmos #inc[Поимъ Господеви][Let us sing to the Lord].])[
    The closed statii ¤ ¤ ¤ ¤ ¤, with tokens or without tokens, have not one measure of rozvod in all the tones and litsa; and of this it will be written further on, in the information on the voices, with the znamya of small division.
  ]
  #art(5, [Of the znamya of two voices: of the golubchik, small and slow.], mar: [
    In Tone 1, instead of a skameitsa, Ode 1: #inc[Поимъ пѣснь новую Богу][Let us sing a new song to God].])[
    The small golubchik ¤ is sung quickly, from below to the height, except in litsa; but in litsa it is sung variously, by the tones, yet in two steps of the voice. The slow golubchik ¤ in all the ordinary singing by degrees is sung from below upwards, in litsa and rozvody, with a slow twofold step of the voice.
  ]
  #art(none, [Of the perevodka.], mar: [
    #v(3.6mm) In Tone 1 it is sung on three degrees: irmos #inc[Преукрашенная][Richly adorned].])[
    The perevodka ¤ is sung in the rozvody, without change, from below to the height, in quick course, yet in two steps of the voice. There is also another perevodka,
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 12
#even(12, 307, top: 310, fy: 2015)
#en-page(12, pg: 16, size: 11.8pt, pitch: 16.2pt)[
  #art(none, none)[
    #cont[with a little cloud ¤ and this is sung in the second and sixth and eighth tones, with a certain litso of a fita; but in other litsa, by the tones, it is sung variously; and for this reason this znamya, the two golubchiki and the perevodka, is not marked with tokens.]
  ]
  #art(none, [Of two strely.])[
    Two strely, the dark ¤ and the crossed ¤, are sung from below to the height, likewise on two degrees: yet in the stepping of the voice there is a difference: the one runs in voice to the height quickly, the other slowly; and this will be indicated with the singing, further on, in the fine znamya.
  ]
  #art(none, [Of the skameitsy and their differences.], mar: [
    #v(5mm) Tone 1, Ode 3: #inc[Оутверждей слово небеса][Thou who madest firm the heavens].

    Tone 2, Ode 2: #inc[Паки Іисусъ][Again Jesus]\; Ode 3: #inc[На камени][On the rock].

    Tone 2, Ode 1: #inc[Шествуетъ морскую][He marches through the sea's].])[
    The skameitsa ¤ ¤ ¤ ¤ ¤ ¤ is sung in all the degrees, in litsa and rozvody, from below upwards, likewise by two sounds, but the one quickly and the other slowly, apart from the difference of the litsa. There is also another skameitsa, with an otyazhka ¤, as it is called: and this skameitsa is used in the second and the sixth tone, and it is sung in a litso with an intention and a rozvod of its own, together with other znamya. The skameitsa with a little cloud is sung on three degrees, the voice turning back: but this one ¤ quickly, and the other ¤ slowly, and this will be explained further on, in the singing, with the znamya of small division.
  ]
  #art(6, [Of the other znamya of two voices: of the stopitsa with an eye, and of the podchashiya, quick and slow.])[
    The stopitsa with an eye ¤ and the various podchashiya ¤ ¤ ¤ ¤ ¤, with tokens or without tokens, are sung swiftly, in two
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 13
#odd(13, 57, top: 310, fy: 2020)
#en-page(13, pg: 17, size: 11.6pt, pitch: 16.4pt)[
  #art(none, none)[#cont[steps of the voice, from the height downwards, in litsa and rozvody, in all the tones without change.]]
  #art(none, [Of other, slow podchashiya, that is, of the kryuki with podchashiya.])[
    The kryuki with podchashiya ¤ ¤ ¤ ¤ ¤ ¤ are sung in the same way as the swift podchashiya, yet with a slow step of the voice, likewise on two degrees, and that outside the litsa. In litsa they are sung by the tones, in a manner of their own, as it falls.
  ]
  #art(7, [Of the znamya of three degrees of the voice, that is, of the strely in their various forms.], mar: [
    Tone 1, Ode 1: #inc[Фараона съ колесницами][Pharaoh with his chariots].])[
    The strely of three voices, in their various forms: ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤; and the same strely with otyazhki: ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤. They are sung on three degrees of the voice, from below upwards; but they differ in singing, and in the litsa, in all the tones. This fineness of the znamya will be shown further on, with explanation.
  ]
  #art(8, [Of the znamya of four degrees of the voice.])[
    The znamya of four degrees of the voice: ¤ ¤ ¤ ¤ ¤ is sung from below to the height, as it falls, in all the tones without change, in the same manner as the strely of three voices, but they run in voice over four degrees.
  ]
  #art(9, [Of the znamya of four voices that turns back: of the strely.])[
    This znamya whose degrees of the voice turn back: ¤ ¤ ¤ ¤ ¤ ¤ is sung, with tokens or without tokens,
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 14
#even(14, 312, top: 300, fy: 2005)
#en-page(14, pg: 18, size: 12pt, pitch: 16.6pt)[
  #art(none, none)[#cont[in all the tones with an intention of its own: for from the lowest degree to the height they step with a threefold run of the voice, and again with the fourth voice they step down.]]
  #art(10, [Of the strely whose voice turns back, with little clouds.], mar: [
    Tone 1, Ode 2: #inc[Видите][See].

    Tone 1, Ode 2: #inc[Вонми небо][Attend, O heaven].])[
    The strely with little clouds, then, ¤ ¤ ¤ are sung in all the tones; the first, without a dot, on two degrees of the voice, that is, from the upper sound, drawn out, the voice turns back downwards; the two strely with little clouds and with dots are to be raised in voice from the lower sound upwards on two degrees, and lowered again in voice to the third degree.
  ]
  #art(11, [Of the strela gromnaya.], mar: [In Tone 1, in place of the simple statiya.])[
    The strela gromnaya ¤ is sung in all eight tones and in the litsa variously, for in singing it is of many parts: but for clear information on it in the tones, look in the last description of the znamya of small division.
  ]
  #art(12, [Of the derbitsy.], mar: [Tone 3, Ode 1: #inc[Оземленивъ море жезломъ][Having made the sea dry land with the rod].])[
    The derbitsy, then, ¤ ¤ are sung from below upwards on four degrees of the voice, like the strela of four voices ¤.
  ]
  #art(13, [Of the zmiitsa with a statiya.], mar: [
    Tone 1: #inc[Христосъ раждается][Christ is born], Ode 1.

    Tone 2: #inc[Шествуетъ морскую][He marches through the sea's].])[
    The zmiitsa with a statiya ¤ is sung on four degrees in all eight tones: but in other places it is found, as it falls, stepping in voice on three degrees as well.
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 15
#odd(15, 73, top: 300, fy: 2025)
#en-page(15, pg: 19, size: 11.4pt, pitch: 15.6pt)[
  #art(14, [Of the zmiitsa with a slozhitiya.], mar: [Tone 5, Ode 1.])[
    The zmiitsa with a slozhitiya ¤ is sung in all eight tones, in the litsa, in many parts, for in the rozvody it has not one measure of the voices.
  ]
  #art(15, [Of the slozhitii and their differences.], mar: [
    #v(8mm) Tone 4, Ode 1: #inc[Явишася][There appeared].])[
    The small slozhitiya ¤ in lines and rozvody is sung, outside the litsa, on two degrees from the height downwards, both quickly and slowly, as it falls, except in the first and the fourth tone. In the first and the fourth tone it is sung, with the middle kulizmy, also on three degrees, very quickly. The small slozhitiya with a chashka ¤ is sung on three degrees, with swift voice. And the middle slozhitiya with a zapyataya ¤ is likewise sung on three degrees, both quickly and slowly, each in its own case. The great slozhitii, the one with a zapyataya and a small cross ¤, and the other with a zapyataya and a chashka ¤ are sung on four degrees of the voices; but elsewhere, in some litsa in the second and sixth and eighth tones, they are sung swiftly, in place of a dva v chelnu. In the eighth tone, in a certain litso, this slozhitiya is sung on four degrees, and that by the singing of the Usolye masters. But by the Moscow singing, which is called Christianin's version, in the same litso and tone this slozhitiya is sung with a rozvod of its own; for the old version of Christianin differs in many litsa and rozvody and popevki from the singing of the Usolye masters, and of this there will be a showing further on, in the singing of small division, in the second part of the znamya of the eighth tone.
  ]
  #art(16, [Of the kulizmy, great and middle.], mar: [
    Tone 1, Ode 1: #inc[Столпомъ огненнымъ][By a pillar of fire].])[
    The great kulizma ¤ ¤ ¤ and the middle ¤ ¤ ¤ are sung in all eight tones, in the rozvody, variously, and this will appear further on in the description.
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 16
#even(16, 315, top: 300, fy: 1990)
#en-page(16, pg: 20, size: 12pt, pitch: 16.8pt)[
  #art(17, [Of the polkulizmy, middle and small.], mar: [
    #v(5mm) Tone 1, Ode 8: #inc[Егоже ужасаются][Him before whom … tremble].

    In Tone 3.

    In Tone 5.

    In Tone 1.])[
    The middle polkulizmy ¤ are sung on four degrees, like the zmiitsa with a statiya, but in other places, by the tone, in each case differently. The small polkulizmy ¤ are sung, in the variety of many litsa, in many parts: for in one place, in certain litsa, they are sung for a bright strela ¤, in another they are taken for a crossed strela with a little cloud ¤; at first the voice is taken up from below to the height, on two degrees, and then turns back by one degree. But in other places they are sung for two swift podchashiya ¤ ¤, and elsewhere for a slozhitiya and a podchashie ¤ ¤.
  ]
  #art(18, [Of the palki and their differences.], mar: [
    #v(12mm) Tone 1, Ode 2: #inc[Вонми небо][Attend, O heaven].])[
    The palka ¤ likewise is sung in all the tones variously, by the difference of the many litsa: now it is taken for a skameitsa on two degrees, – now for a stopitsa with an eye, – now for a statiya or a simple strela before a khamilo; but in other places, in the variety of the litsa, it is put in place of a zapyataya, or of a simple stopitsa, or of a simple kryuk; and in the old versions of the znamenny singing the slow palka is put thus ¤, and is sung for a statiya, or for a strela, or in place of a kryuk with an otyazhka ¤.
  ]
  #art(19, [Of the slow palka with a zapyataya.])[
    The slow palka with a zapyataya ¤ is sung on two degrees, from below to the height, in place of a dark strela ¤, in quick course, or in place of a zapyataya ¤ and a simple kryuk ¤.
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 17
#odd(17, 70, top: 360, fy: 2065)
#en-page(17, pg: 21, size: 11.6pt, pitch: 15.7pt)[
  #art(20, [Of the khamilo.], mar: [
    Tone 1, Ode 2: #inc[Вонми небо][Attend, O heaven].])[
    The khamilo ¤ is sung on two degrees, and in other places also on three degrees; in litsa and rozvody, over two syllables, in quick course. But in singing by degrees it has not one measure: for in all eight tones there are popevki and litsa, and in the litsa the measure and the concord and the rozvody are various: and of this khamilo and its differences it will be made clear further on, in the znamya of small division.
  ]
  #art(21, [Of the chashki and their differences.], mar: [
    Tone 1,#tr-fn[The print has Tone 8; corrected after the list of misprints at the end of the book.] Ode 3: #inc[Оутверждей слово небеса][Thou who madest firm the heavens].

    #v(8mm) Ode 4: #inc[Рода человѣча][Of the race of man]: a skameitsa for a stopitsa.])[
    The small chashka ¤ is sung in the eighth tone at the beginning of any irmos, or line, in place of a simple quick podchashie ¤, on two degrees; but in other places, by the tone, in the variety of the litsa, it is sung otherwise: now for a stopitsa with an eye ¤, now for a skameitsa on two degrees ¤.

    The full chashka ¤ in the eighth tone, at the beginning of an irmos or line, is sung on three degrees, in place of a simple kryuk with an otyazhka and a stopitsa with an eye ¤ ¤; but in other places it is sung otherwise; and above a simple strela it is sung for one degree, in place of a sorochya nozhka, thus ¤.
  ]
  #art(22, [Of the klyuch.])[
    The klyuch is written with a perevodka and with a chelyustka, thus ¤ ¤ ¤, and is sung in the tones variously, and of this information will be given further on, in the znamya of small division.
  ]
  #art(23, [Of the chelyustka.])[
    The chelyustka ¤ is sung next to a klyuch for a small stateitsa ¤, but in other
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 18
#even(18, 308, top: 340, fy: 2045)
#en-page(18, pg: 22, size: 12pt, pitch: 17pt)[
  #art(none, none)[#cont[litsa, next to slozhitii, for a zapyataya or for a simple stopitsa, on one degree.]]
  #art(24, [Of the dva v chelnu.])[
    The dva v chelnu ¤ ¤ are sung on three degrees, quickly or slowly; but first from the height downwards on two degrees, and then they rise in voice again to the third degree. But in other litsa, in the second and the sixth tone, they are sung on four degrees, as if a zmiitsa with a statiya ¤ or a middle polkulizma ¤; and in the old versions of divided speech, in a certain litso in the same two tones, the dva v chelnu was sung for a full slozhitiya with a chashka ¤.
  ]
  #art(25, [Of the tryasoglasnaya.], mar: [
    Tone 1, Ode 1: #inc[Христосъ раждается][Christ is born].])[
    The tryasoglasnaya ¤ ¤ is sung on four degrees and on five, variously: now swiftly, now slowly; and this will be indicated in the last information on the znamya.
  ]
  #art(26, [Of the pauki.])[
    There is one pauk, the small ¤, and another, the great ¤, and they are sung in the tones variously: and this will be made known in the same place.
  ]
  #art(27, [Of the tryasostrelnaya.])[
    The tryasostrelnaya ¤, in all eight tones of the whole Irmologion, is not found in the singing by itself; but if it should be met with somewhere, in some book and in some singing, there will be information on it there as well, together with the litsa of the other singing.
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 19
#odd(19, 86, top: 320, fy: 2030)
#en-page(19, pg: 23, size: 12pt, pitch: 16.6pt)[
  #art(28, [Of the duda.], mar: [Tone 6, Ode 4: #inc[Оудивися твой разумъ][Wonderful is become Thy knowledge].])[
    The duda ¤ is sung only in the second and the sixth tone, with a run upwards from below, by three degrees, and again in the fourth degree the voice turns back, as this strela shows ¤.
  ]
  #art(29, [Of the truba.], mar: [Tone 6, Ode 3, irmos #inc[Господи Спасе мой][O Lord, my Saviour].])[
    The truba ¤ is sung in the second and sixth and eighth tones, from below to the height, on four degrees, as this znamya shows ¤ ¤.
  ]
  #art(30, [Of the mechik.])[
    The mechik ¤ is sung in the seventh tone, in the Royal Hours, and in the Octoechos, and in other singing. But in this book, in all the irmoi, this sign is not present: it is found elsewhere, next to great kulizmy, or next to great endings, and is sung in the rozvody variously: and wherever this sign is met with in any singing, there will be its description also.
  ]
  #art(31, [Of the rog and the fita.])[
    The rog ¤ and the fita ¤ are nowhere written by themselves, nor are they sung; but in the singing of the fita litsa, by the differences of these, they are found in great number, and are sung together with other znamya.
  ]
  #art(none, none)[#v(2mm) #head[End of the information on this znamya.]]
  #art(none, none)[
    Of the other various litsa, secretly locked, and of the fity, there is no description here; but whenever any litsa are met with anywhere, in any singing outside this Irmologion, there will be information on them there as well, in the litsa and the rozvody.
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 20
#let syl(put, word, y, conv, t) = { let w = t.split(" "); for i in range(0, w.len(), step: 2) { put(conv(float(w.at(i + 1))), y, box(word(w.at(i), slav, 13.2pt))) } }
#even(20, 282, open: ((1200, 9), (1340, 9), (1480, 9), (1625, 9), (1765, 9), (1905, 9)), top: 290, fy: 1990, extra: (put, z, word) => {
  let u = U * z
  let st = .9pt
  put(282, 1015, rect(width: 1240 * u, height: (927 + 54) * u, stroke: st))
  put(290, 1023, rect(width: 1224 * u, height: (911 + 54) * u, stroke: .4pt))
  put(902, 1023, line(angle: 90deg, length: (911 + 54) * u, stroke: (thickness: .5pt, dash: "dashed")))
  put(600, 1060, place(center, box(word("Ча́сть а҃.", slav, 14pt))))
  put(1215, 1060, place(center, box(word("Часть в҃.", slav, 14pt))))
  for i in range(1, 7) { piece(put, z, "p24-a" + str(i), soft: true); piece(put, z, "p24-b" + str(i), soft: true) }
  let c = x => (20 + x / 1.5) * 1.45
  for (y, t) in (
    (1208, "Хри 272 стосъ 343 ра 462 жда 500 ет 565 сѧ 616 сла 694 ви 750 — 798 те, 838 Хри 916 стосъ 985 ра 1105 жда 1143 е 1205 тсѧ 1236 сла 1324 ви 1385 те, 1462"),
    (1348, "Хри 272 стосъ 343 с 470 не 522 бесъ 562 срѧ 680 щи 740 те, 795 Хри 916 стосъ 985 с 1100 не 1142 бесъ 1184 срѧ 1302 щи 1363 те, 1420"),
    (1491, "Хри 272 стосъ 343 на 445 зе 491 мли 541 воз 627 но 692 си 746 те 790 сѧ, 838 Хри 916 стосъ 985 на 1086 зе 1138 мли 1182 воз 1270 но 1338 си 1385 те 1438 сѧ, 1485"),
    (1634, "пой 272 те 333 го 415 спо 458 де 519 ви 560 всѧ— 640 зе 740 млѧ, 795 пой 916 те 1007 го 1085 спо 1128 де 1187 ви 1226 всѧ 1294 зе 1383 млѧ, 1437"),
    (1774, "и҆ 273 ве 318 се 362 лї 404 емъ 440 во 518 спой 562 те 648 лю 742 дїе, 788 и҆ 918 ве 962 се 1006 лї 1048 емъ 1084 во 1162 спо 1204 й 1285 те 1346 лю 1412 дїе, 1460"),
    (1914, "ꙗ҆́ 272 ко 313 про 405 сла 487 ви 565 сѧ. 630 ꙗ҆́ 918 кѡ 955 про 1052 сла 1134 ви 1210 сѧ. 1277")) { syl(put, word, y, c, t) }
})
#en-page(20, size: 11.8pt, pitch: 16pt)[
  #art(none, none)[
    Here, then, we have arranged in three parts the description of the hidden and various litsa by the tones, of those only that are found in this Irmologion (for the sake of explanation, together with the znamya of small division and fineness, for those who wish to learn singing): for the first part, in the znamya and in the litsa, is set down in the singing in its first form, with no intention of adding or of taking away.

    The second part declares the interpretation of that znamya and those litsa that are in the first part.

    And the third part, in the singing, sets out for the first and the second, for the znamya and litsa of both parts, the very division and fineness, by measure, against the stepping of the voice in notes:
  ]
  #art(none, none, mar: [
    See: Tone 1, Ode 1; also, earlier, article 25, and likewise 13.])[
    #sub[_Part 1._ #h(2em) _Part 2._]
    #sub[\[The irmos of Ode 1 of the canon of the Nativity of Christ, Tone 1, stands opposite: on the left as it is written, with the litsa; on the right with the litsa written out.\]]
  ]
  #v(3mm)
  #set par(first-line-indent: 0pt)
  #set par(justify: false)
  #block(grid(columns: (auto, 1fr), column-gutter: 5mm, row-gutter: 9pt, align: horizon,
    ..for (a, b) in (("Христо́съ ражда́етсѧ, сла́вите,", [Christ is born: give glory;]), ("Христо́съ с небе́съ, срѧ́щите,", [Christ from heaven: go to meet Him;]), ("Христо́съ на землѝ, возноси́тесѧ,", [Christ on earth: be lifted up;]), ("по́йте го́сподеви всѧ̀ землѧ̀,", [sing to the Lord, all the earth,]), ("и҆ весе́лїемъ воспо́йте лю́дїе,", [and with gladness sing praise, O people,]), ("ꙗ҆́кѡ просла́висѧ.", [for He is glorified.])) { (sl(size: 13pt, a), text(size: 11.2pt, hyphenate: false, b)) }))
]

#pagebreak()
// ---------------------------------------------------------------- 21
#odd(21, 90, open: ((1005, 8), (1022, 13), (1126, 8), (1140, 13), (1242, 8), (1255, 13), (1360, 8), (1375, 13), (1475, 8)), top: 330, fy: 2025, extra: (put, z, word) => {
  for i in range(1, 6) { piece(put, z, "p25-e" + str(i), soft: true) }
  let c = x => (20 + x / 1.7) * 1.45
  for (y, t) in (
    (1018, "Хри 77 — 160 стосъ 215 ра 352 — 400 ждаетсѧ 450 — 643 сла 718 — 805 — 878 ви 952 — 1030 — 1110 те, 1185 хри 1275 — 1358 сто— 1412"),
    (1134, "— 80 — 115 — 165 съ 205 с 275 не 307 бе 343 — 400 — 460 съ 520 срѧ 590 — 665 — 733 щите, 785 Христосъ 923 на— 1115 зе— 1205 мли 1293 возно- 1383"),
    (1250, "си 118 — 190 — 265 — 342 те 418 — 497 — 575 сѧ, 648 по 740 — 818 — 893 йте 970 — 1072 го 1145 спо 1193 де 1280 — 1350 ви 1423 — 1483"),
    (1368, "всѧ 72 — 168 — 230 — 290 землѧ, 365 и҆ 552 — 590 ве 665 — 735 се 808 лї 867 — 935 емъ 1007 во— 1107 спо 1198 — 1292 — 1350 йте— 1410"),
    (1483, "лю 77 дї 148 е 218 —, 265 ꙗ҆́кѡ 352 про 498 — 595 сла 668 — 740 — 798 ви 860 сѧ. 925")) { syl(put, word, y, c, t) }
})
#en-page(21, pg: 25, size: 12pt, pitch: 17pt)[
  #art(none, [The measure of the znamya in the third part is this:], mar: [#v(9mm) See.])[
    Two stopitsy ¤ ¤, then, with tokens or without tokens, are in measure, in the swift running of the voice, equal to one kryuk ¤, of whatever kind the case may be. Two kryuki, in measure ¤ ¤, stand for one kryuk with an otyazhka ¤. And two kryuki with otyazhki ¤ ¤, in the drawing out of the voice, are in measure equal to the statii, or to the strela; in the highest and the lowest concords ¤ ¤ ¤ ¤ ¤ ¤ ¤ ¤, of whatever kind the case may be;
  ]
  #art(none, none, mar: [#v(2mm) Part 3. See.])[
    #sub[\[Opposite stands the same irmos in the znamya of small division, each sound of the litsa with its sign.\]]
  ]
  #v(2mm)
  #art(none, none)[#head[End of the three parts of the znamya.]]
  #v(1mm)
  #art(none, none)[
    And if, then, thou shouldst wish to use this fine znamya of small-divided voice in singing, do thou also understand, and consider, and write this irmos, and the other singing, in signs according to the explanation. Yet in the past years that were before, among the old makers of znamya and seekers of song in our Slavic Great Russia, there was no use of this finely divided
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 22
#cu(22, (72, 1308), top: 165, fx: 185, fy: 1840, extra: (put, z, word) => {
  put(675, 1440 - 21, place(center, image("img/orn.svg", width: P.at("orn").at(2) * px)))
  let ru(y, x, w, t, j: true) = put(x, y, block(width: w * U, { set par(justify: true); text(size: 9.6pt, lang: "ru", top-edge: "baseline", { t; if j { linebreak(justify: true) } }) }))
  ru(1565, 130, 1178)[_Примѣчаніе._ Здѣсь по порядку рукописи слѣдуютъ _лица_ и ихъ розводы. Эти т. наз.]
  ru(1605, 72, 1236)[_строки мудрыя_ особо изложены въ этомъ изданіи въ прилагаемыхъ 14 таблицахъ, для]
  ru(1645, 72, 1236)[сравненія редакціи Мезенца съ напѣвами тѣхъ же пѣвческихъ строкъ въ разныя эпохи]
  ru(1685, 72, 1236, j: false)[русскаго церковнаго пѣнія.]
})
#en-page(22)[
  #cont[writing in signs in singing. But just as formerly the zealous lovers made use of the znamya and of the litsa, so we also, even until now, are content with the znamya of the old litsa, as the first two parts of this irmos (for the Nativity of Christ) show. And this fine znamya of small division (in the third part) was arranged on account of those who do not search out this our Old Russian znamya and the secretly hidden litsa, and who blame them, and go astray. For they, being of little skill and not accustomed to this znamya in learning, dare to blame and reproach, and, to say more, even to revile altogether, saying that it is not seemly nor feasible for this our znamya and the hidden litsa to be excellent in singing, as against the znamya of notes. And it is plain that such a case comes about from their own ignorance and want of understanding. But to such we will say: come, see, and look diligently into this small inscription, and into the information on the third part of the znamya: how suitably and very becomingly indeed, in quickness or in slowness, in height or in depth of the flow of the voice, this znamya gives fair sound; nor is it hard for those who learn with diligence, nor middling, as is here most humbly declared.]
  #v(4mm)
  #align(center, image("img/orn.svg", width: P.at("orn").at(2) * px))
  #v(4mm)
  #{
    set text(size: 9.6pt)
    set par(leading: lead(9.6pt, 11.8pt))
    [_Note._ Here there follow, in the order of the manuscript, the _litsa_ and their rozvody. These so-called _wise lines_#orig-fn[строки мудрыя] are set out separately in this edition, in the 14 tables appended, to compare Mezenets's redaction with the napevs of the same lines of singing in different epochs of Russian church singing.]
  }
]
#pagebreak()
// ---------------------------------------------------------------- 23
#cu(23, (55, 1292), top: 130, fx: 1210, fy: 1835, extra: (put, z, word) => {
  put(685, 185 - 21, place(center, image("img/orn.svg", width: P.at("orn").at(2) * px)))
  put(103, 1735, block(width: 1175 * U, { set par(justify: false, leading: 11.4pt); text(size: 9.6pt, lang: "ru", top-edge: "baseline", bottom-edge: "baseline")[(¹) Заглавныя буквы этого стихотворенія составляютъ слова: «трудился Александеръ Мезенец и прочии.] }))
})
#en-page(23, size: 12pt, pitch: 16.4pt)[
  #align(center, image("img/orn.svg", width: P.at("orn").at(2) * px))
  #v(2mm)
  End of the secretly hidden litsa, of all that are found in the singing of the Irmologion, together with the znamya of small division, which is for those litsa the one that explains by rozvody. But those litsa that are not found here in this Irmologion, great and middle and small, according to the difference of each, in all the eight tones: of these, for that reason, we have not written in any information in this inscription; and wherever, then, those litsa of many parts, great and small (in any singing whatever), are found and sung outside the Irmologion, according to our Slavo-Russian custom, there, in that book, a description of those litsa and rozvody will be composed as well, with the most certain intention.
  #v(3mm)
  #head[The end, and to God glory.#n[The capital letters of this poem make up the words: «#text(lang: "ru")[трудился Александеръ Мезенец и прочии]» ("Alexander Mezenets and others laboured").]]
  #v(1mm)
  #pad(left: 8mm)[
    #set par(first-line-indent: 0pt, justify: false)
    Zeal with diligence is a thing acceptable. \
    Gladly will it be taken in by the learner: \
    We know always to ask mercy of God. \
    And to Him we must bring honour and praise: \
    And whoever trusts in Him, none is put to shame. \
    For love of Him he who runs will labour: \
    To one who asks with desire all things are given. \
    Whoever finds them in this book will not be driven away: \
    But if something should appear doubtful too, \
    Have without fail a love for diligence: \
    Only show zeal and faith.
  ]
]
#pagebreak()
// ---------------------------------------------------------------- 24
#cu(24, (200, 1440), top: 155, fx: 252, fy: 1845, extra: (put, z, word) => put(775, 1618 - 21, place(center, image("img/orn.svg", width: P.at("orn").at(2) * px))))
#en-page(24, size: 12pt, pitch: 17pt)[
  #v(2mm)
  #pad(left: 8mm)[
    #set par(first-line-indent: 0pt, justify: false)
    Thou wilt come to know the utmost measure in this singing: \
    For of this singing the litsa are secretly locked. \
    But in the second part they are opened in small division: \
    The second part is not the same as the one before. \
    What is written afterwards is sufficient: \
    And when thou beginnest to apply thyself to the singing. \
    Strive with much joy to attend to this: \
    Of many parts is this znamya, and laborious. \
    And when thou hast learned it, it will be dear to thee: \
    He who knows the measure and the fineness will be free of toil. \
    How it sounds as a string sounds, he will not forget: \
    From the sound of strings it has no difference. \
    However many voices this singing may have: \
    The holy Church has received that singing. \
    And has taught us that singing well: \
    Since in Slavic Russia such was the custom. \
    Truly, in brief, it is used to many litsa: \
    Of this singing let no one doubt. \
    Whoever listens to it often will by no means be deprived: \
    By the art of the hand, in the tenth month. \
    And to God, who brought it to completion, on the eleventh day:
  ]
  #v(5mm)
  #align(center, image("img/orn.svg", width: P.at("orn").at(2) * px))
  #v(6mm)
  #{
    set text(size: 9.2pt); set par(leading: lead(9.2pt, 11.4pt))
    [\[In the original each line of the poem begins with a letter of the acrostic, and the lines rhyme in pairs: the last of p.~23 with the first of this page. Mezenets's primer ends here.\]]
  }
]
#pagebreak()
