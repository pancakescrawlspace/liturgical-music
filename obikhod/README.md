# Obikhod: chant of the Russian chant books, and two four-part settings

One-voice chant read from scans of the chant books, and two four-part settings
of the irmoi of the supplicatory canon whose editions name no arranger. Every
score has a `.musicxml`, `.ly` and `.pdf`. The sources are in `references/`
(not in git; `download-references.sh` fetches most of them).

The books in square notation are written a fourth higher, in F major (the
book's C on the middle line becomes F); their scores are made again from the
scan by `tools/transcribe-scan/make-score.py NAME`, from the notes and text in
`transcription/scan/NAME.py`. The Lavra irmoi are entered by hand
(`transcription/pdf/irmosy_rozhdestva_lavra.py`, built by
`tools/transcribe-pdf/transcribe.py`), the four-part settings by
`tools/transcribe-scan/satb_scan.py NAME`.

| score | what | source |
|---|---|---|
| `moleben_kanon_bogoroditse` | «Бог Господь», the two troparia, the refrain and the irmoi (odes 1, 3–9) of the supplicatory canon to the Theotokos, Greek chant | «Спутник псаломщика» (1914) |
| `irmosy_voskresnye_glas_8` | the Sunday canon irmoi of tone 8 (odes 1, 3–9) | the Moscow «Круг», part I (3rd ed., 1911), pp. 121–128 |
| `irmosy_rozhdestva_krug` | the irmoi of the first Nativity canon, tone 1 | the Moscow «Круг», part II (2nd ed., 1910), printed pp. 39–50 and 56 |
| `ekteniya_sugubaya_kievskaya_1909` | the responses of the litany of fervent supplication («Ектения сугубая»), Kiev chant | Synodal «Обиход нотного пения», Liturgy (Moscow, 1909), printed p. 236 |
| `irmosy_rozhdestva_lavra` | the irmoi of the first Nativity canon, tone 1, Trinity-Sergius Lavra chant | «Ирмологий», part 2, «Нотное приложение (по напеву Троице-Сергиевой лавры)» (Moscow, 1982, after archim. Aaron's Lavra Irmologion, 2nd ed., 1904) |
| `irmosy_vodu_proshed_kpds42` | «Воду прошед», the irmoi of the supplicatory canon to the Theotokos, tone 8, Greek chant, four parts, the melody in the alto | kpds42.ru, no arranger named (`references/moleben_kanon/harmonizations/kpds42_greek.pdf`) |
| `irmosy_vodu_proshed_anon` | the same irmoi, another four-part setting with the melody in the alto | ikliros.com, no arranger named (`references/moleben_kanon/harmonizations/ikliros_greek_anon.mus`) |

`square/` has `moleben_kanon_bogoroditse` and `irmosy_voskresnye_glas_8` in
square notation again, made from the `.musicxml` by `tools/kievan-ly.py`.

## The scores

- **`moleben_kanon_bogoroditse`**: see "The score" in
  [docs/moleben_kanon_bogoroditse_sources.md](../docs/moleben_kanon_bogoroditse_sources.md).
- **`irmosy_voskresnye_glas_8`**: see "Transcribed: the tone 8 irmoi" under
  the Moscow «Круг» in
  [docs/obikhod_lineage_sources.md](../docs/obikhod_lineage_sources.md).
- **`irmosy_rozhdestva_krug`**: canon I only (the book prints the irmoi of
  canons I and II ode by ode), from `references/moscow_krug/krug_ch2_irmosy_1910.pdf`,
  PDF pp. 50–61 and 67 (printed page = PDF page − 11). Read on 2026-11-22,
  every staff compared with the scan. Corrected: the final notes of odes 5
  and 7, read as two heads, are C (*do*), as every other final here; a custos
  at the end of a line in ode 8 is dropped. The text is in civil script, as
  printed.
- **`ekteniya_sugubaya_kievskaya_1909`**: «Ектенія сугубая, кіевскаго
  роспѣва», the second of the page's three settings, from
  `references/obihod_1909/obihod_1909_ch2_liturgiya.pdf`, PDF p. 32 (printed
  p. 236). One measure per response, double bars between them. Read on
  2026-11-02, every note compared with the scan. Corrected: the stem of the F
  in the melisma on «по», read as a separate C (twice); the page border, read
  as a note and as end signs; and the whole note on «минь» (two diamonds
  around D, read as E and C). The responses, in F:

  | response | notes | degrees |
  |---|---|---|
  | 1 | F F F E G F | 1 1 1 7 2 1 |
  | 2 | F G A (G A B♭) (A G) F | 1 2 3 (2 3 4) (3 2) 1 |
  | 3 (long) | F F F G A A, A G F G A A, B♭ B♭ A (G A B♭) (A G) F | 1 1 1 2 3 3 · 3 2 1 2 3 3 · 4 4 3 (2 3 4) (3 2) 1 |
  | Аминь | F G A G A B♭ A, G F | |
- **`irmosy_rozhdestva_lavra`**: from `references/lavra_irmologion/irmologij_ch2_1982.pdf`,
  a scan (printed page = PDF page + 2), «Ирмосы 1-го гласа», «В Рождество
  Христово», in each ode's section: PDF pp. 5, 8–9, 11–12, 15, 18, 21, 25, 29
  (printed 7, 10–11, 13–14, 17, 20, 23, 27, 31). The irmoi only: the book
  prints the refrains of odes 8 and 9 before theirs. Read by eye on
  2026-11-22 (ode 1 first on 2026-11-19), key two flats, half and whole
  notes as printed; the reading, staff by staff, is
  `transcription/pdf/irmosy_rozhdestva_lavra_reading.txt`. The book needs an
  azbyka.ru login (see `download-references.sh`).
- **`irmosy_vodu_proshed_kpds42`** and **`irmosy_vodu_proshed_anon`**: see "Two
  of the settings, transcribed" in
  [docs/moleben_kanon_bogoroditse_sources.md](../docs/moleben_kanon_bogoroditse_sources.md).
  Their videos (`tools/make-videos.py obikhod/NAME`) split one long measure
  on a copy, with a line break there (`NAME.toml`): on one line its lyrics
  overlapped.
