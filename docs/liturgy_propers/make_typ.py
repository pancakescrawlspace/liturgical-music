#!/usr/bin/env python3
"""Build liturgy_propers.typ from the two Markdown notes on the Liturgy propers.

    python3 docs/liturgy_propers/make_typ.py      (from the repository root)
    typst compile docs/liturgy_propers/liturgy_propers.typ

Part I is docs/prokimen_alleluia_feasts_sources.md (the twelve great feasts and
Pascha), Part II docs/sunday_propers_sources.md
(the Sundays with proper texts), Part III docs/prokimen_alleluia_music_sources.md
(where the prokeimena and alleluias are printed with music). The Markdown files
stay the source: edit them, not the .typ, and run this script again.

Only the Markdown those two files use is handled: headings, paragraphs, lists
(nested, numbered), tables, **bold**, *italic*, `code`, [links](...) and bare
URLs. Anything else is an error, so a new construct is noticed.
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
DOCS = HERE.parent
OUT = HERE / "liturgy_propers.typ"

PARTS = [
    (1, DOCS / "prokimen_alleluia_feasts_sources.md",
     "Part I: The twelve great feasts and Pascha"),
    (2, DOCS / "sunday_propers_sources.md",
     "Part II: The Sundays with proper texts"),
    (3, DOCS / "prokimen_alleluia_music_sources.md",
     "Part III: The music of the prokeimena and alleluias"),
]


FILE_PART = {path.name: part for part, path, _ in PARTS}


def flex(s):
    """A regex for s that allows any whitespace (line breaks) between words."""
    return r"\s+".join(re.escape(w) for w in s.split())


# Cross-references between the two files become references between the parts.
EDITS = {
    1: [
        (flex("[sunday_propers_sources.md](sunday_propers_sources.md)"),
         "[Part II](sunday_propers_sources.md)"),
        (flex("[prokimen_alleluia_music_sources.md](prokimen_alleluia_music_sources.md)"),
         "[Part III](prokimen_alleluia_music_sources.md)"),
        (r"\bthis\s+note\b", "this part"),
    ],
    2: [
        (flex("[prokimen_alleluia_feasts_sources.md](prokimen_alleluia_feasts_sources.md)"),
         "[Part I](prokimen_alleluia_feasts_sources.md)"),
        (r"\[prokimen_alleluia_music_sources\.md\]\(", "[Part III]("),
        (r"\bThat\s+file\s+also\s+covers\b", "Part I also covers"),
        (r"\bthe\s+feasts\s+file\b", "Part I"),
        (r"\bfeasts\s+file\b", "Part I"),
        (r"\bthis\s+file\b", "this part"),
    ],
    3: [
        (flex("[prokimen_alleluia_feasts_sources.md](prokimen_alleluia_feasts_sources.md)"),
         "[Part I](prokimen_alleluia_feasts_sources.md)"),
        (flex("[sunday_propers_sources.md](sunday_propers_sources.md)"),
         "[Part II](sunday_propers_sources.md)"),
        (r"\bthe\s+feasts\s+note\b", "Part I"),
        (r"\bthe\s+Sundays\s+note\b", "Part II"),
        (r"\bboth\s+notes\b", "Parts I and II"),
        (r"\bThis\s+note\b", "This part"),
    ],
}


def slug(title):
    """GitHub's anchor for a heading."""
    s = re.sub(r"[^\w\- ]", "", title.strip().lower())
    return s.replace(" ", "-")


def plain(md):
    """Text of a Markdown cell without markup, for measuring."""
    md = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", md)
    return re.sub(r"[*`]", "", md)


def esc(text):
    """Plain text -> Typst markup. Besides the markup characters, a hyphen is
    escaped where Typst would read a shorthand (--, -?, minus before a digit)
    and a slash where it would start a comment (//)."""
    text = re.sub(r"[\\*_`$#<>@\[\]~=+]", r"\\\g<0>", text)
    text = re.sub(r"-(?=[-?\d])", r"\\-", text)
    return re.sub(r"/(?=/)", r"\\/", text)


def block_start(markup):
    """Markup that begins a paragraph, list item or table cell: a leading
    hyphen would start a list, a leading number with a dot an enumeration."""
    if markup.startswith("-"):
        return "\\" + markup
    return re.sub(r"^(\d+)\.", r"\1\\.", markup)


def tstr(s):
    """A Typst string literal."""
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


class Converter:
    def __init__(self, part, labels):
        self.part = part
        self.all_labels = labels  # part -> {anchor -> Typst label}
        self.labels = labels[part]
        self.order = list(self.labels.values())  # this part's labels in heading order

    def inline(self, s):
        """Markdown inline text -> Typst markup."""
        slots = []

        def slot(code):
            slots.append(code)
            return chr(0xE000 + len(slots) - 1)

        # code spans
        s = re.sub(r"`([^`]+)`", lambda m: slot("#code(" + tstr(m.group(1)) + ")"), s)

        # links
        def link(m):
            text, target = m.group(1), m.group(2)
            body = self.inline(text)
            if re.match(r"[\w./-]*(#|$)", target):  # this file, another part, a file
                name, _, anchor = target.partition("#")
                part = self.part if not name else FILE_PART.get(name)
                if part is None and not anchor and Path(DOCS, name).is_file():
                    # another file of docs/ (the music PDF): name its path
                    path = "docs/" + name
                    if text == name:
                        return slot("#code(" + tstr(path) + ")")
                    return slot(body + " (#code(" + tstr(path) + "))")
                if part is None:
                    sys.exit(f"part {self.part}: link to an unknown file: {target}")
                if not anchor:
                    return slot(f"#link(<part-{part}>)[{body}]")
                if anchor not in self.all_labels[part]:
                    sys.exit(f"part {self.part}: no heading for link {target}")
                return slot(f"#link(<{self.all_labels[part][anchor]}>)[{body}]")
            if re.match(r"https?://", target):
                return slot(f"#link({tstr(target)})[{body}]")
            sys.exit(f"part {self.part}: unknown link target {target}")

        s = re.sub(r"\[([^\]]+)\]\(([^)\s]+)\)", link, s)

        # bare URLs
        s = re.sub(r"https?://[^\s«»<>]+?(?=[.,;:)]?(?:\s|$))",
                   lambda m: slot("#url(" + tstr(m.group(0)) + ")"), s)

        # quotes in Church Slavonic script (with titlos, breathings, accents
        # of their own) wholly in Ponomar Unicode, not letter by letter
        s = re.sub(r"«[^«»]*[\u0483-\u0489\u2DE0-\u2DFF\uA66F-\uA67F][^«»]*»",
                   lambda m: slot('#text(font: "Ponomar Unicode")['
                                  + esc(m.group(0)) + "]"), s)

        # page numbers and зачала stay on one line: "p. 456", "pp. 435–436",
        # "зач. 125А"
        s = re.sub(r"\b(?:pp?|зач)\. \d+[А-Г]?(?:–\d+)?",
                   lambda m: slot("#box[" + esc(m.group(0)) + "]"), s)

        # emphasis: ** and * only where they open before and close after a
        # non-space (the Asten texts use " * " and " ** " as verse marks)
        s = re.sub(r"(?<!\*)\*\*(?=\S)(.+?)(?<=\S)\*\*(?!\*)",
                   lambda m: "\uE800" + m.group(1) + "\uE801", s)
        s = re.sub(r"(?<![*\w])\*(?=[^\s*])([^*]+?)(?<=\S)\*(?![*\w])",
                   lambda m: "\uE802" + m.group(1) + "\uE803", s)

        # escape the plain text in runs, not letter by letter: esc() looks
        # at the next character (// would start a comment)
        out = []
        for run in re.split(r"([\uE000-\uE803])", s):
            if len(run) == 1 and "\uE000" <= run < "\uE800":
                out.append("\x00" + slots[ord(run) - 0xE000] + "\x01")
            elif run == "\uE800":
                out.append("#strong[")
            elif run == "\uE802":
                out.append("#emph[")
            elif run in ("\uE801", "\uE803"):
                out.append("]\x01")
            else:
                out.append(esc(run))
        t = "".join(out)
        # an embedded expression followed by ( or . would read on, and a ;
        # after it would be taken as its end: end it with a ; of its own
        t = re.sub(r"\x01(?=[(.;])", ";", t)
        return t.replace("\x00", "").replace("\x01", "")

    def table(self, rows):
        cells = [[c.strip() for c in r.strip().strip("|").split("|")] for r in rows]
        head, sep, body = cells[0], cells[1], cells[2:]
        if not all(re.fullmatch(r":?-+:?", c) for c in sep):
            sys.exit(f"part {self.part}: bad table separator {rows[1]}")
        n = len(head)
        for r in body:
            if len(r) != n:
                sys.exit(f"part {self.part}: table row with {len(r)} cells, not {n}: {r}")
        cols = []
        for i in range(n):
            lens = [len(plain(r[i])) for r in body]
            longest, mean = max(lens + [len(plain(head[i]))]), sum(lens) / len(lens)
            cols.append(None if longest <= 24 else max(mean, 8) ** 0.65)
        if all(w is None for w in cols):
            colspec = ", ".join("auto" for _ in cols)
        else:
            low = min(w for w in cols if w is not None)
            colspec = ", ".join("auto" if w is None else f"{w / low:.2f}fr" for w in cols)
        lines = [f"#tbl(({colspec},),"]
        cell = lambda c: "[" + block_start(self.inline(c)) + "]"
        lines.append("  (" + ", ".join(cell(c) for c in head) + ",),")
        for r in body:
            lines.append("  " + ", ".join(cell(c) for c in r) + ",")
        lines.append(")")
        return "\n".join(lines)

    def convert(self, md, part_title):
        out = []
        lines = md.split("\n")
        para, items, table = [], [], []  # items: [indent, marker, text]

        def flush():
            if para:
                out.append(block_start(self.inline(" ".join(para))) + "\n")
                para.clear()
            if items:
                stack = []
                for indent, marker, text in items:
                    while stack and stack[-1] >= indent:
                        stack.pop()
                    level = len(stack)
                    stack.append(indent)
                    mark = "-" if marker == "-" else marker
                    out.append("  " * level + mark + " " + block_start(self.inline(text)))
                out.append("")
                items.clear()
            if table:
                out.append(self.table(table) + "\n")
                table.clear()

        for line in lines:
            if not line.strip():
                flush()
                continue
            m = re.match(r"(#+) (.*)", line)
            if m:
                flush()
                level, title = len(m.group(1)), m.group(2)
                if level == 1:
                    out.append(f"= {esc(part_title)} <part-{self.part}>\n")
                else:
                    out.append("=" * level + " " + self.inline(title)
                               + f" <{self.order.pop(0)}>\n")
                continue
            if line.startswith("|"):
                if para or items:
                    flush()
                table.append(line)
                continue
            m = re.match(r"( *)(-|\d+\.) (.*)", line)
            # as in CommonMark, a number other than 1 starts no list of its
            # own: unless it follows an item of its list, it goes on the text
            if m and m.group(2) not in ("-", "1.") and not any(
                    i[0] == len(m.group(1)) and i[1] != "-" for i in items):
                m = None
                if para and not line.startswith(" "):
                    para.append(line.strip())
                    continue
            if m:
                if para or table:
                    flush()
                items.append([len(m.group(1)), m.group(2), m.group(3)])
                continue
            if items and line.startswith(" "):
                items[-1][2] += " " + line.strip()
                continue
            if items or table:
                flush()
            if line.startswith(("    ", "\t", ">", "```", "<")):
                sys.exit(f"part {self.part}: unhandled Markdown: {line}")
            para.append(line.strip())
        flush()
        return "\n".join(out)


HEADER = r"""// Generated by make_typ.py from ../prokimen_alleluia_feasts_sources.md (Part I),
// ../sunday_propers_sources.md (Part II) and ../prokimen_alleluia_music_sources.md
// (Part III). Do not edit: change the Markdown files,
// then run `python3 docs/liturgy_propers/make_typ.py` and
// `typst compile docs/liturgy_propers/liturgy_propers.typ`.

#set document(
  title: "Prokeimenon, alleluia, zadostoinik and koinonikon at the Liturgy",
  date: datetime(year: 2026, month: 12, day: 25),
)
#set page(
  paper: "a4",
  margin: (x: 2cm, top: 2.3cm, bottom: 2.2cm),
  header: context {
    let here-page = here().page()
    let parts = query(heading.where(level: 1))
    if here-page == 1 or parts.any(h => h.location().page() == here-page) { return }
    let before = parts.filter(h => h.location().page() < here-page)
    if before.len() == 0 { return }
    set text(size: 8pt, fill: luma(110))
    [Prokeimenon, alleluia, zadostoinik and koinonikon #h(1fr) #before.last().body]
  },
  footer: context align(center, text(size: 8.5pt, counter(page).display())),
)
// Libertinus Serif has Cyrillic and Greek; Ponomar Unicode supplies the
// Church Slavonic letters and marks (ꙋ, ҃, ⷭ҇) of the few quotes in that script.
#set text(font: ("Libertinus Serif", "Ponomar Unicode"), size: 10pt, lang: "en")
#set par(justify: false, leading: 0.58em, spacing: 0.85em)
#set list(indent: 0.4em, body-indent: 0.5em, spacing: 0.55em)
#set enum(indent: 0.2em, body-indent: 0.5em, spacing: 0.7em)
#show link: set text(fill: rgb("#1d4f91"))

#show heading: set block(above: 1.5em, below: 0.75em)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(0.8cm)
  block(below: 1.2em, text(size: 19pt, weight: "bold", it.body))
}
#show heading.where(level: 2): set text(size: 14pt)
#show heading.where(level: 3): set text(size: 12pt)
#show heading.where(level: 4): set text(size: 10.5pt, style: "italic")

// line breaks after / ? & = . _ - in paths and URLs
#let brk(s) = s.replace(regex("([/?&=._-])"), m => m.text + "\u{200B}")
#let code(s) = text(font: "DejaVu Sans Mono", size: 0.8em, brk(s))
#let url(u) = link(u, text(size: 0.92em, brk(u)))

#let tbl(columns, head, ..cells) = {
  set text(size: 8.6pt)
  set par(leading: 0.5em)
  block(width: 100%, above: 1em, below: 1.2em, table(
    columns: columns,
    inset: (x: 4pt, y: 4.2pt),
    align: left + top,
    stroke: (x, y) => (
      top: if y == 0 { 0.8pt } else if y == 1 { 0.6pt } else { 0.3pt + luma(175) },
      bottom: 0.8pt,
    ),
    fill: (x, y) => if y == 0 { luma(236) },
    table.header(..head.map(c => strong(c))),
    ..cells,
  ))
}

#align(center)[
  #v(2.2cm)
  #text(size: 24pt, weight: "bold")[Prokeimenon, Alleluia, \ Zadostoinik and Koinonikon]
  #v(0.5em)
  #text(size: 14pt)[at the Divine Liturgy]
  #v(1.6em)
  #text(size: 11.5pt)[The twelve great feasts and Pascha, \
    and the Sundays with proper texts: \
    the Russian service books compared with the Dutch books of Asten, \
    and where the prokeimena and alleluias are printed with music]
  #v(1.6em)
  #text(size: 10pt, fill: luma(80))[Compiled 23–25 December 2026]
]

#v(1.8cm)

#block(inset: (x: 1.2cm))[
  #set par(justify: true)
  *Part I* gives, for each of the twelve great feasts and Pascha, the prokeimenon
  and the alleluia of the Liturgy with their tones, the readings, the zadostoinik
  (sung instead of «Достойно есть») and the koinonikon, in Slavonic from the Russian
  books and in Dutch from the books of the Orthodox monastery in Asten, and where
  the books differ. It includes the earlier note on the Christmas services (the eve
  and the day) in full.

  *Part II* does the same for the Sundays before Lent, the Sundays of Lent, the
  Sundays from Pascha to Pentecost and the Sundays around the Nativity, with the
  case of the Sunday of the Fathers falling on 24 December and the pieces that
  the Synodal chant book of the Triodion (1899) sets for these Sundays.

  *Part III* lists, for the same days, every book and collection found that
  prints the prokeimenon or the alleluia with music: the Synodal chant books,
  the Moscow diocese's «Круг» (1915), Bakhmetev's Court Obikhod (1869),
  harmonized collections (most of them on azbyka.ru), and the Asten booklets.

  Parts I and II end with how the readings were checked, the local copies of the
  books (in this repository's git-ignored `references/` folder, and a local
  mirror of the Asten website) and the sources. Psalms are numbered as in the
  Septuagint and the Slavonic Psalter; Slavonic quotes are in civil script
  without accents; "tone" is the глас (Dutch: toon).
]

#pagebreak()
#outline(title: [Contents], depth: 3, indent: auto)
"""


def main():
    body = [HEADER]
    texts, labels = {}, {}
    for part, path, title in PARTS:
        md = path.read_text(encoding="utf-8")
        for pattern, repl in EDITS[part]:
            md, n = re.subn(pattern, lambda m: repl, md)
            if n == 0:
                sys.exit(f"part {part}: edit not applied: {pattern}")
        texts[part] = md
        # anchors as GitHub makes them: a repeated one gets -1, -2, ...
        labels[part] = {}
        for t in re.findall(r"^#{2,} (.*)$", md, flags=re.M):
            s, k = slug(t), 0
            while (s if k == 0 else f"{s}-{k}") in labels[part]:
                k += 1
            labels[part][s if k == 0 else f"{s}-{k}"] = f"p{part}-{len(labels[part]) + 1}"
    for part, path, title in PARTS:
        body.append(Converter(part, labels).convert(texts[part], title))
    OUT.write_text("\n".join(body), encoding="utf-8")
    print(f"wrote {OUT.relative_to(DOCS.parent)}")


if __name__ == "__main__":
    main()
