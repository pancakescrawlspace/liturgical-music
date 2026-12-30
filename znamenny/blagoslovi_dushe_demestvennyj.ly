\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/blagoslovi_dushe_demestvennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Благослови, душе моя, Господа"
  subsubtitle = "псалом 103"
  composer = \markup \right-column { "Демественный распев" "Супрасльский ирмологион XVII в. (л. 271-273)" }
  "id: software" = "MuseScore Studio 4.7.6"
  "id: encoding-date" = "2026-11-01"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 19/2 \key f \major \U f2
  ^\markup "Лик 1:" \U f2 \U f2 \U g2 \U f2 \U f2 \U f2 \U e2 \U g2 f1. \U e2 f1
  g\breve \bar "||" \break % 1
  \once \omit Staff.TimeSignature \time 12/1 f1 d1 \U f2 \U g2 a1 g1 \U f2 \U e2
  \U d2 \U e2 \U f2 \U g2 \U f2 \U f2 \U e2 \U f2 g\breve \bar "||" \break % 2
  \once \omit Staff.TimeSignature \time 10/1 \U f2 ^\markup "Лик 2:" \U f2 \U f2
  \U g2 \U f2 \U f2 \U f2 \U f2 \U f2 \U e2 g1 a1 \U g2 \U f4 \U e4 f1. \U g2 | \break % 3
  \once \omit Staff.TimeSignature \time 20/1 f1 e1 \U d2 \U e2 \U f2 \U e4 \U d4
  e\breve f1. \U g2 f1 \U e2 \U f2 g1. \U a2 g\breve a\breve g\breve f\breve | \break % 4
  \once \omit Staff.TimeSignature \time 17/1 \U e2 \U f2 \U g2 \U f4 \U e4 f1.
  \U g2 e1 f1 g1 f1 g1 a1. \D bes2 a1 \U g2 \U a2 f1 \U g2 \U a2 g1 \U g2 \U f4
  \U e4 \bar "||" \break % 5
  \once \omit Staff.TimeSignature \time 19/1 f\breve ^\markup "Лик 1:" g1. \U f4
  \U e4 f\breve g1. \U a2 g1 \U f2 \U g2 e1 \U f2 \U g2 e\breve f1 e1 d1 e1 f1 | \break % 6
  \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1. \U f4 \U e4 f1 g1 a\breve g\breve a1 g1
  a1. \D bes2 a1 \U g2 \U a2 | \break % 7
  f\breve g1 \U g2 \U a2 g\breve a1 \U g2 \U f4 \U e4 f1. \U g2 f1 e1 \U d2 \U e2
  \U f2 \U e4 \U d4 e\breve f1. \U g2 f1 | \break % 8
  \once \omit Staff.TimeSignature \time 16/1 \U e2 \U f2 g1 \U g2 \U f4 \U e4 f1.
  \U g2 e1 f1 g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1 f1 g1 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 8/1 a1. \D bes2 a1 \U g2 \U a2 f1 \U g2
  \U a2 g\breve \bar "||" \break % 10
  \once \omit Staff.TimeSignature \time 27/2 \U f2 ^\markup "Лик 2:" \U f2 \U f2
  \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U e2 g1 \U f2 \U f2 \U e2 \U g2 f1. e1 f1
  g\breve \bar "||" \break % 11
  \once \omit Staff.TimeSignature \time 12/1 f1 d1 \U f2 \U g2 a1 g1 \U f2 \U e2
  \U d2 \U e2 \U f2 \U g2 \U f2 \U f2 \U e2 \U f2 g\breve \bar "||" \break % 12
  \once \omit Staff.TimeSignature \time 21/2 \U f2 ^\markup "Лик 1:" \U f2 \U g2
  \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U e2 g\breve a1 \U g2
  \U f4 \U e4 | \break % 13
  \once \omit Staff.TimeSignature \time 16/1 f1. \U g2 f1 e1 \U d2 \U e2 \U f2
  \U e4 \U d4 e\breve f1. \U g2 f1 \U e2 \U f2 g1. \U a2 g\breve | \break % 14
  \once \omit Staff.TimeSignature \time 19/1 a\breve g\breve f\breve \U e2 \U f2
  \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1 f1 g1 a1. \D bes2 a1 \U g2 \U a2 | \break % 15
  \once \omit Staff.TimeSignature \time 16/1 f1 \U g2 \U a2 g1 \U g2 \U f4 \U e4
  f\breve g1. \U f4 \U e4 f\breve g1. \U a2 g1 \U f2 \U g2 e1 \U f2 \U g2 | \break % 16
  e\breve f1 e1 d1 e1 f1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1 \U g2 \U f4 \U e4
  f1 g1 | \break % 17
  \once \omit Staff.TimeSignature \time 20/1 a\breve g\breve a1 g1 a1. \D bes2 a1
  \U g2 \U a2 f\breve g1 \U g2 \U a2 g\breve a1 \U g2 \U f4 \U e4 f1. \U g2 | \break % 18
  \once \omit Staff.TimeSignature \time 16/1 f1 e1 \U d2 \U e2 \U f2 \U e4 \U d4
  e\breve f1. \U g2 f1 \U e2 \U f2 g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1 | \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 17/1 g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1
  g1 f1 g1 a1. \D bes2 a1 \U g2 \U a2 f1 \U g2 \U a2 g\breve \bar "||" \break % 20
  \once \omit Staff.TimeSignature \time 21/2 \U f2 ^\markup "Лик 2:" \U e2 g1 \U
  f2 \U f2 \U f2 \U f2 \U e2 \U g2 f1. e1 f1 g\breve \bar "||" \break % 21
  \once \omit Staff.TimeSignature \time 12/1 f1 d1 \U f2 \U g2 a1 g1 \U f2 \U e2
  \U d2 \U e2 \U f2 \U g2 \U f2 \U f2 \U e2 \U f2 g\breve \bar "||" \break % 22
  \once \omit Staff.TimeSignature \time 25/2 \U f2 ^\markup "Лик 1:" \U f2 \U f2
  \U f2 \U e2 g\breve a1 \U g2 \U f4 \U e4 f1. \U g2 f1 e1 \U d2 \U e2 \U f2 \U
  e4 \U d4 | \break % 23
  \once \omit Staff.TimeSignature \time 18/1 e\breve f1. \U g2 f1 \U e2 \U f2 g1.
  \U a2 g\breve a\breve g\breve f\breve \U e2 \U f2 \U g2 \U f4 \U e4 | \break % 24
  \once \omit Staff.TimeSignature \time 15/1 f1. \U g2 e1 f1 g1 f1 g1 a1. \D bes2
  a1 \U g2 \U a2 f1 \U g2 \U a2 g1 \U g2 \U f4 \U e4 \bar "||" \break % 25
  \once \omit Staff.TimeSignature \time 19/1 f\breve g1. \U f4 \U e4 f\breve g1.
  \U a2 g1 \U f2 \U g2 e1 \U f2 \U g2 e\breve f1 e1 d1 e1 f1 | \break % 26
  \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1. \U f4 \U e4 f1 g1 a\breve g\breve a1 g1
  a1. \D bes2 a1 \U g2 \U a2 | \break % 27
  \once \omit Staff.TimeSignature \time 18/1 f\breve g1 \U g2 \U a2 g\breve a1
  \U g2 \U f4 \U e4 f1. \U g2 f1 e1 \U d2 \U e2 \U f2 \U e4 \U d4 e\breve f1. \U
  g2 | \break % 28
  \once \omit Staff.TimeSignature \time 17/1 f1 \U e2 \U f2 g1 \U g2 \U f4 \U e4
  f1. \U g2 e1 f1 g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1 f1 g1 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 8/1 a1. \D bes2 a1 \U g2 \U a2 f1 \U g2
  \U a2 g\breve \bar "||" \break % 30
  \once \omit Staff.TimeSignature \time 17/2 \U f2 ^\markup "Лик 2:" \U f2 \U f2
  \U g2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U e2 g1 \U f2 | \break % 31
  \once \omit Staff.TimeSignature \time 8/1 \U f2 \U f2 \U f2 \U e2 \U g2 f1. e1
  f1 g\breve \bar "||" \break % 32
  \once \omit Staff.TimeSignature \time 14/1 f1 d1 \U f2 \U g2 a1 g1 f1 g1 \U f2
  \U e2 \U d2 \U e2 \U f2 \U g2 f1 \U e2 \U f2 g\breve \bar "||" \break % 33
  \once \omit Staff.TimeSignature \time 12/1 \U f2 ^\markup "Лик 1:" \U f2 \U f2
  \U f2 \U e2 g1 \U f2 \U f2 \U f2 \U f2 \U e2 \U g2 f1. e1 f1 g\breve \bar "||" \break % 34
  \once \omit Staff.TimeSignature \time 14/1 f1 d1 \U f2 \U g2 a1 g1 f1 g1 \U f2
  \U e2 \U d2 \U e2 \U f2 \U g2 f1 \U e2 \U f2 g\breve \bar "||" \break % 35
  \once \omit Staff.TimeSignature \time 19/2 \U f2 ^\markup "Лик 2:" \U f2 \U f2
  \U f2 \U g2 \U f2 \U f2 \U f2 \U f2 \U f2 \U e2 g\breve a1 \U g2 \U f4 \U e4 | \break % 36
  \once \omit Staff.TimeSignature \time 18/1 f1. \U g2 f1 e1 \U d2 \U e2 \U f2
  \U e4 \U d4 e\breve f1 g1 a1. \D bes2 a1 \U g2 \U a2 f1 \U g2 \U a2 g\breve
  \bar "||" \break % 37
  \once \omit Staff.TimeSignature \time 14/1 g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1
  g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1 g1 \U g2 \U a2 | \break % 38
  \once \omit Staff.TimeSignature \time 18/1 g1 f1 g1 f1 \U e2 \U f2 g1 f1 \U e2
  \U g2 f\breve e\breve f1. \U g2 f1 \U e2 \U f2 g1. \U f4 \U e4 | \break % 39

  \barNumberCheck #40
  f1. \U g2 e1 f1 g1 \U g2 \U a2 \U f2 \U e2 d1 e1 f1 \U e2 \U f2 g1 g1. \U a2 g1
  \U f2 \U g2 e\breve | \break % 40
  \once \omit Staff.TimeSignature \time 20/1 f1. \U g2 f1 e1 f1 g1. \U f4 \U e4
  f1. \U g2 e\breve d1 \U e2 \U d2 f\breve e\breve f1. \U g2 f1 | \break % 41
  \once \omit Staff.TimeSignature \time 18/1 e1 \U e2 \U d2 \U f2 \U e2 d1. \U e2
  d1 c1 d1 e1 f1. \U g2 f1 e1 \U e2 \U d2 f\breve \U e2 \U d2 \U f2 \U e2 | \break % 42
  \once \omit Staff.TimeSignature \time 20/1 d\breve c1 d1 e\breve f1. \U g2 f1
  \U e2 \U f2 g1. \U f4 \U e4 f\breve e1 f1 g1. \U f4 \U e4 f1. \U g2 | \break % 43
  \once \omit Staff.TimeSignature \time 19/1 e1 f1 g1. \U a2 g1 f1 g1 f1 \U e2
  \U f2 g1 f1 \U e2 \U g2 f\breve e\breve f1. \U g2 f1 | \break % 44
  \once \omit Staff.TimeSignature \time 15/1 \U e2 \U f2 g1. \U f4 \U e4 f1. \U
  g2 e1 f1 g1. \U a2 \U f2 \U e2 d1 e1 f1 \U e2 \U f2 g1 | \break % 45
  \once \omit Staff.TimeSignature \time 17/1 g1 \U g2 \U a2 g1 \U f2 \U g2 e\breve
  f1. \U g2 f1 e1 f1 g1 \U g2 \U f4 \U e4 f1. \U g2 e1 f1 | \break % 46
  \once \omit Staff.TimeSignature \time 13/1 g1 \U g2 \U f4 \U g4 e1 \U e2 \U f2
  e1 d1 \U c2 \U d2 e1 f1 e1 \U e2 \U d4 \U c4 d\breve \bar "||" \break % 47
  \once \omit Staff.TimeSignature \time 27/4 \U d4 ^\markup "Лик 1:" \U d4 \U d4
  \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d4 \U d4 c1 d1 \bar "||" \break % 48
  \U c4 ^\markup "Лик 2:" \U d4 \U e4 \U f4 \U e4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 c1 d1 \bar "||" \break % 49

  \barNumberCheck #50
  \once \omit Staff.TimeSignature \time 15/2 \U c4 ^\markup "Лик 1:" \U d4 \U e4
  \U f4 \U e4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 d1 \U e4 \U
  e4 \U e4 \U e4 e1 d1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бла" -- "го" -- "сло" -- "ви," "ду" -- "ше" "мо" -- "я," "Го" -- "спо" __
  \skip1 "да." __ \skip1 "Бла" -- "го" -- "сло" __ \skip1 "вен" "е" -- "си" __
  \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 "ди." "Го"
  -- "спо" -- "ди" "Бо" -- "же" "мой," "во" -- "зве" -- "ли" -- "чи" -- "лся"
  "е" __ \skip1 \skip1 \skip1 "си" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "зе" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "ло:" __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "Бла" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "го" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "сло" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "вен" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "е" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "си" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "ди." __ \skip1 \skip1 \skip1 "Во" "и" --
  "спо" -- "ве" -- "да" -- "ни" -- "е" "и" "в ве" -- "ле" -- "ле" -- "по" --
  "ту" "о" -- "бле" __ \skip1 "клся" "е" -- "си:" "Бла" -- "го" -- "сло" __
  \skip1 "вен" "е" -- "си" __ \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 "спо"
  __ \skip1 \skip1 "ди." "Тво" -- "ряй" "а" -- "нге" -- "лы" "сво" -- "я" "ду"
  -- "хи," "и" "слу" -- "ги" "сво" -- "я" __ \skip1 \skip1 \skip1 \skip1 "пла"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "мень" __ \skip1
  \skip1 \skip1 \skip1 \skip1 "о" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "гне" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "нный:" __ \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "Ди" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 "вна" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "де" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "ла" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "Тво"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "я,"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 "ди." __ \skip1 \skip1 \skip1 "Вся" "пре" -- "му"
  -- "дро" -- "сти" -- "ю" "со" -- "тво" -- "рил" __ \skip1 "е" -- "си:" __
  \skip1 "Ди" -- "вна" "де" __ \skip1 "ла" "Тво" -- "я," __ \skip1 "Го" __
  \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 "ди." "Вся" -- "че" --
  "ска" -- "я" "и" -- "спо" -- "лня" __ \skip1 \skip1 \skip1 "тся" __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "бла" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "го" __ \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "сти:" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "Сла"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "ва" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  "Ти," __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "Го" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "ди," __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "со" __ \skip1 "тво" __ \skip1 \skip1 "ри"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "вше" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "му" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "вся:" __ \skip1 \skip1 \skip1 "Во" -- "спо" -- "ю" "Го" --
  "спо" -- "де" -- "ви" "в жи" -- "во" -- "те" "мо" -- "ем," "по" -- "ю" "Бо" --
  "гу" "мо" -- "е" -- "му," __ \skip1 "до" __ \skip1 "нде" -- "же" "есмь:" "Сла"
  -- "ва" "Ти," __ \skip1 "Го" -- "спо" -- "ди," "со" -- "тво" __ \skip1 "ри" __
  \skip1 \skip1 \skip1 "вше" -- "му" __ \skip1 "вся:" "Сла" -- "ва" "О" --
  "тцу," "и" "Сы" -- "ну," "и" "Свя" -- "то" -- "му" "Ду" __ \skip1 \skip1 "ху,"
  __ \skip1 "Сла" -- "ва" "Ти," __ \skip1 "Го" -- "спо" -- "ди," "со" -- "тво"
  __ \skip1 "ри" __ \skip1 \skip1 \skip1 "вше" -- "му" __ \skip1 "вся:" "И" "ны"
  -- "не," "и" "при" -- "сно," "и" "во" "ве" -- "ки" "ве" -- "ков," __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "а" __ \skip1 "минь:" __
  \skip1 \skip1 \skip1 "Сла" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  "ва" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "Ти," __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 "спо" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "ди," __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 "со" __ \skip1 \skip1 "тво" __ \skip1 \skip1 "ри"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "вше" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "му" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "вся:" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "А" -- "лли" -- "лу" -- "и" -- "а," "а" --
  "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва"
  "Те" -- "бе," "Бо" -- "же." "А" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли"
  -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва" "Те"
  -- "бе," "Бо" -- "же." "А" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли" --
  "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва" "Те" --
  "бе," "Бо" -- "же."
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
  % \midi { \tempo 4 = 240 }
}

