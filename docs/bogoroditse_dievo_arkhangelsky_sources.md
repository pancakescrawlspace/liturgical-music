# Богородице Дево, Greek chant, arr. A. A. Arkhangelsky: sources

`bogoroditse_dievo_arkhangelsky.mscz` (with its `.musicxml`, `.ly` and `.pdf`)
is «Богородице Дево, радуйся» in Greek chant, arranged for mixed choir by
Alexander Andreyevich Arkhangelsky (1846–1924). Researched on 2026-10-22 and
2026-10-23. Beside it are `_serif` versions (the lyrics in a serif font, Times
New Roman), `_koor` versions (choir prints with larger lyrics, from
`tools/koor-variant.py --size 18`), and `bogoroditse_dievo_arkhangelsky.toml`
with `video/bogoroditse_dievo_arkhangelsky.mscz` and
`video/audio/bogoroditse_dievo_arkhangelsky.mscz`, the settings and scores of
its video (`tools/make-videos.py bogoroditse_dievo_arkhangelsky`).

## The edition

- [Всенощное бдение, kpds42.ru](https://kpds42.ru/pages/vsenoshchnoe-bdenie):
  list of Vigil hymns with "Богородице Дево, греч.р., гарм. Архангельского":
  - [PDF](https://kpds42.ru/files/content/bogorodice_devo_grecheskiy_arhangelskiy.pdf):
    "Богородице Дево. Греческий распев. Муз. А. Архангельского", G major,
    SATB on two staves, in doubled note values (quarters where the score
    has eighths).
  - [MIDI](https://kpds42.ru/files/content/bogorodice_devo_grecheskiy_arhangelskiy.mid):
    a recorded performance (soprano in the track named "Tenor", alto in
    "Lead", tenor and bass together in "Choir Aahs").

The score follows the kpds42.ru edition: its notes, slurs and text («Тобою:»,
«женах,»), compared note for note (pitches and durations, all four voices)
with the MIDI, the doubtful spots checked in the PDF. The note values are half
the PDF's. The underlay and hyphenation follow the style of the other scores
here («Де ___ во,»; the PDF hyphenates «ра-ду-йся», «Бла-го-да-тна-я»,
«Го-сподь», «Бла-го-сло-ве-нна»).

In six details it follows another printing of the same arrangement, a typeset
page marked «© МПРС, нотный набор, оформление, 2002» (the last digit of the
year is hard to read), which is not online (2026-10-23):

- the attribution «Греческий распев / в перел. А. А. Архангельского», as
  composer text (kpds42.ru: «Муз. А. Архангельского»);
- the *p* at the start (shown above the women's staff, hidden on the men's);
- m4, «Тво-е-го,»: the last chord is a dotted half (kpds42.ru: a half note,
  a whole note in its doubled values);
- m5: the final chord is a whole note with fermatas (kpds42.ru: a half note,
  a whole note in its doubled values);
- m5: the bass's low G2 in that chord, which kpds42.ru doesn't have;
- «Плод» with a capital.

"перел." is *переложение* ("в переложении", in the arrangement of): the
setting of an existing chant melody for choir, as opposed to "муз."
(music by), which the kpds42.ru edition has.

The downloaded scores (the kpds42.ru PDF and MIDI, saved as
`kpds42_arkhangelsky_greek.pdf` and `.mid`, and the azbyka.ru PDFs below) are
in `references/bogoroditse_dievo/`, which is not in git;
`download-references.sh` downloads them again.

## The chant behind the arrangement

- [Архангельский, Александр – Богородице Дево, orthodoxchoral.ru](https://www.orthodoxchoral.ru/ru/sources/3623)
  (catalogue card; 404 when fetched on 2026-10-23, quoted by the search
  results): the melody is "из Обихода нотного пения, Греческого распева,
  подобен «Еже от века утаенное»", SATB, first printed edition Ar002-16.
- [Обиход нотного пения употребительных церковных роспевов, ч. 1, Всенощное бдение (Синодальное изд., 1909), Русское нотное наследие](https://kp.rusneb.ru/item/material/obihod-notnogo-peniya-upotrebitelnyh-cerkovnyh-rospevov-odnogolosie--ch-1-vsenoshchnoe-bdenie):
  the Synodal monophonic chant book (first redaction 1892) the melody
  comes from. A PDF of this part (a 2002 scan, 204 pages) is in the
  library of the church-singing school "Глаголь":
  [Всенощное бдение](http://quadratum.glagol-verbum.com/biblioteka/Obikhod_1909_-_vsenoschnoe.pdf), saved as
  `references/obihod_1909/obihod_1909_ch1_vsenoshchnoe.pdf`; its table of
  contents is on PDF p. 3. The Greek-chant «Бце Дѣво радꙋйсѧ» is on folio
  ла (31) = PDF p. 63, the lower half; the Kievan and shortened Kievan
  follow on p. 64 (contents: «ла — ла об.»; located 2026-11-18). Not yet
  compared with the score.
- [Богородичны отпустительные, azbyka.ru](https://azbyka.ru/bogosluzhenie/bogorodichny-otpustitelnye-poyushhiesya-posle-troparej-ves-god/):
  «Еже от века утаенное» is the dismissal Theotokion of tone 4. "Подобен"
  means the text is sung to that hymn's melody; the D major Greek-chant
  setting below is likewise labelled "Греческого распева, гл. 4".
- [ikliros.com: Еже от века утаенное](https://ikliros.com/category/pervye-slova-pesnopeniya/ezhe-ot-veka-utaennoe):
  settings of that Theotokion (other chants), found while searching.

## Other settings looked at (not this arrangement)

- [Всенощная: «Богородице, Дево, радуйся» – подборка нот, azbyka.ru](https://azbyka.ru/kliros/vsenoshhnaya-bogorodicze-devo-radujsya-podborka-not-pesnopeniya/):
  azbyka.ru's collection of settings of the hymn, where the following came from.
- ["Богородице Дево", Греческий распев (PDF)](https://azbyka.ru/kliros/wp-content/uploads/2023/05/bogorodicze-devo-grecheskaya.pdf):
  the same chant in G major, typeset by Anna Korol, no arranger named.
  Same melody, but a different harmonization from m2 on (e.g. "Господь с
  Тобою"), and its *p* is at "ю" instead of at the start.
- [Богородице Дево греческого распева, гл. 4 (PDF)](https://azbyka.ru/kliros/wp-content/uploads/2023/05/bogoroditse_devo_grecheskogo_raspeva_gl_4.pdf):
  the same chant in D major, with the melody in thirds.
- [Архангельский, ор. 39 № 8 (PDF)](https://azbyka.ru/kliros/wp-content/uploads/2026/05/bogorodicze-devo-arhangelskij-or-39-%E2%84%96-8-4g-smh.pdf):
  Arkhangelsky's own composition on the text (D major, 3/4), unrelated to
  the chant. The same piece is No. 08 in
  [Сборник нот Всенощное бдение А. Архангельского](https://azbyka.ru/kliros/sbornik-not-vsenoshhnoe-bdenie-a-arhangelkogo-v-nabore-anny-korol/)
  ([PDF](https://azbyka.ru/kliros/wp-content/uploads/2023/06/08-bogorodicze-devo.pdf)).
- [Архангельский, Александр – Богородице Дево, orthodoxchoral.ru](https://www.orthodoxchoral.ru/ru/sources/3623):
  according to the search results, an SATB arrangement by Arkhangelsky of
  the Greek chant from the Обиход нотного пения, "подобен «Еже от века
  утаенное»". The page returned 404 when fetched.

- Other catalogues that turned up in searches, not used:
  [azbyka.ru: Название «Богородице Дево»](https://azbyka.ru/kliros/metka/nazvanie-bogorodicze-devo/),
  [azbyka.ru: Греческий распев](https://azbyka.ru/kliros/metka/grecheskij-raspev/),
  [azbyka.ru: Архангельский А.](https://azbyka.ru/kliros/metka/a-arhangelskij/),
  [ikliros.com: Богородице Дево радуйся](https://ikliros.com/category/pervye-slova-pesnopeniya/bogoroditse-devo-raduisya)
  (with Г. В. Григорьев's Greek-chant setting).

## The Valaam chant: a recording identified (2026-10-27)

**The recording.** «Молитва Богородице Дево Радуйся Валаам. Choir of the
brethren of Valaam monastery» (YouTube, id tTfKlZYhKMQ), 1:37:53, a men's choir singing «Богородице
Дево» over and over. It is one take of 39.0 s looped about 150 times (the
pitch content at 50 minutes is identical to the start), i.e. the
**Богородичное правило**, the 150-fold Theotokos rule. Very likely the same
as azbyka.ru's [«Богородичное правило — Хор братии Валаамского
монастыря»](https://azbyka.ru/audio/bogorodichnoe-pravilo.html), 1:37:32.
Not checked by ear: identified from a pitch analysis (spectrum, harmonic
salience, top voice and bass followed through one cycle). Four-part
chords in F major / D minor, about 20 cents sharp; the top voice moves
mostly between D and A.

**The chant.** The top voice is the Valaam chant («Валаамский напев») of
the hymn, as in
[azbyka.ru's one-line score](https://azbyka.ru/kliros/wp-content/uploads/2023/12/po_nine_otpushaeshi_valaam.pdf)
(`references/bogoroditse_dievo/azbyka_valaamsky.pdf`; F major, with ison;
from [Ноты песнопений Всенощного бдения Валаамского распева](https://azbyka.ru/kliros/noty-pesnopenij-vsenoshhnogo-bdeniya-valaamskogo-raspeva-dvuhgolose-s-isonom/),
item 11). It opens Бо F, го E, ро F–G, ди A, це G, Де A, во F, ра A–G, дуй G,
ся F, and ends «душ на-ших» on G F E; the recording has the same in the same
key. Where the score has an ison (D, then C), the recording has full
chords. The same PDF has the Byzantine (tone 5) and Znamenny versions of
the hymn: both different melodies, the Znamenny one long and melismatic.

**The source.** The melody is in «Обиход одноголосный церковно-
богослужебного пения по напеву Валаамского монастыря», 2nd ed., Valaam,
1909, book p. 16 (PDF p. 13), under the heading «По нынѣ ѿпущаеши» (hence
azbyka.ru's file name). Checked against azbyka.ru's score: the first line
and the ending, note for note. The book and how it was found are in
[obikhod_lineage_sources.md](obikhod_lineage_sources.md)
(`references/lineage/ecmr/ValObih1909C.pdf`). The 1902 Valaam «Сборник» for
mixed choir (`ValSb1902.pdf`) does not have the hymn.

**Is it Znamenny?** Partly, by the monastery's own account. The 1909
preface (PDF p. 2, second paragraph): «Напѣвъ Валаамскій есть соединеніе напѣвовъ: большаго и малаго
знаменнаго, а также и другихъ». But this melody does not have the
Znamenny style: it is syllabic, narrow, regular, like late common chant,
and the preface does not say which pieces come from where. Jopi Harri
(["How were stichera sung at Valaam?"](https://journal.fi/jisocm/article/download/88726/47909/139378),
*JISOCM* 3, 2018, 151–184) finds the Valaam stichera tones "quite
different from the usual Kievan or Court Chapel versions" for tones 1, 2,
6 and 8, the others "closer to the Kievan common chant tradition"; Valaam
also sang formulaic Znamenny chant, in four parts, for 33 stichera only.
[znamenny_sources.md](../znamenny/znamenny_sources.md) likewise keeps azbyka.ru's Valaam pieces
apart from the Znamenny ones.

## The text

The spelling and punctuation were checked against the standard text of the
prayer in Russian civil script, from memory rather than an online source:

> Богородице Дево, радуйся, Благодатная Марие, Господь с Тобою;
> благословенна Ты в женах и благословен плод чрева Твоего, яко Спаса
> родила еси душ наших.

The score capitalizes *Плод* (as the 2002 printing does) and *Благословенна*.

## Terminology

Russian terms in the headings and catalogues above:

- **распев** (older spelling *роспев*): a chant, not a hymn. Either a whole
  chant tradition in one style (*знаменный распев*, Znamenny chant;
  *киевский*, Kievan; *греческий*, Greek; *болгарский*, Bulgarian), or one
  chant's melody for a particular text ("the Greek *распев* of «Богородице
  Дево»"). From *распевать*, "to sing out, to draw out in singing", which is
  why a melisma (a syllable over several notes) is also a *распев*. The
  Obikhod's title "…употребительных церковных роспевов" means "of the
  chants in common use".
- **греческий распев** (Greek chant): not the singing of the Greek Church,
  but a chant that became known in Muscovite Russia in the mid-17th
  century, the last of three new chants then (after Kievan and Bulgarian
  chant). Its origins are debated, and it has no melodies for some
  categories of hymns. The Synodal Obikhod of 1909 includes it in shortened
  (*сокращённый*) form.
- **песнопение**: a hymn, a liturgical chant as a text-and-music item
  ("Богородице Дево" is a *песнопение*).
- **напев**: a tune, often a local variant within a chant (*Киево-Печерский
  напев*, the *напев Валаамского монастыря*).
- **подобен** ("like"): a hymn whose melody and metre follow a model hymn;
  "подобен «Еже от века утаенное»" means: sung to the melody of that hymn.
- **глас** (tone): one of the eight modes of the Octoechos; «Еже от века
  утаенное» belongs to tone 4 (*глас 4*, *гл. 4*).
- **переложение**, abbreviated *перел.* ("в переложении", in the arrangement
  of): a choral setting of an existing chant melody, the harmony and
  voicing by the arranger. **гармонизация** (*гарм.*) means much the same.
- **муз.** (*музыка*, music by): credits the composer with the music itself,
  as for an original work like Arkhangelsky's Op. 39 No. 8. For a chant
  setting "перел." is the accurate attribution.
- **Обиход** (*Обиход нотного пения*): the book of the chants in regular
  use (first printed in 1772); here the Synodal edition the Greek-chant
  melody comes from (1909, part 1, folio 31 = PDF p. 63).

Checked on 2026-10-23 against:
[Распев (Музыкальная энциклопедия, booksite.ru)](https://booksite.ru/FullText/1/001/008/095/538.htm)
("самостоятельная система монодии… роспев"),
[Подобен (azbyka.ru)](https://azbyka.ru/podoben),
[Greek chant (churchmotherofgod.org)](https://churchmotherofgod.org/terminologies/greek-chant/),
[Russian Chant (OrthodoxWiki)](https://orthodoxwiki.org/Russian_Chant),
[Obikhod (churchmotherofgod.org)](https://churchmotherofgod.org/terminologies/obikhod/)
and the 1909 Obikhod's catalogue entry linked above. The meanings of
*песнопение*, *напев*, *глас*, *переложение*/*гармонизация* and *муз.* are
from general knowledge, not from these sources.
