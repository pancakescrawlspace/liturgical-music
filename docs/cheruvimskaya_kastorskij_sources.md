# Херувимская песнь, на подобен «Во всю землю» (Kastorsky): sources

`cheruvimskaya_kastorskij.mscz` is the Cherubic Hymn on the obikhod melody of
the podoben «Во всю землю», arranged by А. В. Касторский (1869–1944) for mixed
choir: G major, 4/4, "Иже Херувимы … Аминь. Яко да Царя … аллилуия". Made on
2026-10-27.

## Sources

- **The scan (the source):** a two-page scan of an old edition, in pre-reform
  spelling, headed "№ 17. Херувимская пѣснь" and "№ 67. Обиходная мелодія"
  ([PDF on ikliros.com](https://ikliros.com/sites/default/files/5/kastorskiy_heruvimskaya.pdf),
  [page](https://ikliros.com/content/kheruvimskaya-pesn-na-podoben-vo-vsyu-zemlyu-v-obrabotke-av%C2%A0kastorskogo-dlya-smeshannogo-kho)).
  The scan itself doesn't name Kastorsky or the podoben; ikliros.com and
  [Foma.ru](https://foma.ru/heruvimskaja-pesn.html) attribute it this way.
- **A typeset copy used as a starting point:** azbyka.ru's
  ["Херувимская песнь. «Обиходная». Гарм. А.В. Касторский. Для разучивания"](https://azbyka.ru/kliros/heruvimskaya-pesn-obihodnaya-garm-a-v-kastorskij-dlya-razuchivaniya/)
  embeds the four voices as ABC notation (9 blocks, 53 measures). Every measure
  was checked against the scan; where they differ, the score follows the scan.

The downloads, the ABC blocks, the system crops of the scan and the
measure-by-measure check (`check.md`) are in `references/vo_vsyu_zemlyu/`
(not in git).

## Where the score differs from the azbyka.ru ABC

Measure numbers are the score's (the Amen is two measures, so from "Яко да
Царя" on they are one higher than in the ABC).

| m | voice | scan (= score) | ABC |
|---|---|---|---|
| 2, 13, 24 | T | whole C4 | C4 moving with the soprano (C. B A B C) |
| 4, 15 | A | beat 2: E4 F♯4 eighths | F♯4 G4 |
| 6 | T | C4 half, E4 half | E4 whole |
| 30 | B | B2 dotted half, B2 quarter | B2 whole |
| 34–35 | all | Amen in two measures: "А" (2/4) A4 / F♯4 / D4 / D3, "минь" B4 / G4 / D4 / D3 | one 4/4 measure: S G4 B4, A G4, T B3 D4, B G3 G2 |
| 45 | A, T | A E4 half, D♯4, D♯4; T C4 half, B3, B3 | A E4 dotted half, D♯4; T C4 half, B3, A3 |
| 47 | B | the basses divide: G3 held over G2–B2 | G2 B2 only |

Also from the scan: the fermatas at the ends of the sections (m11, m22, m33,
m54), the ties of the alto's A4 and the tenor's E4 over the bar in m28–29 (a
slur in the ABC), and the tempo words "Медленно" (m1, m31) and "Умеренно"
("Яко да Царя", m36). The scan's dynamics (hairpins, accents) are left out.

The Amen is not an ending: it is where the hymn resumes, and it leads straight
into "Яко да Царя". Its last chord is a G chord over D (B4 / G4 / D4 / D3),
and the next one resolves it, a G chord in root position (m36: S and A G4,
T B3, B G3). The ABC instead ends the Amen on G in the bass.

## Text and layout

The text is the scan's, in modern spelling: "Иже Херувимы, иже Херувимы
тайно, тайно образующе, образующе, и Животворящей, и Животворящей Троице
Трисвятую песнь припевающе, припевающе, всякое ныне, ныне житейское отложим,
отложим попечение. Аминь. Яко да Царя всех подымем, ангельскими невидимо,
невидимо дориносима чинми. Аллилуия, аллилуия, аллилуия." The syllables are
the scan's; melismas get a melisma line, and a word splits there (house style).

Soprano and alto are on one staff (Women), tenor and bass on the other (Men).
The Amen's 2/4 measure has a hidden time signature.
`tools/check-pdf-notes.py` skips the score (it has ties and a rest); the
MusicXML that MuseScore exports was compared note for note with the one the
score was imported from.
