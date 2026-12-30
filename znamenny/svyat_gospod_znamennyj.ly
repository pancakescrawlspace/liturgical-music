\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/svyat_gospod_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Свят Господь Бог наш"
  subsubtitle = "на 8 гласов"
  composer = "Знаменный распев"
  "id: software" = "MuseScore Studio 4.7.5"
  "id: encoding-date" = "2026-10-28"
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
PartPOneVoiceOne = \relative a' {
  \clef "treble" \once \omit Staff.TimeSignature \time 5/1 \key c \major \U a2
  ^\markup "Глас 1:" \U g4 ( \U f4 ) \U g4 ( \U a4 \U a4 \U g4 ) \U g8 ( [ \U f8
  ] \U e4 \U f4 \U e4 d1 ) c1 \bar "|." \break % 1
  \once \omit Staff.TimeSignature \time 15/2 \U d2 ^\markup "Глас 2:" \U e4 ( \U
  f4 ) \U g4 ( \U f4 \U e4 \U f4 \U g2 ) f1 ( \U e2 \U f4 \U e4 \U d2 e1 \U d2 )
  d1 \bar "|." \break % 2
  \once \omit Staff.TimeSignature \time 8/1 \U g2 ^\markup "Глас 3:" \U f2 a1 (
  \U g4 \U f4 \U e2 ) \U g2 ( \U a4 \U g4 \U f2 g1 \U f4 \U e4 \U f2 \U e2 ) e1
  \bar "|." \break % 3
  \once \omit Staff.TimeSignature \time 11/2 \U g2 ( ^\markup "Глас 4:" \U f2 )
  \U g4 ( \U a4 ) \D bes4 ( \U a4 ) \U g4 ( \U a2. \U g4 \U f4 \U g2 \U f2 ) f1
  \bar "|." \break % 4
  \once \omit Staff.TimeSignature \time 15/2 \U g2. ^\markup "Глас 5:" \U e4 f1
  ( \U g2 ) e1 ( \U e4 \U f4 g1 \U f4 \U e4 \U f2 \U e2 ) e1 \bar "|." \break % 5
  \once \omit Staff.TimeSignature \time 35/4 \U d2. ^\markup "Глас 6:" \U e4 f1
  ( e1 \U d4 \U c4 \U d4 \U e4 ) \U f2 ( \U e2. \U d4 \U f4 \U e4 \U d4 e1 \U d2
  ) d1 \bar "|." \break % 6
  \once \omit Staff.TimeSignature \time 5/1 \U e2. ^\markup "Глас 7:" \U f4 \U g2.
  ( \U f4 ) \U e2 ( \U f2. \U e4 \U d2 ) e1 \bar "|." \break % 7
  \once \omit Staff.TimeSignature \time 19/2 \U d2. ^\markup "Глас 8:" \U e4 \U
  f2 ( \U g4 \U f4 \U g2 \U f2. \U e4 ) \U d2. \U c4 \U d4 \U e4 \U f4 \U g4 \U
  f2. \U d4 \U e4 \U f4 e1 \U d2 d1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Свят" "Го" __ \skip1 "сподь" __ \skip1 \skip1 \skip1 "Бог" __ \skip1 \skip1
  \skip1 \skip1 \skip1 "наш." "Свят" "Го" __ \skip1 "сподь" __ \skip1 \skip1
  \skip1 \skip1 "Бог" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "наш." "Свят"
  "Го" -- "сподь" __ \skip1 \skip1 \skip1 "Бог" __ \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 "наш." "Свят" __ \skip1 "Го" __ \skip1 "сподь" __
  \skip1 "Бог" __ \skip1 \skip1 \skip1 \skip1 \skip1 "наш." "Свят" "Го" --
  "сподь" __ \skip1 "Бог" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  "наш." "Свят" "Го" -- "сподь" __ \skip1 \skip1 \skip1 \skip1 \skip1 "Бог" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "наш." "Свят" "Го" -- "сподь"
  __ \skip1 "Бог" __ \skip1 \skip1 \skip1 "наш." "Свят" "Го" -- "сподь" __
  \skip1 \skip1 \skip1 \skip1 \skip1 "Бог" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "наш."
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

