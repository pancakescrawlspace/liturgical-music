\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/ekteniya_sugubaya_kievskaya_1909.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ектения сугубая"
  composer = \markup \right-column { "Киевский распев" "Обиход нотного пения, 1909" }
  "id: software" = "MuseScore Studio 4.7.6"
  "id: encoding-date" = "2026-11-02"
}
\layout {
  \context {
    \Staff
    printKeyCancellation = ##f
  }
  \context {
    \Score
    autoBeaming = ##f
  }
}
PartPOneVoiceOne = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 11/4 \key f \major \U f2
  \U f4 \U f4 \U e4 \U g2 f1 \bar "||" \break % 1
  \once \omit Staff.TimeSignature \time 15/4 \U f2 \U g4 \U a4 \U g4 \U a4 \D
  bes4 \U a2 \U g2 f1 \bar "||" \break % 2
  \once \omit Staff.TimeSignature \time 29/4 \U f4 \U f4 \U f4 \U g4 \U a4 \U a4
  \U a4 \U g4 \U f4 \U g4 \U a2 \U a2 \D bes2 \D bes4 \U a4 \U g4 \U a4 \D bes4
  \U a2 \U g2 f1 \bar "||" \break % 3
  \once \omit Staff.TimeSignature \time 5/1 \U f2 \U g4 \U a4 \U g2 \U a4 \D bes4
  a1 g1 f1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Гос" -- "по" -- "ди" "по" -- "ми" -- "луй." "Гос" -- "по" -- "ди" "по" __
  \skip1 \skip1 "ми" __ \skip1 "луй." "Гос" -- "по" -- "ди" "по" -- "ми" --
  "луй," "гос" -- "по" -- "ди" "по" -- "ми" -- "луй," "гос" -- "по" -- "ди" "по"
  __ \skip1 \skip1 "ми" __ \skip1 "луй." "А" __ \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "минь." __ \skip1
}


% The score definition
\score {
  <<
    \new Staff = "P1" <<
      \set Staff.instrumentName = "Voice"
      \context Staff <<
        \override Staff.BarLine.allow-span-bar = ##f
        \mergeDifferentlyDottedOn
        \mergeDifferentlyHeadedOn
        \context Voice = "PartPOneVoiceOne" {
          \PartPOneVoiceOne
        }
        \new Lyrics \lyricsto "PartPOneVoiceOne" {
          \PartPOneVoiceOneLyricsOne
        }
      >>
    >>
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}

