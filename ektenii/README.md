# Litanies (ектении)

The choir's responses of the litany of fervent supplication («Ектения сугубая»)
in four four-part settings of traditional melodies, none of which names an
arranger. Every score has a `.musicxml`, `.ly` and `.pdf`; it is made again by
`tools/transcribe-scan/satb_scan.py NAME` from the notes and text in
`transcription/scan/NAME.py`, which also says how it was read (2026-11-02).

| score | melody | source |
|---|---|---|
| `ekteniya_sugubaya_kievskaya_azbyka` | «Киевская», Kiev chant: forms «а», «б», 1–3 | azbyka.ru, «Ноты Сугубой ектении разных авторов и распевов», [PDF](https://azbyka.ru/kliros/wp-content/uploads/2023/06/ekteniya-sugubaya-kievskaya.pdf) |
| `ekteniya_sugubaya_kievskaya_ikliros` | Kiev chant, in the middle voice | ikliros.com, [«Сугубая ектения киевского распева»](https://ikliros.com/content/sugubaya-ekteniya-kievskogo-raspeva), from regentlib.orthodoxy.ru |
| `ekteniya_sugubaya_krymskaya` | «Крымская»: no. 14 of a set for learning | azbyka.ru, «Сугубая ектения Крымская, Угрешская, Исаакиевская — для разучивания», [PDF](https://azbyka.ru/kliros/wp-content/uploads/2025/02/14_sugubaya-ekteniya_krymskaya-isaakievskaya_01.pdf) |
| `ekteniya_sugubaya_umilitelnaya` | «Умилительная»: «Слава Тебе, Господи», forms «а», «б», 1–6 | azbyka.ru, «Ноты Сугубой ектении разных авторов и распевов», [PDF](https://azbyka.ru/kliros/wp-content/uploads/2023/06/ekteniya-sugubaya-umilitelnaya.pdf) |

The local copies of the sources are in `references/sugubaya_azbyka/`,
`references/ektenii_azbyka/` and `references/ektenii_ikliros/` (not in git);
`download-references.sh` fetches them, except the ikliros.com one, which has to
be saved from its page in a browser.

The Kiev chant of the same litany, one voice, from the Synodal Obikhod of 1909,
is `obikhod/ekteniya_sugubaya_kievskaya_1909` (see [obikhod/README.md](../obikhod/README.md)).

Not transcribed here, as they are still in copyright or their author's dates
are unknown: the settings of Agafonnikov, J. H. Hindriks and A. Zazhigin,
and the azbyka.ru setting whose author is given as «???».
