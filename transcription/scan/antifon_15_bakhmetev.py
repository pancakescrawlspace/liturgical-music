# «Antiphon XV», tone 6, Obikhod, harm. N. Bakhmetev (SVS Press, Holy Week
# vol. 2, 1983, p. 85; references/antifon_15/svs_holy_week_vol2_1983.pdf,
# PDF p. 84, a scan): only the first two phrases, to «King» (Царь), for
# comparing the settings by ear. Read by eye from the scan; satb_scan.py --read
# doesn't find these two systems. The source sets each recitation on one chord
# under the whole line of text; here it has a quarter per syllable. One measure
# per phrase (the source has a bar line only after «thorns»).

OUT = "antifon_15/antifon_15_bakhmetev.mscz"
TITLE = "Antiphon XV"
SUBTITLE = "Tone 6"
COMPOSER = "Obikhod<br/>N. Bakhmetev"
STYLE_FROM = "cheruvimskaya_kastorskij.mscz"
KEY = -1
CARRY_ACCIDENTALS = True

MEASURES = """
S: g4 g4 g4 g4 g4 g4 g4 g4 g4 g4 g4 g4 g4 f4:2 f4 f4 g4:2 | A: e4 e4 e4 e4 e4 e4 e4 e4 e4 e4 e4 e4 e4 d#4:2 d4 d4 e4:2 | T: b3 b3 b3 b3 b3 b3 b3 b3 b3 b3 b3 b3 b3 b3:2 b3 b3 b3:2 | B: e3 e3 e3 e3 e3 e3 e3 e3 e3 e3 e3 e3 e3 b2:2 b2 b2 e3:2   # p84 s1
/ S: a4 a4 a4 a4 a4 a4 a4 a4 a4 a4 a4:2 g4:2 a4:2 |. | A: f4 f4 f4 f4 f4 f4 f4 f4 f4 f4 f4:2 e4:2 f4:2 | T: d4 d4 d4 d4 d4 d4 d4 d4 d4 d4 d4:2 d4:2 d4:2 | B: d3 d3 d3 d3 d3 d3 d3 d3 d3 d3 d3:2 d3:2 d3:2   # p84 s2
"""

LYRICS = """
To-day He who hung the earth up-on the wa-ters is hung on the tree.
The King of the an-gels is decked with a crown of thorns.
"""
