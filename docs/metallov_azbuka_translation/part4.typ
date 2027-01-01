// Notes to the reading exercises (pp. 128–130) and the advertisement at the end of the book
#import "common.typ": *
#import "ex.typ": note-no
#pagebreak(weak: true)
#v(11mm)
#align(center, text(size: 14pt, tracking: .28em)[#pg(128)NOTES.])
#v(2mm)
#align(center, rule(13mm))
#v(4mm)
#let notes = (
  [A zapyataya with a kryzh, for a half note.],
  [A closed statya, for a whole note.],
  [A golubchik, by a leap over a note from the preceding stopitsa with an ochko.],
  [The first note of the perevodka is fused with the preceding one.],
  [A stopitsa with an ochko, by a lomka downwards.],
  [A middle closed statya, since it is not marked with the red mark _tikhaya_, is performed here with the napev of the small one.],
  [The popevka "merezha".#tr-fn[The meaning of the names of the popevki, litsa and fity is given above, in Part~II: §~20 for the popevki, §~22 and Table~Two for the fity. New here are _kolybelka_, "little cradle" (note~18), and _perevyazki_, "ties, bandages" (note~47).]],
  [A zmiytsa: either of four degrees, by a lomka, or of three, without the lomka.],
  [A kryuk with a podchashie, by a lomka.],
  [A popevka of the 4th tone with the characteristic strela povodnaya, which is sometimes, without ground, replaced by other znamena, as will sometimes be met with further on.],
  [Mezenets's Commission did not lay down that the znamena of the thrice-bright region should have priznaki, but practice brought in priznaki for this region also. See, earlier, the zmiytsa of the 5th ode of the 3rd tone, at the word #ru[«всякъ»] ("every").],
  [A thrice-bright kryuk with a sorochya nozhka, for a whole note.],
  [The cinnabar mark _tikhaya_ shows that this is not a small polukulizma, but a simple statya with a podvertka, performed in two degrees.],
  [By a lomka.],
  [A closed statya in two degrees.],
  [The popevka of the 7th tone "ruza" is sometimes, without ground, replaced by other znamena.],
  [A middle kulizma.],
  [The popevka of the 1st tone "kolybelka" or "dolinka".],
  [The popevka "koleso".],
  [A polukulizma, by syncope.],
  [A dark strela, by a lomka upwards.],
  [#pg(129)The middle closed statya forms here, with the preceding znamena, the popevka "fotiza", or "povertka zakrytaya". Sometimes in such cases there is also a povertka beside the statya, which distinguishes this popevka more exactly from the ordinary chant of the middle closed statya.],
  [The popevka "derbitsa".],
  [A polukulizma, for a bright statya.],
  [A middle kulizma of the 3rd and 4th tone.],
  [By a lomka, in four degrees, or, without the lomka, in three.],
  [A slozhitya with a razseka, in two quarters.],
  [The popevka of the 5th tone "dolinka".],
  [A skachek from _glagol_ to _myslete_.],
  [The chant of the middle closed statya.],
  [A strela povodnaya with the mark _tikhaya_, for a quiet golubchik; this is met with very rarely.#tr-fn[The number~31 does not occur in the exercises; the sign it speaks of may be the one over the word #ru[«смерть»] on p.~107 of the print, which bears the number~13 there.]],
  [A middle kulizma of the 3rd tone.],
  [The popevka of the 2nd and 6th tone "merezha with a support".],
  [The popevka of the 2nd and 6th tone "khrabritsa".],
  [The final middle kulizma of the 2nd and 6th tone.],
  [Another form of the "merezha".],
  [The popevka "nakidka", used more often in the 8th tone.],
  [The popevka of the 8th tone "povorotka".],
  [A middle kulizma of the 8th tone.],
  [A kulizma skameynaya of the 1st and 4th tone, performed in a manner of its own after a slozhitya with a zapyataya.],
  [A kulizma of the 1st and 5th tone; it is set out plainly, in drobnoe znamya, at the words #ru[«храмъ Божества»] ("temple of the Godhead").],
  [The fita "kudryavaya".],
  [A litso, or kokiza, of the 2nd tone.],
  [The popevka "khrabritsa" with a pauk.],
  [A middle kulizma skameynaya of the 2nd and 6th tone.],
  [The fita "tresvetlaya".],
  [The popevka "perevyazki" or "svyazni".],
  [The popevka "skachek maly".],
  [The popevka "skachek sredny" of the 2nd, 6th and 8th tone.],
  [A strela povodnaya with the cinnabar mark _tikhaya_, for a strela svetlotikhaya.],
  [By a lomka upwards, with a zaderzhka.],
  [The fita of the 3rd tone "dvoechelnaya".],
  [The fita "mrachnaya".],
  [The fita "svetlaya" of the 4th tone.],
  [In two degrees upwards, with the accent on the first.],
  [The fita "pyatoglasnaya".],
  [A "merezha" with a large pauk.],
  [#pg(130)By a lomka from the mark _nash with a kryzh_ to _glagol_.],
  [The fita "zatvor", or otherwise "dvoechelnaya".],
  [The fita "tikhaya s perevodom".],
  [The fita "zilotnaya".],
  [The fita of the 6th tone "perevyazka".],
  [A podchashie, by a lomka.],
  [A strela mrachnokryzhevaya, by a lomka upwards from _glagol_ to _myslete_, and the zevok with a sorochya nozhka: to throw the voice up, in a quarter, to _pokoy_.],
  [The fita "svetlaya" of the 8th tone.],
  [The fita "mrachnaya" of the 8th tone.],
  [A slozhitya with a razseka: in two quarters.],
  [The fita "krasnaya".],
  [The fita of the 8th tone "vysokaya".],
  [The fita of the 1st tone "povodnaya".],
  [The fita "khobuva".],
  [The fita "krasnaya" of the 6th tone.],
  [The fita "kudryavaya".],
  [A litso of the 8th tone.],
  [The great ending, or final fita, of the 8th tone.],
  [The fita "obychnaya".],
  [The fita "zelnaya".],
  [A full chashka, in three degrees _downwards_.],
)
#for (i, t) in notes.enumerate() {
  set text(size: 9.6pt)
  set par(leading: .5em)
  block(width: 100%, above: .5em, below: .5em, grid(columns: (7.5mm, 1fr), align: (right, left), column-gutter: 2mm, box(height: .7em, align(bottom, note-no(str(i + 1)))), { set par(first-line-indent: 0pt); t }))
}
#v(6mm)
#align(center, pic("tail-130", 364))

// ---- the advertisement -----------------------------------------------------------------------------
#pagebreak()
#v(14mm)
#align(center, text(size: 13pt, tracking: .14em)[WORKS BY THE SAME AUTHOR:])
#v(4mm)
#let t(ru, en) = [#text(font: modern, weight: "bold", lang: "ru", ru) (#en)]
#let works = (
  [#t("Очеркъ исторіи православнаго церковнаго пѣнія въ Россіи")[_Outline of the History of Orthodox Church Singing in Russia_]. 2nd~ed., enlarged and corrected. 138+11~pp. 1896. Price~*1*~r.~*20*~k. By decision of the Holy Synod the work has been adopted as a textbook for the Vth and VIth classes of the ecclesiastical seminaries.],
  [#t("Церковное пѣніе, какъ предметъ преподаванія въ народной школѣ")[_Church Singing as a Subject of Teaching in the People's School_]. 2nd~ed. Price~*35*~k. The work has been approved by the Educational Committee as a very useful aid in the teaching of the methodics of church singing in the VIth class of the ecclesiastical seminaries.],
  [#t("Строгій стиль гармоніи")[_The Strict Style of Harmony_]. An attempt at an exposition of the strict and strictly ecclesiastical style of harmony. Moscow, 1897. Price~*2*~r.~*50*~k. The work has been approved by the Educational Committee as a textbook in the teaching of church singing in the ecclesiastical seminaries.],
  [#t("Блажени, яже избралъ")["Blessed are they whom Thou hast chosen"], of the Kievan chant, for choir, in score. In memory of the blessed end of the great Tsar-Peacemaker Alexander~III. Price~*25*~k.],
  [#t("Пѣніе на литургіи св. І. Златоустаго")[_Singing at the Liturgy of St~John Chrysostom_], of the Kievan chant, for choir, in score. Price~*1*~r.~*50*~k.],
  [#t("Причастны (8)")[_Communion Hymns_], #ru[«Херувимская»] (the Cherubic Hymn), #ru[«О Тебѣ радуется»] ("In thee rejoiceth"), #ru[«Се женихъ»] ("Behold, the Bridegroom") and #ru[«Егда славніи»] ("When the glorious disciples"), #ru[«Благообразный Іосифъ»] ("The noble Joseph"), #ru[«Егда снизшелъ еси»] ("When Thou didst descend"), #ru[«Мѵроносицамъ женамъ»] ("To the myrrh-bearing women"), for choir, in score. Price~*2*~r.~*50*~k.],
  [#t("Собраніе духовно-музыкальныхъ сочиненій и переложеній")[_Collection of Sacred Musical Compositions and Arrangements_] for choir, in score, containing: 4~Cherubic Hymns\; #ru[«Пріидите поклонимся»] ("Come, let us worship"), of the Kievan chant\; #ru[«Да исправится»] ("Let my prayer be set forth"), of the Greek chant\; #ru[«Нынѣ силы»] ("Now the powers of heaven"), of the Kievan chant\; #ru[«Тебе одѣющагося»] ("Thee, who clothest Thyself with light"), of the Znamenny chant\; #ru[«Пріидите ублажимъ»] ("Come, let us bless Joseph"), of the Bulgarian chant\; #ru[«Се женихъ»] and #ru[«Егда славніи»], of the Znamenny chant\; 8~sedalny of the Resurrection, of the Bulgarian chant\; #ru[«Свѣте тихій»] ("O gladsome Light"), of the Znamenny chant\; #ru[«Нынѣ отпущаеши»] ("Now lettest Thou depart"), of the common chant\; #ru[«Хвалите имя Господне»] ("Praise the name of the Lord"), of the common chant\; the Great Doxology, of the Znamenny chant\; #ru[«Хвалите Господа съ небесъ»] ("Praise the Lord from the heavens"), of the common chant\; #ru[«Видѣхомъ свѣтъ истинный»] ("We have seen the true Light"), of the Znamenny chant\; #ru[«Плотію уснувъ»] ("Having fallen asleep in the flesh"), of the Bulgarian chant\; #ru[«Отъ юности моея»] ("From my youth"), of the Greek chant\; #ru[«Кресту Твоему»] ("Before Thy Cross"), of the Greek chant\; #ru[«Елицы во Христа»] ("As many as have been baptized into Christ"), of the Znamenny chant\; #ru[«Воскресни Боже»] ("Arise, O God"), of the Znamenny chant\; #ru[«Вѣчная память»] ("Memory eternal"), of the Znamenny chant\; #ru[«Съ нами Богъ»] ("God is with us"), of the Znamenny chant\; #ru[«Архангельскій гласъ»] ("The voice of the archangel"), of the Znamenny chant\; #ru[«Помяни насъ, Господи»] ("Remember us, O Lord"), of the common chant\; #ru[«Покаянія отверзи»] ("Open to me the doors of repentance"), of the Znamenny chant: in all 36~numbers, in score, in one volume. Price~*3*~r.],
  [#t("Херувимская")[Cherubic Hymn] in E~major, for choir, in score. Price~*25*~k.],
  [#t("Херувимская")[Cherubic Hymn] in D~major, likewise. Price~*25*~k.],
  [#t("Херувимская")[Cherubic Hymn] in G~major, likewise. Price~*30*~k.],
  [#t("Милость мира")["A mercy of peace"] in F~major, likewise. Price~*25*~k.],
  [#t("Милость мира")["A mercy of peace"] in C~major, likewise. Price~*25*~k.],
  [#t("Милость мира")["A mercy of peace"] in C~major, likewise. Price~*30*~k.],
  [#t("Достойно")["It is meet"], likewise. Price~*20*~k.],
  [#t("Отче нашъ")["Our Father"], likewise. Price~*20*~k.],
  [#t("Херувимская")[Cherubic Hymn] (of the Simonov Monastery), likewise (in preparation for the press).],
  [#t("Антифоны 1-го гласа")[Antiphons of the 1st tone], of the Znamenny chant, likewise (in preparation for the press).],
  [#t("Всенощное бдѣніе древнихъ роспѣвовъ")[_The All-Night Vigil, of the Ancient Chants_], likewise. Price~*5*~r.],
  [#t("Плотію уснувъ")["Having fallen asleep in the flesh"] (the melody from a manuscript of 1700), likewise (in preparation for the press).],
  [#t("Пѣніе при архіерейскомъ служеніи")[_Singing at the Service of a Bishop_]: #ru[«Да возрадуется»] ("Let thy soul rejoice"), #ru[«Тонъ деспотинъ»] ("Ton despotin"), #ru[«Исъ полла эти деспота»] ("Eis polla eti, despota"\; trio and choir), #ru[«Святый Боже»] ("Holy God"), #ru[«Тонъ деспотинъ»] (trio and choir), for mixed choir, in score (in preparation for the press).],
  [#t("Осмогласіе знаменнаго роспѣва")[_The Eight Tones of the Znamenny Chant_]. An attempt at a guide to the study of the eight tones of the Znamenny chant by the popevki of the tones. Moscow, 1899. The work has been approved by the Educational Committee for the ecclesiastical seminaries and awarded the prize of the Most Reverend Metropolitan Makary.#tr-fn[An English translation of the first and the last of these works, _Outline of the History_ (from the 1st~edition, 1893) and _The Eight Tones_, stands beside this one.]],
)
#for (i, w) in works.enumerate() {
  set text(size: 9.2pt)
  set par(leading: .5em)
  block(width: 100%, above: .7em, below: .7em, grid(columns: (7mm, 1fr), align: (right, left), column-gutter: 2mm, text(font: modern, weight: "bold")[#(i + 1).], { set par(first-line-indent: 0pt); w }))
}
#v(3mm)
#align(center, text(font: modern, weight: "bold", size: 9.2pt)[Booksellers have a discount, by agreement, of from 20% to 25%.\ Those who order from the author pay no postage.])
#v(3mm)
#align(center, text(size: 11.5pt)[#text(tracking: .2em)[Address]: Moscow, the church of St~Basil of Caesarea, to the priest _Vasily Mikhailovich Metallov_, or: to the teacher of the Synodal School of Church Singing _V.~M.~M._])
#v(10mm)
#align(center, pic("tail-adv", 360))
