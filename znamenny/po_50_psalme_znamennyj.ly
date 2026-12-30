\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/po_50_psalme_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "По 50-м псалме"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 17/4 \key f \major \U f4
  \U f4 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U a4 \U a4 \U g4 ( \U f4 ) g1
  \bar "||" \break % 1
  \once \omit Staff.TimeSignature \time 23/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4
  \U f4 g1 \U f4 \U g4 \U a4 \D bes4 ( \U a4 ) \U g4 \U f2 g1 | \break % 2
  \once \omit Staff.TimeSignature \time 31/4 bes1 \U a2 \U g2 \U g4 ( \U f4 ) \U
  g4 ( \U a4 ) \D bes2 \U a2. ( \U g4 ) \D bes4 ( \U a4 \U g4 a1 \U g2 ) g1 \bar
  "||" \break % 3
  \once \omit Staff.TimeSignature \time 9/2 \U f2 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U f4 \U a4 \U a4 \U a4 \U g4 \U f4 g1 \bar "||" \break % 4
  \once \omit Staff.TimeSignature \time 6/1 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U f4 \U f4 g1 \U f4 \U g4 \U a4 \D bes4 ( \U a4 ) \U g4 \U f2 g1 | \break % 5
  \once \omit Staff.TimeSignature \time 31/4 bes1 \U a2 \U g2 \U g4 ( \U f4 ) \U
  g4 ( \U a4 ) \D bes2 \U a2. ( \U g4 ) \D bes4 ( \U a4 \U g4 a1 \U g2 ) g1 \bar
  "||" \break % 6
  \once \omit Staff.TimeSignature \time 5/1 \U f2 \U g2 \U g2 \U g2 \U f2. ( \U
  d4 \U e4 \U f4 \U g2 ) \U f4 ( \U e4 \U d2 ) | \break % 7
  \once \omit Staff.TimeSignature \time 6/1 \U f4 ( \U e4 ) \U f4 ( \U g4 ) \U a2
  \D bes4 ( \U a4 ) \U g4 ( \U a4 \D bes2 ) \U g2 \U g2 ( \U f4 ) \U f4 ( \U g4
  \U a4 ) g1 | \break % 8
  \once \omit Staff.TimeSignature \time 11/2 \U f4 ( \U e4 ) \U f4 ( \U g4 ) \U
  a4 ( \U g4 \U a2 ) \U g2 ( \D bes2 ) \U a2 ( \U g2 ) \D bes4 ( \U a4 ) \D bes4
  ( \D c4 \D bes4 \U a4 ) | \break % 9

  \barNumberCheck #10
  \U g2 ( \D bes2 ) \U a2 ( \U g2 ) \U f4 ( \U g4 ) \U a2 \U g2 \U g2 \U g4 ( \U
  e4 ) \U f4 ( \U g4 ) \U f4 ( \U e4 ) | \break % 10
  \once \omit Staff.TimeSignature \time 3/1 \U d4 ( \U e4 \U f4 \U g4 ) \U f2 (
  \U e4 \U f4 ) g1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Сла" -- "ва" "О" -- "тцу" "и" "Сы" -- "ну," "и" "Свя" -- "то" -- "му" "Ду" __
  \skip1 "ху:" "Мо" -- "ли" -- "тва" -- "ми" "а" -- "по" -- "сто" -- "лов," "Ми"
  -- "ло" -- "сти" -- "ве," __ \skip1 "о" -- "чи" -- "сти" "мно" -- "же" --
  "ства" "со" __ \skip1 "гре" __ \skip1 "ше" -- "ний" __ \skip1 "на" __ \skip1
  \skip1 \skip1 \skip1 "ших." "И" "ны" -- "не," "и" "при" -- "сно," "и" "во"
  "ве" -- "ки" "ве" -- "ков," "а" -- "минь:" "Мо" -- "ли" -- "тва" -- "ми" "Бо"
  -- "го" -- "ро" -- "ди" -- "цы," "Ми" -- "ло" -- "сти" -- "ве," __ \skip1 "о"
  -- "чи" -- "сти" "мно" -- "же" -- "ства" "со" __ \skip1 "гре" __ \skip1 "ше"
  -- "ний" __ \skip1 "на" __ \skip1 \skip1 \skip1 \skip1 "ших." "По" -- "ми" --
  "луй" "мя" "Бо" __ \skip1 \skip1 \skip1 \skip1 "же," __ \skip1 \skip1 "по" __
  \skip1 "ве" __ \skip1 "ли" -- "цей" __ \skip1 "ми" __ \skip1 \skip1 "ло" --
  "сти" __ \skip1 "Тво" __ \skip1 \skip1 "ей" "и" __ \skip1 "по" __ \skip1 "мно"
  __ \skip1 \skip1 "же" __ \skip1 "ству" __ \skip1 "ще" __ \skip1 "дрот" __
  \skip1 \skip1 \skip1 "Тво" __ \skip1 "их" __ \skip1 "о" __ \skip1 "чи" --
  "сти" "бе" -- "зза" __ \skip1 "ко" __ \skip1 "ни" __ \skip1 "е" __ \skip1
  \skip1 \skip1 "мо" __ \skip1 \skip1 "е."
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

