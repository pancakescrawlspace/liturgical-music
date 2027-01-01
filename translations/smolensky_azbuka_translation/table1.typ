// Table I: the two halves of the sheet, on two turned pages facing one another. Everything stands where it does in the
// print (pixels of the scan, from the corner of the picture); lettering and neumes are traced, the staves drawn anew.
#import "common.typ": *
#let u = 218mm / 1221
#let ga = 6.1 * u
#let half(body) = page(width: page-h, height: page-w, margin: (x: 7mm, y: 8mm), header: none, {
  nohead
  set par(first-line-indent: 0pt, justify: false)
  let at(x, y, c) = place(top + left, dx: x * u, dy: y * u, c)
  let put(name) = { let (x, y, w, h, b) = P.at(name); at(x, y, image("img/" + name + "-r.png", width: w * u, height: h * u)); at(x, y, image("img/" + name + ".svg", width: w * u, height: h * u)) }
  body(at, put)
})
#let H(c) = centred(text(size: 9.4pt, tracking: .03em, c))
#let fol(c) = left-on(text(size: 8pt, c))
#let vr(at, x, y0, y1) = at(x, y0, line(angle: 90deg, length: (y1 - y0) * u, stroke: .7pt))
#let hr(at, x0, x1, y) = at(x0, y, line(length: (x1 - x0) * u, stroke: .7pt))

#half((at, put) => {
  at(203, 30, H[12th–13th c.]); at(543, 30, H[End of the 15th c.]); at(838, 30, H[Filaret text.#tr-fn[That is, of the time of Patriarch Filaret (1619–1633); the next column, of that of Patriarch Joseph (1642–1652).]]); at(1100, 30, H[Joseph text.])
  hr(at, 27, 1221, 45)
  for x in (27, 378, 709, 965) { vr(at, x, 20, 350) }
  for k in ("a1", "a2", "b1", "b2", "c1", "c2", "d1", "d2") { put("t1-" + k) }
  at(237, 156, fol[(fol. 4)]); at(104, 339, fol[(fol. 4)]); at(471, 156, fol[(fol. 4v)]); at(649, 286, fol[(fol. 4v)]); at(814, 147, fol[(fol. 3)]); at(904, 284, fol[(fol. 3v)])
  at(37, 800, left-on(text(size: 11pt, style: "italic")[I.]))
})
#half((at, put) => {
  at(390, 24, centred(text(size: 11pt, tracking: .06em)[AZBUKA OF ALEXANDER MEZENETS.])); at(770, 27, centred(text(size: 8.6pt)[Translation of Mezenets's lines.])); at(1032, 27, centred(text(size: 8.6pt)[Synodal Irmologion.]))
  hr(at, 0, 1162, 38)
  for x in (137, 380, 642) { vr(at, x, if x == 380 { 38 } else { 8 }, 350) }; vr(at, 900, 30, 350); vr(at, 1162, 30, 350)
  at(258, 68, centred(text(size: 8.4pt)[Part 1: in this part the _litsa_.])); at(511, 68, centred(text(size: 8.4pt)[Part 2: in this one the _rozvody_.#tr-fn[_Litsa_, "faces": melodic turns written in an abbreviated or conventional way; _rozvody_, "settings out": the same written out in full in simple signs.]]))
  for k in ("e1", "e2", "f1", "f2") { put("t1-" + k) }
  let r(y, c) = at(2, y, block(width: 132 * u, text(size: 8.6pt, par(leading: .5em, c))))
  r(108, [In article 9, at the back.#tr-fn[The articles (#ru[статіи]) of the primer that explain the signs of the line.] \ In article 4, on the closed ones.])
  r(232, [Art. 16, on the kulizmy.]); r(280, "In article 2.")
  let st(x, y, w, notes, end: false, bar: true) = at(x, y, staff(w * u, ga, u, notes.map(((t, v)) => (t, v - x)), end: end, bar: bar))
  let tx(y, ..l) = for (c, x) in l.pos() { at(x, y + 4, left-on(text(size: 6.4pt, lang: "ru", style: "italic", c))) }
  let q(x0, l) = l.map(((t, x)) => (t, x0 + x / 5.8))
  let no(x, y, c) = at(x, y, left-on(text(size: 7.2pt, style: "italic", c)))
  // line 1
  no(662, 108, "No. 1.")
  st(703, 91, 197, q(645, (("e4", 500), ("d4", 575), ("f2", 705), ("e4", 820), ("f4", 860), ("e4", 940), ("d4", 1000), ("c4", 1108), ("d4", 1160), ("e4", 1232), ("d4", 1305), ("d1", 1398))))
  tx(124, ([Столпомъ], 719), ([ог —], 783), ([нен —], 834), ([нымъ], 877))
  st(643, 143, 152, q(645, (("e2", 110), ("f4", 215), ("e4", 275), ("d2", 372), ("e2", 475), ("d1", 565), ("d2", 645), ("c2", 722))), end: true, bar: false)
  tx(177, ([и], 660), ([об —], 680), ([лачнымъ.], 719))
  at(905, 86, left-on(text(size: 8.6pt)[Tone 1, No. 12.]))
  st(901, 91, 260, q(903, (("e4", 160), ("d4", 230), ("f2", 330), ("d4", 512), ("f4", 562), ("e4", 628), ("d4", 697), ("c4", 798), ("d4", 862), ("e4", 937), ("d4", 1003), ("d1", 1107))), bar: false)
  tx(124, ([Столпомъ], 924), ([ог —], 988), ([нен —], 1041), ([нымъ], 1090))
  st(901, 143, 145, q(903, (("e2", 105), ("f4", 200), ("e4", 252), ("d2", 360), ("e2", 445), ("d1", 620))), end: true, bar: false)
  tx(177, ([и], 918), ([об —], 936), ([лачнымъ.], 977))
  // line 2
  no(645, 241, [#text(size: .88em)[No. 2.]])
  st(678, 221, 214, q(645, (("e2", 335), ("e2", 425), ("e4", 560), ("g4", 598), ("e2", 695), ("e2", 828), ("e2", 1005), ("e2", 1130), ("f4", 1215), ("e4", 1265), ("d2", 1322))))
  tx(254, ([колесни —], 700), ([цы], 763), ([же], 786), ([фарао –], 812))
  st(643, 268, 257, q(645, (("e2", 130), ("d1", 220), ("c4", 388), ("B4", 436), ("c4", 520), ("d4", 570), ("e2", 668), ("e4", 722), ("d4", 777), ("e4", 866), ("f4", 920), ("g2", 990), ("e4", 1130), ("f4", 1176), ("e4", 1230), ("d4", 1280))), bar: false)
  tx(302, ([новы], 664), ([глуби –], 710), ([но], 758), ([–], 780), ([–], 806), ([ю], 838))
  st(643, 318, 116, q(645, (("c4", 125), ("d4", 180), ("c4", 240), ("B4", 300), ("A2", 410))), end: true, bar: false)
  tx(351, ([по —], 663), ([кры.], 707))
  at(905, 207, left-on(text(size: 8.6pt)[In the same irmos:]))
  st(901, 221, 232, q(903, (("e2", 120), ("e2", 268), ("e4", 405), ("g4", 465), ("e2", 592), ("e2", 748), ("e2", 905), ("e2", 1068), ("f4", 1170), ("e4", 1236), ("d2", 1298))), bar: false)
  tx(254, ([Ко –], 918), ([лесни —], 942), ([цы], 1001), ([же], 1028), ([фа], 1056), ([ра], 1082), ([о —], 1102))
  st(901, 268, 260, q(903, (("e2", 112), ("d1", 216), ("c4", 385), ("B4", 430), ("c4", 490), ("d4", 540), ("e2", 625), ("d4", 728), ("e4", 775), ("f4", 820), ("g2", 872), ("e4", 952), ("f4", 995), ("e4", 1045), ("d4", 1098))), bar: false)
  tx(302, ([новы], 918), ([глуби –], 966), ([но], 1006), ([—], 1024), ([–], 1050), ([ю], 1066))
  st(901, 318, 131, q(903, (("c4", 115), ("d4", 163), ("c4", 218), ("B4", 280), ("A2", 378))), end: true, bar: false)
  tx(351, ([по —], 921), ([кры.], 964))
  at(137, 420, left-on(text(size: 9pt, fill: luma(110))[\[Sample: lines 3–6 of this table still to come.\]]))
})
#page(header: none, {
  nohead
  align(center)[#text(weight: "bold", size: 12pt)[THE LINES OF TABLE I]]
  v(3mm)
  let row(no, t, ..v) = {
    block(above: 9pt, below: 3pt, sticky: true)[*#no* #h(.5em) #it(t)]
    for (w, s, e) in v.pos() { block(above: 5pt, below: 0pt, inset: (left: 8mm), { set par(first-line-indent: 0pt, hanging-indent: 5mm, justify: false); [#text(size: 9pt)[#w:] #sl(size: 13pt, s) #linebreak() #if e.starts-with("(") { e } else ["#e"]] }) }
  }
  row([No. 1.], [Irmos of Ode 1, Tone 1.],
    ([12th–13th c.], [Стълпъмь ѡгньнъмь и ѡблакъмь], "By a pillar of fire and by a cloud"),
    ([Mezenets], [Столпомъ ѡгненнымъ и ѡблачнымъ], "By a pillar of fire and of cloud"))
  row([No. 2.], [In the same irmos.],
    ([12th–13th c.], [ѡроужиѥ же фараѡнѥ глоубиною покръивъ], "having covered the weapons of Pharaoh with the deep"),
    ([Joseph text], [ѡроужїе же фараѡне глꙋбиною покрывъ], "(the same)"),
    ([Mezenets], [Колесницы же фараѡновы глꙋбиною покры], "and the chariots of Pharaoh He covered with the deep"))
})
