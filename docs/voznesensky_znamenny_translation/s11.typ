#import "common.typ": *

#let l(t) = it[#t.]
// verses divided into half-verses: the original on the left, the English beside it;
// every second half-verse is indented, as in the print
#let hv(title, ..rows) = block(width: 100%, above: 10pt, below: 10pt, breakable: false, {
  set par(first-line-indent: 0pt, justify: false)
  align(center, title)
  v(4pt)
  set text(size: small-size + 0.6pt, hyphenate: false)
  let cells = ()
  for (i, r) in rows.pos().enumerate() {
    let ind = if calc.odd(i) { 4mm } else { 0mm }
    cells.push(pad(left: ind, text(lang: "ru", r.at(0))))
    cells.push(pad(left: ind, text(fill: luma(75), r.at(1))))
  }
  align(center, grid(align: left, columns: (auto, auto), column-gutter: 5mm, row-gutter: 5.6pt, ..cells))
})

#sect("11")[The agreement of the movement of the melody with the text of the hymns, and the verbal rhythm of the church melodies.]

The napevy of Znamenny chant make up a speech in tones for the expression of thought and feeling. As the details of the intonation of the voice that accompanies speech cannot be caught, so the agreement of this or that melodic movement with the text of the hymns cannot be caught exactly. But for the intonation of speech there exist certain general #pg(175)rules; and to like rules is subject also the movement of the melody of Znamenny chant in its relation to the text of the hymns and to its parts. Some of these rules concern the general character of the hymns, others the melodic expression of separate words and phrases, and others the measure of the melody, or the musical _rhythm_ proper. These rules are the following:

1)~First of all the melody of Znamenny chant is adapted to the _general character_ expressed by the text of a certain group of hymns, such as the hymns that are solemn and festal, penitential, funeral, and so on. Thus there differ sharply in their melodic character the joyfully solemn napevy of the Paschal canon (tone~I) and the sorrowful motifs of the irmoi of Great Thursday and Great Saturday (tone~VI). In general, in Znamenny chant the melodies of tone~VI belong to the sorrowful hymns, and the second ode of the canons of all the eight tones to the penitential ones. Further, all the hymns that go beyond the range of the usual ones, such as the dogmatika theotokia, the festal irmoi and even the Sunday prokeimena, are set more artfully and have a solemn character. This rule relates also to every kind of hymns found outside the system of the church eight tones.

2)~The melody is adapted to the _notions_ expressed by separate words. In Znamenny chant there are no showy and passionate movements of the melody, no thunderous sounds, no dyings-away of the voice and like devices of expressiveness, even though the notions of the words of the text should call the singer to them. There is in it only the general prayerful expression and the natural strengthening or weakening of the voices, which is called forth by the height, the drawn-out length and the succession of the sounds of the melody. But the very rising or falling of the sounds and the character of the melodic movement, in connection with the words of the text that are sung, are capable of expressing different thoughts and feelings. "The church melody," as Fr.~Archpriest Razumovsky remarks, "with all its simplicity, can #pg(176)preserve in itself even a certain elegance, when the flow of its sounds expresses fairly closely the thoughts and the words of the sacred hymn";#orig-fn[Церковная мелодія, … при всей простотѣ своей, можетъ сохранить въ себѣ даже нѣкоторое изящество, когда теченіе звуковъ ея довольно близко выражаетъ мысли и слова священнаго пѣснопѣнія] and the more clearly it expresses them, the more exalted it is in the Church's sense.#n[#it[Church Singing in Russia], p.~105; #it[Theory and Practice of Church Singing], p.~20.] In some motifs we hear an exclamation, in others the consciousness of a sinful state and an entreaty for mercy, in others a calmly narrative character. Some of them have the character of a question ("who hath seen, who hath heard", #ru[„кто видѣ, кто слыша“]), others of exhortation and instruction ("be not deceived, O Jews", #ru[„не прельщайтеся, іудее“]),#n[The sticheron of tone~V #ru[„Иже отъ кустодіи“] ["They of the watch"].] others recall the gradual going up by the steps of the temple and the height of heaven (see the antiphons of degrees), others point to the weight and the decisiveness of an action ("he clave the Red Sea", #ru[„чермное пресѣче“]).#n[The irmoi to the Cross, tone~VIII, ode~1.] In the irmos of the second tone #ru[„_шествуетъ морскую_“] ["Israel passeth through the sea"], over the words #ru[„_чермный же понтъ, водостланенъ гробъ_“] ["but the Red deep, a grave spread with waters"], there is heard the movement of a wave of the sea, and over the words #ru[„_десницы Владычни_“] ["of the Master's right hand"] there is heard the might that tames the _billowing storm_, when it has fulfilled its appointed task.#n[#it[Theory and Practice of Church Singing], p.~20.] In the words #ru[„_вострубите_ и _возопійте_“] ["sound the trumpet and cry aloud"] (the stichera of tone~I) there is heard the sound of a trumpet, and it is of course for this reason that these melodic phrases also depart from the exact form of the melodic line to which they belong by their construction.

3)~The ancient melodies of our _great_ church chants (except perhaps the Bulgarian chant) have not the _square rhythm_ and the uniformly regular measures _of the bar_ which are now accepted in European music. They have an _unsymmetrical_ or _mixed rhythm_, which consists in a combination of the most diverse _metres_, beginning with a metre of 2, 3 and 4 quarters, up to _triplets, quintuplets_ and so on. But the chief foundation of the unsymmetrical church rhythm lies not in a musical #pg(177)artfulness in the combination of diverse measures, as it was in the ancient Hellenic versification, but in the very construction of the speech of the sacred hymns and in the thought and feeling expressed by it. In conformity with the make-up of the speech and the thought the melody has greater and lesser _divisions_ into parts, _strong_ and _weak_ accents, _imperfect_ and _perfect_ pauses and endings, and it is this that makes up its _rhythm_. Therefore the unsymmetrical church rhythm, in distinction from the musical rhythm, is called _verbal_.#n[#ru[„О _свободномъ_ или _несимметричномъ_ ритмѣ“] [#it[On Free or Unsymmetrical Rhythm]], a work by A.~F.~Lvov, St~Petersburg 1858.] "Into the make-up of the verbal _rhythm_, besides the _marks of punctuation_ and the _prosodic_ accents of the words, there enter also the _rules of pronunciation_ (pronuntiatio)",#orig-fn[Въ составъ словеснаго _ритма_, кромѣ _знаковъ препинанія_ и _просодическихъ_ удареній словъ, входятъ также _правила произношенія_ (pronuntiatio)]#super[,]#n[#it[Theory and Practice of Church Singing] by Fr.~Archpriest Razumovsky, p.~19.] and in the Greek original text also the verse measure of the hymns.#n[The unsymmetrical rhythm of the Greek text is clear from a comparison of the _podobny_ with their patterns, or _samopodobny_. In the one and the other the _number of lines_, the _number of syllables_ and the places of the accents of the syllables are the same (for an example see #it[Theory and Practice of Church Singing], p.~17). The Slavonic translation has naturally not kept the number of the syllables and the places of the accents of the Greek text, and therefore preserves the character of the verbal rhythm only approximately (see the same place).]

The melody of Znamenny chant is adapted:

a)~to the _syllables_ of the text that is sung: over each _syllable_ of a word of the text there must be not less than two quarters of a whole note. Exceptions are rare.

b)~To the _accents of the words._ The height and the drawn-out length of the sounds answer to the accents of the words of the text written beneath the melody; and here to the accented syllables belong notes that are more drawn out and stand chiefly on comparatively higher degrees of the melodic movement, and to the unaccented syllables shorter notes on comparatively lower degrees of the scale of notes. Over the accented syllables there are usually met with: a whole note and more, in a simple or a divided form, a half or white note, and so on; and over #pg(178)the unaccented syllables only half notes, and these usually in a divided form. Exceptions are rare. The prosodic accents, in conformity with the thought of the sentence, are either _strong_ or _weak_ accents, which is clearly heard in the pronouncing of the speech too. This significance of theirs in the speech is carried over to the melody also. "The _strong_ prosodic accents," as Fr.~Archpriest Razumovsky remarks, "almost always coincide with the dominant sound of the church tone."#orig-fn[_Сильныя_ просодическія ударенія, … почти всегда совпадаютъ съ господствующимъ звукомъ церковнаго гласа]#super[,]#n[#it[Theory and Practice of Church Singing], p.~16.]#super[,]#tr-fn[Under the notes: "whom we glorify as equal to the Father and to men"; "having of old turned the wave into dry land".]

#staff("p178-1", 2471, gap: 12pt)
#staff("p178-2", 2467)
#mend

c)~The melody of Znamenny chant is adapted _to the short_, syntactically connected _turns of speech_, such as the principal and the secondary members of sentences, or separate short sentences: principal, subordinate, abridged, parenthetic, and so on. Each of these turns of speech has over it a definite melody, easily separable from the others, in a more or less finished form. According to the difference of the _logical_ and the _grammatical_ members of the sentence the melody is divided into greater and lesser divisions or parts. To the logical members of the sentence, as to the short sentences too, there answer divisions of the melody named musical or melodic _lines_, and to the grammatical members their parts or _limbs_, so that not only each connected turn of speech, but each separate member of the sentence and each expression of the text has over it a movement of the melody that is definitely and clearly distinguished, in the notation by the eye, and in the singing by the ear. Let us give examples, marking the #pg(179)ends of the melodic lines with a vertical stroke, and their limbs with a curved one.#tr-fn["Our evening prayers accept, O holy Lord"; "Christ is born, give glory; Christ from the heavens, go ye to meet Him"; "To them of the desert there is an unceasing divine desire".]

#staff("p179-1", 2473, gap: 12pt)
#staff("p179-2", 2473)
#staff("p179-3", 2473)
#staff("p179-4", 2473)
#staff("p179-5", 2474)
#mend

d)~In the text of the hymns the parts of speech are combined into sentences, simple, extended or complex; and the sentences enter among themselves into relations of _co-ordination_ or _subordination_ and form _periods_. All these parts of connected speech are separated from one another by greater or lesser pauses, which are marked in writing by the different marks of punctuation, and in reading by certain shades of the intonation of the voice. In conformity with this the melodic lines too are combined into greater and lesser groups, whose make-up and succession are as diverse as the make-up and succession of connected speech, but which have a clearly distinguishable beginning and end. To the greater marks of punctuation in the text (the full stop, the question mark, the colon) there answer in the melody greater #pg(180)pauses, or _middle perfect endings_, marked by a lowering of its final sounds. In the middle of a hymn the _great_ and the _lesser kulizmy_, and rarely a _final_ line, serve to mark the greater pauses or the ends of the melodic periods; and for the ending of the whole hymn there are in each tone special _final_ lines, which are not rarely replaced also by _kulizmy_. After each greater pause the melody begins as if anew, with _opening_ lines, or else with middle lines that have an ascending movement, or in general with a relatively high end. To the lesser marks of punctuation answer lesser pauses in the melody, or _middle imperfect endings_, which follow after each separate melodic line, or after a certain combination of them, when the lines combined are inseparable by their musical construction or by the text. To say it briefly: the text is distributed for singing by melodic lines and groups of lines in the same way as it is distributed in the liturgical reading of the Gospel and the Epistle (see §~1).

4)~In Great Znamenny chant the groups of lines, or melodic periods, are different in the number of the lines contained in them, in their melodic content and in their succession. Most often there are met with _simple_ periods of two lines, which consist of an _antecedent_ limb (the _rise_) and a _consequent_ one (the _fall_). It is the biblical, psalmodic make-up of the text itself that leads to the composing of precisely such periods. But there are also periods that consist of one (unbroken) line, or of three lines (two _rises_ and one _fall_)\; there are _complex_ periods, which consist of two pairs of melodic lines, of five lines, and so on. — The _combination_ of melodic lines into periods likewise takes place in diverse ways, and either on the ground of the musical connection of the lines, or else on the ground of the verbal make-up #pg(181)of the text. In general there are distinguished in Great Znamenny chant the following ways of combining the melodic lines:

a)~The _compounding_ of several lines (usually two) into one that is indivisible both in the melody and in the text. The compound lines consist, like compound words, of a joining of two or several _bodies_, of which the last is full and is the chief one, while the first usually appear in a form that is not full and not finished. The lines that are not full, and have entered into a compound with others that are full, we have referred to the _great line zapevy_\; but these zapevy, with the bodies with which they enter into a compound, not rarely form a _paired combination_, that is, a whole period, in which they have the significance of the _antecedent_ limb, and the full body that follows them the significance of the _consequent_ limb. By this, among other things, is explained the circumstance that _kulizmy_ with their zapevy are sometimes met with at the beginning of hymns, which by their technical construction ought not to be.#n[Another reason for it is their significance as a zapev. See for example the sticheron of tone~V #ru[„Храмъ и дверь еси“] ["Thou art the temple and the door"], and others.]

Examples of a period of one line:#tr-fn["She who gave birth without the trial of corruption"; "evening worship".]

#staff("p181-1", 2484, gap: 12pt, heads: ((246, [Zapev.]), (1603, [Body.])))
#staff("p181-2", 2488)
#mend

Apart from the other melodic periods, as single lines, there are usually met with an opening line that is a _zapev_, and a _concluding_ one. But these cases are not frequent. Still more rarely there are met with _inserted_ lines.

#pg(182)b)~The _paired_ combination of an _antecedent_ and a _consequent_ (a _rise_ and a _fall_), which forms periods of two lines. In the paired combinations the first line has either an ascending melody, or in general a relatively high ending; and the second a descending melody, with an ending on a lower degree than the first. The _antecedent_ is an _opening_ line, or a _middle_ one with an ending that points to a continuation of the melody and the text; and the _consequent_ is a _middle_ line with a descending melody, or a _kulizma_, or a _final_ line, when the thought and the speech come to an end.#n[Clear examples of periods of two lines can be seen in the theotokia of tones I, VII and VIII; but in the theotokion of tone~V the words #ru[„Въ чермнѣмъ мори“] ["In the Red Sea"] make up the _pochin_ of the melody. The _rise_ usually ends on the _dominant_ sound of the tone.] Lines are combined into pairs either a)~on the ground of a close musical connection with one another, by which the one is not used without the other, or else b)~on the ground also of the _biblical parallelism_ of the members of the text. The biblical parallelism is noticeable in all the church hymns, but is especially proper to the irmoi, which were composed, as is known, after the pattern of the Old Testament hymns. Examples:#tr-fn["We bring Thee the voice of the thief"; "give not over Thy servant, O Saviour"; "beyond thought and beyond telling"; "twofold in nature, but not in hypostasis".]

#staff("p182-1", 2477, gap: 12pt, heads: ((109, l[a]), (671, [Rise.]), (1850, [Fall.])))
#staff("p182-2", 2477, heads: ((113, l[a]),))
#staff("p182-3", 2477, heads: ((119, l[b]),))
#staff("p183-1", 2490, at-start: 183, heads: ((119, l[b]),))
#staff("p183-2", 2473)
#mend

Here must be referred also the doubling of one and the same line over members of the sentence that are of equal force, and over identical turns of speech. Subject to doubling are chiefly the _opening_ and the _dominant_ lines of the tone.#tr-fn["The mountain not cut, the rod that budded".]

#staff("p183-3", 2471, gap: 12pt)
#mend

c)~Melodic periods of three lines have two lines for the _rise_ (a) and one for the _fall_ (b). Examples:#tr-fn["They of the watch were taught by the lawless".]

#staff("p183-4", 2469, gap: 12pt, heads: ((103, l[a]), (1801, l[a])))
#staff("p183-5", 2471, heads: ((1462, l[b]),))
#mend

There are met with paired combinations of identical lines too, concluded by a third line of the same or of another construction:#tr-fn["And let us bring the 'Rejoice' to her who alone gave birth to the First Author of all"; "in whom all things live and move".]

#staff("p183-6", 2469, gap: 12pt, heads: ((113, l[a]), (1813, l[a])))
#staff("p183-7", 2467, heads: ((1553, [#l[a] variant.]),))
#staff("p184-1", 2475, at-start: 184)
#staff("p184-2", 2473, heads: ((188, l[a]), (1600, l[a])))
#staff("p184-3", 2471, heads: ((189, l[b]),))
#mend

d)~But there are complex periods too, of four, five and six melodic lines; and here there is sometimes met with a twice-paired repetition of one and the same line in a literal or a varied form. The latter we see, for example, in the 7th ode of the irmoi of tone~IV for the 8th Sunday (column~115), in the words #ru[„утѣшителева же | свѣтоносная благодать | почествуетъ | еже вопити: | Троице единая“] ["but the Comforter's | light-bearing grace | moveth to reverence, | to cry aloud: | O only Trinity"]\;#tr-fn[An irmos of Pentecost, the eighth Sunday counted from Pascha.] and also in the sticheron of tone~V #ru[„Начальника спасенія...“] ["The Author of salvation"].

e)~In general, into whatever periods the melody of the church songs may be divided, their text itself has such a make-up that it is easily divided for singing into _verses_ and _half-verses_, whether they are written in verse or in prose in the Greek original. In this way are divided not only the psalms and hymns, the stichera, troparia, kontakia and irmoi, but also the hymns outside the eight tones and the prayers, not excluding the prayer #ru[„Отче нашъ“] ["Our Father"]. Examples:

#hv([_A sticheron of the 1st tone:_#n[Each _half-verse_ we set apart here as a separate line. A _verse_ consists of two half-verses.]],
  ([Вечернія наша молитвы], [Our evening prayers]),
  ([Пріими Святый Господи,], [Accept, O holy Lord,]),
  ([#pg(185)И~подаждь намъ], [And grant unto us]),
  ([Оставленіе грѣховъ,], [Remission of sins,]),
  ([Яко единъ еси явлей], [For Thou alone hast shown]),
  ([Въ мірѣ воскресеніе.], [In the world the resurrection.]),
)

#hv([_The Cherubic Hymn:_],
  ([Иже херувимы], [We who the cherubim]),
  ([Тайно образующе], [Mystically represent,]),
  ([И животворящей Троицѣ], [And to the life-creating Trinity]),
  ([Трисвятую пѣснь припѣвающе], [Sing the thrice-holy hymn,]),
  ([Всякое нынѣ житейское], [Let us now every earthly]),
  ([Отложимъ попеченіе...], [Care lay aside...]),
)

#hv([_The Lord's Prayer:_],
  ([Отче нашъ,], [Our Father,]),
  ([Иже еси на небесѣхъ!], [Who art in the heavens!]),
  ([Да святится имя твое,], [Hallowed be Thy name,]),
  ([Да пріидетъ царствіе твое,], [Thy kingdom come,]),
  ([Да будетъ воля твоя], [Thy will be done]),
  ([Яко на небеси и на земли,], [On earth as in heaven,]),
  ([Хлѣбъ нашъ насущный], [Our daily bread]),
  ([Даждь намъ днесь~— и~т.~д.], [Give us this day — and so on.]),
)

Each such half-verse is set apart in Great Znamenny chant as a separate melodic line.

Into the notion of the rhythm of the church hymns, besides the division of the text and the melody into lines and periods, there enter also the very _pronunciation of the words_ by the singers and their _production of the sounds_ of the melody, in so far as the one and the other further the clearness of the thought and the reverent expressiveness of the feeling. The due pronunciation of the syllables and words of the text, and equally a skilful production of the sounds, pour a soul into the very performance of the hymns, and show themselves in an influence, not to be caught by any description, on the inspiring and the directing of the feeling of the hearers. The one and the other depend of course on the talent of the singer and on the singer's erudition in singing, but in a certain measure are attained simply by a serious attitude #pg(186)to the performance of the singing and by a pious disposition of the soul, properties which can replace with abundance every kind of artfulness in this respect. The pronunciation of the words, by ancient church tradition, must be distinctly audible to those present in the temple, and intelligently divided, in conformity with the division of the thought and the speech of the text. The singing of the Corinthian Christians, unintelligible in its text, once gave the Apostle Paul the occasion for his instruction to sing with the _spirit_, and together with it with the _understanding_ also (1~Cor. 14, 16 [15]). By canon~75 of the Council in Trullo, according to the interpretation of Zonaras, there is forbidden "everything not in keeping with the holiness of the church, such as for example _broken_ singing and a _scarcely_ intelligible droning" #orig[все несообразное съ святостію церкви, каково наприм. _изломанное_ пѣніе и _едва_ внятное гудѣніе].#n[#it[A Survey of the Hymnographers] by the Right Rev.~Filaret of Chernigov, St~Petersburg 1860, pp.~317–318.] Not in keeping with the holiness of the church is also the pronouncing of the words _in a lofty tone_ (#ru[_свысока_]), or else with a _nasal_ timbre, as an unnatural pronunciation, begotten by foppishness and passing fashion. We do not know exactly the ancient pronunciation of the words in the performance of _stolpovoe_ singing, but from the make-up of its melodies we see that the distinctness and the division of the thought and the speech made up its essential property; and the instructions of the teachers (#ru[дидаскаловъ]) on the pronouncing of the words, which are printed with the psalters, and the _divided speech_ (_khomonia_) which prevailed especially in the first half of the 17th century, bear witness that the pronunciation of the words in singing was then exclusively _churchly_, wholly apart not only from the jargon of fashion, but also from the _true-speech_ pronunciation of the liturgical books for reading. Even the _nasal_ pronunciation of certain letters in singing, which agrees perfectly with the same pronunciation among the Greeks, was as it seems not so much a borrowing from foreign fashion as a remnant of the Old Slavonic pronunciation of the speech, which abounded in _yusy_.#tr-fn[The _yusy_ (#ru[ѫ, ѧ]) are the letters for the nasal vowels of Old Church Slavonic.]

But in the Greek church singing, and then in part in our _stolpovoe_ too, attention was paid also to #pg(187)the very _production of the sounds_ in singing, which imparted to the melodies special shades of expressiveness. The ways of producing the sounds were marked in the kryuk notation itself by special signs, although their rhythmic significance, for want of living patterns of the singing, cannot now be duly made clear for us.#n[Cf.~#it[Orthodox Review], March 1890, #it[Means for the Improvement of Church Singing] by V.~F.~Komarov, from p.~20.] Only the names of certain signs and their interpretations give us to understand that, besides the _shades of expression_ known in present-day European music (forte, piano, dolce and so on), there were known to the ancients also other peculiarities of an artistic production of the sounds, which cannot be expressed by the present linear notation. Thus in Greek singing there exist to this day special signs (_hypostases_, or _achrona_)#tr-fn[Greek #text(lang: "el")[ὑποστάσεις], "supports", and #text(lang: "el")[ἄχρονα], "without time": signs of expression which add no length of their own to the notes.] to express the shades of a singing not only _loud_ or _soft, firm_ or _gentle, joined_ or _detached_, but also of a singing _even, wavering, trembling, nasal, guttural_ and the like.#n[Bourgault-Ducoudray, #it[Études sur la musique ecclésiastique grecque], Paris 1877.]

These ways of the refined artistic expressiveness of Helleno-Byzantine singing could not be kept in full force in our _stolpovoe_ singing, but in it too one cannot fail to see hints of a like production of the sounds by the singers. To it point both the abundance of _stolpovye znamena_ that seemingly have one and the same meaning, and certain expressions of their interpreters, for example _to swing with the voice, to bark out of the throat, having held it to shake it, to bend it out, to yield with the voice, to begin brightly and with dignity_ (#ru[_качнути гласомъ, гарктуть \[гаркнуть\] изъ гортани, подержавъ тряхнути, выгнути, поотдати гласомъ, начати свѣтло_ и _сановито_]),#n[On the _paraklit_ at the beginning of a verse and a line: a manuscript of the Rumyantsev Museum, No.~991. On the _kryuk_ in comparison with the _stopitsa_, and on the _golubchik_: #it[Church Singing] by Razumovsky, p.~149.] and so on.
