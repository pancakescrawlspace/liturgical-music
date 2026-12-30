// helpers shared by voznesensky_en.typ and the part files
// [23]: start of page 23 of the 1898 original (see "Conventions")
#let pg(n) = box(text(size: 0.72em, fill: luma(105), font: "Libertinus Serif")[\[#n\]])
// a note sign cropped from the 1898 scan, inline; h and d (descent below the baseline)
// are in scan pixels at 300 dpi; em = pixels per em of the original type at that size
#let glyph(name, h, d, em: 55) = box(
  baseline: d / em * 1em,
  image("img/g-" + name + ".png", height: h / em * 1em),
)
// Church Slavonic incipit with an English rendering
#let inc(sl, en) = [«#sl» (_#en _)]
// translator's addition
#let tr(body) = [\[#body\]]

