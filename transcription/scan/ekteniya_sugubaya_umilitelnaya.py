# «Сугубая ектения», «Умилительная», mixed choir: azbyka.ru, «Ноты Сугубой ектении разных
# авторов и распевов»
# (https://azbyka.ru/kliros/wp-content/uploads/2023/06/ekteniya-sugubaya-umilitelnaya.pdf;
# references/sugubaya_azbyka/ekteniya-sugubaya-umilitelnaya.pdf, 2 pp., Finale). «Слава Тебе,
# Господи», forms «а» and «б» (one response each) and 1-6 (three responses each). Drafted with
# tools/transcribe-pdf/satb_pdf.py --show (pitches right), then every measure read and corrected
# by eye from the page, 2026-11-02 (dots, rhythms, slurs, ties, the bass of m. 1). One measure
# per source measure; systems as printed.

OUT = "ektenii/ekteniya_sugubaya_umilitelnaya.mscz"
TITLE = "Ектения сугубая"
SUBTITLE = ""
COMPOSER = "Умилительная<br/>(азбука певческая)"
STYLE_FROM = "cheruvimskaya_kastorskij.mscz"
KEY = 1
BRACKET = True

MEASURES = """
S: f4 f4 f4 f4 e4:2 d4 f4 (e4 g4) f4 e4 f4:2 || | A: d4 d4 d4 d4 c#4:2 a3 d4 e4:2 d4 c#4 d4:2 | T: a3 a3 a3 a3 a3:2 a3 a3 b3:2 a3 a3 a3:2 | B: d3 d3 d3 d3 (a3 g3) f3 d3 g3:2 a3 a3 d3:2
[а] S: f4:8 f4:8 f4:8 g4:8 (a4 g4) f4:2 || | A: d4:8 d4:8 d4:8 e4:8 (f4 e4) d4:2 | T: a3:8 a3:8 a3:8 c#4:8 (d4 c#4) a3:2 | B: d3:8 d3:8 d3:8 a3:8 (d3 a3) d3:2
/ [б] S: e4:8 e4:8 e4:8 f4:8 g4:2 f4:2 || | A: c#4:8 c#4:8 c#4:8 d4:8 (e4 c#4) d4:2 | T: a3:8 a3:8 a3:8 a3:8 a3:2 a3:2 | B: a3:8 a3:8 a3:8 a3:8 a3:2 d3:2
[1] S: (f4:8 g4:8 a4:4.) a4:8 a4 (g4:8 a4:8) (b4:4. a4:8 g4) f4 | A: (d4:8 e4:8 f4:4.) f4:8 f4 (e4:8 f4:8) (g4:4. f4:8 e4) d4 | T: (a3 d4:4.) d4:8 d4 d4 d4:2. a3 | B: d3~ d3:4. d3:8 d3 d3 (g3:4. a3:8 b3:8 g3:8) d3
/ S: (e4:8 f4:8 g4:4.) g4:8 g4 (f4:8 g4:8) (a4:4. g4:8 f4) e4 | A: (c#4:8 d4:8 e4:4.) e4:8 e4 (d4:8 e4:8) (f4:4. e4:8 d4) c#4 | T: c#4~ c#4:4. c#4:8 c#4 c#4 d4:2. a3 | B: a3~ a3:4. a3:8 a3 a3 d3:2. a3
S: (f4:8 g4:8 a4:4.) a4:8 g4 f4 (e4:8 f4:8 g4 f4 e4) f4:2 || | A: (d4:8 e4:8 f4:4.) f4:8 e4 d4 (c#4:8 d4:8 e4 d4 c#4) d4:2 | T: (a3 d4:4.) d4:8 d4 a3 (a3 c#4 d4 c#4) a3:2 | B: d3~ d3:4. d3:8 d3 f3 (a3:2 a2:2) d3:2
/ [2] S: f4 f4 f4 f4 f4 g4 | A: d4 d4 d4 d4 d4 e4 | T: a3 a3 a3 a3 a3 a3 | B: d3 d3 d3 d3 d3 d3
S: a4 a4 a4 a4 a4 a4 | A: f4 f4 f4 f4 f4 f4 | T: d4 d4 d4 d4 d4 d4 | B: d3 d3 d3 d3 d3 d3
S: b4:4. a4:8 g4 g4 (a4:4. g4:8 f4 e4) f4:2 || | A: g4:4. f4:8 e4 e4 (f4:4. e4:8 d4 c#4) d4:2 | T: d4:4. d4:8 c#4 c#4 (d4:2. a3) a3:2 | B: g3:4. d3:8 a3 a3 (d3:2. a2) d3:2
/ [3] S: f4:4. e4:8 (f4:8 g4:8) a4 g4 f4 | A: d4:4. c#4:8 (d4:8 e4:8) f4 e4 d4 | T: a3:4. a3:8 a3 d4 c#4 a3 | B: d3:4. a2:8 d3 d3 a3 d3
S: g4:4. g4:8 (g4:8 a4:8) b4 a4 (g4:8 a4:8) | A: e4:4. e4:8 (e4:8 f4:8) g4 f4 (e4:8 f4:8) | T: c#4:4. c#4:8 a3 c#4 d4 a3 | B: a3:4. a3:8 a3 a3 a3 d3
/ S: (f4:4. e4:8 f4 g4 a4:4.) a4:8 g4 f4 (e4:8 f4:8 g4:2) f4:2 || | A: (d4:4. c#4:8 d4 e4 f4:4.) f4:8 e4 d4 (c#4:8 d4:8 e4:2) d4:2 | T: (a3:1 d4:4.) d4:8 c#4 a3 c#4:2. a3:2 | B: (d3:4. c#3:8 d3 a3) d3:4. d3:8 a3 d3 a3:2. d3:2
[4] S: a4:4. g4:8 f4:4. a4:8 (g4:4. f4:8) e4:2 | A: f4:4. e4:8 d4:4. f4:8 (e4:4. d4:8) c#4:2 | T: d4:4. d4:8 d4:4. d4:8 a3:2 a3:2 | B: d3:4. d3:8 d3:4. d3:8 a2:2 a2:2
/ S: g4 g4 (a4:8 g4:8) (f4:8 e4:8) f4:2 (f4 g4) | A: e4 e4 (f4:8 e4:8) (d4:8 c#4:8) d4:2 (d4 e4) | T: c#4 c#4 d4:8 c#4:8 a3 a3:2 a3:2 | B: a3 a3 a3 a3 d3:2 d3:2
S: (a4:2 f4 a4 g4:4.) f4:8 e4:4. g4:8 (g4 f4:8 g4:8 a4 g4) f4:2 || | A: (f4:2 d4 f4 e4:4.) d4:8 c#4:4. e4:8 (e4 d4:8 e4:8 f4 e4) d4:2 | T: (a3:1 c#4:4.) a3:8 a3:4. c#4:8 (c#4 d4:8 c#4:8 d4 c#4) a3:2 | B: (d3:1 a3:4.) d3:8 a3:4. a3:8 (a3:2 a2:2) d3:2
/ [5] S: f4:4. e4:8 (f4:8 g4:8) a4 g4 f4 | A: d4:4. c#4:8 (d4:8 e4:8) f4 e4 d4 | T: a3:4. a3:8 a3 d4 a3 a3 | B: d3:4. a2:8 d3 d3 d3 d3
S: g4:4. g4:8 g4 g4 (c5 b4 a4) g4 | A: e4:4. e4:8 e4 e4 (a4 g4 f4) e4 | T: c4:4. c4:8 c4 c4 (c4 d4:2) c#4 | B: c3:4. c3:8 c3 c3 (f3 g3 a3) a3
/ S: f4:4. g4:8 a4 a4 (a4:4. b4:8 g4 f4:2 e4:2) f4:2 || | A: d4:4. e4:8 f4 f4 (f4:4. g4:8 e4 d4:2 c#4:2) d4:2 | T: a3:4. a3:8 d4 d4 (d4:2. a3:1) a3:2 | B: d3:4. d3:8 d3 d3 (d3:4. g3:8~ g3 d3:2 a2:2) d3:2
[6] S: a4:4. a4:8 a4 a4 (g4:8 f4:8 g4:8 a4:8 g4) f4 | A: f4:4. f4:8 f4 f4 (e4:8 d4:8 e4:8 f4:8 e4) d4 | T: c4:4. c4:8 c4 c4 c4:2. d4 | B: f3:4. f3:8 (f3:8 g3:8) (a3:8 b3:8) c4:2. c3
/ S: e4:4. e4:8 e4 f4 (g4:2 a4) g4 | A: c#4:4. c#4:8 c#4 d4 (e4:2 f4) e4 | T: a3:4. a3:8 a3 a3 (c#4 a3 d4) a3 | B: a2:4. a2:8 a2 a2 a2:2. a2
S: f4:4. f4:8 f4 f4 e4:2 f4:2 |. | A: d4:4. d4:8 d4 d4 c#4:2 d4:2 | T: b3:4. b3:8 b3 b3 a3:2 a3:2 | B: b2:4. b2:8 g2 g2 a2:2 d3:2
"""

LYRICS = """
Сла-ва Те-бе, Го-спо-ди, сла-ва Те-бе.
Го-спо-ди по-ми-луй. Го-спо-ди по-ми-луй.
Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй.
Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй.
Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй.
Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй.
Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй.
Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй, Го-спо-ди, по-ми-луй.
"""
