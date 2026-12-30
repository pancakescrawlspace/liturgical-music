\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/irmosy_vodu_proshed_kpds42.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Воду прошед"
  subtitle = "Глас 8"
  composer = "Греческий распев"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 5/2 \key f \major \U bes4
  ^\markup \bold "Песнь 1" \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 ( \U bes4 )
  \U a2 | % 1
  \once \omit Staff.TimeSignature \time 3/2 \U bes4 \U c4 \U d4 \U d4 \U d4 \U c4
  | \break % 2
  \U d4 ( \U es4 ) \U d4 \U c4 \U bes2 | % 3
  \once \omit Staff.TimeSignature \time 11/4 \U bes4 \U bes4 \U bes4 \U bes4 \U
  bes4 \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | \break % 4
  \once \omit Staff.TimeSignature \time 5/1 \U c4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d4 \U c2 ( \U bes4 ) \U a4 \U bes2 \U bes2 a1 \bar "||" \break % 5
  \once \omit Staff.TimeSignature \time 7/2 \U g4 ^\markup \bold "Песнь 3" \U
  bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4
  \U a2 | % 6
  \once \omit Staff.TimeSignature \time 5/4 \U c4 \U d2 \U d4 \U c4 | \break % 7
  \once \omit Staff.TimeSignature \time 4/4 \U d4 \U c4 \U bes2 | % 8
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U a4 \U bes2 \U bes4 \U bes4
  \U a4 \U c4 \U c4 \U bes4 \U a2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/4 \U c4 \U d4 \U d4 | \break % 10
  \once \omit Staff.TimeSignature \time 5/2 \U d4 \U d4 \U d4 \U d4 \U d4 \U c4
  \U d4 \U c4 \U bes2 | % 11
  \once \omit Staff.TimeSignature \time 15/4 \U c4 \U d4 \U d4 \U d4 \U d4 \U c2
  ( \U bes4 ) \U a4 \U bes2 a1 \bar "||" \break % 12
  \once \omit Staff.TimeSignature \time 9/4 \U g4 ^\markup \bold "Песнь 4" \U
  bes2 \U a4 ( \U c4 ) \U c4 \U bes4 \U a2 | % 13
  \once \omit Staff.TimeSignature \time 11/4 \U c4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U c4 \U d4 \U c4 \U bes2 | \break % 14
  \once \omit Staff.TimeSignature \time 2/1 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U
  bes4 \U a2 | % 15
  \once \omit Staff.TimeSignature \time 7/2 \U d4 \U d4 \U c2 \U bes4 \U a4 \U
  bes2 \U bes4 \U bes4 a1 \bar "||" \break % 16
  \once \omit Staff.TimeSignature \time 4/1 \U g4 ^\markup \bold "Песнь 5" \U a4
  \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U
  c4 \U bes4 \U a2 | % 17
  \once \omit Staff.TimeSignature \time 5/4 \U c4 \U d4 \U d4 \U d4 \U d4 | \break % 18
  \once \omit Staff.TimeSignature \time 2/1 \U d2 \U d4 \U c4 \U d4 \U c4 \U bes2
  | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 17/4 \U c4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U c2 ( \U bes4 ) \U a4 \U bes2 a1 \bar "||" \break % 20
  \once \omit Staff.TimeSignature \time 11/4 \U g4 ^\markup \bold "Песнь 6" \U
  bes4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 21
  \once \omit Staff.TimeSignature \time 13/4 \U bes4 \U c4 \U d4 \U d4 \U d4 \U
  d4 \U c4 \U d4 ( \U es4 ) \U d4 \U c4 \U bes2 | \break % 22
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U a4 \U bes4 \U bes4 \U bes4
  \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 23
  \U bes4 \U c4 \U d4 \U d4 \U d2 \U d4 \U c4 \U d4 \U c4 \U bes2 | \break % 24
  \U g4 \U a4 \U bes4 \U bes4 \U bes2 \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | % 25
  \once \omit Staff.TimeSignature \time 13/4 \U d4 \U d4 \U c2 \U c4 \U bes4 \U
  a4 \U bes2 a1 \bar "||" \break % 26
  \once \omit Staff.TimeSignature \time 3/1 \U g4 ^\markup \bold "Песнь 7" \U g4
  \U a4 \U bes4 \U bes4 \U bes4 \U a4 \U c4 \U c4 \U bes4 \U a2 | % 27
  \once \omit Staff.TimeSignature \time 2/1 \U bes4 \U c4 \U d4 \U es4 \U d4 \U
  c4 \U bes2 | \break % 28
  \once \omit Staff.TimeSignature \time 21/4 \U g4 \U g4 \U a4 \U bes4 bes\breve
  \U bes4 \U bes2 \U a4 \U c4 \U c4 ( \U bes4 ) \U a2 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \U d4 \U d4 \U c2 \U c4 \U c4 \U bes4
  \U a4 \U bes2 \U bes2 a1 \bar "||" \break % 30
  \once \omit Staff.TimeSignature \time 9/4 \U g4 ^\markup \bold "Песнь 8" \U
  bes2 \U a4 ( \U c4 ) \U c4 \U bes4 \U a2 | % 31
  \once \omit Staff.TimeSignature \time 13/4 \U c4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U c4 \U d4 ( \U es4 ) \U d4 \U c4 \U bes2 | \break % 32
  \once \omit Staff.TimeSignature \time 19/4 \U c4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U c2 \U bes4 \U a4 \U bes2 \U bes2 a1 \bar "||" \break % 33
  \once \omit Staff.TimeSignature \time 17/4 \U g4 ^\markup \bold "Песнь 9" \U
  bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes2 \U a4 \U
  c4 \U c4 \U bes4 \U a2 | % 34
  \once \omit Staff.TimeSignature \time 5/4 \U c4 \U d4 \U d4 \U d4 \U d4 | \break % 35
  \once \omit Staff.TimeSignature \time 2/1 \U d4 \U d4 \U d4 \U c4 \U d4 \U c4
  \U bes2 | % 36
  \once \omit Staff.TimeSignature \time 9/2 \U c4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U c2 \U bes4 \U a4 \U bes2 \U bes2 a1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Во́" -- "ду" "про" -- "ше́д," "я́" -- "ко" "су́" __ \skip1 "шу," "и" "е" --
  "ги́" -- "пет" -- "ска" -- "го" "зла" __ \skip1 "и" -- "збе" -- "жа́в," "и" --
  "зра" -- "и" -- "льтя́" -- "нин" "во" -- "пи" -- "я́" __ \skip1 "ше:" "И" --
  "зба́" -- "ви" -- "те" -- "лю" "и" "Бо́" -- "гу" "на́" __ \skip1 "ше" -- "му"
  "по" -- "и́м." "Не" -- "бе́" -- "сна" -- "го" "кру́" -- "га" "ве" -- "рхо" --
  "тво́" -- "рче," "Го́" -- "спо" -- "ди," "и" "Це́" -- "ркве" "Зи" -- "жди́" --
  "те" -- "лю," "Ты" "ме" -- "не́" "у" -- "тве" -- "рди́" "в лю" -- "бви́" "Тво"
  -- "е́й," "же" -- "ла́" -- "ний" "кра́" -- "ю," "ве́" -- "рных" "у" -- "тве"
  -- "ржде́" -- "ни" -- "е," "Е" -- "ди́" -- "не" "Че" -- "ло" -- "ве" __ \skip1
  "ко" -- "лю́" -- "бче." "У" -- "слы́" -- "шах," __ \skip1 "Го́" -- "спо" --
  "ди," "смо" -- "тре́" -- "ни" -- "я" "Тво" -- "е" -- "го́" "та́" -- "и" --
  "нство," "ра" -- "зу" -- "ме́х" "де" -- "ла́" "Тво" -- "я" "и" "про" -- "сла́"
  -- "вих" "Тво" -- "е́" "Бо" -- "же" -- "ство́." "Про" -- "све" -- "ти́" "нас"
  "по" -- "ве" -- "ле́" -- "ни" -- "и" "Тво" -- "и́" -- "ми," "Го" -- "спо" --
  "ди," "и" "мы́" -- "шце" -- "ю" "Тво" -- "е" -- "ю" "вы" -- "со́" -- "ко" --
  "ю" "Твой" "мир" "по" -- "даждь" "нам," "Че" -- "ло" -- "ве" __ \skip1 "ко" --
  "лю́" -- "бче." "Мо" -- "ли́" -- "тву" "про" -- "ли" -- "ю́" "ко" "Го" --
  "спо" -- "ду" "и" "То" -- "му" "во" -- "зве" -- "щу́" "пе" -- "ча́" __ \skip1
  "ли" "мо" -- "я," "я" -- "ко" "зол" "ду" -- "ша" "мо" -- "я" "и" -- "спо́" --
  "лни" -- "ся" "и" "жи" -- "вот" "мой" "а" -- "ду" "при" -- "бли" -- "жи" --
  "ся," "и" "мо" -- "лю́" -- "ся," "я" -- "ко" "И" -- "о́" __ \skip1 "на:" "от"
  "тли," "Бо" -- "же," "во" -- "зве" -- "ди" "мя." "От" "И" -- "у" -- "де́" --
  "и" "до" -- "ше́" -- "дше," "о" -- "тро" -- "цы" "в Ва" -- "ви" -- "ло́" --
  "не" "и" -- "но" -- "гда" "ве" -- "ро" -- "ю" "Тро" --
  "ическою пламень пещный" "по" -- "пра́" -- "ша," "по" -- "ю́" __ \skip1 "ще:"
  "о" -- "тцев" "Бо" -- "же," "бла" -- "го" -- "сло" -- "ве́н" "е" -- "си." "Ца"
  -- "ря" "Не" __ \skip1 "бе́" -- "сна" -- "го," "Е" -- "го" -- "же" "по" --
  "ю́т" "во́" -- "и" "А́" __ \skip1 "нге" -- "льсти" -- "и," "хва" -- "ли" --
  "те" "и" "пре" -- "во" -- "зно" -- "си́" -- "те" "во" "вся" "ве" -- "ки." "Во"
  -- "и́" -- "сти" -- "нну" "Бо" -- "го" -- "ро́" -- "ди" -- "цу," "Тя" "и" --
  "спо" -- "ве́" -- "ду" -- "ем," "спа" -- "се́н" -- "ни" -- "и" "То" -- "бо" --
  "ю," "Де" -- "во" "Чи" -- "ста" -- "я," "с Бе" -- "зпло́" -- "тны" -- "ми"
  "ли" -- "ки" "Тя" "ве" -- "ли" -- "ча́" -- "ю" -- "ще."
}

PartPOneVoiceTwo = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 5/2 \key f \major \D g4
  \D g4 \D g4 \D g4 \D f4 \D a4 \D a4 ( \D g4 ) \D f2 | % 1
  \once \omit Staff.TimeSignature \time 3/2 \D g4 \D a4 \D bes4 \D bes4 \D bes4
  \D a4 | % 2
  \D bes4 ( \D c4 ) \D bes4 \D a4 \D g2 | % 3
  \once \omit Staff.TimeSignature \time 11/4 \D g4 \D g4 \D g4 \D g4 \D g4 \D f4
  \D a4 \D a4 ( \D g4 ) \D f2 | % 4
  \once \omit Staff.TimeSignature \time 5/1 \D a4 \D bes4 \D bes4 \D bes4 \D bes4
  \D bes4 \D bes4 \D bes4 \D a2 ( \D g4 ) \D f4 \D g2 \D g2 f1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 7/2 \D e4 \D g4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D f4 \D a4 \D a4 \D g4 \D f2 | % 6
  \once \omit Staff.TimeSignature \time 5/4 \D a4 \D bes2 \D bes4 \D a4 | % 7
  \once \omit Staff.TimeSignature \time 4/4 \D bes4 \D a4 \D g2 | % 8
  \once \omit Staff.TimeSignature \time 3/1 \D e4 \D f4 \D g2 \D g4 \D g4 \D f4
  \D a4 \D a4 \D g4 \D f2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/4 \D a4 \D bes4 \D bes4 | % 10
  \once \omit Staff.TimeSignature \time 5/2 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D a4 \D bes4 \D a4 \D g2 | % 11
  \once \omit Staff.TimeSignature \time 15/4 \D a4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D a2 ( \D g4 ) \D f4 \D g2 f1 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 9/4 \D e4 \D g2 \D f4 ( \D a4 ) \D a4 \D
  g4 \D f2 | % 13
  \once \omit Staff.TimeSignature \time 11/4 \D a4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D a4 \D bes4 \D a4 \D g2 | % 14
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D g4 \D f4 \D a4 \D a4 \D g4
  \D f2 | % 15
  \once \omit Staff.TimeSignature \time 7/2 \D bes4 \D bes4 \D a2 \D g4 \D f4 \D
  g2 \D g4 \D g4 f1 \bar "||" % 16
  \once \omit Staff.TimeSignature \time 4/1 \D e4 \D f4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D g4 \D g4 \D f4 \D a4 \D a4 \D g4 \D f2 | % 17
  \once \omit Staff.TimeSignature \time 5/4 \D a4 \D bes4 \D bes4 \D bes4 \D bes4
  | % 18
  \once \omit Staff.TimeSignature \time 2/1 \D bes2 \D bes4 \D a4 \D bes4 \D a4
  \D g2 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 17/4 \D a4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D a2 ( \D g4 ) \D f4 \D g2 f1 \bar "||" % 20
  \once \omit Staff.TimeSignature \time 11/4 \D e4 \D g4 \D g4 \D g4 \D g4 \D f4
  \D a4 \D a4 \D g4 \D f2 | % 21
  \once \omit Staff.TimeSignature \time 13/4 \D g4 \D a4 \D bes4 \D bes4 \D bes4
  \D bes4 \D a4 \D bes4 ( \D c4 ) \D bes4 \D a4 \D g2 | % 22
  \once \omit Staff.TimeSignature \time 3/1 \D e4 \D f4 \D g4 \D g4 \D g4 \D g4
  \D f4 \D a4 \D a4 \D g4 \D f2 | % 23
  \D g4 \D a4 \D bes4 \D bes4 \D bes2 \D bes4 \D a4 \D bes4 \D a4 \D g2 | % 24
  \D e4 \D f4 \D g4 \D g4 \D g2 \D f4 \D a4 \D a4 ( \D g4 ) \D f2 | % 25
  \once \omit Staff.TimeSignature \time 13/4 \D bes4 \D bes4 \D a2 \D a4 \D g4
  \D f4 \D g2 f1 \bar "||" % 26
  \once \omit Staff.TimeSignature \time 3/1 \D e4 \D e4 \D f4 \D g4 \D g4 \D g4
  \D f4 \D a4 \D a4 \D g4 \D f2 | % 27
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D a4 \D bes4 \D c4 \D bes4 \D
  a4 \D g2 | % 28
  \once \omit Staff.TimeSignature \time 21/4 \D e4 \D e4 \D f4 \D g4 g\breve \D
  g4 \D g2 \D f4 \D a4 \D a4 ( \D g4 ) \D f2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \D bes4 \D bes4 \D a2 \D a4 \D a4 \D
  g4 \D f4 \D g2 \D g2 f1 \bar "||" % 30
  \once \omit Staff.TimeSignature \time 9/4 \D e4 \D g2 \D f4 ( \D a4 ) \D a4 \D
  g4 \D f2 | % 31
  \once \omit Staff.TimeSignature \time 13/4 \D a4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D a4 \D bes4 ( \D c4 ) \D bes4 \D a4 \D g2 | % 32
  \once \omit Staff.TimeSignature \time 19/4 \D a4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D a2 \D g4 \D f4 \D g2 \D g2 f1 \bar "||" % 33
  \once \omit Staff.TimeSignature \time 17/4 \D e4 \D g4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D g4 \D g2 \D f4 \D a4 \D a4 \D g4 \D f2 | % 34
  \once \omit Staff.TimeSignature \time 5/4 \D a4 \D bes4 \D bes4 \D bes4 \D bes4
  | % 35
  \once \omit Staff.TimeSignature \time 2/1 \D bes4 \D bes4 \D bes4 \D a4 \D bes4
  \D a4 \D g2 | % 36
  \once \omit Staff.TimeSignature \time 9/2 \D a4 \D bes4 \D bes4 \D bes4 \D bes4
  \D bes4 \D a2 \D g4 \D f4 \D g2 \D g2 f1 \bar "|."
}

PartPTwoVoiceOne = \relative e' {
  \clef "bass" \once \omit Staff.TimeSignature \time 5/2 \key f \major \U e4 \U
  e4 \U e4 \U e4 \U f4 \U f4 \U f4 ( \U c4 ) \U c2 | % 1
  \once \omit Staff.TimeSignature \time 3/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  | % 2
  \U f2 \U f4 \U fis4 \U d2 | % 3
  \once \omit Staff.TimeSignature \time 11/4 \U e4 \U e4 \U e4 \U e4 \U e4 \U f4
  \U f4 \U f4 ( \U c4 ) \U c2 | % 4
  \once \omit Staff.TimeSignature \time 5/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f2 ( \U c4 ) \U c4 \U e2 \U e2 c1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 7/2 \U c4 \U e4 \U e4 \U e4 \U e4 \U e4
  \U e4 \U e4 \U f4 \U f4 \U f4 \U c4 \U c2 | % 6
  \once \omit Staff.TimeSignature \time 5/4 \U f4 \U f2 \U f4 \U f4 | % 7
  \once \omit Staff.TimeSignature \time 4/4 \U f4 \U fis4 \U d2 | % 8
  \once \omit Staff.TimeSignature \time 3/1 \U c4 \U c4 \U e2 \U e4 \U e4 \U f4
  \U f4 \U f4 \U c4 \U c2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/4 \U f4 \U f4 \U f4 | % 10
  \once \omit Staff.TimeSignature \time 5/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U fis4 \U d2 | % 11
  \once \omit Staff.TimeSignature \time 15/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2
  ( \U c4 ) \U c4 \U e2 c1 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 9/4 \U c4 \U e2 \U f2 \U f4 \U c4 \U c2
  | % 13
  \once \omit Staff.TimeSignature \time 11/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U fis4 \U d2 | % 14
  \once \omit Staff.TimeSignature \time 2/1 \U e4 \U e4 \U f4 \U f4 \U f4 \U c4
  \U c2 | % 15
  \once \omit Staff.TimeSignature \time 7/2 \U f4 \U f4 \U f2 \U c4 \U c4 \U e2
  \U e4 \U e4 c1 \bar "||" % 16
  \once \omit Staff.TimeSignature \time 4/1 \U c4 \U c4 \U e4 \U e4 \U e4 \U e4
  \U e4 \U e4 \U e4 \U e4 \U f4 \U f4 \U f4 \U c4 \U c2 | % 17
  \once \omit Staff.TimeSignature \time 5/4 \U f4 \U f4 \U f4 \U f4 \U f4 | % 18
  \once \omit Staff.TimeSignature \time 2/1 \U f2 \U f4 \U f4 \U f4 \U fis4 \U d2
  | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 17/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2 ( \U c4 ) \U c4 \U e2 c1 \bar "||" % 20
  \once \omit Staff.TimeSignature \time 11/4 \U c4 \U e4 \U e4 \U e4 \U e4 \U f4
  \U f4 \U f4 \U c4 \U c2 | % 21
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2 \U f4 \U fis4 \U d2 | % 22
  \once \omit Staff.TimeSignature \time 3/1 \U c4 \U c4 \U e4 \U e4 \U e4 \U e4
  \U f4 \U f4 \U f4 \U c4 \U c2 | % 23
  \U f4 \U f4 \U f4 \U f4 \U f2 \U f4 \U f4 \U f4 \U fis4 \U d2 | % 24
  \U c4 \U c4 \U e4 \U e4 \U e2 \U f4 \U f4 \U f4 ( \U c4 ) \U c2 | % 25
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U f4 \U f2 \U f4 \U c4 \U c4
  \U e2 c1 \bar "||" % 26
  \once \omit Staff.TimeSignature \time 3/1 \U c4 \U c4 \U c4 \U e4 \U e4 \U e4
  \U f4 \U f4 \U f4 \U c4 \U c2 | % 27
  \once \omit Staff.TimeSignature \time 2/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U fis4
  \U d2 | % 28
  \once \omit Staff.TimeSignature \time 21/4 \U c4 \U c4 \U c4 \U e4 e\breve \U
  e4 \U e2 \U f4 \U f4 \U f4 ( \U c4 ) \U c2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U f4 \U f2 \U f4 \U f4 \U c4
  \U c4 \U e2 \U e2 c1 \bar "||" % 30
  \once \omit Staff.TimeSignature \time 9/4 \U c4 \U e2 \U f2 \U f4 \U c4 \U c2
  | % 31
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2 \U f4 \U fis4 \U d2 | % 32
  \once \omit Staff.TimeSignature \time 19/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f2 \U c4 \U c4 \U e2 \U e2 c1 \bar "||" % 33
  \once \omit Staff.TimeSignature \time 17/4 \U c4 \U e4 \U e4 \U e4 \U e4 \U e4
  \U e4 \U e4 \U e4 \U e2 \U f4 \U f4 \U f4 \U c4 \U c2 | % 34
  \once \omit Staff.TimeSignature \time 5/4 \U f4 \U f4 \U f4 \U f4 \U f4 | % 35
  \once \omit Staff.TimeSignature \time 2/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U fis4
  \U d2 | % 36
  \once \omit Staff.TimeSignature \time 9/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f2 \U c4 \U c4 \U e2 \U e2 c1 \bar "|."
}

PartPTwoVoiceTwo = \relative c {
  \clef "bass" \once \omit Staff.TimeSignature \time 5/2 \key f \major \D c4 \D
  c4 \D c4 \D c4 \D f4 \D f4 \D f4 ( \D e4 ) \D f2 | % 1
  \once \omit Staff.TimeSignature \time 3/2 \D f4 \D f4 \D bes,4 \D bes4 \D bes4
  \D f'4 | % 2
  \D bes,4 ( \D a4 ) \D bes4 \D d4 \D g2 | % 3
  \once \omit Staff.TimeSignature \time 11/4 \D c,4 \D c4 \D c4 \D c4 \D c4 \D f4
  \D f4 \D f4 ( \D e4 ) \D f2 | % 4
  \once \omit Staff.TimeSignature \time 5/1 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D bes4 \D f'2 ( \D e4 ) \D f4 \D c2 \D c2 f1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 7/2 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D c4 \D f4 \D f4 \D f4 \D e4 \D f2 | % 6
  \once \omit Staff.TimeSignature \time 5/4 \D f4 \D bes,2 \D bes4 \D f'4 | % 7
  \once \omit Staff.TimeSignature \time 4/4 \D bes,4 \D d4 \D g2 | % 8
  \once \omit Staff.TimeSignature \time 3/1 \D c,4 \D c4 \D c2 \D c4 \D c4 \D f4
  \D f4 \D f4 \D e4 \D f2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/4 \D f4 \D bes,4 \D bes4 | % 10
  \once \omit Staff.TimeSignature \time 5/2 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \D f'4 \D bes,4 \D d4 \D g2 | % 11
  \once \omit Staff.TimeSignature \time 15/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D f'2 ( \D e4 ) \D f4 \D c2 f1 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 9/4 \D c4 \D c2 \D f2 \D f4 \D e4 \D f2
  | % 13
  \once \omit Staff.TimeSignature \time 11/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D f'4 \D bes,4 \D d4 \D g2 | % 14
  \once \omit Staff.TimeSignature \time 2/1 \D c,4 \D c4 \D f4 \D f4 \D f4 \D e4
  \D f2 | % 15
  \once \omit Staff.TimeSignature \time 7/2 \D bes,4 \D bes4 \D f'2 \D e4 \D f4
  \D c2 \D c4 \D c4 f1 \bar "||" % 16
  \once \omit Staff.TimeSignature \time 4/1 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D c4 \D c4 \D c4 \D f4 \D f4 \D f4 \D e4 \D f2 | % 17
  \once \omit Staff.TimeSignature \time 5/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 | % 18
  \once \omit Staff.TimeSignature \time 2/1 \D bes2 \D bes4 \D f'4 \D bes,4 \D d4
  \D g2 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 17/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D f'2 ( \D e4 ) \D f4 \D c2 f1 \bar "||" % 20
  \once \omit Staff.TimeSignature \time 11/4 \D c4 \D c4 \D c4 \D c4 \D c4 \D f4
  \D f4 \D f4 \D e4 \D f2 | % 21
  \once \omit Staff.TimeSignature \time 13/4 \D f4 \D f4 \D bes,4 \D bes4 \D bes4
  \D bes4 \D f'4 \D bes,4 ( \D a4 ) \D bes4 \D d4 \D g2 | % 22
  \once \omit Staff.TimeSignature \time 3/1 \D c,4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D f4 \D f4 \D f4 \D e4 \D f2 | % 23
  \D f4 \D f4 \D bes,4 \D bes4 \D bes2 \D bes4 \D bes4 \D bes4 \D d4 \D g2 | % 24
  \D c,4 \D c4 \D c4 \D c4 \D c2 \D f4 \D f4 \D f4 ( \D e4 ) \D f2 | % 25
  \once \omit Staff.TimeSignature \time 13/4 \D bes,4 \D bes4 \D f'2 \D f4 \D e4
  \D f4 \D c2 f1 \bar "||" % 26
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D f4 \D f4 \D f4 \D e4 \D f2 | % 27
  \once \omit Staff.TimeSignature \time 2/1 \D f4 \D f4 \D bes,4 \D a4 \D bes4
  \D d4 \D g2 | % 28
  \once \omit Staff.TimeSignature \time 21/4 \D c,4 \D c4 \D c4 \D c4 c\breve \D
  c4 \D c2 \D f4 \D f4 \D f4 ( \D e4 ) \D f2 | % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 4/1 \D bes,4 \D bes4 \D f'2 \D f4 \D f4
  \D e4 \D f4 \D c2 \D c2 f1 \bar "||" % 30
  \once \omit Staff.TimeSignature \time 9/4 \D c4 \D c2 \D f2 \D f4 \D e4 \D f2
  | % 31
  \once \omit Staff.TimeSignature \time 13/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D f'4 \D bes,4 ( \D a4 ) \D bes4 \D d4 \D g2 | % 32
  \once \omit Staff.TimeSignature \time 19/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D bes4 \D f'2 \D e4 \D f4 \D c2 \D c2 f1 \bar "||" % 33
  \once \omit Staff.TimeSignature \time 17/4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D c4 \D c4 \D c2 \D f4 \D f4 \D f4 \D e4 \D f2 | % 34
  \once \omit Staff.TimeSignature \time 5/4 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 | % 35
  \once \omit Staff.TimeSignature \time 2/1 \D bes4 \D bes4 \D bes4 \D f'4 \D
  bes,4 \D d4 \D g2 | % 36
  \once \omit Staff.TimeSignature \time 9/2 \D f4 \D bes,4 \D bes4 \D bes4 \D
  bes4 \D bes4 \D f'2 \D e4 \D f4 \D c2 \D c2 f1 \bar "|."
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

