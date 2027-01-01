# liturgical-music

Transcriptions of Russian Orthodox church music, and notes on where it is
found. The scores are written in MuseScore 4 (`.mscz`), with MusicXML, LilyPond
and PDF beside each. Every score here is transcribed from a source that is
freely available online: a scan of a chant book, a typeset PDF, or the frames
of a score video.

## What is here

- **`znamenny/`**: Znamenny chant and the other old one-voice chants
  (Demestvenny, Valaam, Krasnogorsk, small Znamenny), most of them from
  azbyka.ru's typeset series. Sources and transcription notes:
  [znamenny/znamenny_sources.md](znamenny/znamenny_sources.md). `square/` has
  them again in square notation.
- **`obikhod/`**: one-voice chant read from scans of the Synodal and Moscow
  chant books of 1909–1914 and of the Lavra Irmologion, and two four-part
  settings of the supplicatory canon's irmoi: see [obikhod/README.md](obikhod/README.md).
- **In the root**: four-part settings by composers who died long ago:
  - `bogoroditse_dievo_arkhangelsky`, «Богородице Дево, радуйся», Greek chant,
    arr. А. А. Архангельский
    ([sources](docs/bogoroditse_dievo_arkhangelsky_sources.md)), also with the
    lyrics in a serif font (`_serif`), as a choir print with larger lyrics
    (`_koor`), and as the scores of its video (`video/`);
  - `cheruvimskaya_kastorskij`, the Cherubic Hymn on «Во всю землю», arr. А. В.
    Касторский ([sources](docs/cheruvimskaya_kastorskij_sources.md));
  - `nebo_i_zemlya_allemanov`, «Небо и земля», Д. В. Аллеманов, op. 34
    ([sources](docs/nebo_i_zemlya_allemanov_sources.md)).
- **`antifon_15/`**: «Днесь висит на древе», the 15th antiphon of Holy Friday
  Matins: the opening of each of five settings, to compare them by ear, and one
  of them whole ([sources](docs/antifon_15_sources.md)).
- **`ektenii/`**: the responses of the litany of fervent supplication in four
  four-part settings of traditional melodies: see [ektenii/README.md](ektenii/README.md).
- **`docs/`**: research notes, for example:
  - where the music of a hymn can be found: the Moleben canon to the
    Theotokos, «Отче наш», the psalms, «Се Жених», the Paschal stichera,
    the prokeimena and alleluias;
  - the propers of the Liturgy for the great feasts and the Sundays with
    proper texts, also as a PDF (`docs/liturgy_propers/`);
  - the troparia and kontakia of the feasts, with their tones, also as a PDF
    (`docs/troparia_kontakia/`);
  - the editions behind the Moscow obikhod tones, and a summary of
    Kustovsky & Potemkina's handbook of them;
  - how to read square notation;
  - an English translation of I. Voznesensky, *Church Singing of Orthodox
    South-Western Rus'* (1898), in `docs/voznesensky_translation/`;
  - an English translation of V. Metallov, *Outline of the History of Orthodox
    Church Singing in Russia* (1893), in `docs/metallov_translation/`;
  - an English translation of Fr. S. Protopopov, *On the Artistic Element in
    Orthodox Church Singing* (1901), in `docs/protopopov_translation/`;
  - an English translation of I. Voznesensky, *The Eight-Tone Chants of the
    Last Three Centuries of the Orthodox Russian Church*, part I, Kievan chant
    (1888), in `docs/voznesensky_osmoglasie_translation/`;
  - an English translation of Archpriest D. Razumovsky, *Church Singing in
    Russia* (1867–69), in `docs/razumovsky_translation/`;
  - an English translation of I. Voznesensky, *On Church Singing in the
    Orthodox Graeco-Russian Church: Great and Lesser Znamenny Chant* (1890),
    in `docs/voznesensky_znamenny_translation/`;
  - an English translation of Fr. V. Metallov, *The Eight Tones of Znamenny
    Chant* (1899), with its tables of popevki, in
    `docs/metallov_osmoglasie_translation/`;
  - an English translation of Archpriest N. Florinsky, *History of the
    Liturgical Hymns of the Orthodox, Catholic Eastern Church* (1881), in
    `docs/florinsky_translation/`;
  - an English translation of Archbishop Philaret (Gumilevsky) of Chernigov,
    *Historical Survey of the Hymnographers and of the Hymnody of the Greek
    Church* (1902), in `docs/filaret_translation/`;
  - an English translation of Fr. V. Metallov, *Azbuka of Kryuk Singing*
    (1899), a course in reading the Znamenny neumes, in
    `docs/metallov_azbuka_translation/`;
  - the dates of Easter, 2027–2126 (`docs/easter_dates/`).
- **`transcription/`**: the note texts and settings from which the
  transcription tools make the scores again (`pdf/` for PDFs, `scan/` for
  scans).
- **`tools/`**: the scripts, as a git submodule
  ([liturgical-music-tools](https://github.com/pancakescrawlspace/liturgical-music-tools)).
  How a score is made, rebuilt and checked is in `tools/WORKFLOW.md`; the
  scripts themselves are described in `tools/README.md`.

## Copyright

Only music that is out of copyright is transcribed here: traditional chant from
the old chant books, and settings whose arrangers died long ago. The
exceptions are four-part settings of traditional melodies whose editions name
no arranger: four in `antifon_15/`, the four in `ektenii/` and two in `obikhod/`
(see their notes). Modern
settings found during the research are listed in the notes, with links to
where they are published, but not transcribed. The downloaded sources are not
in git.

## Getting started

```sh
git clone --recurse-submodules https://github.com/pancakescrawlspace/liturgical-music.git
cd liturgical-music
sh download-references.sh    # the sources, into references/ (not in git)
```

`download-references.sh` fetches most of the sources; the notes say where the
others come from (a few need an azbyka.ru login). The programs the tools need
(MuseScore 4, LilyPond 2.26, Python 3, mutool, qpdf, FFmpeg and more) are
listed in `tools/WORKFLOW.md` under "Requirements".
