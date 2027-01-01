#import "common.typ": *

#nohead
#[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
  #set text(hyphenate: false)
  #set align(center)
  #v(26mm)
  #scale(x: 62%, reflow: true, text(size: 31pt, weight: "bold", tracking: 0.12em)[HISTORY])
  #v(11mm)
  #narrow(0.47, text(size: 25pt, tracking: 0.03em)[OF THE LITURGICAL HYMNS OF THE ORTHODOX,])
  #v(10mm)
  // the fat letters of the print have a shadow
  #{
    let t(f, s) = text(size: 15pt, weight: "bold", tracking: 0.05em, fill: f, stroke: s)[CATHOLIC EASTERN CHURCH.]
    box({ place(top + left, dx: 0.75pt, dy: 0.75pt, t(white, 0.9pt + black)); place(top + left, dx: 0.4pt, dy: 0.4pt, t(white, none)); t(black, 0.5pt + black) })
  }
  #v(11mm)
  #text(font: script, size: 17pt, tracking: 0.03em)[Compiled by Archpriest N.~I.~Florinsky.]
  #v(1fr)
  #text(size: 9pt, style: "italic")[Translated from the Russian]
]
#pagebreak()

// the epigraphs stand on one page in the print; here the English faces them
#nohead
#[
  #v(-4mm)
  #align(center, image("img/cross.png", width: 24mm))
  #v(7mm)
  #set par(spacing: 9pt)
  #ru[_Пойте Богу нашему, пойте: пойте Цареви нашему, пойте. Яко Царь всея земли Богъ, пойте разумно_ (Псал. 46. 7 и 8 ст.) _Воспойте Господеви пѣснь нову, хваленіе Его въ церкви преподобныхъ._ (Псал. 149. 1 ст.) _Благо есть исповѣдатися Господеви, и пѣти Имени Твоему, Вышній: возвѣщати заутра милость Твою, и истину Твою на всяку нощь._ (Псал. 91. 2 и 3 ст.)]

  #ru[_Слово Хрістово да вселяется въ васъ богатно, во всякой премудрости учаще и вразумляюще себе самѣхъ, во псалмѣхъ и пѣніихъ и пѣснехъ духовныхъ, во благодати поюще въ сердцахъ вашихъ Господеви._ (Колосс. III. 16).]

  #ru[«Всѣ сіи книги (тріоди, минеи и проч.) содержатъ здравое и истинное Богословіе, и состоятъ изъ пѣсней, или выбранныхъ изъ Свящ. Писанія, или составленныхъ по внушенію Духа, такъ что въ нашихъ пѣснопѣніяхъ только слова другія, нежели въ Писаніи: а собственно мы поемъ то же, что въ Писаніи, только другими словами»]

  #align(right, block(width: 74mm, { set align(left); set text(size: small-size); set par(leading: lead(small-size, small-pitch), first-line-indent: 0pt); ru[(Изъ Посланія Патріарховъ Восточно-Каѳолическія церкви о православной вѣрѣ.)] }))
]
#pagebreak()

#nohead
#[
  #v(35mm)
  #set par(spacing: 9pt)
  Sing to our God, sing: sing to our King, sing. For God is King of all the earth, sing with understanding (Ps.~46:7–8).#tr-fn[The psalms are numbered here, as in the print, after the Slavonic Bible (and the Septuagint): most of them are one higher in the Hebrew and in most English Bibles.] Sing to the Lord a new song, His praise is in the church of the saints (Ps.~149:1). It is good to give thanks to the Lord, and to sing to Thy name, O Most High: to proclaim in the morning Thy mercy, and Thy truth every night (Ps.~91:2–3).

  Let the word of Christ dwell in you richly, in all wisdom teaching and admonishing one another, in psalms and hymns and spiritual songs, singing in grace in your hearts to the Lord (Col.~3:16).

  "All these books (the Triodia, the Menaia and the rest) contain a sound and true theology, and consist of songs either chosen from Holy Scripture or composed by the inspiration of the Spirit, so that in our hymns only the words are other than in Scripture: but in substance we sing the same as is in Scripture, only in other words."

  #align(right, block(width: 74mm, { set align(left); set text(size: small-size); set par(leading: lead(small-size, small-pitch), first-line-indent: 0pt); [(From the _Epistle of the Patriarchs of the Eastern Catholic Church on the Orthodox Faith_.)#tr-fn[The confession of Patriarch Dositheus of Jerusalem (1672), sent by the Eastern patriarchs to the Russian Synod in 1723.]] }))
]
#pagebreak()

#nohead
#[
  #set text(size: 9.1pt)
  #set par(leading: lead(9.1pt, 10.9pt), spacing: lead(9.1pt, 10.9pt))
  #place(hide(heading(level: 1, outlined: true)[Note on this translation]))
  #v(-12mm)
  #align(center, text(weight: "bold", size: 11pt)[Note on this translation])
  #v(2mm)
  This book goes through the hymns of the Orthodox Church in the order in which they came into being, from the hymn that the Lord sang with His disciples after the Last Supper to the songs of St~Gregory the Sinaite in the 14th century. It is a book about words, not about chant: who made the stichera, kontakia and canons that are still sung, in what troubles of the Church they were made, and what they teach. Fr.~Nikolai Florinsky writes for believers who know the services, and lets the hymns speak at length. The translation follows the second edition (Kiev 1881).

  _Its age._ The lives of the hymnographers are told as the Chetii-Minei and the Church histories of the time told them, and many hymns are ascribed here with more certainty than is possible now. Notes point out the cases that matter most; they give what is now generally held, without going into the scholarship. Where no note stands, a date or an ascription may still be out of date.

  _Terms._ #ru[_Пѣснь_] is “song”, but as a part of a canon “ode”; #ru[_пѣснопѣніе_], “hymn” or “hymnody”; #ru[_трипѣснецъ_], “three-ode canon”; #ru[_гласъ_], “tone”. #ru[_Напѣвъ_], the particular way in which a hymn is sung, is kept as _napev_, plural _napevy_.

  _Quotations_ keep the original, in the spelling of the print. A short one follows the English in parentheses, a longer one stands in a lettered note; hymns and long passages are set off, with the English beneath in grey. The English is made from Florinsky’s text, which is sometimes the Church Slavonic of the service books and sometimes a Russian version. It is meant as a help in reading the original, not for singing.

  _Notes._ Those with a number in parentheses are Florinsky’s. Those lettered a, b, c are the translation’s, and so is everything in square brackets.

  _Layout._ It follows the print, and the numbers in the outer margin are its pages. Where Florinsky refers to a page of his own book (“see above, p.~…”), that number is meant. The contents, with his summaries, stand at the end, as in the print. Small misprints are corrected silently, others with a note; the accents of the Greek have been put right.
]
#pagebreak()
