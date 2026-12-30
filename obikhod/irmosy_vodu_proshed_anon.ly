\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/irmosy_vodu_proshed_anon.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ирмосы канона «Воду прошед»"
  subtitle = "Глас 8"
  "id: software" = "MuseScore Studio 4.7.8"
  "id: encoding-date" = "2026-12-30"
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
PartPOneVoiceOne = \relative bes' {
  \clef "treble" \once \omit Staff.TimeSignature \time 11/4 \key f \major \U bes4
  \U bes4 \U bes4 \U bes2 \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | \break % 1
  \once \omit Staff.TimeSignature \time 13/4 \U bes4 \U c4 \U d4 \U d4 \U d4 \U
  d4 \U d2 ( \U c4 ) \U d4 \U c4 \U bes2 | \break % 2
  \once \omit Staff.TimeSignature \time 11/4 \U g4 \U g4 \U a4 \U bes4 \U bes4
  \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | \break % 3
  \once \omit Staff.TimeSignature \time 9/2 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d4 \U c2 ( \U bes4 ) \U a4 \U bes2 \U bes2 \U a2 \bar "|." \break % 4
  \once \omit Staff.TimeSignature \time 9/4 \U bes4 ^\markup \bold "Песнь 3" \U
  bes2 \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \U bes4 \U c4 \U d4 \U c4 \U d4 \U c4
  \U bes2 | % 6
  \once \omit Staff.TimeSignature \time 9/4 \U g4 \U bes2 \U a4 \U c4 \U c4 \U
  bes4 \U a2 | % 7
  \once \omit Staff.TimeSignature \time 13/4 \U bes4 \U c4 \U d4 \U d4 \U d4 \U
  d2 \U c4 \U d4 \U c4 \U bes2. | % 8
  \U g4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4
  \U a2 | % 9

  \barNumberCheck #10
  \U d4 \U d4 \U d4 \U d4 \U d4 \U c2 ( \U bes4 ) \U a4 \U bes2 \U a2 \bar "|." % 10
  \once \omit Staff.TimeSignature \time 9/4 \U bes4 ^\markup \bold "Песнь 4" \U
  bes2 ( \U a4 ) \U c4 \U c4 \U bes4 \U a2 | % 11
  \once \omit Staff.TimeSignature \time 11/4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U c4 \U d4 \U c4 \U bes2 | % 12
  \once \omit Staff.TimeSignature \time 5/2 \U bes4 \U bes4 \U bes2 ( \U a4 ) \U
  c4 \U c4 \U bes4 \U a2 | % 13
  \once \omit Staff.TimeSignature \time 3/1 \U d4 \U d4 \U c2 \U bes4 \U a4 \U
  bes2 \U bes4 \U bes4 \U a2 \bar "|." % 14
  \once \omit Staff.TimeSignature \time 4/1 \U g4 ^\markup \bold "Песнь 5" \U a4
  \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U
  c4 \U bes4 \U a2 | % 15
  \once \omit Staff.TimeSignature \time 3/1 \U bes4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U c4 \U d4 \U c4 \U bes2 | % 16
  \once \omit Staff.TimeSignature \time 15/4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U c2 ( \U bes4 ) \U a4 \U bes2 \U a2 \bar "|." % 17
  \once \omit Staff.TimeSignature \time 11/4 \U g4 ^\markup \bold "Песнь 6" \U
  bes4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 18
  \once \omit Staff.TimeSignature \time 7/2 \U bes4 \U c4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d2 ( \U c4 ) \U d4 \U c4 \U bes2 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U a4 \U bes4 \U bes4 \U bes4
  \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 20
  \U bes4 \U c4 \U d4 \U d4 \U d2 \U d4 \U c4 \U d4 \U c4 \U bes2 | % 21
  \U g4 \U a4 \U bes4 \U bes4 \U bes2 \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | % 22
  \once \omit Staff.TimeSignature \time 11/4 \U d4 \U d4 \U c2 \U c4 \U bes4 \U
  a4 \U bes2 \U a2 \bar "|." % 23
  \once \omit Staff.TimeSignature \time 3/1 \U g4 ^\markup \bold "Песнь 7" \U g4
  \U a4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 24
  \once \omit Staff.TimeSignature \time 2/1 \U bes4 \U c4 \U d4 \U c4 \U d4 \U c4
  \U bes2 | % 25
  \once \omit Staff.TimeSignature \time 21/4 \U g4 \U g4 \U a4 \U bes4 \U bes4
  \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes2 \U a4
  \U c4 \U c4 ( \U bes4 ) \U a2 | % 26
  \once \omit Staff.TimeSignature \time 7/2 \U d4 \U d4 \U c2 \U c4 \U c4 \U bes4
  \U a4 \U bes2 \U bes2 \U a2 \bar "|." % 27
  \once \omit Staff.TimeSignature \time 9/4 \U bes4 ^\markup \bold "Песнь 8" \U
  bes2 ( \U a4 ) \U c4 \U c4 \U bes4 \U a2 | % 28
  \once \omit Staff.TimeSignature \time 15/4 \U bes4 ( \U c4 ) \U d4 \U d4 \U d4
  \U d4 \U d4 \U d4 \U d2 ( \U c4 ) \U d4 \U c4 \U bes2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U c2 \U c4 \U bes4 \U a4 \U bes2 \U a2 \bar "|." % 30
  \once \omit Staff.TimeSignature \time 11/4 \U bes4 ^\markup \bold "Песнь 9" \U
  bes2 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 31
  \once \omit Staff.TimeSignature \time 2/1 \U d2 \U d4 \U c4 \U d4 \U c4 \U bes2
  | % 32
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U bes4 \U bes4 \U bes4 \U
  bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 33
  \once \omit Staff.TimeSignature \time 4/1 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U c2 \U bes4 \U a4 \U bes2 \U bes2 \U a2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Во" -- "ду" "про" -- "шед" "я" -- "ко" "су" __ \skip1 "шу," "и" "е" -- "ги"
  -- "пет" -- "ско" -- "го" "зла" __ \skip1 "из" -- "бе" -- "жав." "из" -- "ра"
  -- "иль" -- "тя" -- "нин" "во" -- "пи" -- "я" __ \skip1 "ше," "Из" -- "ба" --
  "ви" -- "те" -- "лю" "и" "Бо" -- "гу" "на" __ \skip1 "ше" -- "му" "по" --
  "им." "Не" -- "бес" -- "на" -- "го" "кру" __ \skip1 "га" "вер" -- "хо" --
  "твор" -- "че" "Гос" -- "по" -- "ди," "и" "церк" -- "ви" "Зиж" -- "ди" -- "те"
  -- "лю," "ты" "ме" -- "не" "ут" -- "вер" -- "ди" "в люб" -- "ви" "тво" --
  "ей," "же" -- "ла" -- "ний" "кра" -- "ю" "вер" -- "ных" "ут" -- "верж" -- "де"
  -- "ние" -- "е," "Е" -- "ди" -- "не" "Че" -- "ло" -- "ве" __ \skip1 "ко" --
  "люб" -- "че." "Ус" -- "лы" __ \skip1 "шах" "Гос" -- "по" -- "ди," "смот" --
  "ре" -- "ни" -- "я" "Тво" -- "е" -- "го" "та" -- "инст" -- "ва," "ра" -- "зу"
  -- "мех" __ \skip1 "де" -- "ла" "тво" -- "я," "и" "прос" -- "ла" -- "вих"
  "тво" -- "е" "Бо" -- "жест" -- "во." "Прос" -- "ве" -- "ти" "нас" "по" -- "ве"
  -- "ле" -- "ни" -- "и" "Тво" -- "и" -- "ми" "Гос" -- "по" -- "ди," "и" "мыш"
  -- "це" -- "ю" "Тво" -- "е" -- "ю" "вы" -- "со" -- "ко" -- "ю," "Твой" "мир"
  "по" -- "даждь" "нам" "Че" -- "ло" -- "ве" __ \skip1 "ко" -- "люб" -- "че."
  "Мо" -- "лит" -- "ву" "про" -- "ли" -- "ю" "ко" "Гос" -- "по" -- "ду," "и"
  "то" -- "му" "воз" -- "ве" -- "щу" "пе" -- "ча" __ \skip1 "ли" "мо" -- "я,"
  "Я" -- "ко" "зол" "ду" -- "ша" "мо" -- "я" "ис" -- "пол" -- "ни" -- "ся," "и"
  "жи" -- "вот" "мой" "а" -- "ду" "приб" -- "ли" -- "жи" -- "ся," "и" "мо" --
  "лю" -- "ся" "я" -- "ко" "И" -- "о" __ \skip1 "на," "от" "тли" "Бо" -- "же"
  "воз" -- "ве" -- "ди" "мя." "От" "И" -- "у" -- "де" -- "и" "до" -- "шед" --
  "ши" "от" -- "ро" -- "цы," "в Ва" -- "ви" -- "ло" -- "не" "и" -- "ног" --
  "да," "ве" -- "ро" -- "ю" "тро" -- "и" -- "чес" -- "ко" -- "ю" "пла" -- "мень"
  "пещ" -- "ный" "поп" -- "ра" -- "ша" "по" -- "ю" __ \skip1 "ще," "От" -- "цев"
  "Бо" -- "же" "бла" -- "гос" -- "ло" -- "вен" "е" -- "си." "Ца" -- "ря" __
  \skip1 "Не" -- "бес" -- "на" -- "го," "Е" __ \skip1 "го" "же" "по" -- "ют"
  "во" -- "и" "Ан" __ \skip1 "гель" -- "сти" -- "и," "Хва" -- "ли" -- "те" "и"
  "пре" -- "воз" -- "но" -- "си" -- "те" "во" "вся" "ве" -- "ки." "Во" -- "ис"
  -- "ти" -- "нну" "Бо" -- "го" -- "ро" -- "ди" -- "цу," "Тя" "ис" -- "по" --
  "ве" -- "ду" -- "ем," "спа" -- "сен" -- "ни" -- "и" "То" -- "бо" -- "ю" "Де"
  -- "во" "чис" -- "та" -- "я," "с бес" -- "плот" -- "ны" -- "ми" "ли" -- "ки"
  "Тя" "ве" -- "ли" -- "ча" -- "ю" -- "ще."
}

PartPOneVoiceTwo = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 11/4 \key f \major \D g4
  \D g4 \D g4 \D g2 \D f4 \D a4 \D a4 ( \D g4 ) \D f2 | % 1
  \once \omit Staff.TimeSignature \time 13/4 \D g4 \D a4 \D bes4 \D bes4 \D bes4
  \D bes4 \D bes2 ( \D a4 ) \D bes4 \D a4 \D g2 | % 2
  \once \omit Staff.TimeSignature \time 11/4 \D e4 \D e4 \D f4 \D g4 \D g4 \D f4
  \D a4 \D a4 ( \D g4 ) \D f2 | % 3
  \once \omit Staff.TimeSignature \time 9/2 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D a2 ( \D g4 ) \D f4 \D g2 \D g2 \D f2 \bar "|." % 4
  \once \omit Staff.TimeSignature \time 9/4 \D g4 \D g2 \D f4 \D a4 \D a4 ( \D g4
  ) \D f2 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D a4 \D bes4 \D a4 \D bes4 \D
  a4 \D g2 | % 6
  \once \omit Staff.TimeSignature \time 9/4 \D e4 \D g2 \D f4 \D a4 \D a4 \D g4
  \D f2 | % 7
  \once \omit Staff.TimeSignature \time 13/4 \D g4 \D a4 \D bes4 \D bes4 \D bes4
  \D bes2 \D a4 \D bes4 \D a4 \D g2. | % 8
  \D e4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D f4 \D a4 \D a4 \D g4 \D f2 | % 9

  \barNumberCheck #10
  \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D a2 ( \D g4 ) \D f4 \D g2 \D f2 \bar
  "|." % 10
  \once \omit Staff.TimeSignature \time 9/4 \D g4 \D g2 ( \D f4 ) \D a4 \D a4 \D
  g4 \D f2 | % 11
  \once \omit Staff.TimeSignature \time 11/4 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D a4 \D bes4 \D a4 \D g2 | % 12
  \once \omit Staff.TimeSignature \time 5/2 \D g4 \D g4 \D g2 ( \D f4 ) \D a4 \D
  a4 \D g4 \D f2 | % 13
  \once \omit Staff.TimeSignature \time 3/1 \D bes4 \D bes4 \D a2 \D g4 \D f4 \D
  g2 \D g4 \D g4 \D f2 \bar "|." % 14
  \once \omit Staff.TimeSignature \time 4/1 \D e4 \D f4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D g4 \D g4 \D f4 \D a4 \D a4 \D g4 \D f2 | % 15
  \once \omit Staff.TimeSignature \time 3/1 \D g4 \D bes4 \D bes4 \D bes4 \D bes4
  \D bes4 \D bes4 \D a4 \D bes4 \D a4 \D g2 | % 16
  \once \omit Staff.TimeSignature \time 15/4 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D a2 ( \D g4 ) \D f4 \D g2 \D f2 \bar "|." % 17
  \once \omit Staff.TimeSignature \time 11/4 \D e4 \D g4 \D g4 \D g4 \D g4 \D f4
  \D a4 \D a4 \D g4 \D f2 | % 18
  \once \omit Staff.TimeSignature \time 7/2 \D g4 \D a4 \D bes4 \D bes4 \D bes4
  \D bes4 \D bes4 \D bes2 ( \D a4 ) \D bes4 \D a4 \D g2 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 3/1 \D e4 \D f4 \D g4 \D g4 \D g4 \D g4
  \D f4 \D a4 \D a4 \D g4 \D f2 | % 20
  \D g4 \D a4 \D bes4 \D bes4 \D bes2 \D bes4 \D a4 \D bes4 \D a4 \D g2 | % 21
  \D e4 \D f4 \D g4 \D g4 \D g2 \D f4 \D a4 \D a4 ( \D g4 ) \D f2 | % 22
  \once \omit Staff.TimeSignature \time 11/4 \D bes4 \D bes4 \D a2 \D a4 \D g4
  \D f4 \D g2 \D f2 \bar "|." % 23
  \once \omit Staff.TimeSignature \time 3/1 \D e4 \D e4 \D f4 \D g4 \D g4 \D g4
  \D f4 \D a4 \D a4 \D g4 \D f2 | % 24
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D a4 \D bes4 \D a4 \D bes4 \D
  a4 \D g2 | % 25
  \once \omit Staff.TimeSignature \time 21/4 \D e4 \D e4 \D f4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g2 \D f4 \D a4 \D a4 ( \D g4 ) \D
  f2 | % 26
  \once \omit Staff.TimeSignature \time 7/2 \D bes4 \D bes4 \D a2 \D a4 \D a4 \D
  g4 \D f4 \D g2 \D g2 \D f2 \bar "|." % 27
  \once \omit Staff.TimeSignature \time 9/4 \D g4 \D g2 ( \D f4 ) \D a4 \D a4 \D
  g4 \D f2 | % 28
  \once \omit Staff.TimeSignature \time 15/4 \D g4 ( \D a4 ) \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D bes2 ( \D a4 ) \D bes4 \D a4 \D g2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D a2 \D a4 \D g4 \D f4 \D g2 \D f2 \bar "|." % 30
  \once \omit Staff.TimeSignature \time 11/4 \D g4 \D g2 \D g4 \D g4 \D f4 \D a4
  \D a4 \D g4 \D f2 | % 31
  \once \omit Staff.TimeSignature \time 2/1 \D bes2 \D bes4 \D a4 \D bes4 \D a4
  \D g2 | % 32
  \once \omit Staff.TimeSignature \time 13/4 \D e4 \D g4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D f4 \D a4 \D a4 \D g4 \D f2 | % 33
  \once \omit Staff.TimeSignature \time 4/1 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D a2 \D g4 \D f4 \D g2 \D g2 \D f2 \bar "|."
}

PartPTwoVoiceOne = \relative c' {
  \clef "bass" \once \omit Staff.TimeSignature \time 11/4 \key f \major \U c4 \U
  c4 \U c4 \U c2 \U c4 \U c4 \U c2 \U c2 | % 1
  \once \omit Staff.TimeSignature \time 13/4 \U d4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f2. \U f4 \U d4 \U d2 | % 2
  \once \omit Staff.TimeSignature \time 11/4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c2 \U c2 | % 3
  \once \omit Staff.TimeSignature \time 9/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f2 ( \U c4 ) \U c4 \U c2 \U c2 \U c2 \bar "|." % 4
  \once \omit Staff.TimeSignature \time 9/4 \U c4 \U c2 \U c4 \U c4 \U c2 \U c2
  | % 5
  \once \omit Staff.TimeSignature \time 2/1 \U d4 \U f4 \U f4 \U f4 \U f4 \U d4
  \U d2 | % 6
  \once \omit Staff.TimeSignature \time 9/4 \U c4 \U c2 \U c4 \U c4 \U c4 \U c4
  \U c2 | % 7
  \once \omit Staff.TimeSignature \time 13/4 \U d4 \U f4 \U f4 \U f4 \U f4 \U f2
  \U f4 \U f4 \U d4 \U d2. | % 8
  \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c2 | % 9

  \barNumberCheck #10
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f2 ( \U c4 ) \U c4 \U c2 \U c2 \bar "|." % 10
  \once \omit Staff.TimeSignature \time 9/4 \U c4 \U c2. \U c4 \U c4 \U c4 \U c2
  | % 11
  \once \omit Staff.TimeSignature \time 11/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U d4 \U d2 | % 12
  \once \omit Staff.TimeSignature \time 5/2 \U c4 \U c4 \U c2. \U c4 \U c4 \U c4
  \U c2 | % 13
  \once \omit Staff.TimeSignature \time 3/1 \U f4 \U f4 \U f2 \U c4 \U c4 \U c2
  \U c4 \U c4 \U c2 \bar "|." % 14
  \once \omit Staff.TimeSignature \time 4/1 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c2 | % 15
  \once \omit Staff.TimeSignature \time 3/1 \U d4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U d4 \U d2 | % 16
  \once \omit Staff.TimeSignature \time 15/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2 \U c4 \U c4 \U c2 \U c2 \bar "|." % 17
  \once \omit Staff.TimeSignature \time 11/4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c2 | % 18
  \once \omit Staff.TimeSignature \time 7/2 \U d4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2. \U f4 \U d4 \U d2 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 3/1 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c2 | % 20
  \U d4 \U f4 \U f4 \U f4 \U f2 \U f4 \U f4 \U f4 \U d4 \U d2 | % 21
  \U c4 \U c4 \U c4 \U c4 \U c2 \U c4 \U c4 \U c2 \U c2 | % 22
  \once \omit Staff.TimeSignature \time 11/4 \U f4 \U f4 \U f2 \U c4 \U c4 \U c4
  \U c2 \U c2 \bar "|." % 23
  \once \omit Staff.TimeSignature \time 3/1 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c2 | % 24
  \once \omit Staff.TimeSignature \time 2/1 \U d4 \U f4 \U f4 \U f4 \U f4 \U d4
  \U d2 | % 25
  \once \omit Staff.TimeSignature \time 21/4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c2 \U c4 \U c4 \U c2 \U c2 | % 26
  \once \omit Staff.TimeSignature \time 7/2 \U f4 \U f4 \U f2 \U c4 \U c4 \U c4
  \U c4 \U c2 \U c2 \U c2 \bar "|." % 27
  \once \omit Staff.TimeSignature \time 9/4 \U c4 \U c2. \U c4 \U c4 \U c4 \U c2
  | % 28
  \once \omit Staff.TimeSignature \time 15/4 \U d4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f2. \U f4 \U d4 \U d2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2 \U c4 \U c4 \U c4 \U c2 \U c2 \bar "|." % 30
  \once \omit Staff.TimeSignature \time 11/4 \U c4 \U c2 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c2 | % 31
  \once \omit Staff.TimeSignature \time 2/1 \U f2 \U f4 \U f4 \U f4 \U d4 \U d2
  | % 32
  \once \omit Staff.TimeSignature \time 13/4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c4 \U c2 | % 33
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f2 \U c4 \U c4 \U c2 \U c2 \U c2 \bar "|."
}

PartPTwoVoiceTwo = \relative c {
  \clef "bass" \once \omit Staff.TimeSignature \time 11/4 \key f \major \D c4 \D
  c4 \D c4 \D c2 \D f4 \D f4 \D f4 ( \D c4 ) \D f2 | % 1
  \once \omit Staff.TimeSignature \time 13/4 \D g4 \D f4 \D bes,4 \D bes4 \D bes4
  \D bes4 \D bes2 ( \D f'4 ) \D bes,4 \D d4 \D g2 | % 2
  \once \omit Staff.TimeSignature \time 11/4 \D c,4 \D c4 \D c4 \D c4 \D c4 \D f4
  \D f4 \D f4 ( \D c4 ) \D f2 | % 3
  \once \omit Staff.TimeSignature \time 9/2 \D bes,4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D f'2 ( \D e4 ) \D f4 \D c2 \D c2 \D f2 \bar
  "|." % 4
  \once \omit Staff.TimeSignature \time 9/4 \D c4 \D c2 \D f4 \D f4 \D f4 \D c4
  \D f2 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D f4 \D bes,4 \D bes4 \D bes4
  \D d4 \D g2 | % 6
  \once \omit Staff.TimeSignature \time 9/4 \D c,4 \D c2 \D f4 \D f4 \D f4 \D c4
  \D f2 | % 7
  \once \omit Staff.TimeSignature \time 13/4 \D g4 \D f4 \D bes,4 \D bes4 \D bes4
  \D bes2 \D f'4 \D bes,4 \D d4 \D g2. | % 8
  \D c,4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4 \D f4 \D f4 \D f4 \D c4 \D f2 | % 9

  \barNumberCheck #10
  \D bes,4 \D bes4 \D bes4 \D bes4 \D bes4 \D f'2 ( \D e4 ) \D f4 \D c2 \D f2
  \bar "|." % 10
  \once \omit Staff.TimeSignature \time 9/4 \D c4 \D c2 ( \D f4 ) \D f4 \D f4 \D
  c4 \D f2 | % 11
  \once \omit Staff.TimeSignature \time 11/4 \D bes,4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D d4 \D g2 | % 12
  \once \omit Staff.TimeSignature \time 5/2 \D c,4 \D c4 \D c2 ( \D f4 ) \D f4
  \D f4 \D c4 \D f2 | % 13
  \once \omit Staff.TimeSignature \time 3/1 \D bes,4 \D bes4 \D f'2 \D e4 \D f4
  \D c2 \D c4 \D c4 \D f2 \bar "|." % 14
  \once \omit Staff.TimeSignature \time 4/1 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D c4 \D c4 \D c4 \D f4 \D f4 \D f4 \D c4 \D f2 | % 15
  \once \omit Staff.TimeSignature \time 3/1 \D bes,4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D f'4 \D bes,4 \D d4 \D g2 | % 16
  \once \omit Staff.TimeSignature \time 15/4 \D bes,4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D f'2 \D e4 \D f4 \D c2 \D f2 \bar "|." % 17
  \once \omit Staff.TimeSignature \time 11/4 \D c4 \D c4 \D c4 \D c4 \D c4 \D f4
  \D f4 \D f4 \D c4 \D f2 | % 18
  \once \omit Staff.TimeSignature \time 7/2 \D g4 \D f4 \D bes,4 \D bes4 \D bes4
  \D bes4 \D bes4 \D bes2 ( \D f'4 ) \D bes,4 \D d4 \D g2 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 3/1 \D c,4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D f4 \D f4 \D f4 \D c4 \D f2 | % 20
  \D g4 \D f4 \D bes,4 \D bes4 \D bes2 \D bes4 \D f'4 \D bes,4 \D d4 \D g2 | % 21
  \D c,4 \D c4 \D c4 \D c4 \D c2 \D f4 \D f4 \D f4 ( \D c4 ) \D f2 | % 22
  \once \omit Staff.TimeSignature \time 11/4 \D bes,4 \D bes4 \D f'2 \D f4 \D e4
  \D f4 \D c2 \D f2 \bar "|." % 23
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D f4 \D f4 \D f4 \D c4 \D f2 | % 24
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D f4 \D bes,4 \D f'4 \D bes,4
  \D d4 \D g2 | % 25
  \once \omit Staff.TimeSignature \time 21/4 \D c,4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c2 \D f4 \D f4 \D f4 ( \D c4 ) \D
  f2 | % 26
  \once \omit Staff.TimeSignature \time 7/2 \D bes,4 \D bes4 \D f'2 \D f4 \D f4
  \D e4 \D f4 \D c2 \D c2 \D f2 \bar "|." % 27
  \once \omit Staff.TimeSignature \time 9/4 \D c4 \D c2 \D f4 \D f4 \D f4 \D c4
  \D f2 | % 28
  \once \omit Staff.TimeSignature \time 15/4 \D g4 \D f4 \D bes,4 \D bes4 \D bes4
  \D bes4 \D bes4 \D bes4 \D bes2 \D f'4 \D bes,4 \D d4 \D g2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \D bes,4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D f'2 \D f4 \D e4 \D f4 \D c2 \D f2 \bar "|." % 30
  \once \omit Staff.TimeSignature \time 11/4 \D c4 \D c2 \D c4 \D c4 \D f4 \D f4
  \D f4 \D c4 \D f2 | % 31
  \once \omit Staff.TimeSignature \time 2/1 \D bes,2 \D bes4 \D f'4 \D bes,4 \D
  d4 \D g2 | % 32
  \once \omit Staff.TimeSignature \time 13/4 \D c,4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D f4 \D f4 \D f4 \D c4 \D f2 | % 33
  \once \omit Staff.TimeSignature \time 4/1 \D bes,4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D f'2 \D e4 \D f4 \D c2 \D c2 \D f2 \bar "|."
}


% The score definition
\score {
  <<
    \new Staff = "P1" <<
      \set Staff.instrumentName = "Women"
      \context Staff <<
        \override Staff.BarLine.allow-span-bar = ##f
        \mergeDifferentlyDottedOn
        \mergeDifferentlyHeadedOn
        \context Voice = "PartPOneVoiceOne" {
          \voiceOne \PartPOneVoiceOne
        }
        \new Lyrics \lyricsto "PartPOneVoiceOne" {
          \PartPOneVoiceOneLyricsOne
        }
        \context Voice = "PartPOneVoiceTwo" {
          \voiceTwo \PartPOneVoiceTwo
        }
      >>
    >>
    \new Staff = "P2" <<
      \set Staff.instrumentName = "Men"
      \context Staff <<
        \override Staff.BarLine.allow-span-bar = ##f
        \mergeDifferentlyDottedOn
        \mergeDifferentlyHeadedOn
        \context Voice = "PartPTwoVoiceOne" {
          \voiceOne \PartPTwoVoiceOne
        }
        \context Voice = "PartPTwoVoiceTwo" {
          \voiceTwo \PartPTwoVoiceTwo
        }
      >>
    >>
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}

