"""Christmas canon I irmoi, tone 1, from the Lavra Irmologion: «Ирмологий. Ч. 2: Нотное
приложение (по напеву Троице-Сергиевой лавры)», Москва, 1982 (after archim. Aaron's Lavra
Irmologion, 2nd ed., 1904): references/lavra_irmologion/irmologij_ch2_1982.pdf, a scan (printed
page = PDF page + 2). «Ирмосы 1-го гласа», «В Рождество Христово», in each ode's section:
ode 1 PDF p. 5 (printed 7), ode 3 pp. 8-9 (10-11), ode 4 pp. 11-12 (13-14), ode 5 p. 15 (17),
ode 6 p. 18 (20), ode 7 p. 21 (23), ode 8 p. 25 (27), ode 9 p. 29 (31). The irmoi only: the book
prints the refrains of odes 8 and 9 before theirs.

Read by eye 2026-11-22 from enlarged crops with every line and space named, doubtful notes
zoomed further; the reading, staff by staff with
those notes, is irmosy_rozhdestva_lavra_reading.txt beside this file. Ode 1 was first read on
2026-11-19; its phrase-end notes, read then as breves, are whole notes, the same glyph as in the other odes. Key two flats; half and whole notes, as
printed. One measure per bar of the source, and one where a line ends without a bar line («/»
starts a printed line); the text as printed, its word divisions joined where the book prints
a dash between two words («Не-бо – вер-теп»).

The note text: a pitch and its value (:2 half, :1 whole), «(» «)» a slur, «^» a fermata, «|.»
the end of an ode; after « | » the words of the measure (a trailing or leading «-»: the word
goes on in the next or came from the previous measure; «_» joins a one-letter preposition to
its syllable)."""
import re
TITLE = "Ирмосы первого канона Рождества Христова"
COMPOSER = "Напев Троице-Сергиевой лавры"
KEY = -2
NO_ISON = True
ISON_LABEL = None
I = []

NOTES = """
[Песнь 1] / b4:2 b4:2 c5:2 d5:1 c5:2 d5:2 e5:2 d5:2 e5:1 | Хри-стос ра-жда-е-тся, сла-ви-те!   # p5 s5
d5:2 d5:2 c5:2 (d5:2 e5:2) d5:2 c5:2 b4:1 | Хри-стос с_Не-бес, сря-щи-те!   # p5 s5
/ d5:2 f5:1 d5:2 e5:2 f5:1 f5:2 f5:2 f5:2 d5:2 e5:1 | Хри-стос на зем-ли, во-зно-си-те-ся!   # p5 s6
f5:1 f5:2 f5:2 f5:2 f5:2 f5:2 (f5:1 e5:2) d5:2 | Пой-те Го-спо-де-ви вся зе-   # p5 s6
/ e5:1 | -мля   # p5 s7
d5:2 e5:2 f5:2 d5:2 e5:1 | и ве-се-ли-ем   # p5 s7
d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 (d5:2 c5:2) d5:2 e5:2 d5:1 c5:1 b4:1^ |. | во-спой-те, лю-ди-е, я-ко про-сла-ви-ся.   # p5 s7
[Песнь 3] / (b4:1 c5:2) d5:2 e5:1 d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:1 e5:1 | Пре-жде век от От-ца рож-ден-но-му не-тлен-но Сы-ну   # p8 s12
/ d5:2 d5:2 d5:2 d5:2 c5:2 d5:2 (e5:2 d5:2) e5:1 | и в_по-сле-дня-я от Де-вы   # p9 s1
d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 d5:2 e5:1 | во-пло-щен-но-му без-се-мен-но,   # p9 s1
/ d5:2 e5:2 d5:1 d5:2 d5:2 c5:2 d5:2 e5:1 | Хри-сту Бо-гу во-зо-пи-им:   # p9 s2
d5:2 e5:2 f5:1 f5:1 e5:1 | воз-не-сый рог наш,   # p9 s2
(d5:2 c5:2) d5:2 e5:2 d5:1 c5:1 b4:1^ |. | Свят е-си, Го-спо-ди.   # p9 s2
[Песнь 4] / b4:2 c5:2 d5:1 d5:2 d5:2 c5:2 b4:2 c5:2 d5:2 e5:1 | Жезл из ко-ре-не И-е-ссе-о-ва   # p11 s11
d5:2 f5:2 f5:2 f5:2 f5:2 d5:2 e5:1 | и цвет от не-го, Хри-сте,   # p11 s11
/ d5:2 d5:1 c5:2 d5:2 e5:2 d5:2 e5:1 | от Де-вы про-зябл е-си,   # p11 s12
d5:2 e5:2 (f5:2 g5:2) f5:1 e5:1 | из го-ры, Хваль-ный,   # p11 s12
d5:2 d5:2 d5:2 d5:2 c5:2 | при-о-се-нен-ны-   # p11 s12
/ d5:2 (e5:2 d5:2) e5:1 | -я ча-щи,   # p12 s1
d5:2 f5:2 f5:2 f5:2 f5:2 f5:1 e5:1 | при-шел е-си, во-площ-ся   # p12 s1
d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 | от Не-и-ску-со-муж-ны-я,   # p12 s1
/ d5:2 d5:2 d5:2 d5:2 d5:2 e5:2 f5:1 e5:1 | Не-ве-ще-ствен-ный и Бо-же.   # p12 s2
d5:2 d5:2 d5:2 c5:2 d5:2 e5:2 d5:1 c5:1 b4:1^ |. | Сла-ва си-ле Тво-ей, Го-спо-ди.   # p12 s2
[Песнь 5] / b4:2 c5:2 d5:1 c5:2 b4:2 c5:2 d5:2 e5:1 | Бог сый ми-ра, О-тец щед-рот,   # p15 s4
d5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 | Ве-ли-ка-го Со-ве-та Тво-   # p15 s4
/ f5:2 f5:2 f5:2 d5:2 d5:1 | -е-го Ан-ге-ла,   # p15 s5
d5:1 d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 d5:1 c5:2 d5:2 e5:1 | мир по-да-ва-ю-ща, по-слал е-си нам;   # p15 s5
/ f5:1 f5:2 f5:2 f5:2 f5:2 d5:2 e5:2 f5:1 f5:2 f5:2 f5:2 d5:2 e5:1 | тем, Бо-го-ра-зу-ми-я к_све-ту на-ставль-ше-ся,   # p15 s6
b4:2 d5:2 d5:2 d5:2 | от но-щи ут-   # p15 s6
/ b4:2 c5:2 d5:2 e5:1 | -ре-ню-ю-ще,   # p15 s7
d5:2 e5:2 f5:1 f5:1 e5:1 | сла-во-сло-вим Тя,   # p15 s7
d5:2 c5:2 d5:2 e5:2 (d5:1 c5:1) b4:1^ |. | Че-ло-ве-ко-лю-бче.   # p15 s7
[Песнь 6] / b4:2 c5:2 d5:1 c5:2 b4:2 (c5:2 d5:2) e5:1 | Из у-тро-бы И-о-ну   # p18 s4
d5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:1 e5:1 | мла-ден-ца из-бле-ва мор-ский зверь,   # p18 s4
/ d5:2 e5:2 f5:1 d5:1 e5:1 | я-ко-ва при-ят:   # p18 s5
d5:1 d5:2 d5:2 d5:2 d5:2 c5:2 d5:2 (e5:2 d5:2) e5:1 | в_Де-ву же всель-ше-е-ся Сло-во   # p18 s5
d5:2 f5:2 | и плоть   # p18 s5
/ f5:2 f5:2 f5:2 f5:2 f5:1 f5:2 d5:2 d5:2 d5:2 d5:2 e5:2 f5:1 e5:1 | при-ем-ше-е прой-де, со-хран-ше-е не-тлен-ну:   # p18 s6
d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 | Е-го-же, бо не по-   # p18 s6
/ d5:2 d5:2 d5:2 c5:2 d5:2 e5:1 | -стра-да ис-тле-ни-я,   # p18 s7
f5:1 f5:2 f5:2 f5:2 f5:2 e5:1 d5:2 e5:2 (d5:1 c5:1) b4:1^ |. | Рожд-шу-ю со-хра-ни не-вреж-ден-ну.   # p18 s7
[Песнь 7] / b4:2 b4:2 b4:2 b4:2 c5:2 d5:2 d5:2 d5:2 d5:2 c5:2 d5:2 (e5:2 d5:2) e5:1 | От-ро-цы, бла-го-че-сти-ю со-во-спи-та-ни,   # p21 s8
/ d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 d5:2 e5:2 f5:1 e5:1 | зло-че-сти-ва-го ве-ле-ни-я не-брег-ше,   # p21 s9
d5:2 d5:2 d5:2 d5:2 d5:2 | о-гнен-на-го пре-   # p21 s9
/ d5:2 d5:2 d5:2 d5:2 c5:2 d5:2 e5:2 d5:2 e5:1 | -ще-ни-я не у-бо-я-ша-ся,   # p21 s10
e5:2 d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:1 | но по-сре-ди пла-ме-не сто-я-   # p21 s10
/ f5:2 e5:2 f5:1 e5:1 | -ще, по-я-ху:   # p21 s11
(d5:2 e5:2) (f5:2 g5:2) f5:1 e5:1 | от-цев Бо-же,   # p21 s11
(d5:2 c5:2) d5:2 e5:2 d5:1 c5:1 b4:1^ |. | бла-го-сло-вен е-си.   # p21 s11
[Песнь 8] / f5:2 f5:2 d5:2 e5:2 f5:1 f5:2 d5:2 e5:1 | Чу-да пре-е-сте-ствен-на-го   # p25 s5
d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 | ро-со-да-тель-на-я   # p25 s5
/ d5:2 d5:2 d5:2 d5:2 d5:2 (c5:2 d5:2) e5:1 | и-зо-бра-зи пещь о-браз:   # p25 s6
d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 d5:2 e5:1 | не бо, я-же при-ят, па-лит ю-ны-я,   # p25 s6
/ d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 (c5:2 d5:2) e5:1 | я-ко ни-же огнь Бо-же-ства Де-вы,   # p25 s7
d5:2 e5:2 f5:2 f5:2 f5:2 f5:1 e5:1 | в_Ню-же вни-де у-тро-бу.   # p25 s7
/ d5:1 b4:2 c5:2 d5:1 d5:2 d5:2 c5:2 d5:2 e5:1 | Тем, во-спе-ва-ю-ще, во-спо-ем:   # p25 s8
d5:2 d5:2 d5:2 e5:2 f5:2 f5:2 f5:2 | да бла-го-сло-вит тварь вся   # p25 s8
/ f5:2 d5:2 e5:1 | Го-спо-да   # p25 s9
d5:2 d5:2 d5:2 d5:2 d5:2 d5:2 e5:2 (d5:1 c5:1) b4:1^ |. | и пре-воз-но-сит во вся ве-ки.   # p25 s9
[Песнь 9] / f5:2 d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:2 d5:2 e5:1 | Та-ин-ство стран-но-е ви-жу и пре-слав-но-е:   # p29 s9
/ d5:1 c5:2 d5:2 e5:1 | Не-бо вер-теп,   # p29 s10
d5:2 f5:2 f5:2 f5:2 f5:2 f5:2 f5:1 e5:1 | пре-стол Хе-ру-вим-ский Де-ву,   # p29 s10
d5:1 | яс-   # p29 s10
/ d5:2 d5:2 c5:2 d5:2 e5:1 | -ли вме-сти-ли-ще,   # p29 s11
f5:2 f5:2 d5:2 e5:2 f5:2 f5:2 f5:2 f5:2 f5:2 | в_них-же воз-ле-же Не-вме-сти-мый   # p29 s11
/ f5:2 f5:1 e5:1 | Хри-стос Бог:   # p29 s12
d5:2 d5:2 d5:2 d5:2 d5:2 c5:2 d5:2 e5:1 d5:2 e5:2 (d5:1 c5:1) b4:1^ |. | Е-го-же, вос-пе-ва-ю-ще, ве-ли-ча-ем.   # p29 s12
"""


def _build(text):
    """M (per measure: pitch, quarters, syllable, syllabic (filled in later), slur[, options]),
    NEWSYS and BARS from the note text."""
    M, newsys, bars = [], [], {}
    for line in text.strip().splitlines():
        line = line.split('#')[0].rstrip()
        label = None
        m = re.match(r'\[([^\]]+)\]\s*', line)
        if m:
            label, line = m.group(1), line[m.end():]
        if line.startswith('/'):
            if M:
                newsys.append(len(M))
            line = line[1:].strip()
        notes, words = line.rsplit(' | ', 1)
        end = '|.' in notes
        syl = [p.replace('_', ' ') for w in words.split() for p in w.split('-') if p]
        meas, in_slur, k = [], False, 0
        for j, tok in enumerate(notes.replace('|.', '').split()):
            t = re.fullmatch(r'(\()?([a-g])(\d)(?::(\d))?(\^)?(\))?', tok)
            opt = {}
            if t.group(5):
                opt['fermata'] = True
            if j == 0 and label:
                opt['label'] = label
            s = None
            if not in_slur:   # the first note of a slur, or a note alone, takes a syllable
                s, k = syl[k], k + 1
            meas.append([t.group(2).upper() + t.group(3), {None: 1, '2': 2, '1': 4}[t.group(4)], s, None,
                         '(' if t.group(1) else (')' if t.group(6) else '')] + ([opt] if opt else []))
            in_slur = (in_slur or bool(t.group(1))) and not t.group(6)
        if k != len(syl):
            raise SystemExit(f'{len(syl)} syllables for {k} note groups: {line}')
        M.append(meas)
        if end:
            bars[len(M) - 1] = 'light-light'
    return M, newsys, bars


def _syllabic(M, text):
    """begin / middle / end / single from the hyphens of the whole text (a word split over two
    measures, «зе-» and «-мля», is one word)."""
    words = ' '.join(l.split('#')[0].rsplit(' | ', 1)[1] for l in text.strip().splitlines())
    flags = []
    for w in re.sub(r'-\s+-', '-', words).split():
        parts = [p for p in w.split('-') if p]
        flags += [{(False, False): 'single', (False, True): 'begin', (True, True): 'middle',
                   (True, False): 'end'}[(i > 0, i < len(parts) - 1)] for i in range(len(parts))]
    k = 0
    for meas in M:
        for n in meas:
            if n[2] is not None:
                n[3], k = flags[k], k + 1
    assert k == len(flags), (k, len(flags))
    return [[tuple(n) for n in meas] for meas in M]


M, NEWSYS, BARS = _build(NOTES)
M = _syllabic(M, NOTES)
