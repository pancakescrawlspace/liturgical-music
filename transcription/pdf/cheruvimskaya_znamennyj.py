"""«Херувимская песнь», Znamenny chant, unison with ison, «из репертуара Регентской школы при Московской
духовной академии»: six frames of a video, references/video_frames/cheruvimskaya/output_00NN.png, read by eye.
One measure per printed system, split at the source's double bars; the source's «(унисон)» / «(исон)» /
«(исон до конца)» above the melody. The ison (always G) as printed: whole notes (three halves at
«но-си-ма»), each where the source prints one; it is held in between. Unison passages are printed there
with double stems (both voices on the melody); here the melody alone. Slurs: the source's upper slurs.
Text as printed («та-йно», «жи-те-ско-е», «а-нге-льски-ми», «Ал-ли-лу-йя, а-лли-лу-йа»).
Words are split after a melisma (house style)."""
TITLE = "Херувимская песнь"
COMPOSER = "Знаменный распев"
KEY = -1
ISON_LABEL = None
# the source's systems, split at its double bars (after m5, m11, m16 and m17)
NEWSYS = (1, 2, 3, 4, 6, 7, 8, 9, 10, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22, 23)
BARS = {4: "light-light", 10: "light-light", 15: "light-light", 16: "light-light"}

# per measure: notes PITCH:QUARTERS, "/syllable" ("-" at the end: the word goes on),
# "+G4w"/"+G4h" an ison whole/half note starting with it, "(" ")" a slur,
# "^text" (underscores for spaces) a text above the next note
S = [
 "^унисон (G4:2/И- A4:2 B4:4 A4:1 B4:1 C5:4 B4:2 A4:2 G4:2 A4:2 B4:4 A4:1 B4:1 C5:1 B4:1 C5:4)",
 "(B4:2 A4:2) (G4:4/же A4:4 G4:1 F4:1 G4:1 A4:1 G4:4) ^исон (B4:3/хе-+G4w A4:1 B4:2) G4:4/ру- (A4:1/ви-+G4w B4:1 C5:3 B4:1)",
 "(C5:4 B4:1 A4:1 B4:4 A4:4 G4:3 A4:1 G4:4) (A4:4/мы G4:4) (B4:4/та-+G4w C5:4",
 "B4:1 A4:1 B4:4 A4:2 B4:2 C5:4 D5:4 C5:1 B4:1 C5:4) B4:4/йно+G4w ^унисон (G4:1/о- A4:1 G4:4)",
 "A4:2/бра- (B4:4/зу- A4:4 G4:1 F4:1 G4:4) F4:4/ю- G4:4/ще.",
 "^исон (G4:2/И+G4w A4:2) (B4:4/жи-+G4w A4:1 B4:1 C5:4)",
 "B4:2/во-+G4w A4:2/тво- (G4:2/ря-+G4w A4:2 B4:4 A4:1 B4:1 C5:1 B4:1 C5:4) (B4:2/щей+G4w A4:2) ^унисон (G4:4/Тро- A4:4",
 "G4:1 F4:1 G4:1 A4:1) G4:4/йце ^исон (B4:3/три-+G4w A4:1 B4:4+G4w) G4:4/свя- (A4:1/ту- B4:1 C5:3 B4:1 C5:4 B4:1 A4:1 B4:4",
 "A4:4) (G4:3/ю A4:1 G4:4 A4:4 G4:4) (B4:4/песнь+G4w C5:4 B4:1 A4:1 B4:4 A4:2 B4:2 C5:4",
 "D5:4 C5:1 B4:1 C5:4 B4:4) ^унисон (G4:1/при- A4:1 G4:4) A4:4/пе- (B4:4/ва- A4:4 G4:1 F4:1 G4:4)",
 "F4:4/ю- G4:4/ще.",
 "^исон (G4:2/Вся-+G4w A4:2 B4:4 A4:1 B4:1 C5:4 B4:2 A4:2 G4:2 A4:2) (B4:4/ко-+G4w",
 "A4:1 B4:1 C5:1 B4:1 C5:4) (B4:2/е+G4w A4:2) ^унисон (G4:4/ны- A4:4 G4:1 F4:1 G4:1 A4:1) G4:4/не ^исон (B4:3/жи-+G4w A4:1 B4:4)",
 "(G4:4/те-+G4w A4:1 B4:1 C5:3 B4:1 C5:4+G4w B4:1 A4:1 B4:4) A4:4/ско- (G4:3/е A4:1 G4:4 A4:4",
 "G4:4) (B4:4/от-+G4w C5:4) (B4:1/ло-+G4w A4:1 B4:4 A4:4 B4:4) (C5:4/жим+G4w D5:4 C5:1 B4:1 C5:4",
 "B4:4) ^унисон (G4:1/по- A4:1 G4:4) A4:4/пе- (B4:4/че- A4:4 G4:1 F4:1 G4:4) F4:4/ни- G4:4/е.",
 "^унисон (G4:2/А- F4:2) G4:4/минь.",
 "^исон_до_конца (G4:2/Я-+G4w A4:2 G4:1 A4:1 B4:4 A4:1 B4:1 C5:4) (B4:1/ко+G4w A4:1 B4:4 B4:1/да+G4w C5:1 B4:4) A4:4/ца-",
 "(B4:4/ря+G4w C5:3 B4:1 C5:4) D5:4/всех+G4w C5:4/по-+G4w (B4:1/ды-+G4w C5:1 B4:1 A4:1 B4:4 A4:4) G4:4/мем",
 "(G4:1/а-+G4w A4:1 B4:1 C5:1 B4:1 A4:1 B4:4) (G4:2/нге-+G4w A4:2 G4:4 A4:2) (B4:1/льски-+G4w C5:1 B4:1 A4:1 B4:2 A4:2) (G4:4/ми",
 "A4:4) (G4:1/не-+G4w F4:1 G4:1 A4:1) G4:4/ви- F4:4/ди- G4:4/мо B4:2/до-+G4w A4:2/ри- B4:2/но-+G4h C5:2/си-+G4h B4:2/ма+G4h"
 " (C5:3/чи-+G4w B4:1",
 "C5:4 B4:1 A4:1 B4:4+G4w A4:4) (G4:4/нми. A4:4) (G4:2/Ал-+G4w A4:2/ли-) (B4:4/лу-+G4w A4:1 B4:1 C5:4",
 "B4:1 A4:1 B4:4 C5:4) (B4:2/йя,+G4w A4:2) (G4:1/а-+G4w A4:1 G4:4) ^унисон A4:4/лли- (B4:4/лу- A4:4) G4:4/йа,",
 "(C5:3/а- B4:1 C5:4) (B4:1/лли- C5:1 B4:1 A4:1) (G4:4/лу- A4:4 G4:1 A4:1 G4:4 F4:4) G4:4/йа.",
]


def _parse():
    notes, M, I = [], [], []
    for meas in S:
        M.append([]), I.append([])
        pos, above = 0, None
        for tok in meas.split():
            if tok.startswith("^"):
                above = tok[1:].replace("_", " ")
                continue
            sl = "(" if tok.startswith("(") else ")" if tok.endswith(")") else ""
            tok = tok.strip("()")
            tok, _, ison = tok.partition("+")
            tok, _, syl = tok.partition("/")
            p, q = tok.split(":")
            n = {"p": p, "q": int(q), "syl": syl.rstrip("-") or None, "on": syl.endswith("-"), "sl": sl,
                 "opt": {"above": above} if above else {}}
            notes.append(n), M[-1].append(n)
            if ison:
                I[-1].append((pos, [ison[:-1]], {"w": 4, "h": 2}[ison[-1]]))
            pos, above = pos + n["q"], None
        assert all(s + d <= pos for s, _, d in I[-1]), meas
    # syllabic: a word is split after a syllable sung on several notes (house style)
    sung = [n for n in notes if n["syl"]]
    for k, n in enumerate(notes):
        if n["syl"]:
            n["mel"] = k + 1 < len(notes) and notes[k + 1]["syl"] is None
    prev_on = False
    for n in sung:
        on = n["on"] and not n["mel"]
        n["sy"] = {(False, False): "single", (False, True): "begin", (True, True): "middle", (True, False): "end"}[prev_on, on]
        prev_on = on
    return ([[(n["p"], n["q"], n["syl"], n.get("sy", ""), n["sl"], n["opt"]) for n in meas] for meas in M], I)


M, I = _parse()
