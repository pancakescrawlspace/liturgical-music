// Easter dates, Orthodox and Western, for a range of years: the computation
// and the page, in English or Dutch. easter_dates.typ (English) and
// paasdata.typ (Dutch) call `easter-dates`; the dates are computed here, not
// typed in. Compile with
//   typst compile docs/easter_dates/easter_dates.typ
//   typst compile docs/easter_dates/paasdata.typ

// Western Easter: the Gregorian computus (the "anonymous" algorithm of
// Meeus, Jones and Butcher).
#let western(y) = {
  let a = calc.rem(y, 19)
  let b = calc.quo(y, 100)
  let c = calc.rem(y, 100)
  let d = calc.quo(b, 4)
  let e = calc.rem(b, 4)
  let f = calc.quo(b + 8, 25)
  let g = calc.quo(b - f + 1, 3)
  let h = calc.rem(19 * a + b - d - g + 15, 30)
  let i = calc.quo(c, 4)
  let k = calc.rem(c, 4)
  let l = calc.rem(32 + 2 * e + 2 * i - h - k, 7)
  let m = calc.quo(a + 11 * h + 22 * l, 451)
  let n = h + l - 7 * m + 114
  datetime(year: y, month: calc.quo(n, 31), day: calc.rem(n, 31) + 1)
}

// Orthodox Easter: the Julian computus (Meeus). This is the date in the
// Julian calendar (old style), always between 22 March and 25 April.
#let julian(y) = {
  let a = calc.rem(y, 4)
  let b = calc.rem(y, 7)
  let c = calc.rem(y, 19)
  let d = calc.rem(19 * c + 15, 30)
  let e = calc.rem(2 * a + 4 * b - d + 34, 7)
  let n = d + e + 114
  (month: calc.quo(n, 31), day: calc.rem(n, 31) + 1)
}

// The same day in the civil (Gregorian) calendar: the Julian calendar is
// 13 days behind until 28 February 2100, 14 days from 1 March 2100.
#let shift(y) = calc.quo(y, 100) - calc.quo(y, 400) - 2
#let orthodox(y) = {
  let j = julian(y)
  datetime(year: y, month: j.month, day: j.day) + duration(days: shift(y))
}

#let fill-same = rgb("#f3e3c4")
#let grey = luma(105)
#let marked(body) = box(fill: fill-same, outset: (y: 1.5pt), inset: (x: 2pt), body)

// The words of the page. Month names are our own: Typst prints them in
// English only.
#let words = (
  en: (
    title: "Easter dates",
    subtitle: "Orthodox Easter (Pascha) and Western Easter",
    year: "Year", orthodox: "Orthodox", julian: "Julian", western: "Western",
    later: "Orthodox later by",
    same: "same day",
    weeks: n => if n == 1 [1 week] else [#n weeks],
    months: ("January", "February", "March", "April", "May", "June", "July",
      "August", "September", "October", "November", "December"),
    short: ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep",
      "Oct", "Nov", "Dec"),
    note: (same, count) => [
      *Orthodox* Easter is computed with the Julian computus. Its date is given
      in the civil (Gregorian) calendar, with the date in the Julian calendar
      (old style) beside it in grey: the Julian calendar is 13 days behind
      until 2099, and 14 days from 1 March 2100. *Western* Easter is computed
      with the Gregorian computus. The last column says how many weeks after
      Western Easter the Orthodox Easter falls; in the #marked[shaded] years
      both fall on the same day (#same times in these #count years).
    ],
  ),
  nl: (
    title: "Paasdata",
    subtitle: "Orthodox Pasen (Pascha) en westers Pasen",
    year: "Jaar", orthodox: "Orthodox", julian: "Juliaans", western: "Westers",
    later: "Orthodox later",
    same: "dezelfde dag",
    weeks: n => if n == 1 [1 week] else [#n weken],
    months: ("januari", "februari", "maart", "april", "mei", "juni", "juli",
      "augustus", "september", "oktober", "november", "december"),
    short: ("jan", "feb", "mrt", "apr", "mei", "jun", "jul", "aug", "sep",
      "okt", "nov", "dec"),
    note: (same, count) => [
      *Orthodox* Pasen is berekend met de juliaanse paasberekening. De datum
      staat in de burgerlijke (gregoriaanse) kalender, met daarnaast in grijs
      de datum in de juliaanse kalender (oude stijl): de juliaanse kalender
      loopt tot en met 2099 dertien dagen achter, en vanaf 1~maart~2100
      veertien dagen.
      *Westers* Pasen is berekend met de gregoriaanse paasberekening. De
      laatste kolom zegt hoeveel weken na westers Pasen het orthodoxe Pasen
      valt; in de #marked[gekleurde] jaren vallen beide op dezelfde dag
      (#same keer in deze #count jaar).
    ],
  ),
)

#let easter-dates(lang: "en", first: 2027, count: 100) = {
  let w = words.at(lang)
  let last = first + count - 1
  let long(d) = [#d.day() #w.months.at(d.month() - 1)]
  let short(j) = [#j.day #w.short.at(j.month - 1)]

  set document(
    title: [#w.title #first–#last: #w.subtitle],
    date: datetime(year: 2026, month: 12, day: 27),
  )
  set page(paper: "a4", margin: (x: 1.5cm, top: 1.4cm, bottom: 1.3cm))
  set text(font: "Libertinus Serif", size: 9.6pt, lang: lang)
  set par(justify: false, leading: 0.5em)

  let rows = range(first, last + 1).map(y => {
    let o = orthodox(y)
    let we = western(y)
    (year: y, o: o, j: julian(y), w: we, weeks: calc.quo(int((o - we).days()), 7))
  })
  let same = rows.filter(r => r.weeks == 0).len()
  let diff(weeks) = if weeks == 0 { strong(w.same) } else { (w.weeks)(weeks) }

  let block-table(part) = table(
    columns: (auto, auto, auto, auto, auto),
    inset: (x: 4.5pt, y: 2.95pt),
    align: (right, left, left, left, left),
    stroke: (x, y) => (
      top: if y == 0 { 0.8pt } else if y == 1 { 0.6pt }
        else if calc.rem(part.at(y - 1).year, 10) == 0 { 0.5pt + luma(150) },
      bottom: if y == part.len() { 0.8pt },
    ),
    fill: (x, y) => if y > 0 and part.at(y - 1).weeks == 0 { fill-same },
    table.header(
      strong(w.year), strong(w.orthodox), text(fill: grey, emph(w.julian)),
      strong(w.western), strong(w.later),
    ),
    ..part.map(r => (
      [#r.year],
      if r.weeks == 0 { strong(long(r.o)) } else { long(r.o) },
      text(fill: grey, short(r.j)),
      if r.weeks == 0 { strong(long(r.w)) } else { long(r.w) },
      diff(r.weeks),
    )).flatten(),
  )

  align(center)[
    #text(size: 17pt, weight: "bold")[#w.title #first–#last]
    #v(0.15em)
    #text(size: 11pt, w.subtitle)
  ]
  v(0.35em)
  block(width: 100%, inset: (x: 0.3cm), text(size: 8.6pt, (w.note)(same, count)))
  v(0.25em)

  let half = calc.quo(count + 1, 2)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 0.5cm,
    align(center, block-table(rows.slice(0, half))),
    align(center, block-table(rows.slice(half))),
  )
}
