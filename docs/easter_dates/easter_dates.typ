// Easter dates, Orthodox and Western, for a hundred years, in English.
// The computation and the layout are in easter.typ (the Dutch version is
// paasdata.typ). Compile with `typst compile docs/easter_dates/easter_dates.typ`.
#import "easter.typ": easter-dates
#easter-dates(lang: "en", first: 2027, count: 100)
