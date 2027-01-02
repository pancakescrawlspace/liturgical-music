#import "common.typ": *
// Written by index/build.py from index/p*.txt: do not edit here.

#app-title(note: tr-fn[The index keeps the order of the Russian alphabet and the first words of each hymn as they stand in the print; the English follows in brackets, with words supplied where the beginning alone gives no sense. A dash repeats the first word or words in bold. The references give the book, the tone, the chant and the folio: "I. 8. _Zn._ 237" is the Irmologion, tone~8, of the old Znamenny chant, f.~237. Further abbreviations: acr., by the acrostic (#ru[по акр.]), that is, the author is known from the acrostic of the canon; prok., prokeimenon; comm., communion verse; zadost., zadostoinik; podoben, a model melody (#ru[подобенъ]); _Ger._, of the Gerasimovsky chant. In a few entries the tone and the folio do not agree (for example #ru[Ангеловъ сонмъ, Возопихъ Господи, Жизни вышнія, На горѣ высоцѣ, Обрадованная]); they are given as they stand in the print.])[III][#pg(128)The Hymns and their Chants of the Orthodox Graeco-Russian Church in alphabetical order.]
#let ix-size = 8pt
#let pgc(n) = pg(n, col: true) // the page of the print stands beside its column
#let rp = box(width: 4.2mm, inset: (left: 0.6mm))[—]
// the rule between the columns is drawn by the entries of the left column
#let ixb(sp, body) = context {
  let left = here().position().x < page.width / 2 - 5mm
  block(above: sp, below: sp, breakable: false, width: 100%, outset: (right: 2.5mm, y: sp / 2), stroke: if left { (right: 0.4pt) }, body) }
#let ix(body) = ixb(0.62em, { set par(first-line-indent: 0pt, hanging-indent: 4.2mm, justify: false); body; parbreak() })
#let alleluia = ixb(0.62em, { set par(first-line-indent: 0pt, hanging-indent: 2.5mm, justify: false)
  grid(columns: (auto, auto, 1fr), align: (left + horizon, center + horizon, left), column-gutter: 0.8mm,
    [*Аллилуіа,* \ (Alleluia)], math.equation(math.lr(size: 24mm, math.class("normal", $\{$))), [
    #ru[вм. Богъ Господь.] (instead of God is the Lord) Ob. 1–8. _Zn._ 28–32.

    #ru[за прич.] (after the communion verse) Ob. _Zn._ 105, 107; _unkn._ 153, 153v.

    #ru[на паних.] (at the Panikhida) Ob. 8. _Zn._ 271; _Kiev._ 8. 274.]) })
#set text(size: ix-size, hyphenate: true)
#set par(leading: lead(ix-size, 9.8pt))
#columns(2, gutter: 5mm)[
