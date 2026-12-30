\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/blagoslovi_dushe_valaamskij.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Благослови, душе моя, Господа"
  subsubtitle = "псалом 103"
  composer = "Напев Валаамского монастыря"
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
    doubleRepeatBarType = ":|.|:"
    autoBeaming = ##f
  }
}
PartPOneVoiceOne = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 17/4 \key f \major \U f4
  ^\markup "Лик 1:" \U f4 \U f4 \U g4 \U f4 \U f4 \U e4 \U f4 \U g4 \U g4 \U f4
  ( \U e4 \U f8 [ \U e8 ] d1 ) \bar "||" \break % 1
  \once \omit Staff.TimeSignature \time 27/4 \U f4 ( ^\markup "Припев:" \U e4 \U
  f2 \U e4 ) \U e4 ( \U d4 \U e4 \U f4 g1 ) \U f4 ( \U e4 ) \U f4 ( \U g2. \U a4
  \U g4 ) \U f2 \U f2 ( \U f4 \U e4 ) | \break % 2
  \once \omit Staff.TimeSignature \time 6/1 \U f4 ( \U g2. \U f4 \U g4 \U e4 \U
  f4 \U g2 \U f4 \U g4 \U a2 ) \U g2 \U g2 ( \U f4 \U e4 f1 ) \bar "||" \break % 3
  \once \omit Staff.TimeSignature \time 4/1 \U f4 ^\markup "Лик 2:" \U f4 \U f4
  \U g4 \U f4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 \U e4 \U f2 ( \U e4 \U f4 | \break % 4
  \once \omit Staff.TimeSignature \time 7/2 \U e8 [ \U f8 ] \U g4. \U f8 ) \U e2
  \U e4 ( \U g4 \U f4 \U e4 \U f4 g1 ) ^\markup \italic "Благословен еси:" \bar
  "||" \break % 5
  \once \omit Staff.TimeSignature \time 13/4 \U f4 ^\markup "Лик 1:" \U f4 \U f4
  \U g4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 | \break % 6
  \once \omit Staff.TimeSignature \time 21/4 \U e4 \U f2 ( \U e4 \U f4 \U e8 [
  \U f8 ] \U g4. \U f8 ) \U e2 \U e2 \U e4 ( \U g4 \U f4 \U e4 \U f4 g1 )
  ^\markup \italic "Благословен еси:" \bar "||" \break % 7
  \once \omit Staff.TimeSignature \time 7/2 \U f4 ^\markup "Лик 2:" \U f4 \U g4
  \U f4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 | \break % 8
  \once \omit Staff.TimeSignature \time 5/1 \U f4 \U e4 \U f2 ( \U e4 \U f4 \U e8
  [ \U f8 ] \U g4. \U f8 ) \U e2 \U e4 ( \U g4 \U f4 \U e4 \U f4 g1 ) \bar "||" \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 27/4 \U f4 ( ^\markup "Припев:" \U e4 \U
  f2 \U e4 ) \U e4 ( \U d4 \U e4 \U f4 g1 ) \U f4 ( \U e4 ) \U f4 ( \U g2. \U a4
  \U g4 ) \U f2 \U f2 ( \U f4 \U e4 ) | \break % 10
  \once \omit Staff.TimeSignature \time 6/1 \U f4 ( \U g2. \U f4 \U g4 \U e4 \U
  f4 \U g2 \U f4 \U g4 \U a2 ) \U g2 \U g2 ( \U f4 \U e4 f1 ) \bar "||" \break % 11
  \once \omit Staff.TimeSignature \time 15/4 \U f4 ^\markup "Лик 1:" \U f4 \U g4
  \U f4 \U f4 \U f4 \U f4 \U e4 \U f2 ( \U e4 \U f4 \U e8 [ \U f8 ] \U g4. \U f8
  ) | \break % 12
  \once \omit Staff.TimeSignature \time 11/4 \U e2 \U e4 ( \U g4 \U f4 \U e4 \U
  f4 g1 ) ^\markup \italic "Дивна дела Твоя:" \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 15/4 \U f4 ^\markup "Лик 2:" \U f4 \U f4
  \U f4 \U f4 \U g4 \U f4 \U e4 \U f2 ( \U e4 \U f4 \U e8 [ \U f8 ] \U g4. \U f8
  ) | \break % 14
  \once \omit Staff.TimeSignature \time 11/4 \U e2 \U e4 ( \U g4 \U f4 \U e4 \U
  f4 g1 ) ^\markup \italic "Слава Ти, Господи:" \bar "||" \break % 15
  \once \omit Staff.TimeSignature \time 25/4 \U f4 ( ^\markup "Припев:" \U e4 \U
  f2 \U e4 ) \U e4 ( \U d4 \U e4 \U f4 g1 ) \U f4 ( \U e4 ) \U f4 ( \U g2. \U a4
  \U g4 ) \U f2 \U f2 | \break % 16
  \once \omit Staff.TimeSignature \time 6/1 \U f2 \U f4 ( \U e4 ) \U f4 ( \U g4
  \U e4 \U f4 \U g2 \U f2 \U g4 \U f4 \U g4 \U a4 \U g2 ) \U g2 \U g4 ( \U f4 \U
  e2 | \break % 17
  \once \omit Staff.TimeSignature \time 21/4 \U f4 \U e4 \U f4 \U g2. \U f4 \U g8
  [ \U f8 ] \U e4 \U d4 \U e4 \U f4 \U e4 ) d1 ( c1 ) \bar "||" \break % 18
  \once \omit Staff.TimeSignature \time 4/1 \U f4 ^\markup "Лик 1:" \U f4 \U f4
  \U g4 \U f4 \U f4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 \U f4 \U f4 \U g4 \U f4
  | \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 23/4 \U f4 \U f4 \U e4 \U f2 ( \U e4 \U
  f4 \U e8 [ \U f8 ] \U g4. \U f8 ) \U e2 \U e2 \U e4 ( \U g4 \U f4 \U e4 \U f4
  ) g1 ^\markup \italic "Слава Ти, Господи:" \bar "||" \break % 20
  \once \omit Staff.TimeSignature \time 15/4 \U f4 ^\markup "Лик 2:" \U f4 \U f4
  \U g4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U e4 \U f2 ( \U e4 \U f4 | \break % 21
  \once \omit Staff.TimeSignature \time 3/1 \U e8 [ \U f8 ] \U g4. \U f8 ) \U e4
  ( \U g4 \U f4 \U e4 \U f4 g1 ) ^\markup \italic "Слава Ти, Господи:" \bar "||" \break % 22
  \once \omit Staff.TimeSignature \time 15/4 \U f4 ^\markup "Лик 1:" \U f4 \U f4
  \U f4 \U g4 \U f4 \U f4 \U f4 \U f4 \U f4 \U e4 \U f2 ( \U e4 \U f4 | \break % 23
  \once \omit Staff.TimeSignature \time 7/2 \U e8 [ \U f8 ] \U g4. \U f8 ) \U e2
  \U e4 ( \U g4 \U f4 \U e4 \U f4 g1 ) ^\markup \italic "Слава Ти, Господи:"
  \bar ".|:-||" \break % 24
  \repeat volta 2 {
    \once \omit Staff.TimeSignature \time 4/1 \U f4 ^\markup "Лик 1, 2:" \U f4
    \U g4 \U f4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2
    | \break % 25
    \once \omit Staff.TimeSignature \time 23/4 \U f2 \U f4 \U f4 \U e4 \U f2 (
    \U e4 \U f4 \U e8 [ \U f8 ] \U g4. \U f8 \U e2 ) \U e4 ( \U g4 \U f4 \U e4
    \U f4 g1 ) }
  | \break % 26
  \once \omit Staff.TimeSignature \time 19/4 \U f4 ^\markup "Лик 1:" \U f4 \U g4
  \U f4 \U f4 \U f4 \U f4 \U g4 \U f4 \U f4 \U f4 \U f4 \U g2 \U g4 g1 | \break % 27
  \once \omit Staff.TimeSignature \time 25/4 \U f4 ( \U e4 \U f2 \U e4 ) \U e4 (
  \U d4 \U e4 \U f4 g1 ) \U f4 ( \U e4 ) \U f4 ( \U g2. \U a4 \U g4 ) \U f2 ( \U
  f4 \U e4 | \break % 28
  \once \omit Staff.TimeSignature \time 5/1 \U f4 \U g4 \U e4 \U f4 \U g2 \U f4
  \U g4 \U a2 \U g2 ) \U g2 ( \U f4 \U e4 f1 ) \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бла" -- "го" -- "сло" -- "ви," "ду" -- "ше" "мо" -- "я," "Го" -- "спо" --
  "да." __ \skip1 \skip1 \skip1 \skip1 "Бла" __ \skip1 \skip1 \skip1 "го" __
  \skip1 \skip1 \skip1 \skip1 "сло" __ \skip1 "вен" __ \skip1 \skip1 \skip1 "е"
  -- "си" __ \skip1 \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "спо" -- "ди." __ \skip1 \skip1 \skip1 "Го" -- "спо" --
  "ди" "Бо" -- "же" "мой," "во" -- "зве" -- "ли" -- "чил" -- "ся" "е" -- "си" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "зе" -- "ло:" __ \skip1 \skip1
  \skip1 \skip1 \skip1 "Во" "ис" -- "по" -- "ве" -- "да" -- "ни" -- "е" "и"
  "в ве" -- "ле" -- "ле" -- "по" -- "ту" "о" -- "бле" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "клся" "е" -- "си:" __ \skip1 \skip1 \skip1 \skip1 \skip1
  "Тво" -- "ряй" "а" -- "нге" -- "лы" "сво" -- "я" "ду" -- "хи," "и" "слу" --
  "ги" "сво" -- "я" "пла" -- "мень" "о" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "гне" -- "нный:" __ \skip1 \skip1 \skip1 \skip1 \skip1 "Ди" __ \skip1
  \skip1 \skip1 "вна" __ \skip1 \skip1 \skip1 \skip1 "де" __ \skip1 "ла" __
  \skip1 \skip1 \skip1 "Тво" -- "я," __ \skip1 \skip1 "Го" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "спо" -- "ди." __ \skip1
  \skip1 \skip1 "Вся" "пре" -- "му" -- "дро" -- "сти" -- "ю" "со" -- "тво" --
  "рил" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "е" -- "си." __ \skip1
  \skip1 \skip1 \skip1 \skip1 "Вся" -- "че" -- "ска" -- "я" "и" -- "спо" --
  "лня" -- "тся" "бла" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "го" --
  "сти:" __ \skip1 \skip1 \skip1 \skip1 \skip1 "Сла" __ \skip1 \skip1 \skip1
  "ва" __ \skip1 \skip1 \skip1 \skip1 "Ти," __ \skip1 "Го" __ \skip1 \skip1
  \skip1 "спо" -- "ди," "со" -- "тво" __ \skip1 "ри" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "вше" -- "му" __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "вся:" __ \skip1 "Во" -- "спо" -- "ю" "Го" -- "спо" -- "де" --
  "ви" "в жи" -- "во" -- "те" "мо" -- "ем," "по" -- "ю" "Бо" -- "гу" "мо" -- "е"
  -- "му," "до" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "нде" -- "же"
  "есмь:" __ \skip1 \skip1 \skip1 \skip1 \skip1 "Сла" -- "ва," "О" -- "тцу," "и"
  "Сы" -- "ну," "и" "Свя" -- "то" -- "му" "Ду" __ \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "ху," __ \skip1 \skip1 \skip1 \skip1 \skip1 "и" "ны" -- "не,"
  "и" "при" -- "сно," "и" "во" "ве" -- "ки" "ве" -- "ков," __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 "а" -- "минь:" __ \skip1 \skip1 \skip1 \skip1
  \skip1 "А" -- "лли" -- "лу" -- "и" -- "я," "а" -- "лли" -- "лу" -- "и" -- "я,"
  "а" -- "лли" -- "лу" -- "и" -- "я," "сла" -- "ва," "Те" -- "бе," "Бо" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "же." __ \skip1 \skip1 \skip1
  \skip1 \skip1 "А" -- "лли" -- "лу" -- "и" -- "я," "а" -- "лли" -- "лу" -- "и"
  -- "я," "а" -- "лли" -- "лу" -- "и" -- "я," "сла" __ \skip1 \skip1 \skip1
  "ва," __ \skip1 \skip1 \skip1 \skip1 "Те" __ \skip1 "бе," __ \skip1 \skip1
  \skip1 "Бо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "же." __ \skip1 \skip1 \skip1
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

