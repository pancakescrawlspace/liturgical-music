"""Psalm 50, Znamenny chant, on its reciting tone (погласица): azbyka.ru Matins series no. 08,
references/znamenny/azbyka_series/08_50-psalom_znamennyj-raspev_poglasicza.pdf. Its music is two raster
images, read by eye: «1-я строчка» and «2-я строчка» with verse 1 underlaid, and «Вкупе:» «Конечная»
for the last words. Verses 2–20 are printed as text only, each split at «/», marked «в҃.» and «а҃.» in
turn (here «Лик 2:» and «Лик 1:», presumably the two choirs; verse 1 has no mark).

Every verse is written out here (editorial), the first half on line 1 and the second
on line 2, fitted by the rule that verse 1 shows, from the accents of the source's text (VERSES, an acute
on the stressed vowel; monosyllables carry the source's accent too):
- intonation: the syllables before the first accent, on D (line 1) or E F (line 2), the last ones kept
  when there are fewer, the first note repeated when there are more;
- the first accent on the reciting note with a tenuto (F, line 1; G, line 2), the reciting note on to
- the cadence: two syllables before the second-last accent on E F (line 1) or F E (line 2); the
  second-last accent with a tenuto on G (line 1) or F (line 2); the syllables between it and the last
  accent on ... G F E (line 1) or ... F F E (line 2), as many as there are; the last accent and any
  syllables after it on F (line 1) or D (line 2), the last syllable a quarter.
The text in civil script, with the source's spelling, divided into open syllables as the source divides
verse 1 («бе-зза-ко-ни-е», «ще-дрот»); «в» and «к» share the next syllable's note. The last verse's first half is on line 1; its second half is the
«Конечная», sung «Вкупе».

After transcribe.py, the last verse's long first half (m39, 24 notes) is split at «пра-вды,» so that it
fits on two lines: tools/mscz-split-measures.py znamenny/psalom_50_znamennyj.mscz 39:12 --line-breaks
1,2,…,38,39a,39 (all measures up to 38), then tools/rebuild-score.py znamenny/psalom_50_znamennyj."""
TITLE = "Псалом 50"
COMPOSER = "Знаменный распев"
KEY = 0
NO_ISON = True
ISON_LABEL = None

VERSES = [  # (label, first half / second half)
    (None, "По-ми́-луй мя́, Бо́-же, по ве-ли́-цей ми́-ло-сти Тво-е́й, / и по мно́-же-ству ще-дро́т Тво-и́х о-чи́-сти бе-зза-ко́-ни-е мо-е́."),
    ("Лик 2:", "Наипа́че омы́й мя́ от беззако́ния моего́ / и от греха́ моего́ очи́сти мя́:"),
    ("Лик 1:", "Я́ко беззако́ние мое́ а́з зна́ю, / и гре́х мо́й предо мно́ю е́сть вы́ну."),
    ("Лик 2:", "Тебе́ еди́ному согреши́х / и лука́вое пред Тобо́ю сотвори́х:"),
    ("Лик 1:", "я́ко да оправди́шися во словесе́х Твои́х / и победи́ши, внегда́ суди́ти Ти́."),
    ("Лик 2:", "Се́ бо, в беззако́ниих зача́т е́смь, / и во гресе́х роди́ мя ма́ти моя́."),
    ("Лик 1:", "Се́ бо, и́стину возлюби́л еси́, / безве́стная и та́йная прему́дрости Твоея́ яви́л ми́ еси́."),
    ("Лик 2:", "Окропи́ши мя́ иссо́пом, и очи́щуся: / омы́еши мя́, и па́че сне́га убелю́ся."),
    ("Лик 1:", "Слу́ху моему́ да́си ра́дость и весе́лие: / возра́дуются ко́сти смире́нныя."),
    ("Лик 2:", "Отврати́ лице́ Твое́ от гре́х мои́х / и вся́ беззако́ния моя́ очи́сти."),
    ("Лик 1:", "Се́рдце чи́сто сози́жди во мне́, Бо́же, / и ду́х пра́в обнови́ во утро́бе мое́й."),
    ("Лик 2:", "Не отве́ржи мене́ от лица́ Твоего́ / и Ду́ха Твоего́ Свята́го не отими́ от мене́."),
    ("Лик 1:", "Возда́ждь ми́ ра́дость спасе́ния Твоего́ / и Ду́хом Влады́чним утверди́ мя."),
    ("Лик 2:", "Научу́ беззако́нныя путе́м Твои́м, / и нечести́вии к Тебе́ обратя́тся."),
    ("Лик 1:", "Изба́ви мя́ от крове́й, Бо́же, Бо́же спасе́ния моего́: / возра́дуется язы́к мо́й пра́вде Твое́й."),
    ("Лик 2:", "Го́споди, устне́ мои́ отве́рзеши, / и уста́ моя́ возвестя́т хвалу́ Твою́."),
    ("Лик 1:", "Я́ко а́ще бы восхоте́л еси́ же́ртвы, да́л бы́х у́бо: / всесожже́ния не благоволи́ши."),
    ("Лик 2:", "Же́ртва Бо́гу ду́х сокруше́н: / се́рдце сокруше́нно и смире́нно Бо́г не уничижи́т."),
    ("Лик 1:", "Ублажи́, Го́споди, благоволе́нием Твои́м Сио́на, / и да сози́ждутся сте́ны Иерусали́мския:"),
    ("Лик 2:", "Тогда́ благоволи́ши же́ртву пра́вды, возноше́ние и всесожега́емая:"),
]
# «Вкупе:» «Конечная», as printed: (pitch, quarters, syllable, tenuto)
FINAL = [("F4", .5, "то-", 0), ("G4", 1, "гда", 1), ("F4", .5, "во-", 0), ("G4", .5, "зло-", 0),
         ("A4", 1, "жат", 0), ("A4", .5, "на", 0), ("G4", .5, "о-", 0), ("F4", 1, "лтарь", 0),
         ("F4", .5, "Твой", 0), ("E4", .5, "те-", 0), ("D4", 2, "льцы.", 0)]

ACUTE = "\u0301"   # the stress mark in VERSES (a combining acute)
VOWELS = set("аеиоуыэюяАЕИОУЫЭЮЯ")
LINES = {  # intonation, reciting note, before the second-last accent, second-last accent, filler, last
    1: dict(inton=["D4"], recit="F4", pre=["E4", "F4"], pen="G4", fill=("G4", ["F4", "E4"]), fin="F4"),
    2: dict(inton=["E4", "F4"], recit="G4", pre=["F4", "E4"], pen="F4", fill=("F4", ["E4"]), fin="D4"),
}


def syllables(text):
    """[(syllable with punctuation, hyphen after, stressed)]: open syllables, «й» and a final
    consonant closing the syllable before them. Verse 1 is divided already (its hyphens)."""
    out = []
    for word in text.split():
        parts = word.split("-") if "-" in word else None
        if parts is None:
            letters = word.replace(ACUTE, "")
            vow = [i for i, c in enumerate(letters) if c in VOWELS]
            cuts, prev = [], None
            for v in vow:
                if prev is not None:   # the consonants between two vowels begin the next syllable,
                    c = prev + 1       # except «й», which ends the one before
                    while c < v and letters[c] == "й":
                        c += 1
                    cuts.append(c)
                prev = v
            # back to the word with its accent marks
            marks, plain = [], 0
            for i, ch in enumerate(word):
                if ch != ACUTE:
                    marks.append(i); plain += 1
            pos = [0] + [marks[c] for c in cuts] + [len(word)]
            parts = [word[a:b] for a, b in zip(pos, pos[1:])]
        for i, p in enumerate(parts):
            out.append((p.replace(ACUTE, ""), i < len(parts) - 1, ACUTE in p))
    # a word without a vowel («в», «к») goes with the syllable after it, on one note
    joined = []
    for t in out:
        if joined and not any(c in VOWELS for c in joined[-1][0]):
            joined[-1] = (joined[-1][0] + " " + t[0], t[1], t[2])
        else:
            joined.append(t)
    return joined


def fit(text, line):
    """[(pitch, quarters, syllable, hyphen, tenuto)] for one half-verse on line 1 or 2."""
    L, syl = LINES[line], syllables(text)
    n = len(syl)
    acc = [i for i, s in enumerate(syl) if s[2]]
    fin, pen = acc[-1], acc[-2]
    pitch, ten = [None] * n, [False] * n
    # the cadence
    for i in range(fin, n):
        pitch[i] = L["fin"]
    between = list(range(pen + 1, fin))
    fill = L["fill"][1][-len(between):] if between else []
    fill = [L["fill"][0]] * (len(between) - len(fill)) + fill
    for i, p in zip(between, fill):
        pitch[i] = p
    pitch[pen], ten[pen] = L["pen"], True
    pre = [i for i in (pen - 2, pen - 1) if i >= 0]
    for i, p in zip(pre, L["pre"][-len(pre):]):
        pitch[i] = p
    start = pre[0] if pre else pen
    # the intonation and the reciting note, before the cadence
    first = next((a for a in acc if a < start), None)
    inton_end = first if first is not None else start
    lead = list(range(0, inton_end))
    notes = L["inton"][-len(lead):] if lead else []
    notes = [L["inton"][0]] * (len(lead) - len(notes)) + notes
    for i, p in zip(lead, notes):
        pitch[i] = p
    for i in range(inton_end, start):
        pitch[i] = L["recit"]
    if first is not None:
        ten[first] = True
    return [(pitch[i], 1 if i == n - 1 else .5, s, hy, ten[i]) for i, (s, hy, _) in enumerate(syl)]


def _measure(notes, label=None, above=None):
    out = []
    for k, (p, q, s, hy, tn) in enumerate(notes):
        prev_hy = k > 0 and notes[k - 1][3]
        sy = {(False, False): "single", (False, True): "begin", (True, True): "middle", (True, False): "end"}[(prev_hy, hy)]
        opt = {}
        if tn: opt["tenuto"] = True
        if k == 0 and label: opt["label"] = label
        if k == 0 and above: opt["above"] = above
        out.append((p, q, s, sy, "", opt))
    return out


M, BARS = [], {}
for v, (label, text) in enumerate(VERSES):
    halves = [h.strip() for h in text.split("/")]
    first = v == 0
    M.append(_measure(fit(halves[0], 1), label, "1-я строчка" if first else None))
    if len(halves) > 1:
        M.append(_measure(fit(halves[1], 2), None, "2-я строчка" if first else None))
        BARS[len(M) - 1] = "light-light"
M.append(_measure([(p, q, s.rstrip("-"), s.endswith("-"), t) for p, q, s, t in FINAL], "Вкупе:", "Конечная"))
NEWSYS = tuple(range(1, len(M)))
I = [[] for _ in M]
