\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/vsyakoe_dyhanie_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Всякое дыхание"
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
PartPOneVoiceOne = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 3/1 \key c \major \U f4
  ^\markup "Глас 1:" \U f4 \U f4 \U g4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U f4 )
  \U g2 | \break % 1
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U a4 \U a4 \U g4 \U g8 [ \U f8
  ] \U e4 \U f4 \U e4 d1 c1 \bar "|." \break % 2
  \U d2 ^\markup "Глас 2:" \U d4 \U e4 \U f4 \U g2 \U g4 \U g4 \U g4 \U g4 ( \U
  f4 \U e4 \U f4 ) \U g2 | \break % 3
  \once \omit Staff.TimeSignature \time 5/1 f1 ( \U e2 \U f4 \U e4 ) \U d2 ( e1
  \U d2 ) d1 \bar "|." \break % 4
  \once \omit Staff.TimeSignature \time 9/2 \U g4 ^\markup "Глас 3:" \U g4 \U g4
  \U f4 a1 \U g4 ( \U f4 ) \U e2 \U g2 \U g2 \U g4 ( \U f4 ) | \break % 5
  \once \omit Staff.TimeSignature \time 5/1 \U g2 ( \U a4 \U g4 \U f2 g1 ) \U f4
  ( \U e4 \U f2 \U e2 ) e1 \bar "|." \break % 6
  \once \omit Staff.TimeSignature \time 13/2 \U g2. ^\markup "Глас 4:" \U g4 \U
  f4 \U g4 \U a4 \U a4 \U a4 \U a4 \U g4 \U f4 \U g4 ( \U a2. \U g4 \U f4 \U g2
  ) \U f2 f1 \bar "|." \break % 7
  \once \omit Staff.TimeSignature \time 8/1 \U g4 ^\markup "Глас 5:" \U g4 \U f4
  \U e4 \U f2. \U g4 \U g4 \U g4 \U g4 \U f4 e1 ( \U e4 \U f4 g1 ) \U f4 ( \U e4
  \U f2 \U e2 ) e1 \bar "|." \break % 8
  \once \omit Staff.TimeSignature \time 11/2 \U d4 ^\markup "Глас 6:" \U d4 \U d4
  \U e4 f1 \U e2 d1 \U d2 \U d4 ( \U c4 ) \U d4 ( \U e4 ) \U f2 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 17/4 \U e2. \U d4 \U f4 \U e4 \U d4 ( e1
  \U d2 ) d1 \bar "|." \break % 10
  \once \omit Staff.TimeSignature \time 6/1 \U c4 ^\markup "Глас 7:" \U c4 \U c4
  \U d4 \U e4 \U d4 \U e4 \U f4 \U g2. \U f4 \U e2 ( \U f2. \U e4 ) \U d2 e1
  \bar "|." \break % 11
  \once \omit Staff.TimeSignature \time 13/2 \U f2 ^\markup "Глас 8:" \U f2 \U f2
  \U f2 \U g2 \U g2 \U g4 ( \U f4 ) \U e2 \U f2 ( \U g4 \U f4 \U g2 \U f2 ) \U f4
  ( \U e4 ) | \break % 12
  \once \omit Staff.TimeSignature \time 7/1 \U f4 \U g4 \U f4 \U e4 \U d2. \U c4
  \U d4 \U e4 \U f4 \U g4 \U f2. \U d4 \U e4 \U f4 e1 \U d2 d1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Вся" -- "ко" -- "е" "ды" -- "ха" -- "ни" -- "е" "да" "хва" __ \skip1 "лит"
  "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "спо" -- "да."
  "Вся" -- "ко" -- "е" "ды" -- "ха" -- "ни" -- "е" "да" "хва" __ \skip1 \skip1
  \skip1 "лит" "Го" __ \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 "да." "Вся"
  -- "ко" -- "е" "ды" -- "ха" -- "ни" __ \skip1 "е" "да" "хва" -- "лит" __
  \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 \skip1 "да."
  "Вся" -- "ко" -- "е" "ды" -- "ха" -- "ни" -- "е" "да" "хва" -- "лит" "Го" __
  \skip1 \skip1 \skip1 \skip1 "спо" -- "да." "Вся" -- "ко" -- "е" "ды" -- "ха"
  -- "ни" -- "е" "да" "хва" -- "лит" "Го" __ \skip1 \skip1 \skip1 "спо" __
  \skip1 \skip1 \skip1 "да." "Вся" -- "ко" -- "е" "ды" -- "ха" -- "ни" -- "е"
  "да" "хва" __ \skip1 "лит" __ \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 "спо"
  __ \skip1 \skip1 "да." "Вся" -- "ко" -- "е" "ды" -- "ха" -- "ни" -- "е" "да"
  "хва" -- "лит" "Го" __ \skip1 \skip1 "спо" -- "да." "Вся" -- "ко" -- "е" "ды"
  -- "ха" -- "ни" -- "е" __ \skip1 "да" "хва" __ \skip1 \skip1 \skip1 \skip1
  "лит" __ \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "спо" -- "да."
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

