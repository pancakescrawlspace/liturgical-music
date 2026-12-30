\version "2.26.0"
% bogoroditse_dievo_arkhangelsky_koor.ly with the lyrics in a serif font: Times New Roman (a macOS system
% font, with Cyrillic). ", Regular" is needed: Pango would otherwise read
% "Roman" as a style and look for a family "Times New", falling back to Verdana.
% Everything else (music, titles, line breaks) comes from bogoroditse_dievo_arkhangelsky_koor.ly, so this
% file follows it when it is rebuilt. The override must come before the
% \include: the score's \layout copies the default layout when parsed.
\layout {
  \context {
    \Lyrics
    \override LyricText.font-name = "Times New Roman, Regular"
  }
}
\include "bogoroditse_dievo_arkhangelsky_koor.ly"
