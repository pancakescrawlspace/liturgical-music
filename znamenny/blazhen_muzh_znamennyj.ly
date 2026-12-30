\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/blazhen_muzh_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Блажен муж"
  subsubtitle = "псалом 1"
  composer = \markup \right-column { "Знаменный распев" "из рукописи Кирилло-Белозерского монастыря (632/889)" }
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
  \clef "treble" \once \omit Staff.TimeSignature \time 33/8 \key f \major \U f4
  \U g4 ( \U a8 \D bes4 ) \U a4 ( \U g4 ) \U f4 \U g4 \U a4 \U a4 \U a4 \U a4 \U
  a4 \U g2 ( \U a2 ) | \break % 1
  \once \omit Staff.TimeSignature \time 3/1 \U g8 ( [ \U f8 ) \U g8 ( \U a8 ) ]
  \D bes4 ( \U a2 \D bes4 \U a4 ) \U a4 ( \U g4 \U f8 [ \U a8 ] \U g2 ) \bar
  "||" \break % 2
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 3
  \U f4 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U g4 \U a4 \U a4 \U a4
  | \break % 4
  \once \omit Staff.TimeSignature \time 4/1 \U g2 ( \U a2 ) \U g4 \U a4 \D bes4
  ( \U a2 \D bes4 \U a4 ) \U a4 ( \U g4 \U f8 [ \U a8 ] \U g2 ) \bar "||" \break % 5
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 6
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U g4 \U f4 \U g4 \U a4 \U a4 \U a4 \U a4 | \break % 7
  \once \omit Staff.TimeSignature \time 17/4 \U a4 \U g2 ( \U a2 \U g4 \U a4 )
  \D bes4 ( \U a2 \D bes4 ) \U a4 \U a4 ( \U g4 \U f8 [ \U a8 ] \U g2 ) \bar
  "||" \break % 8
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 21/4 \U f4 \U a4 \U a4 \U a4 \U a4 \U g2
  ( \U a2 ) \U g8 ( [ \U f8 ) \U g8 ( \U a8 ) ] \D bes4 ( \U a2 \D bes4 ) \U a4
  \U a4 ( \U g4 \U f8 [ \U a8 ] \U g2 ) \bar "||" \break % 10
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 11
  \once \omit Staff.TimeSignature \time 9/2 \U f4 \U g4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U g2 ( \U a2 ) \U g4 ( \U a4 ) \D bes4 ( \U a2 \D bes4 ) \U a4 | \break % 12
  \once \omit Staff.TimeSignature \time 5/4 \U a4 ( \U g4 \U f8 [ \U a8 ] \U g2
  ) \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 14
  \once \omit Staff.TimeSignature \time 7/2 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U f4 \U g4 \U g4 \U f4 \U g4 \U a4 | \break % 15
  \once \omit Staff.TimeSignature \time 19/4 \U a4 \U a4 \U a4 \U g2 ( \U a2 )
  \U g4 ( \U a4 ) \D bes4 ( \U a2 \D bes4 ) \U a4 \U a4 ( \U g4 \U f8 [ \U a8 ]
  \U g2 ) \bar "||" \break % 16
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 17
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U a4
  \U a4 \U a4 \U a4 \U g2 ( \U a2 ) \U g4 ( \U a4 ) | \break % 18
  \once \omit Staff.TimeSignature \time 5/2 \D bes4 ( \U a2 \D bes4 \U a4 ) \U a4
  ( \U g4 \U f8 [ \U a8 ] \U g2 ) \bar "||" \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 20
  \once \omit Staff.TimeSignature \time 9/2 \U f4 \U g4 \U g4 \U f4 \U a4 \U a4
  \U a4 \U a4 \U g2 ( \U a2 ) \U g4 \U a4 \D bes4 ( \U a2 \D bes4 ) | \break % 21
  \once \omit Staff.TimeSignature \time 3/2 \U a4 \U a4 ( \U g4 \U f8 [ \U a8 ]
  \U g2 ) \bar "||" \break % 22
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U g4 \U a2 ( \D bes4 ) \U a4
  ( \U g4 \U f2 \U g8 [ \U a8 ] \U g4 ) \U g2 \bar "||" \break % 23
  \once \omit Staff.TimeSignature \time 15/8 \U g8 [ \U g8 \U g8 \U g8 \U g8 \U
  g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 ] | \break % 24
  \once \omit Staff.TimeSignature \time 5/2 \U g8 [ \U g8 \U g8 \U g8 ] \U f4 \U
  g2 \U f8 [ \U g8 \U a8 \U bes8 \U a8 \U g8 \U g8 \U g8 \U g8 \U g8 ] | \break % 25
  \U g8 [ \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 ] \U f4 \U g2 \U f8 [
  \U g8 \U a8 \U bes8 \U a8 ] | \break % 26
  \once \omit Staff.TimeSignature \time 23/8 \U g8 [ \U g8 \U g8 \U g8 \U g8 \U
  g8 \U g8 \U g8 \U g8 ] \U g4 \U a8 [ \U a8 \U a8 \U a8 ] \U a2 \U g2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бла" -- "жен" __ \skip1 \skip1 "муж," __ \skip1 "и" -- "же" "не" "и" -- "де"
  "на" "со" -- "вет" __ \skip1 "не" __ \skip1 "че" __ \skip1 "сти" __ \skip1
  \skip1 \skip1 "вых." __ \skip1 \skip1 \skip1 \skip1 "А" -- "лли" -- "лу" __
  \skip1 "и" __ \skip1 \skip1 \skip1 \skip1 \skip1 "а." "Я" -- "ко" "весть" "Го"
  -- "сподь" "путь" "пра" -- "вед" -- "ных," "и" "путь" "не" -- "че" -- "сти" __
  \skip1 "вых" "по" -- "ги" __ \skip1 \skip1 \skip1 "бнет." __ \skip1 \skip1
  \skip1 \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1
  \skip1 \skip1 "а." "Ра" -- "бо" -- "тай" -- "те" "Го" -- "спо" -- "де" -- "ви"
  "со" "стра" -- "хом," "и" "ра" -- "дуй" -- "те" -- "ся" "Е" -- "му" __ \skip1
  \skip1 "с" "тре" __ \skip1 \skip1 "пе" -- "том." __ \skip1 \skip1 \skip1
  \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1 \skip1
  \skip1 "а." "Бла" -- "же" -- "ни" "вси" "на" -- "де" __ \skip1 "ю" __ \skip1
  "щи" __ \skip1 "и" __ \skip1 \skip1 "ся" "нань." __ \skip1 \skip1 \skip1
  \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1 \skip1
  \skip1 "а." "Во" -- "скре" -- "сни," "Го" -- "спо" -- "ди," "спа" -- "си" __
  \skip1 "мя," __ \skip1 "Бо" __ \skip1 \skip1 "же" "мой." __ \skip1 \skip1
  \skip1 \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1
  \skip1 \skip1 "а." "Го" -- "спо" -- "дне" "есть" "спа" -- "се" -- "ни" -- "е,"
  "и" "на" "лю" -- "дех" "Тво" -- "их" "бла" -- "го" -- "сло" -- "ве" __ \skip1
  "ни" __ \skip1 "е" __ \skip1 \skip1 "Тво" -- "е." __ \skip1 \skip1 \skip1
  \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1 \skip1
  \skip1 "а." "Сла" -- "ва" "О" -- "тцу," "и" "Сы" -- "ну," "и" "Свя" -- "то" __
  \skip1 "му" __ \skip1 "Ду" __ \skip1 \skip1 \skip1 "ху." __ \skip1 \skip1
  \skip1 \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1
  \skip1 \skip1 "а." "И" "ны" -- "не," "и" "при" -- "сно," "и" "во" "ве" __
  \skip1 "ки" "ве" -- "ков." __ \skip1 \skip1 "А" -- "минь." __ \skip1 \skip1
  \skip1 \skip1 "А" -- "лли" -- "лу" __ \skip1 "и" __ \skip1 \skip1 \skip1
  \skip1 \skip1 "а." "А" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" --
  "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва" "Те" -- "бе"
  "Бо" -- "же." "А" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и"
  -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва" "Те" -- "бе" "Бо" --
  "же." "А" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а,"
  "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва" "Те" -- "бе" "Бо" -- "же."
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

