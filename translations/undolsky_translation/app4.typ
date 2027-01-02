#import "common.typ": *
#app-head("IV", [Alphabet], [of the old terms of notation.])
#rem[\[The names of signs, popevki and fity. Each is given in the spelling of the print, with the everyday meaning of the word beside it; a name that is only a name is transliterated, in italics. A question mark marks a guess. _Kryuk, kulizma, derbitsa, khamila, slozhitya, statya, strela, kryzh, podchashie_ and _fita_ are kept as terms; _khamila_ stands for #ru[хамила] and #ru[хамило], and _zelo_ is the letter #ru[ѕ]. #ru[Ометный] and its like, from a word for throwing, have no certain sense here and are transliterated.\]]
#v(2mm)
#names("alphabet.txt", 108mm)
#end-rule(w: 15mm)

_Remark._ It cost us no small labour and patience to compile this Alphabet of the old terms of notation. We looked through dozens of notated books, and to make it as complete as possible we entered in it also similar (perhaps identical) names of one and the same sign. From it can best be seen the relation of our singing to the Greek. Some terms, as for example _Apostrof_, _Evkhitno_, _Koloeleos_ and others, are plainly Greek; others, as for example _Zavertka_, _Kichigi_, _Kachalki_, _Merezha_, _Tryaska zastennaya_, sound Russian. Perhaps our philologists, having examined and explained many of the terms and combinations of words, will enter them in the lexicons, and so give them the right of citizenship in our rich language, like the terms of the other arts and sciences. With this aim are published also the religious interpretations of these terms,#tr-fn[In the essay, p.~#pr(6) and the pages after it.] similar in their composition to the so-called _Prayers with interpretation_ and _Azbukas with interpretation_ (#ru[_толковыя Молитвы_ и _Азбуки_]) (Dobrovsky, _Cyril and Methodius_, translated by M.~P.~Pogodin, pp.~109 and 151, and the _Description of the Rumyantsev Museum_, p.~39), in the headings of which stand the names now of _Cyril_, now of _Constantine_, the philosophers. We have already said (preface to the _Table of Contents of Books_ of Silvester Medvedev, note~24), and now say again, that it was not in the latest times that they were hallowed with these names (P.~M.~Stroev's _Index of Materials_, §~1), and we refer for this #pg(46)to parchment copies. In one of them (Synodal library, No.~262/164), containing homilies on certain readings of the Gospel, that is, selected sermons from John Chrysostom, Cyril of Alexandria, Isidore of Pelusium and others, before the prayer mentioned (in the preface to the _Table of Contents of Books_) there stands: "A prologue on Christ, measured, from the account of the holy Gospel, made by _Constantine_, by whom was made also the translation of the same account of the Gospel."#orig-fn[Прологъ о Хрістѣ умѣренъ съ сказанія св. Евангелія, сътворенъ _Константиномъ_, имъ же и преложеніе бысть того же сказанія Евангельскаго.] To him must belong also all the prefaces and epilogues of the sermons, and perhaps whole sermons too, which are fairly similar to the sermons of _Clement_, bishop of _Slovensk_ (#ru[_Словѣньска_]).#tr-fn[Constantine, later bishop of Preslav, and St~Clement of Ohrid, both disciples of SS.~Cyril and Methodius.]

But of this in its own place. Here we have mentioned the works of Bishop Constantine in confirmation of this, that the interpretations of the names of the notes too must not be held a late work only because they are not yet known in ancient copies. That they are not translated is seen from this, that to the initial word of each term there everywhere correspond initial words of the explanation that are alike, for example, _Polkulizmy_: fasting and weeping for sins … (#ru[_Полкулизмы_ — постъ и плачь о грѣсѣхъ]); _Stopitsa_: humility of mind … (#ru[_Стопица_ — смиренномудріе]); _Statya_: fleeing from shameful and idle speech … (#ru[_Статья_ — срамословія и суесловія отбѣганіе]); _Vozdernutaya_: magnanimity … (#ru[_Воздернутая_ — великодушіе]); even _Fita_ means philosophy (#ru[_Ѳита_ … Философію]). In translating from the Greek it would have been quite impossible to keep the order of the letters everywhere. — For the supply of materials for the Alphabet of the terms of notation I am indebted to the Associate (#ru[Соревнователь]) of the Society T.~F.~Bolshakov. It is a great pity that we did not have at hand the work of Gerbert, _De cantu et musica sacra_.

#v(8mm)
#block(breakable: false, width: 100%, {
  set par(first-line-indent: 0pt, spacing: 6pt)
  align(right, pad(right: 14mm, text(size: 11.4pt, style: "italic")[V. Undolsky.]))
  v(2mm)
  pad(left: 6mm, box(align(center)[Moscow. \ 26 May \ 1846.]))
})
#end-rule()

#let plate(file, note) = {
  pagebreak(weak: true)
  nohead
  set par(first-line-indent: 0pt, justify: false)
  place(top + center, dy: -14mm, image(file, width: 104mm))
  place(bottom + center, dy: 8mm, block(width: 100%, { set text(size: 8.8pt); set par(leading: lead(8.8pt, 10.6pt)); align(center, note) }))
}
#plate("img/plate1.png")[#ru[„Изъ харатейнаго Кондакаря Лаврской библіот. № 19“] \ From the parchment Kondakar of the Lavra library, No. 19 \ \[The end of a hymn, and then 24~July, SS.~Boris and Gleb: the kontakion in Tone~3 (#ru[„Въсия дьньсь“]\; its text is on p.~#pr(2)), to the model "The Virgin today" (#ru[„Дѣва дньсь“]). Each vowel is written as many times as it is sung.\]]
#plate("img/plate2.png")[#ru[„Изъ харатейнаго Кондакаря Лаврской библіот. № 19“] \ From the parchment Kondakar of the Lavra library, No. 19 \ \[1~August, the holy Maccabees and the all-merciful Saviour: a kontakion in Tone~1.\]]
