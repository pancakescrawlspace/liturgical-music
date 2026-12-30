\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/blagosloven_esi_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Благословен еси, Господи"
  subsubtitle = "глас 5"
  composer = \markup \right-column { "Знаменный распев" "тропари воскресны по непорочных" }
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
  \clef "treble" \once \omit Staff.TimeSignature \time 6/1 \key f \major f1 \U g4
  ( \U f4 ) \U g4 ( \U a4 ) bes1 \D bes4 ( \U a4 ) \U g2 \U a2 \U a2 \U g2 ( \U
  g4 \U a4 ) | \break % 1
  \once \omit Staff.TimeSignature \time 15/2 \D bes2 \D c4 ( \D bes4 ) \U a4 (
  \D bes4 \D c2 ) \D bes2 ( \U a2 ) \D bes4 ( \U g4 ) \U a4 ( \D bes4 ) \D c2 (
  \D bes2 ) \U a2 \U a2 \U a2 g1 \bar "||" \break % 2
  \once \omit Staff.TimeSignature \time 13/2 \D bes2 \D bes2 \D bes2 \D bes2 \D
  bes2 \D bes2 \D c4 ( \D bes4 ) \U a4 ( \D bes4 \D c2 ) \D bes2 ( \U a2 ) \U a4
  ( \D bes4 \D c2 ) | \break % 3
  \D bes2 \D bes2 \D bes2 \D bes4 ( \U a4 ) \U g2 \U a2. ( \U g4 ) \U e4 ( \U f4
  ) g1 \D bes2 \D bes2 \D bes2 | \break % 4
  \D bes2 \D bes2 \D bes2 \D bes2 \D bes2 \D bes2 \D c4 ( \D bes4 ) \U a4 ( \D
  bes4 \D c2 ) \D bes2 ( \U a2 ) \D bes4 ( \U g4 ) \U a4 ( \D bes4 ) | \break % 5
  \D c2 \D bes2 \D bes2 \D bes2 \D bes4 ( \U a4 ) \U g2 \U a2. ( \U f4 \U e4 \U
  f4 ) g1 \D bes2 \D bes4 ( \U g4 ) | \break % 6
  \U a4 ( \D bes4 \D c2 ) \D bes2 ( \U a2 ) \U g4 ( \U a4 \D bes2 ) \U a2 \D c2
  ( a1 \U g4 ) \U f4 ( g1 ) ^\markup \italic "Припев:" \bar "||" \break % 7
  \once \omit Staff.TimeSignature \time 6/1 \U a4 ( \D bes4 ) \D c2 \U a4 ( \D
  bes4 \D c2 ) \D bes2 ( \U a2 ) \U a4 ( \D bes4 \D c2 ) \D bes2 \D bes2 \D bes2
  \D bes4 ( \U a4 ) | \break % 8
  \once \omit Staff.TimeSignature \time 7/1 \U g2 a1 g1 \U a2 ( \D bes2 ) \U g2
  \U g2 \U g4 ( \U f4 \U g4 \U a4 ) \D bes2 \D bes4 ( \U a4 ) \U g2 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 6/1 \U a2. ( \U f4 ) \U e4 ( \U f4 ) g1
  \U g2 \D bes2 \D bes2 \D bes2 \D bes2 \D bes2 \D c4 ( \D bes4 ) | \break % 10
  \U a4 ( \D bes4 \D c2 ) \D bes2 ( \U a2 ) \U a4 ( \U g4 ) \U a4 ( \D bes4 ) \D
  c2 \D bes2 \D bes4 ( \U a4 ) \U g2 \U a2. ( \U f4 ) | \break % 11
  \once \omit Staff.TimeSignature \time 7/1 \U e4 ( \U f4 ) g1 \D bes2 \D bes2
  \D bes2 \D bes2 \D bes2 ^\fermata \D bes2 \D bes2 \D bes2 \D c4 ( \D bes4 ) \U
  a4 ( \D bes4 \D c2 ) | \break % 12
  \once \omit Staff.TimeSignature \time 15/2 \D bes2 ( \U a2 ) \U g4 ( \U a4 \D
  bes4 \U a4 ) bes1 \U g2 \D bes2. ( \U g4 ) \U a4 ( \D bes4 ) \D c2 a1 g1
  ^\markup \italic "Припев:" \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 11/2 \D bes2 \D c4 ( \D bes4 ) \U a4 (
  \D bes4 \D c2 ) \D bes2 ( \U a2 ) \D bes4 ( \U g4 ) \U a4 ( \D bes4 ) \D c2 \D
  bes2 \D bes4 ( \U a4 ) | \break % 14
  \once \omit Staff.TimeSignature \time 13/2 \U g2 \D bes2 \D bes2 \D bes2 \D
  bes2 \D bes2 \D bes2 \D bes2 \D bes4 ( \U a4 ) \U g2 \U a2. ( \U g4 ) \U a2 | \break % 15
  \once \omit Staff.TimeSignature \time 11/2 \U e4 ( \U f4 ) g1 \U g4 ( \U f4 )
  \U g4 ( \U a4 ) \D bes2 ^\fermata \D bes4 ( \U g4 ) \U a4 ( \D bes4 \D c2 ) \D
  c4 ( \D bes4 ) \U a4 ( \D bes4 ) | \break % 16
  \once \omit Staff.TimeSignature \time 6/1 \D c2 \D bes2 ( \U a2 ) \U a4 ( \D
  bes4 ) \D c2 \D bes2 \D bes2 \D bes2 \D bes4 ( \U a4 ) \U g2 a1 | \break % 17
  \U g2 \U a2 \U a2 g1 \D bes2 \D bes4 ( \U g4 ) \U a4 ( \D bes4 \D c2 ) \D c2
  \D bes2 \D bes4 ( \U a4 ) | \break % 18
  \once \omit Staff.TimeSignature \time 5/1 \U g2 bes1 \U a4 ( \D bes4 ) \D c2 a1
  ( \U g4 ) \U f4 ( g1 ) ^\markup \italic "Припев:" \bar "||" \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 6/1 \D bes2 \D bes4 ( \U g4 ) \U a4 ( \D
  bes4 ) \D c2 \D c2 \D c4 ( \D bes4 ) \U a2 bes1 \U a4 ( \D bes4 \D c2 ) \D bes4
  ( \U a4 ) | \break % 20
  \U g2 a1 \U a2 \U g2. ( \U a4 ) \D bes2 \D bes2 \D bes2 \D bes2 \D bes2 \D bes2
  | \break % 21
  \once \omit Staff.TimeSignature \time 11/2 \D bes2 \D bes4 ( \U a4 ) \U g2 \U
  a2. ( \U g4 \U e4 \U f4 ) g1 \U g4 ( \U a4 \D bes2 ) \D bes2 | \break % 22
  \once \omit Staff.TimeSignature \time 13/2 \D bes2 \D bes2 \D bes2 \D bes2 \D
  c4 ( \D bes4 ) \U a4 ( \D bes4 \D c2 ) \D bes2 ( \U a2 ) \U a4 ( \D bes4 ) \D
  c2 \D bes2 \D bes2 | \break % 23
  \once \omit Staff.TimeSignature \time 6/1 \D bes2 \D bes2 \D bes2 \D bes4 ( \U
  a4 ) \U g2 \U a2. ( \U f4 ) \U e4 ( \U f4 ) g1 \D bes2 \U g4 ( \U a4 ) | \break % 24
  \once \omit Staff.TimeSignature \time 7/1 \D bes2 ( \D c2 ) bes1 \U a4 ( \D
  bes4 ) c1 \U a4 ( \D bes4 ) \D c2 a1 ( \U g4 ) \U f4 ( g1 ) \bar "||" \break % 25
  \once \omit Staff.TimeSignature \time 17/4 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D bes4 \U bes8 [ \U a8 ] \U g4 \U a2 g1 \bar
  "||" \break % 26
  \once \omit Staff.TimeSignature \time 11/2 \D bes2 \D bes4 ( \U g4 ) \U a4 (
  \D bes4 \D c2 ) \D c4 ( \D bes4 ) \U a2 bes1 \D bes4 ( \U g4 ) \U a4 ( \D bes4
  ) \D c2 | \break % 27
  \once \omit Staff.TimeSignature \time 7/1 \D bes2 \D bes2 \D bes2 \D bes2 \D
  bes2 \D bes4 ( \U a4 ) \U g2 a1 g1 \U g2 bes1 | \break % 28
  \once \omit Staff.TimeSignature \time 13/2 \U a4 ( \D bes4 ) \D c2 \D bes2 (
  \U a2 ) \U a4 ( \U g4 ) \U a4 ( \D bes4 ) \D c2 ( \D bes2 ) \U a2 \U a2 \U a2
  g1 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 6/1 \U g4 ( \U f4 ) \U g4 ( \U a4 ) \D
  bes2 \D bes2 \D c4 ( \D bes4 ) \U a4 ( \D bes4 \D c2 ) \D bes2 \U g4 ( \U a4
  \D bes4 \U a4 ) bes1 | \break % 30
  \once \omit Staff.TimeSignature \time 9/2 bes1 \U a4 ( \D bes4 ) \D c2 \D bes2
  ( \U a2 ) \U a2 g1 \bar "||" \break % 31
  \once \omit Staff.TimeSignature \time 17/4 \U g4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \U a8 [ \U g8 ] \U f4 g1
  \bar "||" \break % 32
  \once \omit Staff.TimeSignature \time 13/2 \U g4 ( \U f4 ) \U g4 ( \U a4 ) bes1
  \D c4 ( \D bes4 ) \U a4 ( \D bes4 \D c2 ) bes1 \U a4 ( \D bes4 ) \D c2 \D bes2
  \D bes4 ( \U a4 ) | \break % 33
  \once \omit Staff.TimeSignature \time 6/1 \U g4 ( \U a4 ) \D bes2 \D bes2 \D
  bes2 \D bes2 \D bes2 \U a2 \U g2 f1 \D bes2 \D bes2 | \break % 34
  \once \omit Staff.TimeSignature \time 5/1 \D c4 ( \D bes4 ) \U a4 ( \D bes4 \D
  c2 ) \D bes2 ( \U a2 ) \U a4 ( \D bes4 ) \D c2 \D bes2 \D bes2 \D bes2 | \break % 35
  \once \omit Staff.TimeSignature \time 11/2 \U a4 ( \U g4 ) \U f4 ( \U g4 ) \U
  a2 \U a2 g1 \D bes2 \D bes2 \D bes2 \D bes2 \D bes4 ( \U g4 ) | \break % 36
  \once \omit Staff.TimeSignature \time 6/1 \D c2 \D bes2 bes1 \D bes4 ( \U g4 )
  a1 g1 \D bes4 ( \U g4 ) \U a4 ( \D bes4 ) \D c2 | \break % 37
  \once \omit Staff.TimeSignature \time 8/1 \D bes2 \D bes4 ( \U a4 ) \U g4 ( \U
  a4 \D bes2 ) \D bes2 \U a4 ( \D bes4 ) c1 \U a2 \U a2 \U a2 a1 ( \U g4 \U f4 g1
  ) \bar "||" \break % 38
  \once \omit Staff.TimeSignature \time 4/1 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4
  \D bes2 | \break % 39

  \barNumberCheck #40
  \once \omit Staff.TimeSignature \time 7/2 \D bes4 \D bes4 \D bes4 \D bes4 \D c4
  ( \D bes4 \U a4 \D bes4 \D c2 ) \D bes2 ( \U a2 ) \bar "||" \break % 40
  \once \omit Staff.TimeSignature \time 9/2 \U a4 ( \D bes4 ) \D c2 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4
  \D bes4 \D bes2 | \break % 41
  \once \omit Staff.TimeSignature \time 4/1 \D bes4 \D bes4 \D bes4 ( \U a4 ) \U
  g2 \U f4 ( \U a4 \U g4 \U f4 \U e4 \U f4 ) g1 \bar "||" \break % 42
  \once \omit Staff.TimeSignature \time 19/4 \D bes4 ( \U g4 ) \U a4 ( \D bes4 )
  \D c2 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4
  \D bes4 \D bes4 \D bes2 | \break % 43
  \once \omit Staff.TimeSignature \time 7/1 \D bes2 \D bes4 ( \U g4 ) \U a4 ( \D
  bes4 ) \D c2 ( \D bes4 \U a4 ) \U g4 ( \U a4 \D bes2 \U a4 \D bes4 \D c2 a1 \U
  g4 ) \U f4 ( g1 ) \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бла" -- "го" __ \skip1 "сло" __ \skip1 "вен" "е" __ \skip1 "си" "Го" -- "спо"
  -- "ди," __ \skip1 \skip1 "на" -- "у" __ \skip1 "чи" __ \skip1 \skip1 "мя" __
  \skip1 "о" __ \skip1 "пра" __ \skip1 "вда" __ \skip1 "ни" -- "ем" "Тво" --
  "им." "А" -- "нгель" -- "ский" "со" -- "бор" "у" -- "ди" __ \skip1 "ви" __
  \skip1 \skip1 "ся," __ \skip1 "зря" __ \skip1 \skip1 "Те" -- "бе" "в мер" --
  "твых" __ \skip1 "вме" -- "ни" __ \skip1 "вша" __ \skip1 "ся," "сме" -- "ртну"
  -- "ю" "же," "Спа" -- "се," "кре" -- "пость" "ра" -- "зо" __ \skip1 "ри" __
  \skip1 \skip1 "вша," __ \skip1 "и" __ \skip1 "с со" __ \skip1 "бо" -- "ю" "А"
  -- "да" -- "ма" __ \skip1 "во" -- "здви" __ \skip1 \skip1 \skip1 "гша," "и"
  "от" __ \skip1 "а" __ \skip1 \skip1 "да" __ \skip1 "вся" __ \skip1 \skip1
  "сво" -- "бо" __ \skip1 \skip1 "ждша." __ \skip1 "По" __ \skip1 "что" "ми" __
  \skip1 \skip1 "ра" __ \skip1 "с" "ми" __ \skip1 "лос" -- "ти" -- "вны" -- "ми"
  __ \skip1 "сле" -- "за" -- "ми," "О" __ \skip1 "у" -- "че" -- "ни" __ \skip1
  \skip1 \skip1 "цы," "ра" __ \skip1 "ство" -- "ря" __ \skip1 "е" __ \skip1
  "те;" "бли" -- "ста" -- "яй" -- "ся" "во" "гро" -- "бе" __ \skip1 "а" __
  \skip1 \skip1 "нгел" __ \skip1 "ми" __ \skip1 "ро" __ \skip1 "но" -- "си" --
  "цам" __ \skip1 "ве" -- "ща" __ \skip1 \skip1 \skip1 "ше:" "ви" -- "ди" --
  "те" "вы" "гроб" "и" "у" -- "ра" -- "зу" __ \skip1 "ме" __ \skip1 \skip1
  "йте," __ \skip1 "Спас" __ \skip1 \skip1 \skip1 "бо" "во" -- "скре" __ \skip1
  "се" __ \skip1 "от" "гро" -- "ба." "Зе" -- "ло" __ \skip1 "ра" __ \skip1
  \skip1 "но" __ \skip1 "ми" __ \skip1 "ро" __ \skip1 "но" -- "си" -- "цы" __
  \skip1 "те" -- "ча" -- "ху" "ко" "гро" -- "бу" "Тво" -- "е" -- "му" __ \skip1
  "ры" -- "да" __ \skip1 "ю" -- "щы" __ \skip1 "я," "но" __ \skip1 "пре" __
  \skip1 "дста" "к" "ним" "а" __ \skip1 \skip1 "нгел" __ \skip1 "и" __ \skip1
  "ре" -- "че:" __ \skip1 "ры" __ \skip1 "да" -- "ни" -- "я" "вре" -- "мя" __
  \skip1 "пре" -- "ста," "не" "пла" -- "чи" -- "те," "во" -- "скре" __ \skip1
  "се" __ \skip1 \skip1 "ни" -- "е" "же" __ \skip1 "а" -- "по" -- "сто" __
  \skip1 "лом" "рцы" __ \skip1 "те." __ \skip1 "Ми" -- "ро" __ \skip1 "но" __
  \skip1 \skip1 "си" -- "цы" __ \skip1 "же" -- "ны," "с" "ми" __ \skip1 "ры" __
  \skip1 "при" -- "ше" -- "дши" -- "я" __ \skip1 "ко" "гро" -- "бу" "Тво" -- "е"
  -- "му" "Спа" -- "се," __ \skip1 "ры" -- "да" __ \skip1 \skip1 \skip1 "ху,"
  "а" __ \skip1 \skip1 "нгел" "же" "к ним" "ре" -- "че," "гла" __ \skip1 "го" __
  \skip1 \skip1 "ля:" __ \skip1 "что" __ \skip1 "с" "мертвы" -- "ми" "жи" --
  "ва" -- "го" "по" __ \skip1 "мы" -- "шля" __ \skip1 "е" __ \skip1 "те;" "я" --
  "ко" __ \skip1 "Бог" __ \skip1 "бо" "во" __ \skip1 "скре" -- "се" __ \skip1
  "от" "гро" __ \skip1 "ба." __ \skip1 "Сла" -- "ва" "О" -- "тцу," "и" "Сы" --
  "ну," "и" "Свя" -- "то" __ \skip1 "му" "Ду" -- "ху:" "По" -- "кло" __ \skip1
  "ни" __ \skip1 \skip1 "мся" __ \skip1 "О" -- "тцу," "и" __ \skip1 "Е" __
  \skip1 "го" "Сы" -- "но" -- "ви," "и" "Свя" -- "то" __ \skip1 "му" "Ду" --
  "ху," "Свя" -- "тей" "Тро" __ \skip1 "и" -- "це" __ \skip1 "во" __ \skip1 "е"
  __ \skip1 "ди" __ \skip1 "ном" "су" -- "ще" -- "стве," "с се" __ \skip1 "ра"
  __ \skip1 "фи" -- "мы" "зо" __ \skip1 "ву" __ \skip1 \skip1 "ще:" "Свят" __
  \skip1 \skip1 \skip1 "Свят," "Свят," "е" __ \skip1 "си" "Го" __ \skip1 "спо"
  -- "ди." "И" "ны" -- "не," "и" "при" -- "сно," "и" "во" "ве" -- "ки" "ве" --
  "ков." __ \skip1 "А" -- "минь." "Жи" __ \skip1 "зно" __ \skip1 "да" -- "вца"
  __ \skip1 "ро" __ \skip1 \skip1 "ждши," "гре" __ \skip1 "ха," "Де" -- "во," __
  \skip1 "А" __ \skip1 "да" -- "ма" "и" -- "зба" -- "ви" -- "ла" "е" -- "си,"
  "ра" -- "дость" "же" __ \skip1 "Е" __ \skip1 \skip1 "ве" __ \skip1 "в пе" __
  \skip1 "ча" -- "ли" "ме" -- "сто" "по" __ \skip1 "да" __ \skip1 "ла" "е" --
  "си:" "па" -- "дши" -- "я" "же" "от" __ \skip1 "жи" -- "зни," "к сей" "на" __
  \skip1 "пра" -- "ви," "из" __ \skip1 "Те" __ \skip1 "бе" "во" -- "пло" __
  \skip1 "ти" __ \skip1 \skip1 "вый" -- "ся" __ \skip1 "Бог" "и" "че" -- "ло" --
  "век." __ \skip1 \skip1 \skip1 "А" -- "лли" -- "лу" -- "и" -- "а," "а" --
  "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла" -- "ва"
  "Те" -- "бе" "Бо" __ \skip1 \skip1 \skip1 \skip1 "же." __ \skip1 "А" __ \skip1
  "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли"
  -- "лу" -- "и" -- "а," "сла" -- "ва" "Те" __ \skip1 "бе" "Бо" __ \skip1 \skip1
  \skip1 \skip1 \skip1 "же." "А" __ \skip1 "лли" __ \skip1 "лу" -- "и" -- "а,"
  "а" -- "лли" -- "лу" -- "и" -- "а," "а" -- "лли" -- "лу" -- "и" -- "а," "сла"
  -- "ва" __ \skip1 "Те" __ \skip1 "бе" __ \skip1 \skip1 "Бо" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "же." __ \skip1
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

