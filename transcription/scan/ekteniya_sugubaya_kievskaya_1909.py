"""«Ектенія сугубая», Kiev chant («Кіевскаго роспѣва»): Synodal «Обиход нотного пения»,
Божественная литургия (Moscow, 1909), printed p. 236 = PDF p. 32 (leaf 14 verso), the
second of the page's three settings (staves 2-3). Transcribed 2026-11-02. It is
the source of the Kiev-chant line in the harmonised settings and of J.H. Hindriks's soprano
«по Спутнику псаломщика». Every note compared with the scan."""
PDF = 'references/obihod_1909/obihod_1909_ch2_liturgiya.pdf'
PAGES = (32, 32)                  # PDF pages
FIRST, LAST = '32/2', '32/3'      # staff = PDF page/staff on the page
OUT = 'obikhod/ekteniya_sugubaya_kievskaya_1909'
TITLE = 'Ектения сугубая'
COMPOSER = 'Киевский распев'
COMPOSER_FRAME = 'Киевский распев<br/>Обиход нотного пения, 1909'
SHIFT = 3                         # diatonic steps up: a fourth, do on F as the other chant scores
# corrections to the reading, by page, staff and the note's x (300 dpi pixels)
DROP = {('32', 2, 1561), ('32', 3, 1473),   # the stem of the F in the melisma D E F on «по», read as a C
        ('32', 3, 2244),                     # the page's ornamental border, read as a note
        ('32', 2, 2217), ('32', 2, 2227)}    # ... and as end signs (the line goes on: «по-ми-луй»)
EIGHTH = set()
DUR = {}
STEP = {('32', 3, 1998): 29}      # «минь»: a whole note, two diamonds around D4 (read as E4 and C4)
SPLIT = {('32', 3, 1998)}         # «минь» starts on that whole note (the text is printed under it)
ODES = {}
SPLIT_AT_END = True               # a measure per response (the book's end signs), double bars between
# the text under each printed line, one token per note group; a trailing "-" = the word goes on
T = {
 '32/2': 'Гос- по- ди по- ми- луй. Гос- по- ди по- ми- луй. Гос- по- ди по-',
 '32/3': 'ми- луй, гос- по- ди по- ми- луй, гос- по- ди по- ми- луй. А- минь. +',
}
