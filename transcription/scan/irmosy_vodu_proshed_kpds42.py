# «Воду прошед», 8 глас, Греческий распев: no arranger named
# (references/moleben_kanon/harmonizations/kpds42_greek.pdf, Finale 2012, 4 pages, from
# kpds42.ru). The melody is in the alto, the soprano a third above. First read by
# satb_scan.py --read from the rendered pages, then every system compared with
# the PDF and corrected by hand: the slurs, the sharps and E flats, the chords
# sharing a stem (S top, A bottom), the half and whole notes, the breve. The
# text is the PDF's text layer, its stress marks («%» there) as combining
# acutes. One measure per bar of the source, and one where a system ends
# without a bar line; the comments give the source's page and system.

OUT = "obikhod/irmosy_vodu_proshed_kpds42.mscz"
TITLE = "Воду прошед"
SUBTITLE = "Глас 8"
COMPOSER = "Греческий распев"
STYLE_FROM = "cheruvimskaya_kastorskij.mscz"
KEY = 1

MEASURES = """
[Песнь 1] S: b4 b4 b4 b4 a4 c5 (c5 b4) a4:2 | A: g4 g4 g4 g4 f4 a4 (a4 g4) f4:2 | T: e4 e4 e4 e4 f4 f4 (f4 c4) c4:2 | B: c3 c3 c3 c3 f3 f3 (f3 e3) f3:2   # p1 s1
S: b4 c5 d5 d5 d5 c5 | A: g4 a4 b4 b4 b4 a4 | T: f4 f4 f4 f4 f4 f4 | B: f3 f3 b2 b2 b2 f3
/ S: (d5 eb5) d5 c5 b4:2 | A: (b4 c5) b4 a4 g4:2 | T: f4:2 f4 f#4 d4:2 | B: (b2 a2) b2 d3 g3:2   # p1 s2
S: b4 b4 b4 b4 b4 a4 c5 (c5 b4) a4:2 | A: g4 g4 g4 g4 g4 f4 a4 (a4 g4) f4:2 | T: e4 e4 e4 e4 e4 f4 f4 (f4 c4) c4:2 | B: c3 c3 c3 c3 c3 f3 f3 (f3 e3) f3:2
/ S: c5 d5 d5 d5 d5 d5 d5 d5 (c5:2 b4) a4 b4:2 b4:2 a4:1 || | A: a4 b4 b4 b4 b4 b4 b4 b4 (a4:2 g4) f4 g4:2 g4:2 f4:1 | T: f4 f4 f4 f4 f4 f4 f4 f4 (f4:2 c4) c4 e4:2 e4:2 c4:1 | B: f3 b2 b2 b2 b2 b2 b2 b2 (f3:2 e3) f3 c3:2 c3:2 f3:1   # p1 s3
/ [Песнь 3] S: g4 b4 b4 b4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 g4 g4 g4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 e4 e4 e4 e4 e4 e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 c3 f3 f3 f3 e3 f3:2   # p1 s4
S: c5 d5:2 d5 c5 | A: a4 b4:2 b4 a4 | T: f4 f4:2 f4 f4 | B: f3 b2:2 b2 f3
/ S: d5 c5 b4:2 | A: b4 a4 g4:2 | T: f4 f#4 d4:2 | B: b2 d3 g3:2   # p1 s5
S: g4 a4 b4:2 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 f4 g4:2 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 e4:2 e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 c3:2 c3 c3 f3 f3 f3 e3 f3:2
S: c5 d5 d5 | A: a4 b4 b4 | T: f4 f4 f4 | B: f3 b2 b2
/ S: d5 d5 d5 d5 d5 c5 d5 c5 b4:2 | A: b4 b4 b4 b4 b4 a4 b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f4 f4 f#4 d4:2 | B: b2 b2 b2 b2 b2 f3 b2 d3 g3:2   # p1 s6
S: c5 d5 d5 d5 d5 (c5:2 b4) a4 b4:2 a4:1 || | A: a4 b4 b4 b4 b4 (a4:2 g4) f4 g4:2 f4:1 | T: f4 f4 f4 f4 f4 (f4:2 c4) c4 e4:2 c4:1 | B: f3 b2 b2 b2 b2 (f3:2 e3) f3 c3:2 f3:1
/ [Песнь 4] S: g4 b4:2 (a4 c5) c5 b4 a4:2 | A: e4 g4:2 (f4 a4) a4 g4 f4:2 | T: c4 e4:2 f4:2 f4 c4 c4:2 | B: c3 c3:2 f3:2 f3 e3 f3:2   # p2 s1
S: c5 d5 d5 d5 d5 d5 c5 d5 c5 b4:2 | A: a4 b4 b4 b4 b4 b4 a4 b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4 f#4 d4:2 | B: f3 b2 b2 b2 b2 b2 f3 b2 d3 g3:2
/ S: b4 b4 a4 c5 c5 b4 a4:2 | A: g4 g4 f4 a4 a4 g4 f4:2 | T: e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 f3 f3 f3 e3 f3:2   # p2 s2
S: d5 d5 c5:2 b4 a4 b4:2 b4 b4 a4:1 || | A: b4 b4 a4:2 g4 f4 g4:2 g4 g4 f4:1 | T: f4 f4 f4:2 c4 c4 e4:2 e4 e4 c4:1 | B: b2 b2 f3:2 e3 f3 c3:2 c3 c3 f3:1
/ [Песнь 5] S: g4 a4 b4 b4 b4 b4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 f4 g4 g4 g4 g4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 e4 e4 e4 e4 e4 e4 e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 c3 c3 c3 f3 f3 f3 e3 f3:2   # p2 s3
S: c5 d5 d5 d5 d5 | A: a4 b4 b4 b4 b4 | T: f4 f4 f4 f4 f4 | B: f3 b2 b2 b2 b2
/ S: d5:2 d5 c5 d5 c5 b4:2 | A: b4:2 b4 a4 b4 a4 g4:2 | T: f4:2 f4 f4 f4 f#4 d4:2 | B: b2:2 b2 f3 b2 d3 g3:2   # p2 s4
S: c5 d5 d5 d5 d5 d5 d5 (c5:2 b4) a4 b4:2 a4:1 || | A: a4 b4 b4 b4 b4 b4 b4 (a4:2 g4) f4 g4:2 f4:1 | T: f4 f4 f4 f4 f4 f4 f4 (f4:2 c4) c4 e4:2 c4:1 | B: f3 b2 b2 b2 b2 b2 b2 (f3:2 e3) f3 c3:2 f3:1
/ [Песнь 6] S: g4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 e4 e4 e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 c3 c3 c3 f3 f3 f3 e3 f3:2   # p3 s1
S: b4 c5 d5 d5 d5 d5 c5 (d5 eb5) d5 c5 b4:2 | A: g4 a4 b4 b4 b4 b4 a4 (b4 c5) b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4:2 f4 f#4 d4:2 | B: f3 f3 b2 b2 b2 b2 f3 (b2 a2) b2 d3 g3:2
/ S: g4 a4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 f4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 e4 e4 e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 f3 f3 f3 e3 f3:2   # p3 s2
S: b4 c5 d5 d5 d5:2 d5 c5 d5 c5 b4:2 | A: g4 a4 b4 b4 b4:2 b4 a4 b4 a4 g4:2 | T: f4 f4 f4 f4 f4:2 f4 f4 f4 f#4 d4:2 | B: f3 f3 b2 b2 b2:2 b2 b2 b2 d3 g3:2
/ S: g4 a4 b4 b4 b4:2 a4 c5 (c5 b4) a4:2 | A: e4 f4 g4 g4 g4:2 f4 a4 (a4 g4) f4:2 | T: c4 c4 e4 e4 e4:2 f4 f4 (f4 c4) c4:2 | B: c3 c3 c3 c3 c3:2 f3 f3 (f3 e3) f3:2   # p3 s3
S: d5 d5 c5:2 c5 b4 a4 b4:2 a4:1 || | A: b4 b4 a4:2 a4 g4 f4 g4:2 f4:1 | T: f4 f4 f4:2 f4 c4 c4 e4:2 c4:1 | B: b2 b2 f3:2 f3 e3 f3 c3:2 f3:1
/ [Песнь 7] S: g4 g4 a4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 e4 f4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 e4 e4 e4 f4 f4 f4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 f3 f3 f3 e3 f3:2   # p3 s4
S: b4 c5 d5 eb5 d5 c5 b4:2 | A: g4 a4 b4 c5 b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f#4 d4:2 | B: f3 f3 b2 a2 b2 d3 g3:2
/ S: g4 g4 a4 b4 b4:b b4 b4:2 a4 c5 (c5 b4) a4:2 | A: e4 e4 f4 g4 g4:b g4 g4:2 f4 a4 (a4 g4) f4:2 | T: c4 c4 c4 e4 e4:b e4 e4:2 f4 f4 (f4 c4) c4:2 | B: c3 c3 c3 c3 c3:b c3 c3:2 f3 f3 (f3 e3) f3:2   # p3 s5
/ S: d5 d5 c5:2 c5 c5 b4 a4 b4:2 b4:2 a4:1 || | A: b4 b4 a4:2 a4 a4 g4 f4 g4:2 g4:2 f4:1 | T: f4 f4 f4:2 f4 f4 c4 c4 e4:2 e4:2 c4:1 | B: b2 b2 f3:2 f3 f3 e3 f3 c3:2 c3:2 f3:1   # p3 s6
/ [Песнь 8] S: g4 b4:2 (a4 c5) c5 b4 a4:2 | A: e4 g4:2 (f4 a4) a4 g4 f4:2 | T: c4 e4:2 f4:2 f4 c4 c4:2 | B: c3 c3:2 f3:2 f3 e3 f3:2   # p4 s1
S: c5 d5 d5 d5 d5 d5 c5 (d5 eb5) d5 c5 b4:2 | A: a4 b4 b4 b4 b4 b4 a4 (b4 c5) b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4:2 f4 f#4 d4:2 | B: f3 b2 b2 b2 b2 b2 f3 (b2 a2) b2 d3 g3:2
/ S: c5 d5 d5 d5 d5 d5 d5 c5:2 b4 a4 b4:2 b4:2 a4:1 || | A: a4 b4 b4 b4 b4 b4 b4 a4:2 g4 f4 g4:2 g4:2 f4:1 | T: f4 f4 f4 f4 f4 f4 f4 f4:2 c4 c4 e4:2 e4:2 c4:1 | B: f3 b2 b2 b2 b2 b2 b2 f3:2 e3 f3 c3:2 c3:2 f3:1   # p4 s2
/ [Песнь 9] S: g4 b4 b4 b4 b4 b4 b4 b4 b4 b4:2 a4 c5 c5 b4 a4:2 | A: e4 g4 g4 g4 g4 g4 g4 g4 g4 g4:2 f4 a4 a4 g4 f4:2 | T: c4 e4 e4 e4 e4 e4 e4 e4 e4 e4:2 f4 f4 f4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 c3 c3 c3:2 f3 f3 f3 e3 f3:2   # p4 s3
S: c5 d5 d5 d5 d5 | A: a4 b4 b4 b4 b4 | T: f4 f4 f4 f4 f4 | B: f3 b2 b2 b2 b2
/ S: d5 d5 d5 c5 d5 c5 b4:2 | A: b4 b4 b4 a4 b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f#4 d4:2 | B: b2 b2 b2 f3 b2 d3 g3:2   # p4 s4
S: c5 d5 d5 d5 d5 d5 c5:2 b4 a4 b4:2 b4:2 a4:1 |. | A: a4 b4 b4 b4 b4 b4 a4:2 g4 f4 g4:2 g4:2 f4:1 | T: f4 f4 f4 f4 f4 f4 f4:2 c4 c4 e4:2 e4:2 c4:1 | B: f3 b2 b2 b2 b2 b2 f3:2 e3 f3 c3:2 c3:2 f3:1
"""

LYRICS = """
Во́-ду про-ше́д, я́-ко су́-шу, и е-ги́-пет-ска-го зла и-збе-жа́в,
и-зра-и-льтя́-нин во-пи-я́-ше: И-зба́-ви-те-лю и Бо́-гу на́-ше-му по-и́м.

Не-бе́-сна-го кру́-га ве-рхо-тво́-рче, Го́-спо-ди, и Це́-ркве Зи-жди́-те-лю,
Ты ме-не́ у-тве-рди́ в_лю-бви́ Тво-е́й, же-ла́-ний кра́-ю, ве́-рных у-тве-ржде́-ни-е,
Е-ди́-не Че-ло-ве-ко-лю́-бче.

У-слы́-шах, Го́-спо-ди, смо-тре́-ни-я Тво-е-го́ та́-и-нство,
ра-зу-ме́х де-ла́ Тво-я и про-сла́-вих Тво-е́ Бо-же-ство́.

Про-све-ти́ нас по-ве-ле́-ни-и Тво-и́-ми, Го-спо-ди, и мы́-шце-ю Тво-е-ю вы-со́-ко-ю
Твой мир по-даждь нам, Че-ло-ве-ко-лю́-бче.

Мо-ли́-тву про-ли-ю́ ко Го-спо-ду и То-му во-зве-щу́ пе-ча́-ли мо-я,
я-ко зол ду-ша мо-я и-спо́-лни-ся и жи-вот мой а-ду при-бли-жи-ся,
и мо-лю́-ся, я-ко И-о́-на: от тли, Бо-же, во-зве-ди мя.

От И-у-де́-и до-ше́-дше, о-тро-цы в_Ва-ви-ло́-не и-но-гда
ве-ро-ю Тро-ическою_пламень_пещный по-пра́-ша, по-ю́-ще: о-тцев Бо-же, бла-го-сло-ве́н е-си.

Ца-ря Не-бе́-сна-го, Е-го-же по-ю́т во́-и А́-нге-льсти-и,
хва-ли-те и пре-во-зно-си́-те во вся ве-ки.

Во-и́-сти-нну Бо-го-ро́-ди-цу, Тя и-спо-ве́-ду-ем, спа-се́н-ни-и То-бо-ю,
Де-во Чи-ста-я, с_Бе-зпло́-тны-ми ли-ки Тя ве-ли-ча́-ю-ще.
"""
