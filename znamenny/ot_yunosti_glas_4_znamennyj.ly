\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/ot_yunosti_glas_4_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "От юности моея"
  subsubtitle = "глас 4"
  composer = \markup \right-column { "Знаменный распев" "степенна, антифон 1" }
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
PartPOneVoiceOne = \relative d' {
  \clef "treble" \once \omit Staff.TimeSignature \time 15/2 \key f \major \U d4
  ( \U e4 ) f1 \U e2 \U f4 ( \U e4 ) \U d4 ( \U e4 ) \U f2 \U e2 ( \U d2 ) \U f2
  ( \U e4 \U f4 \U g2 ) \U f2 \U e2 \U e2 | \break % 1
  \once \omit Staff.TimeSignature \time 13/2 \U f4 ( \U e4 ) \U d2 ( \U f2 \U e4
  ) \U e4 ( \U d2 ) ^\fermata \U d4 ( \U e4 ) f1 \U f4 ( \U e4 ) \U d4 ( \U e4 )
  \U f2 \U e2 ( \U d2 ) | \break % 2
  \U c2 \U c2 \U d2 ( \U c8 [ \U b8 ) \U c8 ( ] \U d4 \U e2 d1 \U c8 \U d4 e1 )
  \U d2 d1 \bar "|." \break % 3
  \once \omit Staff.TimeSignature \time 47/8 \U d4 ( \U c8 ) \U d4 ( \U e4 ) f1
  \U e2 \U e2 \U e2 \U f4 ( \U e4 ) \U d2 ( \U f2 \U e4 ) \U e4 ( \U d2 ) | \break % 4
  \once \omit Staff.TimeSignature \time 6/1 \U d2 \U e4 ( \U f4 ) \U g2 \U f2 \U
  f2 \U f4 ( \U e4 ) \U d4 ( \U e4 ) \U f2 \U e2 ( \U d2 ) ^\fermata \U d2 \U d2
  | \break % 5
  \once \omit Staff.TimeSignature \time 27/4 \U d4 ( \U c8 ) \U d4 ( \U e4 \U d4
  \U c8 ) d1 \U e4 ( \U f4 g1 ) \U a2 ( \U g4 \U f4 ) \U g2 ( \U f2 ) \U e2 \U d2
  | \break % 6
  \once \omit Staff.TimeSignature \time 6/1 \U c2 \U d2 \U c8 [ \U b8 \U c8 ] \U
  d4 \U e2 d1 \U c8 \U d4 e1 \U d2 d1 \bar "|." \break % 7
  \once \omit Staff.TimeSignature \time 19/4 \U d4 ^\markup "Слава:" \U d4 \U e4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U e4 \U d4 e1 d1 \bar "|." \break % 8
  \once \omit Staff.TimeSignature \time 13/2 \U d4 ( \U e4 ) f1 ( \U e4 \U f4 \U
  e2 ) \U d2 ( \U f2 \U e4 ) \U e4 ( \U d2 ) \U f2 ( \U e4 \U f4 \U g2 ) \U f2 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 27/4 \U e2 \U e2 \U f4 ( \U e4 ) \U d2 (
  \U f2 \U e4 ) \U e4 ( \U d2 ) ^\fermata \U d2 \U d2 \U d4 ( \U c8 ) \U d4 ( \U
  e4 \U d4 \U c8 ) d1 | \break % 10
  \once \omit Staff.TimeSignature \time 13/2 \U d2 \U e4 ( \U f4 ) \U g4 ( \U f4
  \U e4 \U f4 ) \U g2 f1 \U e2 \U f4 ( \U e4 \U d4 \U e4 ) \U f2 \U e2 ( \U d2 )
  | \break % 11
  \once \omit Staff.TimeSignature \time 25/4 \U f2 ( \U e4 \U f4 \U g2 ) \U f2
  \U e2 \U d2 \U e2 ( \U f2 ) \U e2. ( \U d4 ) \U c2 \U d2 \U c8 ( [ \U b8 ) ] | \break % 12
  \once \omit Staff.TimeSignature \time 19/4 \U c8 ( \U d4 \U e2 d1 \U c8 \U d4
  e1 \U d2 ) d1 \bar "|." \break % 13
  \U d4 ^\markup "И ныне:" \U d4 \U d4 \U e4 \U f4 \U f4 \U f4 \U f4 \U f4 \U e4
  \U d4 \U e2 \U e2 d1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "От" __ \skip1 "ю" -- "но" -- "сти" __ \skip1 "мо" __ \skip1 "е" -- "я" __
  \skip1 "мно" __ \skip1 \skip1 \skip1 "зи" "бо" -- "рют" "мя" __ \skip1 "стра"
  __ \skip1 \skip1 "сти:" __ \skip1 "но" __ \skip1 "Сам" "мя" __ \skip1 "за" __
  \skip1 "сту" -- "пи," __ \skip1 "и" "спа" -- "си" __ \skip1 \skip1 "Спа" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "се" "мой." "Не" __ \skip1 "на" __
  \skip1 "ви" -- "дя" -- "щи" -- "и" "Си" __ \skip1 "о" __ \skip1 \skip1 "на,"
  __ \skip1 "по" -- "сра" __ \skip1 "ми" -- "те" -- "ся" "от" __ \skip1 "Го" __
  \skip1 "спо" -- "да:" __ \skip1 "я" -- "ко" "тра" __ \skip1 "ва" __ \skip1
  \skip1 \skip1 "бо" "о" __ \skip1 \skip1 "гнем" __ \skip1 \skip1 "бу" __ \skip1
  "де" -- "те" "и" -- "зсо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "хше." "Сла" -- "ва" "О" -- "тцу," "и" "Сы" -- "ну," "и"
  "Свя" -- "то" -- "му" "Ду" -- "ху." "Свя" __ \skip1 "тым" __ \skip1 \skip1
  \skip1 "Ду" __ \skip1 \skip1 "хом" __ \skip1 "вся" __ \skip1 \skip1 \skip1
  "ка" "ду" -- "ша" "жи" __ \skip1 "ви" __ \skip1 \skip1 "тся," __ \skip1 "и"
  "чи" -- "сто" __ \skip1 "то" __ \skip1 \skip1 \skip1 "ю" "во" -- "звы" __
  \skip1 "ша" __ \skip1 \skip1 \skip1 "ет" -- "ся," "све" -- "тле" __ \skip1
  \skip1 \skip1 "е" -- "тся" __ \skip1 "тро" __ \skip1 \skip1 \skip1 "иче" --
  "ским" "е" -- "ди" __ \skip1 "нством" __ \skip1 "свя" -- "ще" -- "нно" __
  \skip1 "та" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "йне." "И"
  "ны" -- "не," "и" "при" -- "сно," "и" "во" "ве" -- "ки" "ве" -- "ков." "А" --
  "минь."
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

