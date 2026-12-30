# Psalms in Russian church music: a collection of settings

Settings of psalm texts in the Russian Orthodox choral tradition, collected
on 2026-10-27. The aim was to cover as many psalms as possible, not to list
every setting of the popular ones. Nothing was downloaded: every entry links
to its page or PDF. The Znamenny-chant settings have a document of their
own, `psalm_znamenny_sources.md`.

## How this was collected

- **azbyka.ru**, «Азбука певческая» (azbyka.ru/kliros). Its sitemap lists
  about 2,700 posts. The 280 posts whose names point at psalm texts were
  fetched. Each post is a collection page with PDF links, about 2,500 in
  total. A post is named here by its slug: the page is
  `https://azbyka.ru/kliros/<slug>/`, so for example
  [`polielej-hvalite-imya-gospodne-podborka-not-obihodnyh-i-avtorskih`](https://azbyka.ru/kliros/polielej-hvalite-imya-gospodne-podborka-not-obihodnyh-i-avtorskih/).
  File counts are the PDF links on the page. Some files appear in more
  than one post.
- **Which psalm.** Every title was matched against the Church Slavonic
  psalter on azbyka.ru (`azbyka.ru/biblia/?Ps.N&c`, all 151 psalms): its
  incipit has to occur word for word in a psalm. Where an incipit occurs
  in several psalms (for example «Исповедайтеся Господеви, яко благ»),
  all of them are given. Titles that only *start* like a psalm verse but
  are hymns («Одеяйся светом яко ризою», «Утвердися сердце мое» = 1 Kings
  2, «Помилуй нас, Господи», «Вскую мя отринул еси») were left out.
- **Bortniansky's 35 concertos**: titles from Ukrainian Wikipedia's
  [«Хорові концерти Дмитра Степановича Бортнянського»](https://uk.wikipedia.org/wiki/Хорові_концерти_Дмитра_Степановича_Бортнянського).
  It links each concerto to a free full score from the Dumka Capella
  (Kyiv), dumkacapella.com.ua; the PDF links were checked.
- Not used: CPDL, which shows a bot check to scripts (see "Not collected").

**Numbering.** Psalm numbers are **Slavonic (Septuagint)**, as on the
scores. The column "Hebr." gives the Hebrew/Western number, the one Dutch
Bibles use. Slavonic 1–8 and 148–150 are the same. Slavonic 9 = Hebrew
9–10, 10–112 = +1, 113 = 114–115, 114–115 = 116, 116–145 = +1, 146–147 = 147.
Verse numbers are Slavonic too; verse 1 is often the superscription.

## Overview

The psalms found, with where they are sung. "Whole" means the psalm, or a
long selection of it, is sung as a piece. "Verse" means a single verse
used as a refrain (prokeimenon, koinonikon, antiphon verse).

| Ps | Hebr. | use | what | section |
|---|---|---|---|---|
| 1 (–3) | 1–3 | Vigil, first kathisma, «Блажен муж» | whole, 115 files | [Ps 1](#ps-1-блажен-муж) |
| 4 | 4 | concerto; koinonikon of the Cross (4:7); Monday vespers prokeimenon | concerto; verse | [concertos](#psalm-concertos-and-free-standing-psalm-settings), [verses](#single-verses-prokeimena-koinonika-refrains) |
| 5, 6, 7, 8, 9, 12, 14, 17, 23, 24, 25, 26, 27, 30, 38, 40, 41, 43, 44, 46, 53, 54, 62, 63, 66, 68, 70, 71, 76, 80, 83, 85, 88, 90, 91, 94, 95, 99, 101, 109, 111, 119, 120, 124, 127, 132, 143, 144, 149, 150 | (mostly +1) | concertos and other free-standing pieces | settings of the psalm's opening verses | [concertos](#psalm-concertos-and-free-standing-psalm-settings) |
| 18–20 | 19–21 | antiphons of Pentecost; koinonikon of apostles (18:5) | verses | [antiphons](#antiphons-of-feasts-and-of-weekdays), [verses](#single-verses-prokeimena-koinonika-refrains) |
| 21 | 22 | Holy Friday, «Разделиша ризы моя себе» (21:19) | verse, 9 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 32 | 33 | koinonikon of Saturday and saints (32:1); concerto | verse; concerto | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 33 | 34 | end of Liturgy, «Благословлю Господа»; «Вкусите и видите» (33:9) | whole, about 35 files; verse | [Ps 33](#ps-33-благословлю-господа) |
| 50 | 51 | Matins, «Помилуй мя, Боже» | whole, few | [Ps 50](#ps-50-помилуй-мя-боже) |
| 64 | 65 | koinonikon for the departed (64:5) | verse, 34 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 65–67 | 66–68 | antiphons of Pascha; «Да воскреснет Бог» | verses, 10 files | [antiphons](#antiphons-of-feasts-and-of-weekdays) |
| 73 | 74 | koinonikon of Friday (73:12) | verse, 11 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 81 | 82 | Holy Saturday, «Воскресни, Боже» (81:8) | verse, 5 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 92 | 93 | Saturday vespers prokeimenon, «Господь воцарися» | verse, 18 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 98 | 99 | «Свят Господь Бог наш» (98:9) | verse, 7 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 102, 145 | 103, 146 | Liturgy, typika antiphons 1 and 2 | whole, about 270 files | [Ps 102 and 145](#ps-102-and-145-the-typika-antiphons) |
| 103 | 104 | Vigil, introductory psalm | whole, 145 files | [Ps 103](#ps-103-благослови-душе-моя-господа-the-introductory-psalm) |
| 103:4, 111:6, 115:4, 148:1 | 104, 112, 116, 148 | weekday and Sunday koinonika | verses | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 112 | 113 | «Буди имя Господне» (end of Liturgy); «От восток солнца» (hierarchical) | verse, 27 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 113, 114, 117 | 114–116, 118 | antiphons of Theophany; «Бог наш на небеси»; «Море виде» | verses | [antiphons](#antiphons-of-feasts-and-of-weekdays) |
| 117 | 118 | «Бог Господь»; «Сей день»; «Благословен грядый» | verses | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 118 | 119 | «Непорочны» (Holy Saturday, funeral, Dormition); «Благословен еси, Господи» | whole (selections); refrain, 31 files | [Ps 118](#ps-118-непорочны-and-the-evlogitaria) |
| 119–133 | 120–134 | the Songs of Ascents, paraphrased in the graduals (степенна) | 95 files | [graduals](#ps-119133-the-graduals-степенна) |
| 131 | 132 | koinonikon of the Annunciation (131:13) | verse, 4 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 133 | 134 | «Се ныне благословите Господа» | whole; Sunday vespers prokeimenon | [concertos](#psalm-concertos-and-free-standing-psalm-settings) |
| 134–135 | 135–136 | Vigil, polyeleos, «Хвалите имя Господне» | whole, 184 files | [Ps 134–135](#ps-134135-хвалите-имя-господне-the-polyeleos) |
| 136 | 137 | Pre-Lent Sundays, «На реках Вавилонских» | whole, 49 files | [Ps 136](#ps-136-на-реках-вавилонских) |
| 140, 141, 129, 116 | 141, 142, 130, 117 | Vespers, «Господи, воззвах»; «Да исправится» (140:2) | whole, ~40 files; verse, 66 files | [Ps 140](#ps-140141-господи-воззвах-and-да-исправится) |
| 142 | 143 | koinonikon of Pentecost (142:10) | verse, 12 files | [verses](#single-verses-prokeimena-koinonika-refrains) |
| 148–150 | 148–150 | Matins, lauds, «Всякое дыхание» | znamenny only | [Ps 148–150](#ps-148150-lauds-всякое-дыхание) |

## Whole psalms in the services

These are the psalms sung complete, or as long selections, at the Vigil,
Vespers, Matins and the Liturgy: the core of the repertoire. For most of
them azbyka.ru has a large collection of obikhod chants and composed
settings. The composer lists below are as the file names give them.

### Ps 1: «Блажен муж»

The first antiphon of the first kathisma at the Vigil: verses of Ps 1, 2
and 3 with «Аллилуиа».

- [`vsenoshhnaya-noty-pesnopeniya-blazhen-muzh-1-antifon-1-kafizmy`](https://azbyka.ru/kliros/vsenoshhnaya-noty-pesnopeniya-blazhen-muzh-1-antifon-1-kafizmy/),
  mixed choir, 95 files. **Chants:** obikhod («Обычный напев»), znamenny
  (and in Fedorov's harmonization), Greek (Solovyov; Smol'sky), Kievan
  (and in L'vovsky's version), Kiev-Pechersk Lavra, Valaam (also
  Vedernikov), Zosima Hermitage, Pochaev, Gornensky, Riga, Yur'ev,
  Trinity-Sergius Lavra, the Great Dormition Cathedral, a monastery chant
  arranged by Ozerov, Georgian (Sakhno). **Composers:** Alekseeva,
  Altabasov, Alfeyev, Anufrieva, Ardamatsky, Arkhangelsky, Babaeva,
  Bogodaeva, Butomo, Vedel', Vinogradov, Golovanov, Grigor'ev, Gurko,
  Dmitriev, Zhbanova, Zinchenko, Ivanov-Radkevich, Ippolitov-Ivanov,
  V. Kalinnikov, Kastal'sky (op. 26), Kedrov (son), Kiyuta, Koval'dzhi,
  Krasnostovsky, Kustovsky, Lapaev (four), Lipaev, Loktev (three),
  Lyubimov, Mamchur, Meteleva, Mikheenko, Ovchinnikov, Orlov,
  Petrushevsky, Plotnikov, Popov-Platonov, Pokoreev, Promton, Raspopov,
  **Rachmaninov** (arr. Andrienko), Rebikov, Sander, Segal', Stepanov,
  Stetsenko, S. I. Taneev, Tolstyakov, Tyulyupa, Fateev, D. Khristov,
  **Tchaikovsky**, Tcherepnin, **Chesnokov** (op. 27 №2, op. 44 №2),
  Chistyakov, Chmelev, Shevtsov, Shmelev.
- [`blazhen-muzh-noty-pesnopenij-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/blazhen-muzh-noty-pesnopenij-dlya-muzhskogo-hora/),
  men's choir, 20 files: Valaam, Greek (after the 1909 Obikhod), Georgian,
  znamenny (Tchaikovsky, arr. Chesnokov), Kievan (Archim. Matfei), Zosima,
  Kiev-Pechersk, Dormition Cathedral, Pochaev, obikhod (Trubachev),
  L'vovsky, Konovalov, Ippolitov-Ivanov, Chmelev.

### Ps 33: «Благословлю Господа»

Sung at the end of the Liturgy (in many parishes), and at the Vigil after
the blessing of the loaves, there often only up to verse 11, «Богатии
обнищаша».

- [`vsenoshhnaya-noty-psalma-33-blagoslovlyu-gospoda-obihod-i-avtorskie`](https://azbyka.ru/kliros/vsenoshhnaya-noty-psalma-33-blagoslovlyu-gospoda-obihod-i-avtorskie/),
  29 files: obikhod and «Обычный напев», Seminary chant, Optina,
  Pochaev, Krasnogorsk Monastery, Moscow chant (Archim. Matfei), Bulgarian
  chant tone 7, Archim. Matfei (tone 4; C major), Shishkin, Alfeyev,
  Bishop Ilarion, Tuev, Savvateev, Lokotkov, Mironositsky, Lapaev,
  Denisova, Tolstokulakov (two), Hindriks, E. Yunek, one anonymous.
- [`33-psalom-blagoslovlyu-gospoda-noty-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/33-psalom-blagoslovlyu-gospoda-noty-dlya-muzhskogo-hora/),
  men's choir, 4: Shishkin, obikhod, Archim. Matfei, Valaam (with «Буди
  имя»).
- [`budi-imya-gospodne-blagosloveno`](https://azbyka.ru/kliros/budi-imya-gospodne-blagosloveno/)
  also has Ps 33 by Sakhno (Georgian); znamenny, tone 2, one voice, in
  [`budi-imya-gospodne-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/budi-imya-gospodne-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/).
- Verse 9, «Вкусите и видите», is the koinonikon of the Presanctified
  Liturgy:
  [`velikij-post-na-prezhdeosvyashhennoj-vkusite-i-vidite-nyne-sily`](https://azbyka.ru/kliros/velikij-post-na-prezhdeosvyashhennoj-vkusite-i-vidite-nyne-sily/)
  (53 files, about half of them «Вкусите»: Bortniansky arr. Dylevsky,
  Valaam, Don, Simonov, obikhod, Zaitsev, Lebedev, Lomakin (three),
  L'vovsky (and in trio arrangements by Andrienko), Moshegov, Turchaninov,
  Babaeva, Rebikov).

### Ps 50: «Помилуй мя, Боже»

Read at Matins and most services. Sung settings are concert pieces or
Lenten pieces.

- Znamenny, the psalm on its recitation formula («погласица»), one voice,
  with «По 50-м псалме»:
  [`50-psalom-i-po-50-m-psalme-utrenya-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/50-psalom-i-po-50-m-psalme-utrenya-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/).
- Archim. Matfei (Mormyl'), and Hegumen Feofan (Ziborov):
  [`noty-psalom-50-arhim-matfej`](https://azbyka.ru/kliros/noty-psalom-50-arhim-matfej/).
- Degtyarev, and Nasaev (arr. Bogodaeva): in the concerto table below.

Local copies of these four (downloaded 2026-10-28, complete):
`references/psalm_50/azbyka_matfej_psalom_50.pdf` (4 pp., Finale; four
voices on two staves, one formula per pair of verses),
`azbyka_feofan_ziborov_pomiluj_mya_bozhe.pdf` (25 pp., a scan; baritone
solo and choir, through-composed), `azbyka_degtyarev_pomiluj_mya_bozhe.pdf`
(8 pp.) and `azbyka_nasaev_bogodaeva_pomiluj_mya_bozhe.pdf` (3 pp.). The
Znamenny reciting tone and «По 50-м псалме» are in
`references/znamenny/azbyka_series/` and transcribed (see
`psalm_znamenny_sources.md`).

**Lavra chant** («Помилуй мя, Боже по велицей милости Твоей», напева
Троице-Сергиевой Лавры): found as a YouTube score video (id
`v66yzDUTFMU`, 8:05), for men's choir (Т.I, Т.II, Бар., Б., two staves);
no arranger named. Its top voice begins A8 B8 C2 A4, a reciting note, A8
B8 C2 C4 B4 A4 G♯2: the melody of a mixed-choir setting known from practice
(soprano C8 D8 E2 C4 C C C D8 E8 E2 E4 D4 C4 B2) a minor third lower.
Not in Archim. Matfei's manuscript archive on lavra.ru (its «Великий
пост» has the Lavra «Покаяния отверзи», not the psalm), nor on azbyka.ru
or kamertonoti.ru; ikliros.com's category «Псалом 50» lists a «Напев
Троице-Сергиевой Лавры» but refuses scripted access, so it was not
checked. Matfei's own Ps 50 (above) is a different melody (the soprano
recites on G). The video's 32 pages (a title card and 31 pages of
music) were taken on 2026-10-28 as before, three page changes the scene
detection missed added by hand, every 2-second sample outside the fades
matching a page: `references/psalm_50/lavra_video/page_01.png` …
`page_32.png` (gitignored).

Not Psalm 50, though it begins with the same words: **Ps 56** («Помилуй
мя, Боже, помилуй мя, яко на Тя упова душа моя»), set by М. Котельников
for tenor, baritone and bass (headed «псалом № 56», 33 bars). Found as a
YouTube score video (id `FxySbpbvHw4`, 3:30; not on azbyka.ru,
whose Котельников tag has only «Блаженны» and three koinonika, nor on
kamertonoti.ru). Its 18 pages were taken from the video on 2026-10-28,
one frame a second after each page change (every 2-second sample of the
video matches one of them): `references/psalm_56_kotelnikov/page_01.png`
… `page_18.png` (gitignored).

### Ps 102 and 145: the typika antiphons

The first and second antiphons of the Sunday Liturgy, «Благослови, душе
моя, Господа» (Ps 102) and «Хвали, душе моя, Господа» (Ps 145). This is the
largest group on azbyka.ru.

| collection | files | names |
|---|---|---|
| [`antifon-1-blagoslovi-dushe-102-ps-dlya-smeshannogo-hora-kompozitorov-xix-xx-vv`](https://azbyka.ru/kliros/antifon-1-blagoslovi-dushe-102-ps-dlya-smeshannogo-hora-kompozitorov-xix-xx-vv/) | 37 | znamenny; Agafonnikov, Azeev (and in Serbian chant), A. Aleksandrov, Bagretsov, **Balakirev**, Dobromyslov, Erkhan, **Ippolitov-Ivanov**, Muzychesku, Ozerov, Popov-Platonov, Rechkunov, Selivanovsky, Snezhinsky, F. Stepanov, Stetsenko, Tretyakov (three), Tolstyakov, Flegmenko, D. Khristov, **Chesnokov**, Chmelev, Shvedov, Shevtsov |
| [`antifon-1-blagoslovi-dushe-102-ps-dlya-smeshannogo-hora-sovremennye-kompozitory`](https://azbyka.ru/kliros/antifon-1-blagoslovi-dushe-102-ps-dlya-smeshannogo-hora-sovremennye-kompozitory/) | 40 | Azovskikh, Alekseeva, Alimanov, Archbishop Ionafan, Berezhnev, Valyaev, van Opstal, V. Volna, Voilenko, Gastev, Golovanov, Esin, Zhbanova, Zverev, Ivanov, Il'in, Kiyuta, Korol', Lapaev, Martirosyan, Meteleva, Mosyagina, Nakaryakov, Ryabchenko, Sogomonyan, Nun Sepfora, Tolstokulakov, Kharitonov, Shevtsov |
| [`antifon-1-blagoslovi-dushe-102-ps-dlya-smeshannogo-hora-obihodnyh-raspevov`](https://azbyka.ru/kliros/antifon-1-blagoslovi-dushe-102-ps-dlya-smeshannogo-hora-obihodnyh-raspevov/) | 6 | znamenny tone 5, Serbian, Kievan, old chant, on tone 1, Mikheenko |
| [`antifon-2-hvali-dushe-145-ps-dlya-smeshannogo-hora-kompozitorov-xix-xx-vv`](https://azbyka.ru/kliros/antifon-2-hvali-dushe-145-ps-dlya-smeshannogo-hora-kompozitorov-xix-xx-vv/) | 20 | Azeev, A. Aleksandrov, Allemanov, Butomo, Goryansky, Gribovich, **Grechaninov** (op. 177, and with antiphons 1–3), Erkhan, El'tsov, Danilov Monastery chant, after Ippolitov-Ivanov, Kiev Pokrovsky Monastery, old chant, Ruchkin, Tretyakov, Turenkov, Flegmenko, **Chesnokov** (arr. Tsololo) |
| [`antifon-2-hvali-dushe-145-ps-dlya-smeshannogo-hora-sovremennyh-kompozitorov`](https://azbyka.ru/kliros/antifon-2-hvali-dushe-145-ps-dlya-smeshannogo-hora-sovremennyh-kompozitorov/) | 34 | Azovskikh, Alimanov, V. Volna, Gorelik, Golovatskikh, Esin, Zhbanova, Zazhigin, Il'in, Archbishop Ionafan, Kiyuta, Koval'dzhi, Korchakov, Lapaev, Litinsky, Merkulov, Magsevi, Nakaryakov, Petrenko, Podlubnyak, Redchets, Ryabchenko, Nun Sepfora (five), Sogomonyan, Tolstokulakov, Shmel'kova, Yarai |
| [`antifon-2-hvali-dushe-145-ps-dlya-smeshannogo-hora-obihodnyh-raspevov`](https://azbyka.ru/kliros/antifon-2-hvali-dushe-145-ps-dlya-smeshannogo-hora-obihodnyh-raspevov/) | 26 | tones 1, 3, 5 (znamenny), 8 (Kievan); Bulgarian, New Jerusalem, Vologda (several), Kievan (Valyaev, Solovyov), Sarov, Solntsevo, Petropavlovsk, old chant, on the podobny «Тридневен» and «Царице моя Преблагая»; Archbishops Ionafan and Nikanor, Archim. Matfei, Mikheenko |
| [`antifony-izobrazitelny-dlya-smeshannogo-hora-obihodnyh-raspevov`](https://azbyka.ru/kliros/antifony-izobrazitelny-dlya-smeshannogo-hora-obihodnyh-raspevov/) | 31 | both antiphons as a pair: znamenny (Matfei), Solovetsky, Greek, Diveevo, Athonite, Trinity-Sergius Lavra, Kievan (tones 7, 8), Kiev-Pechersk, Moscow, old chant, on podobny; Kolchin |
| [`antifony-izobrazitelny-1-i-2-dlya-smeshannogo-hora-kompozitory-xix-xx-vv`](https://azbyka.ru/kliros/antifony-izobrazitelny-1-i-2-dlya-smeshannogo-hora-kompozitory-xix-xx-vv/) | 19 | El'tsov, **Grechaninov** (op. 13, op. 29), M. S. Konstantinov, Kedrov (father), Krasnostovsky, **Rimsky-Korsakov**, Archbishop Nikanor, Tretyakov, Kolchin, Podlubnyak, Alfeyev, Mikheenko, Petrushevsky |
| [`antifony-izobrazitelny-dlya-smeshannogo-hora-sovremennyh-kompozitorov`](https://azbyka.ru/kliros/antifony-izobrazitelny-dlya-smeshannogo-hora-sovremennyh-kompozitorov/) | 22 | Azovskikh, Alekseeva, Bogodaeva, Korol', Georgian chant, Denisova, Dylevsky, Zhbanova, Alfeyev, Lapaev, Mikheenko, Podlubnyak, Raiko, Meteleva, Ozerov, Shvedov, Yatsinevich, **Mokranjac** (Serbian Liturgy, women's choir) |
| [`antifony-izobrazitelny-v-pare-dvuhgolosnye`](https://azbyka.ru/kliros/antifony-izobrazitelny-v-pare-dvuhgolosnye/), [`liturgiya-antifony-izobrazitelny-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/liturgiya-antifony-izobrazitelny-dlya-muzhskogo-hora/), [`antifon-1-blagoslovi-dushe-moya-dlya-trio`](https://azbyka.ru/kliros/antifon-1-blagoslovi-dushe-moya-dlya-trio/) | 8, 6, 5 | two voices; men's choir; trio |
| [`noty-pesnopenij-liturgii-antifony-vsednevnye-i-izobrazitelnye-edinorodnyj-syne-dvuhgolosie`](https://azbyka.ru/kliros/noty-pesnopenij-liturgii-antifony-vsednevnye-i-izobrazitelnye-edinorodnyj-syne-dvuhgolosie/) | 23 | two voices; includes Ps 102 in the *naonny* «большой» and «путевой» chants (B. Kutuzov, one voice) |

### Ps 103: «Благослови, душе моя, Господа», the introductory psalm

Opens the Vigil.

- [`vsenoshhnaya-noty-prednachinatelnogo-psalma-103-blagoslovi-dushe-moya-gospoda`](https://azbyka.ru/kliros/vsenoshhnaya-noty-prednachinatelnogo-psalma-103-blagoslovi-dushe-moya-gospoda/),
  mixed choir, 107 files. **Chants:** Greek (anonymous; Alekseeva;
  17th-century *partesny* harmonization, Konotop; Kastal'sky; L'vov;
  L'vovsky; Alfeyev; Samarin; Sakhno; Chesnokov), Kievan, Don,
  Zvenigorod, Zosima (men), Ipatiev Monastery (men), Valaam (Raisky),
  Transfiguration Monastery (women, arr. Dinev), Court Chapel, Trinity-Sergius
  Lavra (two). **Composers:** Abramov, Alekseeva, Allemanov (two),
  Andrievsky, **Arkhangelsky**, Babaeva, Bogoslovsky, Vasil'ev (two),
  **Vedel'** №2, Vedernikov, Verkhanovsky, V. Gavrilov, Girenko,
  Grigor'ev, Denisova (on a theme of Tchaikovsky), Dylevsky, Zhbanova,
  **Ippolitov-Ivanov**, **Kastal'sky**, Kedrov (son), Kosmachevsky,
  Kustovsky, Lapaev (four), Lirin, Loktev (op. 13 №1, op. 17 №1),
  Lomakin, Mamchur, Markevich, Meteleva (two), Mikheenko, Myasnikov,
  Nosov, Ovchinnikov (two), Ozerov, Orlov, Petrushevsky (SAB), Panchenko,
  Podlubnyak, Pokoreev, Popov, Popov-Platonov, Potulov (two), Archim.
  Rafail, Rebikov (op. 44), Rudnev, **Sarti** №2, Skripnikov, Spiridonov,
  Stetsenko, **S. I. Taneev**, Tolstokulakov, Tretyakov, Tyulyupa,
  Archim. Feofan (two), D. Khristov (two), Tsololo №2, Cheremushkin,
  **Chesnokov** (op. 9 №18, op. 27 №1, op. 44 №1, and others),
  Shmel'kova.
- [`vsenoshhnaya-noty-pesnopeniya-prednachinatelnyj-psalom-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/vsenoshhnaya-noty-pesnopeniya-prednachinatelnyj-psalom-dlya-muzhskogo-hora/),
  men's choir, 36 files: Valaam, Greek (several; Tchaikovsky arr.
  Chesnokov), znamenny, Kiev-Pechersk (Markov), Moscow, Ipatiev,
  St Michael's Hermitage, Solovetsky, Zosima, Chesnokov op. 9 №19,
  Poluektov, Lirin, Allemanov, Deacon Sergii Fyodorov, Ozerov, Nosov,
  Dinev, Tolstokulakov, Tretyakov, Hieromonk Nafanail, **Grechaninov**,
  Ippolitov-Ivanov, Archim. Feofan, Ryabchenko.
- Znamenny, one voice:
  [`prednachinatelnyj-psalom-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/prednachinatelnyj-psalom-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/).

### Ps 118: «Непорочны» and the evlogitaria

Ps 118 is sung (in selections, with troparia between the verses) at the
Matins of Holy Saturday, at funerals and at the Burial of the Theotokos (Dormition). Its verse 12
is the refrain of the Sunday evlogitaria.

- Holy Saturday, «Непорочны» (Popov, trio; anonymous):
  [`pesnopeniya-velikoj-subboty-tropari-kanon-stihiry-prokimen-da-molchit-zadostojnik`](https://azbyka.ru/kliros/pesnopeniya-velikoj-subboty-tropari-kanon-stihiry-prokimen-da-molchit-zadostojnik/)
  (76 files in all).
- Funeral and parastas, znamenny, one voice:
  [`parastas-tropari-i-zapevy-na-kafizmah`](https://azbyka.ru/kliros/parastas-tropari-i-zapevy-na-kafizmah/).
- Dormition, trio: [`uspenie-neporochny-dlya-trio`](https://azbyka.ru/kliros/uspenie-neporochny-dlya-trio/).
- «Благословен еси, Господи, научи мя оправданием Твоим» (118:12), with the troparia:
  [`noty-troparej-po-neporochnyh-blagosloven-esi-gospodi-raznyh-avtorov`](https://azbyka.ru/kliros/noty-troparej-po-neporochnyh-blagosloven-esi-gospodi-raznyh-avtorov/),
  28 files (Byzantine, small znamenny, Moscow, Theophany, on the podoben
  «Радуйся»; Gardner, Gladko, Dobrovolsky, Dylevsky, Petrushevsky,
  Pokoreev, Rebikov, Semenikhin, Stetsenko, Teplinsky, Archim. Feofan,
  D. Khristov, **Chesnokov** op. 44 №6, Shmel'kova), and for men's choir
  [`voskresnye-tropari-po-neporochnah-noty-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/voskresnye-tropari-po-neporochnah-noty-dlya-muzhskogo-hora/) (3).

### Ps 119–133: the graduals («степенна»)

The graduals of Sunday Matins are short hymns, eight tones of them, that
paraphrase the fifteen Songs of Ascents (Ps 119–133). The first antiphon
of tone 4, «От юности моея» (Ps 128:1, also 87:16), is sung every Sunday
in many places.

- [`stepenny-noty-pesnopenij`](https://azbyka.ru/kliros/stepenny-noty-pesnopenij/),
  22 files: all eight tones by Archbishop Ionafan (Eletskikh) and by
  Pokoreev, tones 2–8 by Tretyakov.
- [`stepenna-noty-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/stepenna-noty-dlya-muzhskogo-hora/), 7 (men).
- «От юности моея»:
  [`noty-podborka-pesnopeniya-ot-yunosti-moeya-1-j-antifon-4-glasa`](https://azbyka.ru/kliros/noty-podborka-pesnopeniya-ot-yunosti-moeya-1-j-antifon-4-glasa/),
  66 files.

### Ps 134–135: «Хвалите имя Господне», the polyeleos

Sung at the Vigil on Sundays and feasts: verses of Ps 134 with «Аллилуиа»,
then of Ps 135 with its own refrain, «Яко в век милость Его».

- [`polielej-hvalite-imya-gospodne-podborka-not-obihodnyh-i-avtorskih`](https://azbyka.ru/kliros/polielej-hvalite-imya-gospodne-podborka-not-obihodnyh-i-avtorskih/),
  mixed choir, 150 files, the largest single psalm collection. **Chants:**
  znamenny (and arr. Yaichkov, Chesnokov, Ledkovsky), Athonite, Valaam
  (Archbishop Ionafan), Kievan (Kastal'sky, Smolensky), Kiev-Pechersk
  (and arr. Leontovich), Serbian (Kastal'sky, Kotogarov), Solovetsky,
  Odessa, old chant, simple chant (Sokolov), from Kastorsky's collection.
  **Composers:** Azeev, Azovskikh, A. Aleksandrov, Alekseeva, Anisimov,
  Andreev, Anokhin, Arzumanov, Archim. Feofan, Arsh, Bazarnov, Belov,
  Benevsky, Bogdanov, Bogodaeva, S. Bogoslovsky, Vasil'ev, **Vedel'**
  (№2, №3), Vedernikov, Veretennikov, Verkhanovsky, Vinogradov,
  Viranovsky, Galiev, Golovanov, Goroshko, **Grechaninov**, Grigor'ev,
  Davidovsky, Dvoretsky, Dmitriev, Emel'yanov, Zhbanova, Zhelvakov,
  Zinov'ev, Ivanov, Ivanov-Radkevich, Alfeyev, Hieromonk Nafanail,
  Isaev, V. Kalinnikov, **Kastal'sky**, Kastorsky, Kiyuta, Kolesnichenko,
  Kustovsky, Lange, Lapaev, Leontovich, Lisitsyn, L'vov, Maksimov,
  Mamchur, Meteleva, Mikheenko, Naumov, Nikitin, Nosov, Ovchinnikov,
  Ozerov, Petrushevsky, Podlubnyak, Pokoreev, Popov-Platonov, Rebikov,
  Rozhdestvensky, Rudenko, Rukin, Ryutov, Ryabchenko, Samsonenko,
  **Sarti**, Semenov, Smirnov, Sogomonyan, Sokolov, Stepanov, Stetsenko,
  Tolstokulakov, Tolstyakov, Tretyakov, Tuev, Tul'chiev, Turenkov,
  **Turchaninov**, D. Khristov, **Chesnokov**, Chistyakov, Shmel'kova,
  E. Yunek, Yakovlev.
- [`polielej-hvalite-imya-gospodne-noty-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/polielej-hvalite-imya-gospodne-noty-dlya-muzhskogo-hora/),
  men's choir, 34 files (Athonite, Valaam, Byzantine, Kievan, small
  znamenny, old chant; Granditsky, Egorov, Kastorsky, Maksimov,
  Samsonenko, L'vovsky, D. Khristov, Ivanov-Radkevich, Hegumen Nikifor,
  Hieromonk Nafanail, Rukin, Vinogradov, Nikol'sky and Ippolitov-Ivanov
  arr. Chesnokov, Frolov-Bagreev, Ryabchenko).
- Znamenny, one voice:
  [`polielej-hvalite-imya-gospodne-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/polielej-hvalite-imya-gospodne-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/).

### Ps 136: «На реках Вавилонских»

Sung at the Matins of the three Sundays before Lent.

- [`na-rekah-vavilonskih-noty-pesnopeniya`](https://azbyka.ru/kliros/na-rekah-vavilonskih-noty-pesnopeniya/),
  mixed and women's choir, 35 files: Valaam (and Kustovsky), Greek,
  znamenny (Nikol'sky op. 7 №2; Tamberg–Zhbanova; Bekarevich, women),
  Zosima (Archim. Matfei), small *demestvenny* chant (Samusenko), obikhod,
  old chant (**Kastal'sky**), on «Царице моя Преблагая»; Biryukov,
  Andrienko, Biordi, Alekseeva, **Arkhangelsky**, Butomo, **Vedel'** (and
  ed. Lebedev), Vissarion, Zakrevsky, Ishin, Kravtsov, Krupitsky,
  Lebedev, Meteleva, Ozerov, Smirnov, Stepanov, Fainer, **Chesnokov**
  (op. 21a №1), Shmel'kova.
- [`na-rekah-vavilonskih-noty-pesnopeniya-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/na-rekah-vavilonskih-noty-pesnopeniya-dlya-muzhskogo-hora/),
  men's choir, 14 files (znamenny in several versions, Zosima, Kiev-Pechersk,
  old chant arr. Kastal'sky, Archim. Matfei, Ryabchenko, Hegumen Siluan
  (Tumanov)).

### Ps 140–141: «Господи, воззвах» and «Да исправится»

The lamplighting psalms of Vespers (Ps 140, 141, 129, 116), sung on the
eight tones with stichera between the last verses.

- [`noty-pesnopenij-gospodi-vozzvah-glasy-1-8-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/noty-pesnopenij-gospodi-vozzvah-glasy-1-8-dlya-smeshannogo-hora/),
  tones 1–8, mixed choir, 8 files.
- [`gospodi-vozzvah-na-8-glasov-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/gospodi-vozzvah-na-8-glasov-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/),
  znamenny, one voice, the psalm and the verses («запевы»), 24 files.
- [`voskresnye-stihiry-na-gospodi-vozzvah-noty-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/voskresnye-stihiry-na-gospodi-vozzvah-noty-dlya-muzhskogo-hora/), men, 9.
- «Да исправится молитва моя» (140:2 with verses of Ps 140), the great
  prokeimenon of the Presanctified Liturgy:
  [`velikij-post-prokimen-velikij-da-ispravitsya-molitva-moya`](https://azbyka.ru/kliros/velikij-post-prokimen-velikij-da-ispravitsya-molitva-moya/),
  64 files: **Bortniansky** (№1–4, including trios), znamenny (several),
  Greek (Glinka), Kievan, Kiev-Pechersk, Izborsk (Kotogarov), Caucasian,
  Georgian (Rustavi); Azovskikh, Alekseeva, Anufrieva, Babaeva, Bogdanov,
  Bogoslovsky, Vinogradov, Galiev, Girenko, Gol'tison, Zhbanova, Zakrevsky,
  Ivanov, Hieromonk Gerontii, Lebedev, Lipaev, Lirin, Lomakin (two),
  L'vovsky, Makarov, Malashkin, Alfeyev, Netsvetaev, Hegumen Nikifor,
  Nikol'sky, Protsenko, Rechkunov, Solomin, Tamberg, Turenkov and others;
  and a trio:
  [`prezhdeosvyashhennaya-da-ispravitsya-molitva-moya-dlya-trio`](https://azbyka.ru/kliros/prezhdeosvyashhennaya-da-ispravitsya-molitva-moya-dlya-trio/).

### Ps 148–150: lauds, «Всякое дыхание»

At Matins the last three psalms are sung with stichera, beginning «Всякое
дыхание да хвалит Господа» (150:6). On azbyka.ru only in znamenny chant,
one voice:
[`vsyakoe-dyhanie-zapevy-na-hvalite-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/vsyakoe-dyhanie-zapevy-na-hvalite-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/)
(tone 4, with the verses), and «Всякое дыхание» on the eight tones in
[`prokimny-voskresnye-8-glasov-na-utreni-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/prokimny-voskresnye-8-glasov-na-utreni-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/).
Two composed settings of Ps 148:1 as a concert piece: Petrushevsky,
«Хвалите Господа с небес», Kievan chant
([`№7-hvalite-gospoda-s-nebes-kievskogo-raspeva-v-g-petrushevskij`](https://azbyka.ru/kliros/%e2%84%967-hvalite-gospoda-s-nebes-kievskogo-raspeva-v-g-petrushevskij/)),
and Tchaikovsky (in the polyeleos collection). Ps 150, «Хвалите Бога во
святых Его»: Degtyarev, Allemanov (concerto table).

## Antiphons of feasts and of weekdays

On feasts and weekdays the Liturgy's antiphons are psalm verses with a
refrain. The incipits were checked against the psalter.

| antiphons | psalms | collection |
|---|---|---|
| Pascha: «Воскликните Господеви вся земля», «Боже, ущедри ны», «Да воскреснет Бог» | 65, 66, 67 | [`antifony-pashi`](https://azbyka.ru/kliros/antifony-pashi/), 10 files: obikhod, Trinity-Sergius Lavra (Matfei), znamenny (and harm. Arkhangelsky), Alekseeva, Zhbanova, Lapaev, Fateev, a Serbian 3rd antiphon |
| Theophany: «Во исходе Израилеве», «Возлюбих, яко услышит Господь», «Исповедайтеся Господеви» | 113, 114, 117 | [`bogoyavlenie-antifony-prazdnika-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/bogoyavlenie-antifony-prazdnika-dlya-smeshannogo-hora/) (5), [`…-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/bogoyavlenie-antifony-dlya-muzhskogo-hora/) (3: Vologda, znamenny, Lavra), [`…-dlya-zhenskogo-hora`](https://azbyka.ru/kliros/bogoyavlenie-antifony-dlya-zhenskogo-hora/) (Zhbanova) |
| Palm Sunday: «Возлюбих», «Веровах, темже возглаголах», «Исповедайтеся» | 114, 115, 117 | [`vhod-v-ierusalim-antifony-prazdnika`](https://azbyka.ru/kliros/vhod-v-ierusalim-antifony-prazdnika/), znamenny (2 files). The three psalms were not checked against these files |
| Pentecost: «Небеса поведают», «Услышит тя Господь», «Господи, силою Твоею» | 18, 19, 20 | [`pyatidesyatnicza-troicza-noty-antifonov-zadostojnik-prichasten`](https://azbyka.ru/kliros/pyatidesyatnicza-troicza-noty-antifonov-zadostojnik-prichasten/): Alekseeva, znamenny (Solovyov), Trinity-Sergius Lavra |
| Weekdays: «Благо есть исповедатися Господеви», «Господь воцарися», «Приидите, возрадуемся» | 91, 92, 94 | [`noty-pesnopenij-antifony-vsednevnye`](https://azbyka.ru/kliros/noty-pesnopenij-antifony-vsednevnye/) (Valaam; antiphons 1–3 with «Единородный») |

The antiphons of Christmas (Ps 110, 111, 109), the Exaltation (Ps 21, 73,
98) and the Transfiguration were not found as separate files.

## Psalm concertos and free-standing psalm settings

The 18th- and 19th-century choral concerto («духовный концерт») almost
always sets psalm verses: usually the opening of a psalm, sometimes a
selection. This is where the less familiar psalms turn up. Many of these
concertos are sung as the communion piece («запричастный»).

### Bortniansky, 35 concertos for four-part choir

Numbering and titles of the Jurgenson edition (1881–82, ed. Tchaikovsky),
spelled as on Ukrainian Wikipedia. Each links to the full score of the
Dumka Capella edition.

| № | incipit | Ps | Hebr. | score (Dumka) |
|---|---|---|---|---|
| 1 | «Воспойте Господеві піснь нову» | 95, 97 or 149 | 96, 98 or 149 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert1%28ed.%29-full-score.pdf) |
| 2 | «Торжествуйте днесь всі, любящії Сіона» | — (not a psalm) |  | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert2%28ed.%29-full-score.pdf) |
| 3 | «Господи, силою Твоєю возвеселиться цар» | 20 | 21 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert3%28ed.%29-full-score.pdf) |
| 4 | «Воскликніте Господеві вся земля» | 65 | 66 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert4%28ed.%29-full-score.pdf) |
| 5 | «Услишит тя Господь в день печалі» | 19 | 20 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert5%28ed.%29-full-score.pdf) |
| 6 | «Слава во вишніх Богу» | — (Luke 2:14) |  | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert6%28ed.%29-full-score.pdf) |
| 7 | «Приідіте, возрадуємся Господеві» | 94 | 95 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert7%28ed.%29-full-score.pdf) |
| 8 | «Милости Твоя, Господи, во вік воспою» | 88 | 89 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert8%28ed.%29-full-score.pdf) |
| 9 | «Сей день, єго же сотвори Господь» | 117 | 118 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert9%28ed.%29-full-score.pdf) |
| 10 | «Пойте Богу нашему, пойте» | 46 | 47 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert10%28ed.%29-full-score.pdf) |
| 11 | «Благословен Господь, яко услиша глас моленія моєго» | 27 | 28 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert11%28ed.%29-full-score.pdf) |
| 12 | «Боже! Піснь нову воспою» | 143 | 144 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert12%28ed.%29-full-score.pdf) |
| 13 | «Радуйтеся Богу» | 80 | 81 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert13%28ed.%29-full-score.pdf) |
| 14 | «Отригну сердце моє слово благо» | 44 | 45 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert14%28ed.%29-full-score.pdf) |
| 15 | «Приідіте, воспоім, людіє» | — (Paschal hymn) |  | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert15%28ed.%29-full-score.pdf) |
| 16 | «Вознесу Тя, Боже мой» | 144 | 145 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert16%28ed.%29-full-score.pdf) |
| 17 | «Коль возлюбленна селенія Твоя, Господи» | 83 | 84 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert17%28ed.%29-full-score.pdf) |
| 18 | «Благо єсть ісповідатися Господеві» | 91 | 92 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert18%28ed.%29-full-score.pdf) |
| 19 | «Рече Господь Господеві моєму» | 109 | 110 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert19%28ed.%29-full-score.pdf) |
| 20 | «На Тя, Господи, уповах» | 30 or 70 | 31 or 71 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert20%28ed.%29-full-score.pdf) |
| 21 | «Живий в помощі Вишняго» | 90 | 91 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert21%28ed.%29-full-score.pdf) |
| 22 | «Господь просвіщеніє моє» | 26 | 27 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert22%28ed.%29-full-score.pdf) |
| 23 | «Блажені людіє відущії воскликновеніє» | 88 | 89 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert23%28ed.%29-full-score.pdf) |
| 24 | «Возведох очі моі в гори» | 120 | 121 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert24%28ed.%29-full-score.pdf) |
| 25 | «Не умолчим никогда, Богородице» | — (Theotokion) |  | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert25%28ed.%29-full-score.pdf) |
| 26 | «Господи, Боже Ізраілев» | not identified |  | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert26%28ed.%29-full-score.pdf) |
| 27 | «Гласом моім ко Господу воззвах» | 3, 76 or 141 | 3, 77 or 142 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert27%28ed.%29-full-score.pdf) |
| 28 | «Блажен муж, бояйся Господа» | 111 | 112 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert28%28ed.%29-full-score.pdf) |
| 29 | «Восхвалю імя Бога моєго» | 68 | 69 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert29%28ed.%29-full-score.pdf) |
| 30 | «Услиши, Боже, глас мой» | 63 | 64 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert30%28ed.%29-full-score.pdf) |
| 31 | «Всі язици восплещіте руками» | 46 | 47 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert31%28ed.%29-full-score.pdf) |
| 32 | «Скажи ми, Господи, кончину мою» | 38 | 39 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert32%28ed.%29-full-score.pdf) |
| 33 | «Вскую прискорбна єси душе моя» | 41 or 42 | 42 or 43 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert33%28ed.%29-full-score.pdf) |
| 34 | «Да воскреснет Бог» | 67 | 68 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert34%28ed.%29-full-score.pdf) |
| 35 | «Господи, кто обитаєт в жилищи Твоєм» | 14 | 15 | [pdf](https://www.dumkacapella.com.ua/bortianskiy-concertos/concert35%28ed.%29-full-score.pdf) |

Bortniansky also wrote concertos for **two choirs** (ten, published in
1835). Their incipits and psalms: «Исповемся Тебе, Господи, всем сердцем
моим» (Ps 9, 110 or 137), «Хвалите, отроцы, Господа» (112), «Приидите и
видите дела Божия» (45 or 65), «Кто взыдет на гору Господню» (23),
«Небеса поведают славу Божию» (18), «Кто Бог велий, яко Бог наш» (76),
«Се ныне благословите Господа» (133). The others («Слава во вышних
Богу», «Воспойте, людие», «Да молчит всякая плоть», and «Утвердися
сердце мое», which is 1 Kings 2) are not psalms. A further eleven
"unknown concertos" (Moscow: Muzyka, 2009, found by A. Lebedeva-Emelina)
include Ps 1, 71 («Боже, суд Твой цареви даждь»), 99, 95/97/149, 56/107
(«Готово сердце мое»), 67, 30/70 and 124 («Надеющиися на Господа»). No
scores were found for either group.

### Other composers, on azbyka.ru

From the concerto collections
[`sbornik-konczertov-v-nabore-anny-korol`](https://azbyka.ru/kliros/sbornik-konczertov-v-nabore-anny-korol/)
(285 files, Anna Korol's typesetting),
[`ektenii-bogorodichnye-arhierejskie-venchanie-zaupokojnye-glasy-psalmy-konczerty-raznoe`](https://azbyka.ru/kliros/ektenii-bogorodichnye-arhierejskie-venchanie-zaupokojnye-glasy-psalmy-konczerty-raznoe/),
[`velikij-post-konczertnye-i-zaprichastnye-pesnopeniya`](https://azbyka.ru/kliros/velikij-post-konczertnye-i-zaprichastnye-pesnopeniya/),
[`pasha-konczertnye-pesnopeniya`](https://azbyka.ru/kliros/pasha-konczertnye-pesnopeniya/)
and [`sbornik-duhovnyh-konczertov-vasiliya-fateeva`](https://azbyka.ru/kliros/sbornik-duhovnyh-konczertov-vasiliya-fateeva/):
the files whose title is a psalm incipit. The names to look for among the
older composers are **Vedel'** (Ps 6/37, 7, 12, 27, 85, 103, 136),
**Degtyarev** (Ps 1, 21, 50, 76, 85, 101, 117, 150), **Berezovsky** (Ps 70,
«Не отвержи мене во время старости»), **Bortniansky**, **Sarti** and **L'vov**.

| Ps | Hebr. | setting (title and composer as azbyka.ru gives them) | PDF |
|---|---|---|---|
| 1 | 1 | "Блажен муж" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/06_blazhen-muzh.pdf) |
| 1 | 1 | "Блажен муж" Дегтярев №5 | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/blazhen-muzh-degtyarev-№5.pdf) |
| 1 | 1 | В.Фатеев Блажен муж. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/06_blazhen-muzh-1.pdf) |
| 3, 76 or 141 | 3, 77 or 142 | "Гласом моим" Архангельский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/glasom-moim-arhangelskij.pdf) |
| 4 | 4 | "Внегда призвати ми..." (АТБ) В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/04_vnegda-prizvati-mi.pdf) |
| 4 | 4 | В.Фатеев Внегда призвати ми. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/04_vnegda-prizvati-mi-1.pdf) |
| 5 | 5 | "Глаголы моя внуши, Господи" Львов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/glagoly-moya-vnushi-gospodi-lvov.pdf) |
| 6 or 37 | 6 or 38 | "Господи да не яростию Твоею" Ведель гарм. Февролина | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospodi-da-ne-yarostiyu-tvoeyu-vedel-garm.-fevrolina.pdf) |
| 7 | 7 | Господи Боже мой на Тя уповах, № 2, А.Л. Ведель | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/05/gospodi-bozhe-moj-na-tya-upovah-№-2-a.l.-vedel.pdf) |
| 8 | 8 | "Господи, Господь наш" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/01_gospodi-gospod-nash.pdf) |
| 8 | 8 | В.Фатеев Господи, Господь наш. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/01_gospodi-gospod-nash-1.pdf) |
| 8 | 8 | Господи Господь наш Красностовский 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/gospodi-gospod-nash-krasnostovskij-4g-smh.pdf) |
| 9, 110 or 137 | 9–10, 111 or 138 | "Исповемся Тебе, Господи" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/02_ispovemsya-tebe-gospodi.pdf) |
| 12 | 13 | "Доколе Господи" Аллеманов Д. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2026/02/dokole_gospodi_zabudesh_mya_d_v_allemanov_4g_smh.pdf) |
| 12 | 13 | "Доколе Господи" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/07_dokole-gospodi.pdf) |
| 12 | 13 | "Доколе Господи" Ведель | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/dokole-gospodi-vedel.pdf) |
| 12 | 13 | "Доколе Господи" Извеков (ж.х.) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/dokole-gospodi-izvekov-zh.h..pdf) |
| 12 | 13 | "Доколе Господи" Извеков трио | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/dokole-gospodi-trio.pdf) |
| 12 | 13 | "Доколе Господи" Извеков трио САБ | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/06/dokole_gospodi_izvekov_sab_3g_smh.pdf) |
| 12 | 13 | "Доколе Господи" Лирин | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/dokole-gospodi-lirin.pdf) |
| 12 | 13 | "Доколе, Господи" Аллеманов (иной набор) 4 стана | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2026/05/dokole_gospodi_zabudeshi_d_allemanov_4g_4stana_smh.pdf) |
| 12 | 13 | В.Фатеев Доколе, Господи. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/07_dokole-gospodi-1.pdf) |
| 14 | 15 | "Господи кто обитает" Зиновьев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospodi-kto-obitaet-zinovev.pdf) |
| 14 | 15 | "Господи кто обитает" Мироносицкий | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospodi-kto-obitaet-mironosiczkij.pdf) |
| 14 | 15 | Псалом 14 (В.Ковальджи) стр. [1] | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/ps14_1.pdf) |
| 14 | 15 | Псалом 14 Мироносицкий 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/psalom-14-mironosiczkij-4g-smh.pdf) |
| 17 | 18 | "Возлюблю Тя, Господи" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/08_vozlyublyu-tya-gospodi.pdf) |
| 17 | 18 | "Возлюблю Тя, Господи" Львов ор. 37 | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/vozlyublyu-tya-gospodi-lvov-or.-37.pdf) |
| 17 or 119 | 18 or 120 | Внегда скорбети ми (А.Архангельский) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/arh_vnegda.pdf) |
| 19 | 20 | "Услышит тя Господь в день печали" Ручкин И. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/11/ruchkin-uslyshit-tya-gospod.pdf) |
| 19 | 20 | Концерт "Услышит тя Господь в день печали", пс. 19 (Н.Сайкович) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/saikovich_ps19.pdf) |
| 20 | 21 | "Господи силою Твоею" Бортнянский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospodi-siloyu-tvoeyu-bortnyanskij.pdf) |
| 21 | 22 | "Боже, Боже мой, вонми ми" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/bozhe-bozhe-moj-degtyarev.pdf) |
| 21 | 22 | "Боже, Боже мой, вонми ми" Шведов ор. 44 № 2 | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/bozhe-bozhe-moj-vonmi-mi-shvedov-or.-44-№-2.pdf) |
| 23 | 24 | " Кто есть сей Царь славы" Н. Римский-Корсаков. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/06/n.-rimskij-korsakov.-kto-est-sej-czar-slavy.pdf) |
| 24 or 27 | 25 or 28 | "К Тебе Господи" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/k-tebe-gospodi-degtyarev.pdf) |
| 24 | 25 | "К Тебе, Господи, возведох душу мою" Псалом 24 Рябченко (соло баритон) для муж. хора | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/09/psalom-24-ryabchenko-solo-bariton-4g-muzh-h.pdf) |
| 25 | 26 | "Господи возлюбих" Мошегов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospodi-vozlyubih-moshegov.pdf) |
| 26 | 27 | "Господь просвещение мое" Мироносицкий | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospod-prosveshhenie-moe-mironosiczkij.pdf) |
| 26 | 27 | "Господь просвещение мое" Никольский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospod-prosveshhenie-moe-nikolskij.pdf) |
| 26 | 27 | "Господь просвещение мое" Шмелькова мх 3г | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/09/psalom-26-0.pdf) |
| 26 | 27 | Псалом 26 Кедров-отец Н. 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/psalom-26-kedrov-otecz-n.-4g-smh.pdf) |
| 27 | 28 | К Тебе, Господи, воззову (А.Ведель, пер. протод. Тарасия Мудрака) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/ps27_vedel_mudrak.pdf) |
| 32 | 33 | "Радуйтеся праведнии" | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/radujtesya-pravednii.pdf) |
| 32 | 33 | Концерт "Радуйтеся, праведнии, о Господе", пс. 32 (Н.Сайкович) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/saikovich_ps32.pdf) |
| 33 | 34 | Псалом 33 (А.Шишкин) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/ps33_shishkin.pdf) |
| 38 | 39 | "Скажи ми, Господи" (Н.Бутомо, концерт) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/skazhi_butomo.pdf) |
| 38 | 39 | "Скажи ми, Господи" Оболенский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/skazhi-mi-gospodi-obolenskij.pdf) |
| 38 | 39 | "Скажи ми, Господи" Чекалов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/skazhi-mi-gospodi-chekalov.pdf) |
| 38 | 39 | Скажи ми Господи Оболенский П. 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/skazhi-mi-gospodi-obolenskij-p.-4g-smh.pdf) |
| 40 | 41 | "Блажен разумеваяй" Ишин | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/blazhen-razumevayaj-ishin.pdf) |
| 43 | 44 | Боже, ушима нашима" Псалом 43 Шмелькова муж. трио | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/09/psalom-43.pdf) |
| 46 | 47 | "Вси языцы восплещите руками" Аллеманов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/vsi-yazyczy-vospleshhite-rukami-allemanov.pdf) |
| 50 | 51 | " Помилуй мя Боже" (Псалом 50) иг. Феофан (Зиборов) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/05/ig.-feofan-ziborov-pomiluj-mya-bozhe-psalom-50.pdf) |
| 50 | 51 | "Помилуй мя, Боже" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/02/pomiluj-mya-bozhe-degtyarev.pdf) |
| 50 | 51 | "Помилуй мя, Боже" Насаев перел. для смеш. хора Богодаевой | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/02/pomiluj-mya-bozhe-nasaev-perel.-dlya-smesh.-hora-bogodaevoj.pdf) |
| 53 | 54 | "Боже во имя Твое" Бортнянский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/bozhe-vo-imya-tvoe-bortnyanskij.pdf) |
| 53 | 54 | "Боже во имя Твое" Сапиенц | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/02/bozhe-vo-imya-tvoe.-sapiencz.pdf) |
| 54 | 55 | Внуши Боже молитву мою, А. Гречанинов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/05/vnushi-bozhe-molitvu-moyu-a.-grechaninov.pdf) |
| 54 | 55 | Внуши Боже молитву моя Архангельский А. 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/vnushi-bozhe-molitvu-moya-arhangelskij-a.-4g-smh.pdf) |
| 62 | 63 | "Боже, Боже мой, к Тебе утренюю" Орлов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/bozhe-bozhe-moj-orlov.pdf) |
| 65 | 66 | "Благословите, языцы, Бога нашего" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/03_blagoslovite-yazyczy-boga-nashego.pdf) |
| 65 | 66 | В.Фатеев Благословите, языцы, Бога нашего. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/03_blagoslovite-yazyczy-boga-nashego-1.pdf) |
| 65 | 66 | Воскликните Господеви вся земля, Гречанинов, Чесноков | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/05/voskliknite-gospodevi-vsya-zemlya-grechaninov-chesnokov.pdf) |
| 66 | 67 | "Боже, ущедри ны" Иванов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/bozhe-ushhedri-ny-ivanov.pdf) |
| 66 | 67 | "Боже, ущедри ны" Псалом 66 Рябченко для муж. хора | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/09/psalom-66-ryabchenko-4g-muzh_h.pdf) |
| 67 | 68 | Да воскреснет Бог (Д. Бортнянский, конц. №34) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/bort_da_vosk.pdf) |
| 70 | 71 | "Не отвержи мене" Березовский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/ne-otverzhi-mene-berezovskij.pdf) |
| 70 | 71 | "Не отвержи мене" Кравцов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/ne-otverzhi-mene-kravczov.pdf) |
| 76 | 77 | "Кто Бог велий" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/kto-bog-velij-degtyarev.pdf) |
| 85 | 86 | "Приклони Господи" Ведель | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/prikloni-gospodi-vedel.pdf) |
| 85 | 86 | "Приклони Господи" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/prikloni-gospodi-degtyarev.pdf) |
| 91 | 92 | "Благо есть исповедатися Господеви" Шведов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/blago-est-ispovedatisya-gospodevi-shvedov.pdf) |
| 94 | 95 | "Приидите возрадуемся Господеви" | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/priidite-vozraduemsya-gospodevi.pdf) |
| 99 | 100 | "Воскликните Богови" Панченко | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/voskliknite-bogovi-panchenko.pdf) |
| 101 | 102 | "В началех Ты Господи" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/v-nachaleh-ty-gospodi-degtyarev.pdf) |
| 101 or 142 | 102 or 143 | Господи услыши молитву мою Архангельский 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/gospodi-uslyshi-molitvu-moyu-arhangelskij-4g-smh.pdf) |
| 102 | 103 | "Благословите Господа вси Ангели Его" (псалом 102) Ручкин И. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/11/ruchkin-blagoslovite-gospoda-polnaya-partitura.pdf) |
| 105, 106, 117 or 135 | 106, 107, 118 or 136 | "Исповедайтеся Господеви" Головатский (м.х.) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/ispovedajtesya-gospodevi-golovatskij-m.h..pdf) |
| 109 | 110 | Во светлостях святых Твоих, В. Ковальджи | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/05/vo-svetlostyah-svyatyh-tvoih-v.-kovaldzhi.pdf) |
| 111 | 112 | "В память вечную" Локтев ор. 5 № 3 | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/v-pamyat-vechnuyu-loktev-or.-5-№-3.pdf) |
| 111 | 112 | Блажен муж бояйся Господа Бортнянский Д. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/blazhen-muzh-boyajsya-gospoda-bortnyanskij-d.pdf) |
| 117 | 118 | Пасха прокимен "Сей день" Дегтярев четырехголосное для смеш. хора | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/09/pasha-prokimen-degtyareva-4g-smh.pdf) |
| 117 | 118 | Сей день (концерт на Пасху) Бортнянский 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/sej-den-konczert-na-pashu-bortnyanskij-4g-smh.pdf) |
| 117 | 118 | Сей день, егоже сотвори Господь (Д.Бортнянский, конц. №9) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/bort_sej_den.pdf) |
| 120 | 121 | "Возведох очи мои" Лаврское | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/vozvedoh-ochi-moi-lavrskoe.pdf) |
| 127 | 128 | Блажени вси боящиися Господа (?, пер. для ж/х Е.Субботкиной) | [pdf](https://azbyka.ru/kliros/wp-content/uploads/kliros/noty/zhen_bl_vsi.pdf) |
| 132 | 133 | "Се что добро" Ипполитов-Иванов ор.29 № 1 | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/se-chto-dobro-ippolitov-ivanov-or.29-№-1.pdf) |
| 133 | 134 | "Се ныне" Ипполитов-Иванов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/se-nyne-ippolitov-ivanov.pdf) |
| 133 | 134 | "Се ныне" Ипполитов-Иванов перел. для м.х. Богодаевой | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/se-nyne-ippolitov-ivanov-perel.-dlya-m.h.-bogodaevoj.pdf) |
| 133 | 134 | "Се ныне" Рютов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/se-nyne-ryutov.pdf) |
| 133 | 134 | Сы ныне благословите Ипполитов-Иванов перелож Кедрова-сына 4г смх | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/sy-nyne-blagoslovite-ippolitov-mvanov-perelozh-kedrova-syna-4g-smh.pdf) |
| 136 | 137 | На реках Вавилонских Мельников | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2025/10/na-rekah-vavilonskih-melnikov.pdf) |
| 140 | 141 | "Господи воззвах" Теплинский | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/gospodi-vozzvah-teplinskij.pdf) |
| 150 | 150 | "Хвалите Бога во святых" Аллеманов | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/hvalite-boga-vo-svyatyh-allemanov.pdf) |
| 150 | 150 | "Хвалите Бога во святых" Дегтярев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2023/03/hvalite-boga-vo-svyatyh-degtyarev.pdf) |
| several (12, 68, 118, 142) |  | "Услыши мя, Господи" В. Фатеев | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/05_uslyshi-mya-gospodi.pdf) |
| several (12, 68, 118, 142) |  | В.Фатеев Услыши мя, Господи. | [pdf](https://azbyka.ru/kliros/wp-content/uploads/2024/09/05_uslyshi-mya-gospodi-1.pdf) |

## Single verses: prokeimena, koinonika, refrains

Most psalms reach the choir as a single verse. Every incipit below was
found in the psalter. The verse numbers are Slavonic.

### Koinonika (communion verses)

| verse | text | when | collection(s) |
|---|---|---|---|
| 148:1 | «Хвалите Господа с небес» | Sunday | [`liturgiya-prichasten-hvalite-gospoda`](https://azbyka.ru/kliros/liturgiya-prichasten-hvalite-gospoda/), 36 files (Antsev, Arensky, Arnold, Arkhangelsky op. 32 and op. 70, Bakhmetev, Bortniansky (three), Lapaev, Lomakin, Lyadov, Rimsky-Korsakov, Chesnokov op. 10 №5, Yaichkov…); trio: [`voskresnyj-prichastnyj-stih-hvalite-gospoda-s-nebes-dlya-trio`](https://azbyka.ru/kliros/voskresnyj-prichastnyj-stih-hvalite-gospoda-s-nebes-dlya-trio/) (4) |
| 103:4 | «Творяй Ангелы Своя духи» | Monday; angels | [`liturgiya-prichasten-tvoryaj-angely`](https://azbyka.ru/kliros/liturgiya-prichasten-tvoryaj-angely/) (9), [`prichastnyj-stih-tvoryaj-angely-dlya-trio`](https://azbyka.ru/kliros/prichastnyj-stih-tvoryaj-angely-dlya-trio/) (5) |
| 111:6 | «В память вечную будет праведник» | Tuesday; saints | [`liturgiya-prichasten-v-pamyat-vechnuyu`](https://azbyka.ru/kliros/liturgiya-prichasten-v-pamyat-vechnuyu/) (12), [`prichastnyj-stih-v-pamyat-vechnuyu-dlya-trio`](https://azbyka.ru/kliros/prichastnyj-stih-v-pamyat-vechnuyu-dlya-trio/) (4) |
| 115:4 | «Чашу спасения прииму» | Wednesday; feasts of the Theotokos | [`liturgiya-prichastne-chashu-spaseniya`](https://azbyka.ru/kliros/liturgiya-prichastne-chashu-spaseniya/) (14), [`prichasten-bogorodicze-chashu-spaseniya-priimu-dlya-trio`](https://azbyka.ru/kliros/prichasten-bogorodicze-chashu-spaseniya-priimu-dlya-trio/) (5) |
| 18:5 | «Во всю землю изыде вещание их» | Thursday; apostles | [`liturgiya-prichasten-vo-vsyu-zemlyu`](https://azbyka.ru/kliros/liturgiya-prichasten-vo-vsyu-zemlyu/) (5), [`prichastnyj-stih-apostolam-vo-vsyu-zemlyu`](https://azbyka.ru/kliros/prichastnyj-stih-apostolam-vo-vsyu-zemlyu/) (2); see also `references/vo_vsyu_zemlyu/` |
| 73:12 | «Спасение соделал еси посреде земли» | Friday; the Cross | [`liturgiya-prichasten-spasenie-sodelal-esi`](https://azbyka.ru/kliros/liturgiya-prichasten-spasenie-sodelal-esi/) (5), [`prichastnyj-stih-v-pyatniczu-spasenie-sodelal-esi-dlya-trio`](https://azbyka.ru/kliros/prichastnyj-stih-v-pyatniczu-spasenie-sodelal-esi-dlya-trio/) (6) |
| 32:1 | «Радуйтеся, праведнии, о Господе» | Saturday; all saints | [`liturgiya-prichasten-radujtesya-pravednii`](https://azbyka.ru/kliros/liturgiya-prichasten-radujtesya-pravednii/) (7) |
| 64:5 | «Блажени, яже избрал и приял еси, Господи» (Ps: «Блажен, егоже избрал…») | the departed; Saturday | [`prichasten-blazheni-yazhe-izbral-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/prichasten-blazheni-yazhe-izbral-dlya-smeshannogo-hora/) (17, with Berezovsky), [`noty-prichastna-zaupokojnogo-blazheni-yazhe-izbral`](https://azbyka.ru/kliros/noty-prichastna-zaupokojnogo-blazheni-yazhe-izbral/) (17) |
| 4:7 | «Знаменася на нас свет лица Твоего, Господи» | Exaltation of the Cross | [`prichasten-krestu-znamenasya-na-nas-svet-licza`](https://azbyka.ru/kliros/prichasten-krestu-znamenasya-na-nas-svet-licza/) (5) |
| 131:13 | «Избра Господь Сиона» | Annunciation | [`blagoveshhenie-prichasten-prazdnika`](https://azbyka.ru/kliros/blagoveshhenie-prichasten-prazdnika/) (4) |
| 117:26 | «Благословен грядый во имя Господне» | Palm Sunday | [`prichasten-v-nedelyu-vaij`](https://azbyka.ru/kliros/prichasten-v-nedelyu-vaij/) (3) |
| 142:10 | «Дух Твой благий наставит мя на землю праву» | Pentecost | in [`pyatidesyatnicza-troicza-noty-antifonov-zadostojnik-prichasten`](https://azbyka.ru/kliros/pyatidesyatnicza-troicza-noty-antifonov-zadostojnik-prichasten/) (9: Valyaev (two), Golovatsky, Degtyarev, Koval'dzhi, Lomakin, Rimsky-Korsakov, Solovyov, Chesnokov op. 25 №10), [`pyatidesyatnicza-prichastnyj-stih-dlya-trio-duh-tvoj-blagij`](https://azbyka.ru/kliros/pyatidesyatnicza-prichastnyj-stih-dlya-trio-duh-tvoj-blagij/) (3) |
| 88:16 | «Во свете лица Твоего, Господи, пойдут» | Transfiguration | [`preobrazhenie-gospodne-prichasten-dlya-trio`](https://azbyka.ru/kliros/preobrazhenie-gospodne-prichasten-dlya-trio/) (2) |
| 33:9 | «Вкусите и видите» | Presanctified Liturgy | see Ps 33 above |
| all | the weekly and festal koinonika as a set | | Lapaev №1–3 in [`prichastnyj-stih-sborniki-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/prichastnyj-stih-sborniki-dlya-smeshannogo-hora/); Valaam znamenny in [`noty-pesnopenij-liturgiya-prichastny-sedmichnye-na-kazhdyj-den`](https://azbyka.ru/kliros/noty-pesnopenij-liturgiya-prichastny-sedmichnye-na-kazhdyj-den/) (with Kustovsky's weekly set); znamenny, one voice, in [`prichastny-liturgii-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/prichastny-liturgii-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/) |

The koinonika of Christmas («Избавление посла Господь», Ps 110:9),
Ascension («Взыде Бог в воскликновении», 46:6) and Holy Saturday («Воста
яко спя Господь», 77:65) are psalm verses too, but were not found as
separate files in the collections fetched.

### Prokeimena and other refrains

| verse | text | use | collection(s) |
|---|---|---|---|
| 92:1 | «Господь воцарися, в лепоту облечеся» | Saturday vespers | [`prokimen-na-vecherni-subboty-gospod-voczarisya`](https://azbyka.ru/kliros/prokimen-na-vecherni-subboty-gospod-voczarisya/) (16: Babaeva, Bankovsky, Vedel', Don/Kiev-Pechersk/Solovetsky, Egorov, Kastal'sky, Lavra, Lirin, Ippolitov-Ivanov, Stetsenko, Trinity-Sergius Lavra, Valaam, Ryabchenko…); Smol'sky in [`velikie-prokimny-na-vecherni-noty-pesnopenij`](https://azbyka.ru/kliros/velikie-prokimny-na-vecherni-noty-pesnopenij/) |
| 133:1, 4:4, 22:6, 53:3, 120:2, 58:10 | the daily vespers prokeimena («Се ныне», «Господь услышит мя», «Милость Твоя, Господи, поженет мя», «Боже, во имя Твое», «Помощь моя от Господа», «Боже, заступник мой») | Sunday to Friday vespers | [`prokimny-vecherni-noty-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/prokimny-vecherni-noty-dlya-smeshannogo-hora/) (Tsololo; znamenny), [`prokimny-vecherni-noty-dlya-muzhskogo-hora`](https://azbyka.ru/kliros/prokimny-vecherni-noty-dlya-muzhskogo-hora/), [`prokimny-vecherni-sedmichnye-noty-pesnopenij-znamennogo-raspeva`](https://azbyka.ru/kliros/prokimny-vecherni-sedmichnye-noty-pesnopenij-znamennogo-raspeva/) |
| 113:11, 76:14, 60:6, 68:18 | the great prokeimena «Бог наш на небеси», «Кто Бог велий», «Дал еси достояние», «Не отврати лица Твоего» | Sunday evening, feasts, Lent | [`prokimen-bog-nash-na-nebesi-i-na-zemli`](https://azbyka.ru/kliros/prokimen-bog-nash-na-nebesi-i-na-zemli/) (Zorin, Tyulyupa, Hegumen Siluan); tags `nazvanie-velikij-prokimen-dal-esi-dostoyanie` and `nazvanie-velikij-prokimen-ne-otvrati-licza-tvoego`; two voices: [`velikie-prokimny-velikogo-posta-dlya-dvuh-golosov`](https://azbyka.ru/kliros/velikie-prokimny-velikogo-posta-dlya-dvuh-golosov/) |
| 11:6, 7:7, 95:10, 43:27, 9:33, 79:3, 145:10 | the Sunday matins prokeimena of the eight tones | Sunday matins | [`prokimny-voskresnye-na-utreni-glasy-1-8-noty-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/prokimny-voskresnye-na-utreni-glasy-1-8-noty-dlya-smeshannogo-hora/) (Kievan; znamenny ×2), znamenny one voice in [`prokimny-voskresnye-8-glasov-na-utreni-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/prokimny-voskresnye-8-glasov-na-utreni-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/) |
| 32:22, 117:14, 46:7, 103:24, 11:8, 27:9, 28:11, 75:12 | the Sunday Liturgy prokeimena of the eight tones | Liturgy | [`noty-pesnopenij-prokimny-liturgii`](https://azbyka.ru/kliros/noty-pesnopenij-prokimny-liturgii/) (Ruchkin, Kustovsky, two voices, women…), Ledkovsky's collection in [`noty-pesnopenij-liturgii-sbornik-prokimnov-v-garm-ledkovskogo`](https://azbyka.ru/kliros/noty-pesnopenij-liturgii-sbornik-prokimnov-v-garm-ledkovskogo/) (with the alleluia verses on all tones) |
| (various) | alleluia verses, all from the psalms | Liturgy | [`liturgiya-alliluiya-dlya-smeshannogo-hora`](https://azbyka.ru/kliros/liturgiya-alliluiya-dlya-smeshannogo-hora/) (71 files) |
| 115:6, 44:18, 44:11, 95:2, 113:3 | «Честна пред Господем», «Помяну имя Твое», «Слыши, дщи», «Благовестите день от дне», «Море виде и побеже» | feast matins | Shevtsov's set in [`prokimen-na-utreni-chestna-pred-gospodem-noty-pesnopenij`](https://azbyka.ru/kliros/prokimen-na-utreni-chestna-pred-gospodem-noty-pesnopenij/); Annunciation (95:2): [`blagoveshhenie-prokimny-na-utreni-i-liturgii-blagovestite-den-ot-dne`](https://azbyka.ru/kliros/blagoveshhenie-prokimny-na-utreni-i-liturgii-blagovestite-den-ot-dne/) (4); Theophany (113:3): [`bogoyavlenie-prokimen-na-utreni`](https://azbyka.ru/kliros/bogoyavlenie-prokimen-na-utreni/) |
| 117:24 | «Сей день, егоже сотвори Господь» | Paschal prokeimenon | Degtyarev: [`noty-pesnopenij-prokimen-pashi-sej-den`](https://azbyka.ru/kliros/noty-pesnopenij-prokimen-pashi-sej-den/); Bortniansky's concerto №9 |
| 117:27 | «Бог Господь и явися нам» | Matins | znamenny, eight tones: [`bog-gospod-na-8-glasov-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe`](https://azbyka.ru/kliros/bog-gospod-na-8-glasov-noty-pesnopenij-znamennogo-raspeva-odnogolosnoe/) |
| 98:9 | «Свят Господь Бог наш» | Sunday matins | [`noty-pesnopeniya-svyat-gospod-bog-nash`](https://azbyka.ru/kliros/noty-pesnopeniya-svyat-gospod-bog-nash/) (7: Bulgarian, Valaam, znamenny, Rebikov, Stetsenko) |
| 112:2 | «Буди имя Господне благословено» | end of Liturgy; Vigil | [`budi-imya-gospodne-blagosloveno`](https://azbyka.ru/kliros/budi-imya-gospodne-blagosloveno/) (24: Antsev, Sakhno, Vedel', Galician, Grigor'ev, Emel'yanov, Konstantinov, Nikol'sky, Rebikov, Ryabchikov, Ryabchenko, Smolensky, Stetsenko, Tolstokulakov) |
| 112:3 | «От восток солнца до запад» | hierarchical service | in the miscellany post above (anonymous; Orlov; Tsololo) |
| 81:8 | «Воскресни, Боже, суди земли» | Holy Saturday Liturgy | in the Holy Saturday post (Valaam, Petrushevsky, Rimsha, Turchaninov, Chesnokov op. 48 №2) |
| 21:19 | «Разделиша ризы моя себе» | Holy Friday matins | [`pesnopeniya-velikogo-pyatka-antifony-tripesnecz-kondak-svetilen`](https://azbyka.ru/kliros/pesnopeniya-velikogo-pyatka-antifony-tripesnecz-kondak-svetilen/) (9: Bortniansky, Galiev, Dylevsky, Zhbanova, Zakrevsky, Lapaev, Nikanor) |
| 127:1 | «Блажени вси боящиися Господа» | wedding | in the miscellany post above (arr. Subbotkina, women's choir); see also the tags `treba-venchanie` and `sborniki-venchanie` |

## Outside azbyka.ru

Complete Vigil settings, with Ps 103, Ps 1 and Ps 134–135 as separate
numbers, on IMSLP (found by title search, not opened):

- Rachmaninov, *Всенощное бдение*, op. 37: №2 «Благослови, душе моя»
  (Ps 103), №3 «Блажен муж» (Ps 1), №8 «Хвалите имя Господне» (Ps 134–135).
  [IMSLP](https://imslp.org/wiki/Vespers,_Op.37_(Rachmaninoff,_Sergei)).
- Tchaikovsky, *Всенощное бдение*, op. 52:
  [IMSLP](https://imslp.org/wiki/All-Night_Vigil,_Op.52_(Tchaikovsky,_Pyotr)).
- Chesnokov, *Всенощное бдение*, op. 44 (on IMSLP as
  [All-night Vigil, Op.44](https://imslp.org/wiki/All-night_Vigil,_Op.44_(Chesnokov,_Pavel))),
  and the music for the Vigil, op. 21. azbyka.ru has his Ps 103 and Ps 1
  from op. 44 (see above).

## Not collected and leads

- **CPDL** (cpdl.org) has much of this repertoire, with texts and
  translations, among them Bortniansky's concertos and Rachmaninov's op. 37.
  It answered scripts with a bot check ("Just a moment…"), so it was not
  searched. It is worth a look in a browser for any psalm in the
  concerto table.
- **Coverage.** 98 of the 150 psalms have at least one setting here that
  belongs to that psalm alone (a whole psalm, a verse, or a concerto).
  Shared incipits add eight more (Ps 6, 30, 37, 41, 42, 97, 110, 137). No
  setting was found for Ps 10, 13, 15, 16, 29, 31, 34–36, 39, 45, 47–49, 51,
  52, 55–57, 59, 61, 69, 71 (only one of Bortniansky's "unknown" concertos, score not found),
  72, 74, 77 (except the Holy Saturday koinonikon, 77:65), 78, 82, 84, 86,
  87, 89, 93, 96, 100, 104–108, 138, 139, 146 and 147. The likeliest
  places to find more are the concerto repertoire (CPDL) and the
  prokeimena and alleluia verses of the Menaion.
- **The obikhods.** The Znamenny psalmody of the Synodal one-voice
  Obikhod (1909, `references/obihod_1909/`) has since been located page by
  page: see `psalm_znamenny_sources.md`. Its Kievan and Greek versions,
  and the Moscow «Круг» (`references/moscow_krug/`), were not looked
  through.
- **Musica Russica** (musicarussica.com) sells modern editions with
  transliteration of much of this repertoire. Not searched.
- **Bortniansky's double-choir and "unknown" concertos**: no scores
  found. The 1835 edition is described on
  [culture.ru](https://www.culture.ru/catalog/tchaikovsky/ru/item/archiv/d-s-bortnyanskiy-polnoe-sobranie-duhovno-muzykalnyh-sochineniy-10-koncertov-dlya-dvuh-horov-gimny-i-chastnye-molitvy)
  (Tchaikovsky archive).
- The azbyka.ru posts were read as lists of titles only. No score was
  opened, so voicing, key and completeness are as the titles say.
