// English translation of I. Voznesensky, «Церковное пение православной Юго-Западной Руси
// по нотно-линейным ирмологам XVII и XVIII веков», vol. 1 (2nd ed.) and vol. 2, Moscow 1898.
// build, in this directory: typst compile voznesensky_en.typ   (makes voznesensky_en.pdf)
// Text translated from the azbyka.ru transcriptions (references/voznesensky/voznesensky_v1_azbyka.html,
// ...v2_azbyka.html; references/ is not in git), checked against the 1898 scans
// (references/voznesensky/voznesensky_v*_scan_1898.pdf);
// the figures in img/ are cropped from the scans at 300 dpi.

#let title-short = [Voznesensky, _Church Singing of South-Western Rus'_]

#set document(
  title: "Church Singing of Orthodox South-Western Rus' (I. Voznesensky, 1898) — English translation",
  author: "Archpriest Ioann Voznesensky (translation)",
)
#set text(font: "Libertinus Serif", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.62em, spacing: 0.9em, first-line-indent: (amount: 1.2em, all: false))
#set page(
  paper: "a4",
  margin: (x: 2.6cm, top: 2.6cm, bottom: 2.6cm),
  header: context {
    let p = here().page()
    let vols = query(heading.where(level: 1))
    let here-vol = vols.filter(h => h.location().page() == p)
    if p > 4 and here-vol.len() == 0 {
      set text(size: 8.5pt, fill: luma(90))
      let before = vols.filter(h => h.location().page() < p)
      let cur = if before.len() > 0 { before.last().body } else { [] }
      if calc.even(p) [#title-short #h(1fr) #counter(page).display()] else [#cur #h(1fr) #counter(page).display()]
    }
  },
)
#set footnote.entry(separator: line(length: 30%, stroke: 0.5pt), gap: 0.5em)
#show footnote.entry: set text(size: 9pt)
#show footnote.entry: set par(first-line-indent: 0pt)

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  set align(center)
  set text(size: 17pt, weight: "regular")
  v(1.5cm)
  block(it.body)
  v(0.8cm)
}
#show heading.where(level: 2): it => {
  set align(center)
  set text(size: 13pt, weight: "bold")
  v(0.6em)
  block(it.body)
  v(0.4em)
}
#show heading.where(level: 3): it => {
  set align(center)
  set text(size: 11pt, weight: "bold", tracking: 0.04em)
  v(0.3em)
  block(it.body)
  v(0.1em)
}
#show heading.where(level: 4): it => {
  set text(size: 11pt, weight: "regular", style: "italic")
  block(it.body, above: 1em, below: 0.6em)
}
#show figure.caption: set text(size: 9pt)
#show figure: set block(above: 1.2em, below: 1.2em)

#import "common.typ": *

// ---- title pages -------------------------------------------------------------
#page(header: none, numbering: none)[
  #set align(center)
  #v(2cm)
  #text(size: 22pt)[Church Singing of Orthodox \ South-Western Rus']
  #v(0.5cm)
  #text(size: 13pt)[according to the staff-notated Irmologia \ of the 17th and 18th centuries]
  #v(1cm)
  #text(size: 13pt)[Archpriest Ioann Voznesensky]
  #v(0.6cm)
  #text(size: 11pt)[Volume I (second edition): _The Composition, Properties and Merit \ of the Chants Contained in the South-Western Irmologia_ \
  Volume II: _A Comparative Survey of the Church Hymns and Chants \ of Old South-Western Rus'_]
  #v(0.6cm)
  #text(size: 11pt)[Moscow: P. Jurgenson, 1898]
  #v(2.2cm)
  #text(size: 13pt)[English translation]
  #v(0.3cm)
  #text(size: 10pt, fill: luma(80))[with the figures of the original edition]
  #v(1fr)
  #image("img/v2-ornament.png", width: 45%)
]

// ---- translator's preface ----------------------------------------------------
#page(header: none, numbering: none)[
  #set text(size: 10pt)
  #align(center, text(size: 13pt, weight: "bold")[Translator's Preface])
  #v(0.3cm)

  Archpriest Ioann Voznesensky, a leading historian of Russian church chant, published his study of the singing of “South-Western Rus'” — the Orthodox Ukraine and Belarus of the Polish–Lithuanian Commonwealth — in two parts, both printed by P. Jurgenson in Moscow in 1898. The first part (in its second edition) describes the six staff-notated Irmologia of the 17th and early 18th centuries on which the study rests, the chants they contain (the South-Russian redaction of the Znamenny or _stolp_ chant, the Kievan chant and the Bulgarian chant), their notation, scale and tonality, rhythm and text underlay, and finally defends the liturgical worth of these chants. The second part is a hymn-by-hymn comparison of the same Irmologia with the Irmologion of G. Golovnya (1752), the Moscow Synodal chant books and the harmonizations of L. D. Malashkin.

  *Source.* The translation follows the transcription published by _Azbuka very_ (azbyka.ru), collated with the scans of the 1898 printing (`voznesensky_v1_scan_1898.pdf`, `voznesensky_v2_scan_1898.pdf`, kept with the transcriptions in `references/voznesensky/`) by OCR and by eye. Where the two differ, the scan has been followed. The transcription of Volume II lacks one full page of the original (p. 49, with the heading of section VI) and several shorter passages (pp. 30, 40, 43); these have been translated from the scan. A number of folio and page references that the transcription garbles (for instance “fol. 314” for _fol. 324_, “1799” for _1700_) are given as printed in 1898.

  *Pages.* Small grey numbers in square brackets, e.g. #pg(23), mark the beginning of a page of the 1898 edition. In Volume I the scan's PDF page is the printed page _minus one_ (printed pp. 5–70 = PDF pp. 4–69; PDF pp. 1–3 are the title page, the censor's leaf and the contents). In Volume II the PDF page equals the printed page (pp. 3–63; there is no contents page in the scan).

  *Figures.* The note signs and musical examples (Vol. I, pp. 22–24) are reproduced from the scan of the original edition; Russian or Polish words inside them are translated in the captions.

  *Notes.* The author's footnotes, numbered per page in the original, are numbered continuously within each volume. Additions by the translator are in square brackets.

  *Hymns.* Hymn incipits are left in Church Slavonic (in the modern Russian spelling of the transcription), followed by an English rendering in parentheses. Where the author gives a variant text in parentheses — usually the South-Western reading first and the Synodal reading in brackets — both are kept.

  *Abbreviations.* fol. = folio (л., лист); v = verso (об.); p., pp. = page(s) (стр.); op. = opus (ор., the numbering of Malashkin's publications); Syn. = Synodal; Irm. = Irmologion. The Irmologia are cited by year: 1652 (manuscript), 1674 and 1709 (Lviv, printed), 1700 (Lviv, printed), etc.; see Vol. I, pp. 5–7.

  *Solmization.* The author names pitches by the syllables _ut (do), re, mi, fa, sol, la, si_; on the “C-fa-ut” clef of the Irmologia these correspond to the modern C D E F G A B.

  #v(0.3cm)
  #align(center, text(size: 11pt, weight: "bold")[Glossary of terms kept or rendered])
  #v(0.1cm)
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 1em,
    row-gutter: 0.45em,
    [распев, напев], [_chant_ (a whole melodic tradition: Znamenny chant, Kievan chant …); _melody_, _setting_ (the music of one hymn)],
    [столповой (знаменный) распев], [_stolp_ (Znamenny) chant — the old Russian neumatic chant; _great_ and _lesser_ Znamenny chant (большой, малый)],
    [киевский, болгарский, греческий р.], [Kievan, Bulgarian, Greek chant],
    [нотно-линейный ирмолог], [_staff-notated Irmologion_ (in five-line square notation), as opposed to the _staffless_ (neumatic, “hook”) manuscripts (безлинейные, крюковые)],
    [киевское знамя], [_Kievan notation_ — the square-note five-line notation],
    [глас, осмогласие], [_tone_ (mode); _the eight-tone system_ (Octoechos)],
    [ирмос, ирмосы], [irmos, irmoi (heirmos) — the model stanza of each ode of a canon],
    [подобен, подобны], [_podoben_, _podobny_ — model melodies (prosomoia) to which other stichera are sung],
    [стихира, славник], [sticheron, stichera; _doxastikon_ (sticheron at “Glory …”)],
    [богородичен, догматик], [theotokion; dogmatikon],
    [крестовоскресен], [stavroanastasimon (theotokion of the Cross and Resurrection)],
    [седален, светилен], [sessional hymn (kathisma hymn); exapostilarion],
    [прокимен, ектения], [prokeimenon; litany],
    [задостойник], [_zadostoinik_ — hymn to the Theotokos replacing “It is truly meet” on feasts],
    [стиховна, хвалитны, лития], [aposticha; Lauds (the stichera “on Praise ye”); litiya],
    [фита, лицо, попевка], [_fita_, _litso_ (pl. _litsa_) — long melismatic formulae of Znamenny chant written with special signs; _popevka_ — a short melodic formula],
    [Обиход, Октоих, Праздники, Ирмолог], [the Synodal chant books _Obikhod_, _Octoechos_, _Feasts_, _Irmologion_],
    [клирос], [kliros — the choir (and its place) in church],
    [партесное пение], [_partesny_ singing — 17th-century polyphonic part-singing],
    [Великая Россия, великорусский], [Great Russia, Great Russian (i.e. Muscovite)],
  )
]

#counter(page).update(1)


#include "vol1-1.typ"
#include "vol1-2.typ"
#include "vol1-3.typ"
#include "vol1-4.typ"
#include "vol1-5.typ"
#include "vol1-6.typ"
#include "vol1-7.typ"
#include "vol1-8.typ"
#include "vol1-9.typ"
#include "vol2-1.typ"
#include "vol2-2.typ"
#include "vol2-3.typ"
#include "vol2-4.typ"
#include "vol2-5.typ"
#include "vol2-6.typ"
#include "vol2-7.typ"
#include "appendix.typ"
