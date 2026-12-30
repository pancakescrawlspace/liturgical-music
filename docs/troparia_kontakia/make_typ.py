#!/usr/bin/env python3
"""Build troparia_kontakia.typ from docs/troparia_kontakia_texts.md.

    python3 docs/troparia_kontakia/make_typ.py      (from the repository root)
    typst compile docs/troparia_kontakia/troparia_kontakia.typ

The Markdown file stays the source: edit it, not the .typ, and run this
script again.

The front matter (intro, "How this list was made", "Where the books
differ") is set in one column. The four parts with the hymns are set in
two columns; there each list item "**Label**, tone N, ..., source: text"
becomes a hymn with one line per phrase (the source's «/» marks are kept at
the line ends), an item "**Label:** note" a rubric without text, the first
paragraph under a day ("Menaion, ... · Typikon ... · azbyka", or
"Octoechos · azbyka") its source
line, and other paragraphs notes.

Only the Markdown that file uses is handled: headings, paragraphs, lists,
one table, **bold**, `code` and [links](...). Anything else is an error, so
a new construct is noticed.
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
DOCS = HERE.parent
SRC = DOCS / "troparia_kontakia_texts.md"
OUT = HERE / "troparia_kontakia.typ"

HYMN_PARTS = (
    "Fixed feasts and the Sundays around them",
    "Lenten Triodion",
    "Pentecostarion",
    "Octoechos: the eight tones",
)

# The date goes to the title block; the link to the other note names its path.
EDITS = [
    (r"^Compiled 2026-12-27\. ", ""),
    (r"\[troparia_kontakia_sources\.md\]\(troparia_kontakia_sources\.md\)",
     "`docs/troparia_kontakia_sources.md`"),
]


def slug(title):
    """GitHub's anchor for a heading."""
    s = re.sub(r"[^\w\- ]", "", title.strip().lower())
    return s.replace(" ", "-")


def esc(text):
    """Plain text -> Typst markup. Besides the markup characters, a hyphen is
    escaped where Typst would read a shorthand (--, -?, minus before a digit)
    and a slash where it would start a comment (//)."""
    text = re.sub(r"[\\*_`$#<>@\[\]~=+]", r"\\\g<0>", text)
    text = re.sub(r"-(?=[-?\d])", r"\\-", text)
    return re.sub(r"/(?=/)", r"\\/", text)


def block_start(markup):
    """Markup that begins a paragraph or list item: a leading hyphen would
    start a list, a leading number with a dot an enumeration."""
    if markup.startswith("-"):
        return "\\" + markup
    return re.sub(r"^(\d+)\.", r"\1\\.", markup)


def tstr(s):
    """A Typst string literal."""
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def split0(s, sep):
    """Split s at sep where it is not inside (), [] or «»."""
    parts, depth, start, i = [], 0, 0, 0
    while i < len(s):
        c = s[i]
        if c in "([«":
            depth += 1
        elif c in ")]»":
            depth -= 1
        elif depth == 0 and s.startswith(sep, i):
            parts.append(s[start:i])
            i += len(sep)
            start = i
            continue
        i += 1
    parts.append(s[start:])
    return parts


class Converter:
    def __init__(self, anchors):
        self.anchors = anchors  # GitHub anchor -> Typst label

    def inline(self, s):
        """Markdown inline text -> Typst markup."""
        slots = []

        def slot(code):
            slots.append(code)
            return chr(0xE000 + len(slots) - 1)

        s = re.sub(r"`([^`]+)`", lambda m: slot("#code(" + tstr(m.group(1)) + ")"), s)

        def link(m):
            text, target = m.group(1), m.group(2)
            body = self.inline(text)
            if target.startswith("#"):
                if target[1:] not in self.anchors:
                    sys.exit(f"no heading for link {target}")
                return slot(f"#link(<{self.anchors[target[1:]]}>)[{body}]")
            if re.match(r"https?://", target):
                return slot(f"#link({tstr(target)})[{body}]")
            sys.exit(f"unknown link target {target}")

        s = re.sub(r"\[([^\]]+)\]\(([^)\s]+)\)", link, s)
        if re.search(r"https?://", s):
            sys.exit(f"bare URL: {s}")

        # Church Slavonic script (titlo and the like): the quote, or else the
        # word, wholly in Ponomar Unicode, not letter by letter
        cs = r"[\u0483-\u0489\u2DE0-\u2DFF\uA66F-\uA67F]"
        s = re.sub(rf"«[^«»]*{cs}[^«»]*»",
                   lambda m: slot('#text(font: "Ponomar Unicode")[' + esc(m.group(0)) + "]"), s)
        s = re.sub(rf"[^\s«»(),.:;]*{cs}[^\s«»(),.:;]*",
                   lambda m: slot('#text(font: "Ponomar Unicode")[' + esc(m.group(0)) + "]"), s)

        # page numbers and leaves stay on one line: "p. 456", "pp. 97–99",
        # "л. 228 об."
        s = re.sub(r"\b(?:pp?|л)\. \d+(?:–\d+)?(?: об\.)?",
                   lambda m: slot("#box[" + esc(m.group(0)) + "]"), s)

        s = re.sub(r"\*\*(?=\S)(.+?)(?<=\S)\*\*",
                   lambda m: "\uE800" + m.group(1) + "\uE801", s)
        if "*" in s:
            sys.exit(f"stray *: {s}")

        # escape the plain text in runs, not letter by letter: esc() looks
        # at the next character (// would start a comment)
        out = []
        for run in re.split(r"([\uE000-\uE801])", s):
            if len(run) == 1 and "\uE000" <= run < "\uE800":
                out.append("\x00" + slots[ord(run) - 0xE000] + "\x01")
            elif run == "\uE800":
                out.append("#strong[")
            elif run == "\uE801":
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
        head, body = cells[0], cells[2:]
        if not re.fullmatch(r"[\s|:-]+", rows[1]):
            sys.exit("table without a separator row")
        out = ["#tbl((1.45fr, 1.6fr, 0.55fr, 1fr, 0.95fr),",
               "  (" + ", ".join(f"[{self.inline(c)}]" for c in head) + ",),"]
        for r in body:
            if len(r) != len(head):
                sys.exit(f"table row with {len(r)} cells: {r}")
            out.append("  " + ", ".join(f"[{block_start(self.inline(c))}]" for c in r) + ",")
        out.append(")")
        return "\n".join(out)

    def hymn(self, item):
        """One list item of a day: a hymn, or a rubric without text."""
        m = re.match(r"\*\*(.+?)\*\*(.*)$", item)
        if not m:
            sys.exit(f"list item in a hymn part without a bold label: {item}")
        label, rest = m.group(1), m.group(2)
        if label.endswith(":"):  # "**Troparion:** of the resurrection, ..."
            return (f"#rubric[{self.inline(label[:-1])}][{self.inline(rest.strip())}]")
        if not rest.startswith(", "):
            sys.exit(f"hymn without a tone: {item}")
        meta, *text = split0(rest[2:], ": ")
        text = ": ".join(text)
        if not text:
            sys.exit(f"hymn without a text: {item}")
        src = None
        ms = re.search(r", ((?:Menaion p\.|Triodion, part|Pentecostarion, PDF|Тропарион p\.).*)$", meta)
        if ms:
            src, meta = ms.group(1), meta[:ms.start()]
        tone, *extra = split0(meta, ", ")
        if not tone.startswith("tone "):
            sys.exit(f"hymn whose first detail is not its tone: {item}")
        # phrases, with the source's marks
        bits = re.split(r"\s+(//?)\s+", text.strip())
        lines = []
        for i in range(0, len(bits), 2):
            phrase = bits[i]
            if "/" in phrase:
                sys.exit(f"a «/» not between spaces: {phrase}")
            mark = bits[i + 1] if i + 1 < len(bits) else None
            line = block_start(self.inline(phrase))
            if mark:
                line += "~#mk" if mark == "/" else "~#mkk"
            lines.append(line)
        extra_m = ", ".join(self.inline(e) for e in extra)
        return (f"#hymn([{self.inline(label)}], [{self.inline(tone)}], "
                f"{'[' + extra_m + ']' if extra else 'none'}, "
                f"{'[' + self.inline(src) + ']' if src else 'none'})[\n"
                + "\n\n".join(lines) + "\n]")

    def convert(self, md):
        lines = md.split("\n")
        out = []
        title = None
        part = None          # title of the current ## section
        in_hymns = False     # inside one of HYMN_PARTS
        day_started = False  # after a ### heading, before its first block
        pending_float = None # (heading line, intro paragraphs) of a hymn part
        i = 0

        def flush_float():
            nonlocal pending_float
            if pending_float:
                head, intro = pending_float
                out.append("#place(top, scope: \"parent\", float: true, clearance: 1.6em)[\n"
                           + head + "\n" + "".join(f"#partintro[{p}]\n" for p in intro) + "]")
                pending_float = None

        def paragraphs_end(j):
            while j < len(lines) and lines[j].strip() and not re.match(r"#|- |\|", lines[j]):
                j += 1
            return j

        while i < len(lines):
            line = lines[i]
            if not line.strip():
                i += 1
                continue
            m = re.match(r"(#+) (.+)$", line)
            if m:
                level, text = len(m.group(1)), m.group(2).strip()
                if level == 1:
                    if title:
                        sys.exit("a second title")
                    title = text
                    i += 1
                    continue
                flush_float()
                label = "h-" + slug(text)
                head = f"{'=' * (level - 1)} {self.inline(text)} <{label}>"
                if level == 2:
                    part = text
                    if text in HYMN_PARTS:
                        if not in_hymns:
                            out.append("#set page(columns: 2)")
                        else:
                            out.append("#pagebreak(weak: true)")
                        in_hymns = True
                        pending_float = (head, [])
                    else:
                        out.append(head)
                elif level == 3:
                    if not in_hymns:
                        sys.exit(f"a day heading outside the hymn parts: {text}")
                    out.append(head)
                    day_started = True
                else:
                    sys.exit(f"heading level {level}: {text}")
                i += 1
                continue
            if line.startswith("|"):
                j = i
                while j < len(lines) and lines[j].startswith("|"):
                    j += 1
                out.append(self.table(lines[i:j]))
                i = j
                continue
            if line.startswith("- "):
                # one item, with its indented continuation lines
                j = i + 1
                while j < len(lines) and lines[j].startswith("  ") and lines[j].strip():
                    j += 1
                item = " ".join(l.strip() for l in lines[i:j])[2:]
                if in_hymns and part in HYMN_PARTS:
                    flush_float()
                    out.append(self.hymn(item))
                else:
                    out.append("- " + block_start(self.inline(item)))
                day_started = False
                i = j
                continue
            if re.match(r"\s|\d+\. |>|```", line):
                sys.exit(f"unhandled Markdown: {line}")
            j = paragraphs_end(i)
            raw = " ".join(l.strip() for l in lines[i:j])
            para = block_start(self.inline(raw))
            i = j
            if pending_float:
                pending_float[1].append(para)
            elif in_hymns and part in HYMN_PARTS:
                if day_started and re.match(r"(Menaion|Typikon|Octoechos)\b", raw):
                    out.append(f"#srcline[{para}]")
                else:
                    out.append(f"#note[{para}]")
                day_started = False
            else:
                out.append(para)
        flush_float()
        return title, "\n\n".join(out)


PREAMBLE = r"""// Generated by make_typ.py from ../troparia_kontakia_texts.md. Do not edit:
// change the Markdown file, then run `python3 docs/troparia_kontakia/make_typ.py`
// and `typst compile docs/troparia_kontakia/troparia_kontakia.typ`.

#let ink = rgb("#a1241d")  // the red of the rubrics
#let grey = luma(105)

#set document(title: TITLE, date: datetime(year: 2026, month: 12, day: 27))
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 2.1cm, bottom: 2cm),
  columns: 1,
  header: context {
    let p = here().page()
    if p == 1 { return }
    // the part of the page's first lines: a part heading on this page
    // counts only if it stands at the top
    let parts = query(heading.where(level: 1)).filter(h => {
      let pos = h.location().position()
      pos.page < p or (pos.page == p and pos.y < 5cm)
    })
    set text(size: 8pt, fill: grey)
    [Troparia and kontakia #h(1fr) #if parts.len() > 0 { parts.last().body }]
  },
  footer: context align(center, text(size: 8.5pt, counter(page).display())),
)
// Libertinus Serif has Cyrillic; Ponomar Unicode sets the few words in
// Church Slavonic script (в҃, и҃).
#set text(font: ("Libertinus Serif", "Ponomar Unicode"), size: 10pt, lang: "en")
#set par(justify: false, leading: 0.55em, spacing: 0.8em)
#set list(indent: 0.4em, body-indent: 0.5em, spacing: 0.6em)
#set columns(gutter: 0.9cm)
#show link: set text(fill: rgb("#1d4f91"))

#show heading: set block(above: 1.4em, below: 0.7em)
#show heading.where(level: 1): set text(size: 15pt)
#show heading.where(level: 2): it => block(above: 1.25em, below: 0.45em,
  text(size: 11pt, weight: "bold", it.body))

// line breaks after / . _ - in paths
#let code(s) = text(font: "DejaVu Sans Mono", size: 0.8em,
  s.replace(regex("([/._-])"), m => m.text + "\u{200B}"))

#let tbl(columns, head, ..cells) = {
  set text(size: 8.6pt)
  set par(leading: 0.5em)
  block(width: 100%, above: 1em, below: 1.2em, table(
    columns: columns,
    inset: (x: 4pt, y: 4.5pt),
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

// the phrase marks of the source, at the end of each phrase line
#let mk = text(fill: luma(150), "/")
#let mkk = text(fill: luma(150), "//")

// A hymn: label and tone in red, then the details (model melody, samoglasen)
// and the page it was checked on; then the text, one phrase to a line.
#let hymn(label, tone, extra, src, body) = block(breakable: false, above: 0.95em, below: 0.95em, {
  // the page on the right, beside the label (lowered to its cap height)
  block(below: 0.4em, grid(columns: (1fr, auto), column-gutter: 0.6em, {
    text(fill: ink)[#strong(label), #tone]
    if extra != none [, #emph(extra)]
  }, if src != none { pad(top: 1.6pt, text(size: 7.6pt, fill: grey, src)) }))
  block(inset: (left: 0.7em), {
    set par(spacing: 0.3em, leading: 0.45em, hanging-indent: 1.1em)
    set text(size: 10.5pt, hyphenate: false, lang: "ru")
    body
  })
})
// A hymn named but not printed (the resurrection troparion of the tone).
#let rubric(label, note) = block(above: 0.95em, below: 0.95em,
  [#text(fill: ink, strong(label)): #note])
#let srcline(body) = block(sticky: true, above: 0.3em, below: 0.6em,
  text(size: 8pt, fill: grey, body))
#let note(body) = block(above: 0.8em, below: 0.8em, text(size: 9pt, body))
#let partintro(body) = block(above: 0.5em, below: 0em, text(size: 9.5pt, body))
"""

TITLE_BLOCK = r"""
#align(center)[
  #v(1.2cm)
  #text(size: 23pt, weight: "bold")[Troparia and Kontakia]
  #v(0.4em)
  #text(size: 13pt)[Texts and tones]
  #v(1.2em)
  #text(size: 11pt)[The great feasts and the Sundays around them, \
    the Lenten Triodion, the Pentecostarion \
    and the resurrection hymns of the eight tones]
  #v(1.2em)
  #text(size: 10pt, fill: grey)[Compiled 27 December 2026]
]
#v(1.2cm)
"""

CONTENTS = r"""
#v(0.6em)
#text(size: 12pt, weight: "bold")[Contents]
#v(0.2em)
#{
  set text(size: 9pt)
  show outline.entry.where(level: 1): it => { v(0.5em); strong(it) }
  columns(2, outline(title: none, depth: 2, indent: 1em))
}
#pagebreak()
"""


def main():
    md = SRC.read_text()
    for pat, rep in EDITS:
        md, n = re.subn(pat, rep, md, flags=re.M)
        if n == 0:
            sys.exit(f"edit not applied: {pat}")
    anchors = {slug(m.group(1)): "h-" + slug(m.group(1))
               for m in re.finditer(r"^#{2,3} (.+)$", md, re.M)}
    title, body = Converter(anchors).convert(md)
    # the intro (the paragraphs before the first ## heading) comes before the
    # contents
    first_h = body.find("\n= ")
    intro, rest = body[:first_h], body[first_h:]
    OUT.write_text(PREAMBLE.replace("TITLE", tstr(title)) + TITLE_BLOCK
                   + intro + "\n" + CONTENTS + rest + "\n")
    print(f"wrote {OUT}")


if __name__ == "__main__":
    main()
