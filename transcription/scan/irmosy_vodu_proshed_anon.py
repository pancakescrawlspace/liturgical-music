# «Ирмосы канона "Воду прошед" гл.8», no arranger named, from ikliros.com: odes 1
# and 3-9, read from its Finale .mus file
# (references/moleben_kanon/harmonizations/ikliros_greek_anon.mus) by
# tools/finale-mus.py; its page 1 (ikliros_greek_anon_p1.pdf, ode 1 and the start
# of ode 3) agrees with it note for note, slurs included. Two staves, S A on the
# treble, T B on the bass; the melody is in the alto. One measure per measure of
# the file. By hand: the «Песнь» headings (text blocks in the file, their
# measures not read), the system breaks of page 1 (the rest is left to MuseScore),
# and four words in the text, run together or split wrongly in the file
# («влюбви», «вВавилоне», «Царя-Небеснаго», «сбесплотными»). Otherwise the text
# as in the file, without stress marks («египетского», «Воистинну»).

OUT = "obikhod/irmosy_vodu_proshed_anon.mscz"
TITLE = "Ирмосы канона «Воду прошед»"
SUBTITLE = "Глас 8"
COMPOSER = ""
STYLE_FROM = "cheruvimskaya_kastorskij.mscz"
KEY = 1

MEASURES = """
S: b4 b4 b4 b4:2 a4 c5 (c5 b4) a4:2 | A: g4 g4 g4 g4:2 f4 a4 (a4 g4) f4:2 | T: c4 c4 c4 c4:2 c4 c4 c4:2 c4:2 | B: c3 c3 c3 c3:2 f3 f3 (f3 c3) f3:2   # m1
/ S: b4 c5 d5 d5 d5 d5 (d5:2 c5) d5 c5 b4:2 | A: g4 a4 b4 b4 b4 b4 (b4:2 a4) b4 a4 g4:2 | T: d4 f4 f4 f4 f4 f4 f4:2. f4 d4 d4:2 | B: g3 f3 b2 b2 b2 b2 (b2:2 f3) b2 d3 g3:2   # m2
/ S: g4 g4 a4 b4 b4 a4 c5 (c5 b4) a4:2 | A: e4 e4 f4 g4 g4 f4 a4 (a4 g4) f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4:2 c4:2 | B: c3 c3 c3 c3 c3 f3 f3 (f3 c3) f3:2   # m3
/ S: d5 d5 d5 d5 d5 d5 d5 d5 (c5:2 b4) a4 b4:2 b4:2 a4:2 | A: b4 b4 b4 b4 b4 b4 b4 b4 (a4:2 g4) f4 g4:2 g4:2 f4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4 (f4:2 c4) c4 c4:2 c4:2 c4:2 | B: b2 b2 b2 b2 b2 b2 b2 b2 (f3:2 e3) f3 c3:2 c3:2 f3:2 |.   # m4
/ [Песнь 3] S: b4 b4:2 a4 c5 (c5 b4) a4:2 | A: g4 g4:2 f4 a4 (a4 g4) f4:2 | T: c4 c4:2 c4 c4 c4:2 c4:2 | B: c3 c3:2 f3 f3 f3 c3 f3:2   # m5
S: b4 c5 d5 c5 d5 c5 b4:2 | A: g4 a4 b4 a4 b4 a4 g4:2 | T: d4 f4 f4 f4 f4 d4 d4:2 | B: g3 f3 b2 b2 b2 d3 g3:2   # m6
S: g4 b4:2 a4 c5 c5 b4 a4:2 | A: e4 g4:2 f4 a4 a4 g4 f4:2 | T: c4 c4:2 c4 c4 c4 c4 c4:2 | B: c3 c3:2 f3 f3 f3 c3 f3:2   # m7
S: b4 c5 d5 d5 d5 d5:2 c5 d5 c5 b4:2. | A: g4 a4 b4 b4 b4 b4:2 a4 b4 a4 g4:2. | T: d4 f4 f4 f4 f4 f4:2 f4 f4 d4 d4:2. | B: g3 f3 b2 b2 b2 b2:2 f3 b2 d3 g3:2.   # m8
S: g4 b4 b4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 g4 g4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 f3 f3 f3 c3 f3:2   # m9
S: d5 d5 d5 d5 d5 (c5:2 b4) a4 b4:2 a4:2 | A: b4 b4 b4 b4 b4 (a4:2 g4) f4 g4:2 f4:2 | T: f4 f4 f4 f4 f4 (f4:2 c4) c4 c4:2 c4:2 | B: b2 b2 b2 b2 b2 (f3:2 e3) f3 c3:2 f3:2 |.   # m10
[Песнь 4] S: b4 (b4:2 a4) c5 c5 b4 a4:2 | A: g4 (g4:2 f4) a4 a4 g4 f4:2 | T: c4 c4:2. c4 c4 c4 c4:2 | B: c3 (c3:2 f3) f3 f3 c3 f3:2   # m11
S: d5 d5 d5 d5 d5 d5 c5 d5 c5 b4:2 | A: b4 b4 b4 b4 b4 b4 a4 b4 a4 g4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4 d4 d4:2 | B: b2 b2 b2 b2 b2 b2 b2 b2 d3 g3:2   # m12
S: b4 b4 (b4:2 a4) c5 c5 b4 a4:2 | A: g4 g4 (g4:2 f4) a4 a4 g4 f4:2 | T: c4 c4 c4:2. c4 c4 c4 c4:2 | B: c3 c3 (c3:2 f3) f3 f3 c3 f3:2   # m13
S: d5 d5 c5:2 b4 a4 b4:2 b4 b4 a4:2 | A: b4 b4 a4:2 g4 f4 g4:2 g4 g4 f4:2 | T: f4 f4 f4:2 c4 c4 c4:2 c4 c4 c4:2 | B: b2 b2 f3:2 e3 f3 c3:2 c3 c3 f3:2 |.   # m14
[Песнь 5] S: g4 a4 b4 b4 b4 b4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 f4 g4 g4 g4 g4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 c3 c3 c3 f3 f3 f3 c3 f3:2   # m15
S: b4 d5 d5 d5 d5 d5 d5 c5 d5 c5 b4:2 | A: g4 b4 b4 b4 b4 b4 b4 a4 b4 a4 g4:2 | T: d4 f4 f4 f4 f4 f4 f4 f4 f4 d4 d4:2 | B: b2 b2 b2 b2 b2 b2 b2 f3 b2 d3 g3:2   # m16
S: d5 d5 d5 d5 d5 d5 d5 (c5:2 b4) a4 b4:2 a4:2 | A: b4 b4 b4 b4 b4 b4 b4 (a4:2 g4) f4 g4:2 f4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4:2 c4 c4 c4:2 c4:2 | B: b2 b2 b2 b2 b2 b2 b2 f3:2 e3 f3 c3:2 f3:2 |.   # m17
[Песнь 6] S: g4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3 c3 c3 c3 f3 f3 f3 c3 f3:2   # m18
S: b4 c5 d5 d5 d5 d5 d5 (d5:2 c5) d5 c5 b4:2 | A: g4 a4 b4 b4 b4 b4 b4 (b4:2 a4) b4 a4 g4:2 | T: d4 f4 f4 f4 f4 f4 f4 f4:2. f4 d4 d4:2 | B: g3 f3 b2 b2 b2 b2 b2 (b2:2 f3) b2 d3 g3:2   # m19
S: g4 a4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 f4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 f3 f3 f3 c3 f3:2   # m20
S: b4 c5 d5 d5 d5:2 d5 c5 d5 c5 b4:2 | A: g4 a4 b4 b4 b4:2 b4 a4 b4 a4 g4:2 | T: d4 f4 f4 f4 f4:2 f4 f4 f4 d4 d4:2 | B: g3 f3 b2 b2 b2:2 b2 f3 b2 d3 g3:2   # m21
S: g4 a4 b4 b4 b4:2 a4 c5 (c5 b4) a4:2 | A: e4 f4 g4 g4 g4:2 f4 a4 (a4 g4) f4:2 | T: c4 c4 c4 c4 c4:2 c4 c4 c4:2 c4:2 | B: c3 c3 c3 c3 c3:2 f3 f3 (f3 c3) f3:2   # m22
S: d5 d5 c5:2 c5 b4 a4 b4:2 a4:2 | A: b4 b4 a4:2 a4 g4 f4 g4:2 f4:2 | T: f4 f4 f4:2 c4 c4 c4 c4:2 c4:2 | B: b2 b2 f3:2 f3 e3 f3 c3:2 f3:2 |.   # m23
[Песнь 7] S: g4 g4 a4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 e4 f4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 f3 f3 f3 c3 f3:2   # m24
S: b4 c5 d5 c5 d5 c5 b4:2 | A: g4 a4 b4 a4 b4 a4 g4:2 | T: d4 f4 f4 f4 f4 d4 d4:2 | B: g3 f3 b2 f3 b2 d3 g3:2   # m25
S: g4 g4 a4 b4 b4 b4 b4 b4 b4 b4 b4 b4 b4 b4:2 a4 c5 (c5 b4) a4:2 | A: e4 e4 f4 g4 g4 g4 g4 g4 g4 g4 g4 g4 g4 g4:2 f4 a4 (a4 g4) f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 c4 c4 c4:2 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 c3 c3 c3 c3 c3 c3 c3:2 f3 f3 (f3 c3) f3:2   # m26
S: d5 d5 c5:2 c5 c5 b4 a4 b4:2 b4:2 a4:2 | A: b4 b4 a4:2 a4 a4 g4 f4 g4:2 g4:2 f4:2 | T: f4 f4 f4:2 c4 c4 c4 c4 c4:2 c4:2 c4:2 | B: b2 b2 f3:2 f3 f3 e3 f3 c3:2 c3:2 f3:2 |.   # m27
[Песнь 8] S: b4 (b4:2 a4) c5 c5 b4 a4:2 | A: g4 (g4:2 f4) a4 a4 g4 f4:2 | T: c4 c4:2. c4 c4 c4 c4:2 | B: c3 c3:2 f3 f3 f3 c3 f3:2   # m28
S: (b4 c5) d5 d5 d5 d5 d5 d5 (d5:2 c5) d5 c5 b4:2 | A: (g4 a4) b4 b4 b4 b4 b4 b4 (b4:2 a4) b4 a4 g4:2 | T: d4 f4 f4 f4 f4 f4 f4 f4 f4:2. f4 d4 d4:2 | B: g3 f3 b2 b2 b2 b2 b2 b2 b2:2 f3 b2 d3 g3:2   # m29
S: d5 d5 d5 d5 d5 d5 d5 c5:2 c5 b4 a4 b4:2 a4:2 | A: b4 b4 b4 b4 b4 b4 b4 a4:2 a4 g4 f4 g4:2 f4:2 | T: f4 f4 f4 f4 f4 f4 f4 f4:2 c4 c4 c4 c4:2 c4:2 | B: b2 b2 b2 b2 b2 b2 b2 f3:2 f3 e3 f3 c3:2 f3:2 |.   # m30
[Песнь 9] S: b4 b4:2 b4 b4 a4 c5 c5 b4 a4:2 | A: g4 g4:2 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4:2 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3:2 c3 c3 f3 f3 f3 c3 f3:2   # m31
S: d5:2 d5 c5 d5 c5 b4:2 | A: b4:2 b4 a4 b4 a4 g4:2 | T: f4:2 f4 f4 f4 d4 d4:2 | B: b2:2 b2 f3 b2 d3 g3:2   # m32
S: g4 b4 b4 b4 b4 b4 b4 a4 c5 c5 b4 a4:2 | A: e4 g4 g4 g4 g4 g4 g4 f4 a4 a4 g4 f4:2 | T: c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4 c4:2 | B: c3 c3 c3 c3 c3 c3 c3 f3 f3 f3 c3 f3:2   # m33
S: d5 d5 d5 d5 d5 d5 c5:2 b4 a4 b4:2 b4:2 a4:2 | A: b4 b4 b4 b4 b4 b4 a4:2 g4 f4 g4:2 g4:2 f4:2 | T: f4 f4 f4 f4 f4 f4 f4:2 c4 c4 c4:2 c4:2 c4:2 | B: b2 b2 b2 b2 b2 b2 f3:2 e3 f3 c3:2 c3:2 f3:2 |.   # m34
"""

LYRICS = """
Во-ду про-шед я-ко су-шу, и е-ги-пет-ско-го зла из-бе-жав.
из-ра-иль-тя-нин во-пи-я-ше, Из-ба-ви-те-лю и Бо-гу на-ше-му по-им.
Не-бес-на-го кру-га вер-хо-твор-че Гос-по-ди, и церк-ви Зиж-ди-те-лю,
ты ме-не ут-вер-ди в_люб-ви тво-ей, же-ла-ний кра-ю вер-ных ут-верж-де-ние-е,
Е-ди-не Че-ло-ве-ко-люб-че. Ус-лы-шах Гос-по-ди, смот-ре-ни-я Тво-е-го та-инст-ва,
ра-зу-мех де-ла тво-я, и прос-ла-вих тво-е Бо-жест-во. Прос-ве-ти нас по-ве-ле-ни-и Тво-и-ми Гос-по-ди,
и мыш-це-ю Тво-е-ю вы-со-ко-ю, Твой мир по-даждь нам Че-ло-ве-ко-люб-че.
Мо-лит-ву про-ли-ю ко Гос-по-ду, и то-му воз-ве-щу пе-ча-ли мо-я,
Я-ко зол ду-ша мо-я ис-пол-ни-ся, и жи-вот мой а-ду приб-ли-жи-ся,
и мо-лю-ся я-ко И-о-на, от тли Бо-же воз-ве-ди мя. От И-у-де-и до-шед-ши от-ро-цы,
в_Ва-ви-ло-не и-ног-да, ве-ро-ю тро-и-чес-ко-ю пла-мень пещ-ный поп-ра-ша по-ю-ще,
От-цев Бо-же бла-гос-ло-вен е-си. Ца-ря Не-бес-на-го, Е-го же по-ют во-и Ан-гель-сти-и,
Хва-ли-те и пре-воз-но-си-те во вся ве-ки. Во-ис-ти-нну Бо-го-ро-ди-цу,
Тя ис-по-ве-ду-ем, спа-сен-ни-и То-бо-ю Де-во чис-та-я, с_бес-плот-ны-ми ли-ки Тя ве-ли-ча-ю-ще.
"""
