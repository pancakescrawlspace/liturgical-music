\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/bog_gospod_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Бог Господь"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 11/2 \key c \major \U a2
  ( ^\markup "Глас 1:" \D bes4 \D c4 ) \U a2 \D bes4 ( \U a4 \U g2 ) \U f4 ( \U
  a4 ) \U a4 ( \U g4 ) \U g8 ( [ \U f8 ] \U e4 \U f4 \U e4 ) \U f4 ( \U g4 \U a4
  \U g4 ) | \break % 1
  \once \omit Staff.TimeSignature \time 6/1 a1 \U a2 \U a4 ( \U g4 ) \U f4 ( \U
  g4 ) \U a2 ( \D bes4 \U a4 ) \U g2 \U a2 ( \U g4 \U a4 \U g2 ) ^\fermata \U a2
  | \break % 2
  \once \omit Staff.TimeSignature \time 5/1 \U g4 ( \U f4 \U g2 ) \U f4 ( \U a4
  ) \U a4 ( \U g4 ) \U g8 ( [ \U f8 ] \U e4 \U f4 \U e4 d1 ) c1 \bar "|." \break % 3
  \U f4 ( ^\markup "Глас 2:" \U e4 \U d2 ) \U e4 ( \U f4 ) g1 \U g4 \U g4 \U g4
  ( \U f4 ) \U e4 ( \U f4 ) \U g2. ( \U f4 ) | \break % 4
  \once \omit Staff.TimeSignature \time 29/4 \U e4 ( \U f4 ) \U g2 \U g2 f1 \U f4
  \U f4 \U f4 \U f4 \U f4 \U e4 \U f4 ( \U e4 \U d4 e1 \U d2 ) d1 \bar "|." \break % 5
  \once \omit Staff.TimeSignature \time 9/1 \U g2 ^\markup "Глас 3:" \U f2 a1 (
  \U g4 \U f4 \U e2 ) \U g2 \U g4 ( \U f4 ) \U g2 ( \U a4 \U g4 \U f2 g1 ) \U f4
  ( \U e4 \U f2 \U e2 ) e1 | \break % 6
  \once \omit Staff.TimeSignature \time 23/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g2
  a1 ( \U g4 \U f4 \U e2 ) \U g2 \U g2 \U g4 ( \U f4 ) \U g2 | \break % 7
  \once \omit Staff.TimeSignature \time 9/2 \U a4 ( \U g4 \U f2 g1 \U f4 \U e4
  \U f2 \U e2 ) e1 \bar "|." \break % 8
  \once \omit Staff.TimeSignature \time 15/2 \U g2 ( ^\markup "Глас 4:" \U a2 )
  \U a2 \U g2 ( \U f4 \U e4 ) \U f4 \U g4 \U a2 \U g2 \U a2. ( \U g4 ) \U f4 (
  \U g4 ) \U a2 \U g4 ( \U f4 ) \U g2 ( \U a2 ) | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 6/1 \U f4 ( \U g4 ) a1 \U a4 \U a4 \U g4
  \U f4 \U g4 ( \U a2. \U g4 \U f4 \U g2 \U f2 ) f1 \bar "|." \break % 10
  \once \omit Staff.TimeSignature \time 33/4 \U g2 ^\markup "Глас 5:" \U e2 f1
  \U g4 \U g4 e1 ( \U e4 \U f4 g1 ) \U f4 ( \U e4 \U f2 \U e4 ) e1 \U f4 \U e4
  \U f4 \U g4 | \break % 11
  \once \omit Staff.TimeSignature \time 15/2 \U f4 \U e2 f1 \U g4 \U g4 \U f4 e1
  \U e4 \U f4 g1 \U f4 \U e4 \U f2 \U e2 e1 \bar "|." \break % 12
  \once \omit Staff.TimeSignature \time 37/4 \U d2. ^\markup "Глас 6:" \U e4 f1
  ( e1 ) \U d4 ( \U c4 ) \U d4 ( \U e4 ) \U f2 ( \U e2. \U d4 \U f4 \U e4 ) \U d4
  ( e1 \U d2 ) d1 \U d4 \U d4 | \break % 13
  \once \omit Staff.TimeSignature \time 39/4 \U d4 \U e2 \U d4 \U e2 f1 e1 \U d2
  \U d4 ( \U c4 ) \U d4 ( \U e4 ) \U f2 \U e2. \U d4 \U f4 \U e4 \U d4 e1 \U d2
  d1 \bar "|." \break % 14
  \once \omit Staff.TimeSignature \time 9/1 \U e2. ^\markup "Глас 7:" \U f4 g1
  \U g2 \U f2 e1 \U f4 ( \U e4 ) d1 \U e2 \U e2 \U d2 \U c2 ( \U d2 e1 ) | \break % 15
  \once \omit Staff.TimeSignature \time 15/2 \U d2 \U e2 ( \U f2 ) g1 \U g2 \U g2
  \U f2 e1 ( \U f2. \U e4 \U d2 ) e1 \bar "|." \break % 16
  \once \omit Staff.TimeSignature \time 17/2 \U g2. ^\markup "Глас 8:" \U e4 \U
  f2 ( \U g4 \U f4 g1 ) \U f2 \U f4 ( \U e4 ) \U d2. \U c4 \U d4 \U e4 \U f4 \U
  g4 \U f2. \U d4 \U e4 ( \U f4 e1 ) | \break % 17
  \once \omit Staff.TimeSignature \time 23/4 \U d4 ( \U e4 \U f4 \U g4 )
  ^\fermata \U f4 \U e4 \U f4 \U g4 \U g4 \U g2 \U f2 ( \U g4 \U f4 g1 ) \U f2
  \U f2 | \break % 18
  \once \omit Staff.TimeSignature \time 13/2 \U f4 ( \U e4 ) \U d2. \U c4 \U d4
  \U e4 \U f4 \U g4 \U f2. \U d4 \U e4 \U f4 e1 \U d2 d1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бог" __ \skip1 \skip1 "Го" -- "сподь," __ \skip1 \skip1 "и" __ \skip1 "я" __
  \skip1 "ви" __ \skip1 \skip1 \skip1 \skip1 "ся" __ \skip1 \skip1 \skip1 "нам,"
  "бла" -- "го" __ \skip1 "сло" __ \skip1 "вен" __ \skip1 \skip1 "гря" -- "дый"
  __ \skip1 \skip1 \skip1 "во" "и" __ \skip1 \skip1 "мя" __ \skip1 "Го" __
  \skip1 "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1 "дне." "Бог" __ \skip1
  \skip1 "Го" __ \skip1 "сподь," "и" "я" -- "ви" __ \skip1 "ся" __ \skip1 "нам"
  __ \skip1 "бла" __ \skip1 "го" -- "сло" -- "вен" "гря" -- "дый" "во" "и" --
  "мя" "Го" -- "спо" __ \skip1 \skip1 \skip1 \skip1 "дне." "Бог" "Го" --
  "сподь," __ \skip1 \skip1 \skip1 "и" "я" __ \skip1 "ви" __ \skip1 \skip1
  \skip1 \skip1 "ся" __ \skip1 \skip1 \skip1 "нам," "бла" -- "го" -- "сло" --
  "вен" "гря" -- "дый" "во" __ \skip1 \skip1 \skip1 "и" -- "мя" "Го" __ \skip1
  "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "дне." "Бог"
  __ \skip1 "Го" -- "сподь," __ \skip1 \skip1 "и" "я" -- "ви" -- "ся" "нам," __
  \skip1 "бла" __ \skip1 "го" -- "сло" __ \skip1 "вен" __ \skip1 "гря" __ \skip1
  "дый" "во" "и" -- "мя" "Го" -- "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1
  "дне." "Бог" "Го" -- "сподь," "и" "я" -- "ви" __ \skip1 \skip1 \skip1 "ся" __
  \skip1 \skip1 \skip1 "нам," "бла" -- "го" -- "сло" -- "вен" "гря" -- "дый"
  "во" "и" -- "мя" "Го" -- "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "дне." "Бог" "Го" -- "сподь," __ \skip1 "и" __ \skip1 "я" __ \skip1
  "ви" __ \skip1 \skip1 \skip1 \skip1 "ся" __ \skip1 \skip1 "нам," "бла" -- "го"
  -- "сло" -- "вен" "гря" -- "дый" "во" __ \skip1 "и" -- "мя" __ \skip1 "Го" __
  \skip1 "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "дне." "Бог"
  "Го" -- "сподь," "и" "я" -- "ви" -- "ся" __ \skip1 "нам," "бла" -- "го" --
  "сло" -- "вен" __ \skip1 \skip1 "гря" -- "дый" __ \skip1 "во" "и" -- "мя" "Го"
  -- "спо" __ \skip1 \skip1 \skip1 "дне." "Бог" "Го" -- "сподь," __ \skip1
  \skip1 \skip1 "и" "я" __ \skip1 "ви" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "ся" __ \skip1 \skip1 "нам," __ \skip1 \skip1 \skip1 "бла" --
  "го" -- "сло" -- "вен" "гря" -- "дый" "во" __ \skip1 \skip1 \skip1 "и" -- "мя"
  "Го" __ \skip1 "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 "дне."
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

