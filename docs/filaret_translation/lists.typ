#import "common.typ": *

// the two lists at the end of the print: the hymnographers, by sections, and the things belonging to
// the divine service, by the pages of the print (which stand in the margin here). Both are put into
// the English alphabetical order, and every number is a link.

// the heading of section n
#let to-sec(n, body) = context {
  let h = query(heading.where(level: 2)).filter(h => {
    let t = if h.body.has("text") { h.body.text } else { "" }
    let m = t.match(regex("^(\d+)(?:–(\d+))?\."))
    m != none and { let a = int(m.captures.at(0)); let b = m.captures.at(1); a <= n and n <= if b == none { a } else { int(b) } }
  })
  if h.len() > 0 { link(h.last().location(), body) } else { body }
}
#let to-pages(s) = { show regex("\d+"): m => link(label("p" + m.text), m); s }
#let key(s) = lower(s).replace("‘", "").replace("’", "")

// ---- the hymnographers
#let authors = (
  ("Habakkuk, prophet", 4), ("Auxentius, the venerable", 26), ("Azariah", 4), ("Ambrose of Milan", 18),
  ("Anatolius, patriarch", 25), ("Anatolius of Thessalonica", 55), ("Andrew of Crete", 36), ("Anna, prophetess", 4),
  ("Apostles, the", 1), ("Arsenius of Corfu", 53), ("Athanasius of Alexandria", 12), ("Athenogenes, martyr", 11),
  ("Bartholomew", 64), ("Basil the Great", 15), ("Basil of Caesarea", 62), ("George of Nicomedia", 52),
  ("George of Syracuse", 35), ("George of Pisidia", 33), ("George Skylitzes", 66), ("Gerasimus, patriarch", 83),
  ("Germanus II, patriarch", 72), ("Germanus I, bp of Cyzicus", 37), ("Gregory of Nazianzus", 17), ("Gregory of Sinai", 71),
  ("Gregory of Neocaesarea", 10), ("David, prophet", 4), ("Ephrem the Syrian", 14), ("Ephraim of Karia", 54),
  ("Ignatius the God-bearer", 5), ("Ignatius the monk", 50), ("Hippolytus, martyr", 8), ("Isaiah, prophet", 4),
  ("Isidore Boucheiras", 77), ("James, apostle", 4), ("John Damascene", 38), ("John of Euchaita", 67),
  ("John Chrysostom", 19), ("John Koukouzeles", 70), ("John Scholasticus", 31), ("Jonah, prophet", 4),
  ("Joseph the hymnographer", 56), ("Joseph the Studite", 44), ("Justin, martyr", 6), ("Justin Dekadyos", 82),
  ("Justinian, emperor", 30), ("Kassia", 48), ("Cyprian the Studite", 44), ("Cyril of Alexandria", 22),
  ("Cyril of Jerusalem", 13), ("Cyrus, bishop", 24), ("Clement of Alexandria", 7), ("Clement the Studite", 44),
  ("Constantine, emperor", 60), ("Cosmas of Maiuma", 41),
  ("Leo, emperor", 59), ("Leo Bardales", 74), ("Mary, the Mother of God", 4), ("Mark, apostle", 4),
  ("Mark of Ephesus", 80), ("Mark of Otranto", 58), ("Meletius Syrigos", 84), ("Methodius, patriarch", 49),
  ("Methodius, bp of Patara", 11), ("Metrophanes of Smyrna", 54), ("Moses, prophet", 4), ("Nepos of the Pentapolis", 9),
  ("Nicetas Serronius", 65), ("Nicephorus Callistus", 76), ("Nicholas Malaxos", 81), ("Nicholas the Studite", 44),
  ("Nilus of Crypta Ferrata", 63), ("Peter the Studite", 44), ("Proclus, patriarch", 23), ("Romanos the Sweet-singer", 27),
  ("Sabas the Sanctified", 29), ("Sergius the Hagiopolite", 47), ("Symeon the God-receiver", 4), ("Symeon the Stylite", 32),
  ("Symeon Metaphrastes", 61), ("Symeon of Thessalonica", 79), ("Symeon the Studite", 44), ("Sophronius of Jerusalem", 34),
  ("Stephen the Sabaite", 42), ("Tarasius", 51), ("Timothy, patriarch", 28), ("Philotheus, patriarch", 78),
  ("Photius, patriarch", 51), ("Christopher", 68), ("Theodore Laskaris", 69), ("Theodore the Studite", 43),
  ("Theodosius of Syracuse", 55), ("Theodulus Thekaras", 75), ("Theoctistus the Studite", 44), ("Theoleptus of Philadelphia", 73),
  ("Theosterictus", 45), ("Theophanes the Branded", 46),
).sorted(key: a => key(a.at(0)))

#let author((name, n)) = {
  let num = if name == "Apostles, the" { to-sec(1)[1–4.] } else { to-sec(n)[#n.] }
  grid(columns: (1fr, auto), column-gutter: 2pt, align: (left, right + bottom),
    [#name#box(width: 1fr, inset: (left: 0.25em), repeat(gap: 0.28em, justify: false)[.])], box(width: if n == 1 { auto } else { 5.4mm }, align(right, num)))
}
#let columns-of(items) = {
  let half = calc.ceil(items.len() / 2)
  set par(first-line-indent: 0pt, justify: false)
  set text(size: 9.8pt, hyphenate: false)
  grid(columns: (1fr, 1fr), inset: (x: 1.6mm), grid.vline(x: 1, stroke: 0.4pt),
    stack(spacing: 5pt, ..items.slice(0, half).map(author)), stack(spacing: 5pt, ..items.slice(half).map(author)))
}

#pagebreak(weak: true)
#nohead
#place(hide(heading(level: 1, outlined: true)[Alphabetical list of the hymnographers]))
#runhead("Alphabetical list")
#v(4mm)
#align(center)[#pg(383)#scale(x: 74%, reflow: true, text(size: 19pt, weight: "bold")[Alphabetical list])]
#v(1mm)
#align(center, text(size: 13pt, tracking: 0.2em)[OF THE HYMNOGRAPHERS#n("list")[The numbers show the §§ of the book.].])
#v(3mm)
#align(center, line(length: 8mm, stroke: 0.6pt))
#v(5mm)
#columns-of(authors.slice(0, 60))
#pagebreak()
#columns-of(authors.slice(60))
#vignette("rule5.png", 25mm, above: 30pt)

// ---- the index: English, Russian of the print, pages, sub-entries
#let entries = (
  ("Akathist book", "Акаѳистникъ", "368", ()),
  ("Akathist", "Акаѳистъ", "", (
    ("to the most holy Theotokos", "пресв. Богородицѣ", "186, 187, 299, 368"),
    ("to her Dormition", "успенію Ея", "366, 368"),
    ("to the most sweet Jesus", "сладчайшему Іисусу", "260, 325, 368"),
    ("to the cross", "кресту", "366, 368"),
    ("to the sepulchre of the Lord", "гробу Господню", "368"),
    ("to the Forerunner", "предтечѣ", "366, 368"),
    ("to the apostles", "апостоламъ", "366, 368"),
    ("to the archangel Michael", "арх. Михаилу", "366, 368"),
    ("to St Nicholas", "св. Николаю", "366, 368"),
    ("to all the saints", "всѣмъ святымъ", "368"))),
  ("Acrostic", "Акростихъ", "169, 267", ()),
  ("Alleluia", "Аллилуія", "30, 130, 187", ()),
  ("Antipascha", "Антипасха", "152, 160", ()),
  ("Antiphons", "Антифоны", "47, 48, 60, 65, 86, 88, 102, 119, 129, 231", ()),
  ("Apostle, the book", "Апостолъ кн.", "19, 22, 130, 298", ()),
  ("Blessings", "Благословенія", "248", ()),
  ("Beatitudes", "Блаженны", "129, 297", ()),
  ("Theotokos and Virgin", "Богородица Дѣва", "68, 86, 88, 147, 156", ()),
  ("Theotokos, feasts of the", "Богородицы", "", (
    ("the Nativity", "рожденіе", "196, 201, 207, 247, 271"),
    ("the Entry into the temple", "введеніе во храмъ", "287, 299"),
    ("the Annunciation", "благовѣщеніе", "108, 158, 169, 189, 201, 206, 265, 287"),
    ("the Dormition", "успеніе", "206, 241, 244, 361, 379"))),
  ("Theotokos, songs to the", "Богородицѣ пѣсни", "156, 245", ()),
  ("Books of divine service", "Богослужебныя книги", "53, 147, 297, 298, 330, 331", ()),
  ("Magnifications", "Величанія", "341", ()),
  ("Old Testament, books of the", "Ветхозавѣтныя книги", "19, 20", ()),
  ("Of Thy mystical supper", "Вечери твоея тайныя", "182", ()),
  ("Vespers", "Вечерня", "56, 63", ()),
  ("Waters, blessing of the", "Водоосвященіе", "192, 281, 282", ()),
  ("Cross, Exaltation of the", "Воздвиженіе креста", "152, 169, 241, 294", ()),
  ("Resurrection, day of the", "Воскресный день", "11, 54, 85, 98, 113", ()),
  ("All-night vigil", "Всенощное бдѣніе", "12, 115, 150, 178", ()),
  ("Tones of singing", "Гласы пѣнія", "217–219", ()),
  ("Lord, have mercy", "Господи помилуй", "27, 149, 159", ()),
  ("Deacons", "Діаконы", "49, 63, 74, 87, 133", ()),
  ("Diptychs", "Диптихи", "161", ()),
  ("Days", "Дни", "", (
    ("of the bodiless powers", "безплотныхъ", "151, 169, 209, 210, 263, 292, 300, 326"),
    ("of the Forerunner", "предтечи", "171, 195, 201, 207, 209, 265, 296, 300, 329"),
    ("of the prophets", "пророковъ", "87, 201, 205, 207, 209, 265, 288, 296, 297"),
    ("of the righteous", "праведниковъ", "151, 207, 208, 243, 288, 295, 311"),
    ("of the apostles", "апостоловъ", "151, 158, 168, 189, 195, 202, 204, 207, 246, 265, 287, 292, 295, 300, 310"),
    ("of the martyrs", "мучениковъ", "85, 87, 98, 151, 169, 193, 196, 201, 202, 208, 210, 243, 250, 259, 260, 266, 274, 275, 278, 286, 287, 288, 294, 301, 302, 339"),
    ("of the hierarchs", "святителей", "151, 158, 195, 200, 201, 207, 266, 288, 294, 295, 296"),
    ("of the venerable", "преподобныхъ", "162, 183, 202, 208, 249, 252, 264, 266, 278, 287, 313"))),
  ("Dogmatika", "Догматики", "233", ()),
  ("Domestikos", "Доместикъ", "347–350", ()),
  ("It is meet", "Достойно есть", "317, 318", ()),
  ("Virginity", "Дѣвство", "67, 76, 84, 86", ()),
  ("Gospel", "Евангеліе", "18–20, 130, 158, 224, 298", ()),
  ("Eucharist", "Евхаристія", "53, 80, 96", ()),
  ("Euchologion, trebnik", "Евхологіонъ—требникъ", "298", ()),
  ("Exaposteilarion", "Ексапостиларій", "214, 313, 365", ()),
  ("Litanies", "Ектеніи", "73, 101, 128, 132, 133, 143", ()),
  ("Oil, blessing of the", "Елеосвященіе", "106, 151, 291", ()),
  ("Bishops", "Епископы", "48, 54, 64, 65", ()),
  ("Heretics, songs of the", "Еретиковъ пѣсни", "60, 64, 83, 84, 113, 117, 228", ()),
  ("Epigrams", "Эпиграммы", "162, 187, 250, 277", ()),
  ("Lives of the saints", "Житія святыхъ", "171, 312", ()),
  ("Signs (neumes)", "Знаменія", "225, 226", ()),
  ("Icons", "Иконы", "60, 162, 250, 264", ()),
  ("Ikos", "Икосъ", "168, 170, 183", ()),
  ("Instrumental music", "Инструментальная музыка", "219", ()),
  ("Hypakoe", "Ипакои", "102, 364", ()),
  ("Heirmos", "Ирмосъ", "88, 216", ()),
  ("Heirmologion", "Ирмологъ", "216, 250, 347", ()),
  ("Priest", "Іерей", "48, 87, 97, 98", ()),
  ("Jesus", "Іисусъ", "184, 277", ()),
  ("Canon", "Канонъ", "199", ()),
  ("Canon, the great", "Канонъ великій", "196, 197, 199", ()),
  ("Canons set aside and replaced by others", "Каноновъ иныхъ отмѣна и замѣна другими", "171, 202, 208, 209, 257, 268, 286, 289, 301, 310, 371", ()),
  ("Kathismata", "Каѳизмы", "75, 76", ()),
  ("Communion verse (koinonikon)", "Киноникъ", "216, 348", ()),
  ("Clergy", "Клиръ", "152", ()),
  ("Kolyva", "Коливо", "76", ()),
  ("Kontakarion", "Кондакарій", "167, 298", ()),
  ("Kontakion", "Кондакъ", "167–174", ()),
  ("Coronation, order of the", "Коронованія чинъ", "281", ()),
  ("Processions with the cross", "Крестные ходы", "149, 158", ()),
  ("Baptism", "Крещеніе", "9, 10, 53, 77, 81, 82, 105, 114, 298", ()),
  ("Hooks, hook singing", "Крюки, крюковое пѣніе", "350, 353, 355", ()),
  ("Litiyas", "Литіи", "149, 158, 190", ()),
  ("Liturgy", "Литургія", "", (
    ("of the apostles", "апостольская", "9–13, 93"),
    ("of James", "Іакова", "14–16"),
    ("of Mark", "Марка", "17, 18, 157"),
    ("the same, called that of Cyril of Alexandria", "иначе Кирилла алекс.", "157"),
    ("of the second century", "втораго вѣка", "48, 49, 52–55"),
    ("of Gregory the Wonderworker", "Григорія чудотв.", "68"),
    ("of Cyril of Jerusalem", "Кирилла іерус.", "79–83"),
    ("of Basil the Great", "Василія в.", "91–96"),
    ("of John Chrysostom", "Іоанна Злат.", "120–141"),
    ("of the presanctified gifts", "Преждеосвящен. даровъ", "73, 74, 187, 203, 315"),
    ("of Ambrose of Milan", "Амвросія медіол.", "117–120"))),
  ("Liturgy, interpretation of the", "Литургіи толкованіе", "185, 203, 375, 378", ()),
  ("Mark, chapters of", "Марковы главы", "308, 309", ()),
  ("Menaion, daily", "Минея дневная", "298, 337, 338", ()),
  ("Prayers for various needs", "Молитвы на разные случаи", "88–91, 101, 105, 108, 150, 153, 158, 183, 209, 314, 370, 371, 373", ()),
  ("Menologion", "Мѣсяцесловъ", "213, 336", ()),
  ("Chrismation", "Мѵропомазаніе", "83, 86", ()),
  ("Napevy", "Напѣвы", "61, 87, 244, 343–346", ()),
  ("Sundays", "Недѣли", "", (
    ("of Meat-fare", "мясопустная", "168, 251"),
    ("of Cheese-fare", "сырная", "169, 251"))),
  ("Notes (notation)", "Ноты", "305, 306", ()),
  ("Image not made by hands", "Образъ нерукотворенный", "182, 201", ()),
  ("Hodegetria", "Одигитрія", "279", ()),
  ("Octoechos", "Октоихъ", "214, 225, 296, 298", ()),
  ("Our Father", "Отче нашъ", "28", ()),
  ("Paul of Amorion or of the Evergetis, translations of", "Павла аморрейскаго или евергетедскаго переводы", "88, 89", ()),
  ("Parakletike", "Параклитикъ", "215, 298", ()),
  ("Paroemias", "Пареміи", "11, 53, 128", ()),
  ("Translations of the songs, Slavonic, mistaken", "Переводы пѣсней славянскіе ошибочны", "202, 203, 205, 251, 259, 267, 292, 293", ()),
  ("Likeness, songs in", "Подобенъ", "197, 229", ()),
  ("Midnight service", "Полунощное служеніе", "18", ()),
  ("Fast", "Постъ", "", (
    ("the great", "великій", "76, 98, 169, 179"),
    ("of the Dormition", "успенскій", "377"))),
  ("Orthodoxy", "Православіе", "264, 275", ()),
  ("Feasts", "Праздники", "", (
    ("of the Nativity of Christ", "рождества Христова", "84, 86, 87, 91, 111, 117, 151, 158, 168, 170, 189, 190, 195, 241, 271, 299"),
    ("of the Circumcision", "обрѣзанія", "247"),
    ("of the Meeting", "стрѣтенія", "168, 189, 201, 242"),
    ("of the Baptism", "крещенія", "111, 151, 153, 158, 168, 171, 192, 194, 239, 242, 299"),
    ("of the Entry into Jerusalem", "входа въ іерусалимъ", "81, 158, 169, 189, 239"),
    ("of the Transfiguration", "преображенія", "158, 206, 243"),
    ("of Pascha", "пасхи", "57, 79, 84, 111, 151, 158, 169, 171, 189, 206, 364"),
    ("of the Ascension", "вознесенія", "85, 151, 158, 169, 171, 206, 299"),
    ("of the Holy Trinity", "св. Троицы", "56, 107, 108, 111, 151, 158, 171, 206"))),
  ("Joining of non-Christians and of the fallen away", "Присоединеніе не христіанъ и отпавшихъ", "275", ()),
  ("Communion of the holy mysteries", "Причащеніе св. таинъ", "54, 98", ()),
  ("Proskomide", "Проскомидія", "132", ()),
  ("Protopsaltes", "Протопсалтъ", "347, 349", ()),
  ("Psalms", "Псалмы", "22, 74–77", ()),
  ("Psalter", "Псалтырь", "75", ()),
  ("Singing, naturalness of", "Пѣнія естественность", "155, 218, 222", ()),
  ("Singing", "Пѣніе", "", (
    ("apostolic", "апостольское", "22"),
    ("Jewish", "іудейское", "219"),
    ("simple", "простое", "219, 222, 223"),
    ("artful", "искусственное", "221, 223, 224, 347"),
    ("of the people and of the clergy", "народа и клира", "141, 147"))),
  ("Songs", "Пѣсни", "", (
    ("of the Old Testament", "ветхозавѣтныя", "22, 32–37, 166"),
    ("of the New Testament", "новозавѣтныя", "22, 28, 41–49"),
    ("of apostolic times", "апостольскихъ временъ", "25–29"),
    ("of the angels", "ангельскія", "28–31, 187"),
    ("of the second and third century", "втораго и третьяго вѣка", "48–51, 56, 57–60, 64–66"),
    ("the best", "лучшія", "55, 58, 65, 198, 237, 268–270, 277, 291, 304–307, 331"),
    ("of the western church", "западной церкви", "117, 224, 228"))),
  ("Pentecost", "Пятидесятница", "57, 107, 298", ()),
  ("Schismatics", "Раскольники", "99–100", ()),
  ("Rus’, invasion of the", "Руссовъ нашествіе", "186, 285", ()),
  ("O gladsome light", "Свѣте тихій", "66, 72", ()),
  ("Songs of light", "Свѣтильны", "104, 298", ()),
  ("Candles", "Свѣчи", "56", ()),
  ("Holy, holy, holy", "Святъ, Святъ, Святъ", "29, 135", ()),
  ("Holy God", "Святый Боже", "158–159", ()),
  ("Symbol of faith", "Символъ вѣры", "173–175, 180–181", ()),
  ("Synaxarion", "Синаксарь", "364", ()),
  ("Glory in the highest", "Слава въ вышнихъ", "31, 32, 34", ()),
  ("Glory to the Father and to the Son and to the Holy Spirit", "Слава Отцу и Сыну и св. Духу", "27, 54, 64, 149", ()),
  ("Services", "Службы", "", (
    ("of the week", "недѣли", "98"),
    ("to the saints", "святымъ", "60, 65, 78, 84, 151"))),
  ("Sluzhebnik", "Служебникъ", "52, 65, 373", ()),
  ("Service", "Служеніе", "", (
    ("of night and morning", "нощное и утреннее", "56, 61, 63, 101–103, 105, 106, 147, 152, 179, 183"),
    ("of the day", "дневное", "54, 56, 61, 63, 103, 152, 155, 178, 180"),
    ("of the evening", "вечернее", "61, 63, 65, 103, 181"))),
  ("Vessels of the church", "Сосуды церковные", "188", ()),
  ("Antiphons of degrees", "Степенны", "86, 253, 254", ()),
  ("Verses", "Стихи", "166", ()),
  ("Stichera", "Стихиры", "163, 164, 172, 195, 197, 199, 201", ()),
  ("Sticherarion", "Стихирарь", "298", ()),
  ("Passion week", "Страстная недѣля", "151, 158, 169, 189, 240, 243", ()),
  ("We praise Thee, O God", "Тебе Бога хвалимъ", "110–111, 115–116", ()),
  ("Table, prayers of the", "Трапезы молитвы", "77, 153", ()),
  ("Triodion", "Тріодь", "", (
    ("Lenten", "постная", "189, 251, 254"),
    ("Flowery", "цвѣтная", "298, 299"))),
  ("Trinity, songs to the", "Троичныя пѣсни", "292, 378", ()),
  ("Troparion", "Тропарь", "86, 146, 217, 220", ()),
  ("Departed, prayer for the", "О умершихъ моленіе", "18, 49, 63, 76, 85, 86, 114, 135, 141, 232, 233, 251, 263", ()),
  ("Ustavs", "Уставы", "152, 177, 193, 212, 254, 255, 258, 298, 375", ()),
  ("Churches, village", "Храмы сельскіе", "152", ()),
  ("Church of St Sophia", "Храмъ софійскій", "180, 181", ()),
  ("Churches, other", "Храмы другіе", "13, 49, 53, 78, 114, 153, 191, 279, 282, 310", ()),
  ("Ordinations", "Хиротоніи", "53, 62, 63", ()),
  ("Hours", "Часы", "", (
    ("of the Nativity of Christ", "рождества Христова", "191"),
    ("of Great Friday", "великой пятницы", "156, 157, 192"))),
  ("Order of service", "Чинъ служенія", "18, 49, 61, 78, 113–114, 151", ()),
).sorted(key: a => key(a.at(0)))

#pagebreak()
#nohead
#place(hide(heading(level: 1, outlined: true)[Alphabetical index]))
#runhead("Alphabetical index")
#v(2mm)
#align(center)[#pg(385)#scale(x: 78%, reflow: true, text(size: 17pt, weight: "bold", tracking: 0.04em)[ALPHABETICAL INDEX])]
#v(2.4mm)
#align(center, text(font: condensed, weight: "medium", size: 9.8pt)[of hymns, prayers and other things belonging to the divine service#n("index")[The numbers show the pages of the book [that is, of the print; here they stand in the margin].].])
#v(5mm)
#{
  set text(size: 9.2pt, hyphenate: false)
  set par(first-line-indent: 0pt, justify: false, leading: lead(9.2pt, 11.2pt), spacing: lead(9.2pt, 11.2pt), hanging-indent: 12mm)
  let rus(s) = [ (#ru(it(s)))]
  for (en, r, pp, subs) in entries {
    block(breakable: false, above: lead(9.2pt, 11.2pt), below: lead(9.2pt, 11.2pt), sticky: subs.len() > 0, par[#en#rus(r)#if subs.len() > 0 [:] else [ #to-pages(pp).]])
    for (en, r, pp) in subs {
      block(breakable: false, inset: (left: 6mm), above: lead(9.2pt, 11.2pt), below: lead(9.2pt, 11.2pt), par[#en#rus(r) #to-pages(pp).])
    }
  }
}
#vignette("rule6.png", 27mm, above: 24pt)
