\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/psalom_50_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Псалом 50"
  subsubtitle = "погласица"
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
PartPOneVoiceOne = \relative d' {
  \clef "treble" \once \omit Staff.TimeSignature \time 2/1 \key c \major \U d8
  ^\markup \italic "1-я строчка" \U f8 -- \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U
  e8 \U f8 \U g8 -- \U g8 \U f8 \U e8 \U f4 | \break % 1
  \once \omit Staff.TimeSignature \time 5/2 \U e8 ^\markup \italic "2-я строчка"
  \U f8 \U g8 -- \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U f8 \U
  e8 \U f8 -- \U f8 \U f8 \U e8 \U d4 \bar "||" \break % 2
  \once \omit Staff.TimeSignature \time 17/8 \U d8 ^\markup "Лик 2:" \U d8 \U f8
  -- \U f8 \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U g8 \U g8 \U f8 \U e8
  \U f4 | \break % 3
  \once \omit Staff.TimeSignature \time 3/2 \U e8 \U e8 \U f8 \U g8 -- \U g8 \U
  g8 \U f8 \U e8 \U f8 -- \U e8 \U d4 \bar "||" \break % 4
  \once \omit Staff.TimeSignature \time 13/8 \U f8 -- ^\markup "Лик 1:" \U f8 \U
  f8 \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U f8 \U f4 | \break % 5
  \once \omit Staff.TimeSignature \time 11/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  f8 \U e8 \U f8 -- \U d8 \U d4 \bar "||" \break % 6
  \once \omit Staff.TimeSignature \time 5/4 \U d8 ^\markup "Лик 2:" \U e8 \U f8
  \U g8 -- \U g8 \U g8 \U f8 \U e8 \U f4 | \break % 7
  \once \omit Staff.TimeSignature \time 13/8 \U e8 \U f8 \U g8 -- \U g8 \U g8 \U
  f8 \U e8 \U f8 -- \U f8 \U f8 \U e8 \U d4 \bar "||" \break % 8
  \once \omit Staff.TimeSignature \time 15/8 \U f8 -- ^\markup "Лик 1:" \U f8 \U
  f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U e8 \U f4 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/2 \U e8 \U e8 \U f8 \U g8 -- \U g8 \U
  g8 \U f8 \U e8 \U f8 -- \U e8 \U d4 \bar "||" \break % 10
  \once \omit Staff.TimeSignature \time 11/8 \U f8 -- ^\markup "Лик 2:" \U f8 \U
  f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U f4 | \break % 11
  \once \omit Staff.TimeSignature \time 3/2 \U e8 \U e8 \U f8 \U g8 -- \U g8 \U
  f8 \U e8 \U f8 -- \U f8 \U e8 \U d4 \bar "||" \break % 12
  \once \omit Staff.TimeSignature \time 11/8 \U f8 -- ^\markup "Лик 1:" \U f8 \U
  f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U e8 \U f4 | \break % 13
  \once \omit Staff.TimeSignature \time 21/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U g8 \U f8 \U e8 \U f8 --
  \U e8 \U d4 \bar "||" \break % 14
  \once \omit Staff.TimeSignature \time 7/4 \U d8 ^\markup "Лик 2:" \U d8 \U f8
  -- \U f8 \U e8 \U f8 \U g8 -- \U g8 \U f8 \U e8 \U f8 \U f8 \U f4 | \break % 15
  \once \omit Staff.TimeSignature \time 15/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  g8 \U f8 \U e8 \U f8 -- \U f8 \U f8 \U e8 \U d8 \U d4 \bar "||" \break % 16
  \U f8 -- ^\markup "Лик 1:" \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U g8
  \U f8 \U e8 \U f8 \U f8 \U f4 | \break % 17
  \once \omit Staff.TimeSignature \time 3/2 \U f8 \U g8 -- \U g8 \U f8 \U e8 \U
  f8 -- \U f8 \U e8 \U d8 \U d8 \U d4 \bar "||" \break % 18
  \U d8 ^\markup "Лик 2:" \U d8 \U f8 -- \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 --
  \U e8 \U f4 | \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 13/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  g8 \U f8 \U e8 \U f8 -- \U e8 \U d8 \U d4 \bar "||" \break % 20
  \once \omit Staff.TimeSignature \time 3/2 \U f8 -- ^\markup "Лик 1:" \U f8 \U
  f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U f8 \U f4 | \break % 21
  \once \omit Staff.TimeSignature \time 13/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  g8 \U f8 \U e8 \U f8 -- \U f8 \U e8 \U d4 \bar "||" \break % 22
  \U d8 ^\markup "Лик 2:" \U d8 \U f8 -- \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 --
  \U f8 \U e8 \U f4 | \break % 23
  \once \omit Staff.TimeSignature \time 17/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  g8 \U g8 \U g8 \U g8 \U g8 \U f8 \U e8 \U f8 -- \U f8 \U e8 \U d4 \bar "||" \break % 24
  \once \omit Staff.TimeSignature \time 13/8 \U d8 ^\markup "Лик 1:" \U f8 -- \U
  f8 \U f8 \U e8 \U f8 \U g8 -- \U g8 \U g8 \U f8 \U e8 \U f4 | \break % 25
  \once \omit Staff.TimeSignature \time 11/8 \U f8 \U g8 -- \U f8 \U e8 \U f8 --
  \U f8 \U f8 \U e8 \U d8 \U d4 \bar "||" \break % 26
  \once \omit Staff.TimeSignature \time 13/8 \U d8 ^\markup "Лик 2:" \U d8 \U f8
  -- \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U e8 \U f4 | \break % 27
  \U e8 \U e8 \U f8 \U g8 -- \U g8 \U f8 \U e8 \U f8 -- \U f8 \U e8 \U d8 \U d4
  \bar "||" \break % 28
  \once \omit Staff.TimeSignature \time 19/8 \U d8 ^\markup "Лик 1:" \U f8 -- \U
  f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U g8 \U g8
  \U f8 \U e8 \U f4 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 13/8 \U f8 \U g8 -- \U g8 \U g8 \U g8 \U
  g8 \U f8 \U e8 \U f8 -- \U f8 \U e8 \U d4 \bar "||" \break % 30
  \once \omit Staff.TimeSignature \time 3/2 \U f8 -- ^\markup "Лик 2:" \U f8 \U
  f8 \U f8 \U e8 \U f8 \U g8 -- \U e8 \U f8 \U f8 \U f4 | \break % 31
  \once \omit Staff.TimeSignature \time 13/8 \U e8 \U f8 \U g8 -- \U g8 \U g8 \U
  g8 \U g8 \U f8 \U e8 \U f8 -- \U e8 \U d4 \bar "||" \break % 32
  \once \omit Staff.TimeSignature \time 17/8 \U f8 -- ^\markup "Лик 1:" \U f8 \U
  f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U f8
  \U f4 | \break % 33
  \once \omit Staff.TimeSignature \time 3/2 \U f8 \U e8 \U f8 -- \U f8 \U f8 \U
  f8 \U f8 \U f8 \U e8 \U d8 \U d4 \bar "||" \break % 34
  \once \omit Staff.TimeSignature \time 9/8 \U f8 -- ^\markup "Лик 2:" \U f8 \U
  e8 \U f8 \U g8 -- \U f8 \U e8 \U f4 | \break % 35
  \once \omit Staff.TimeSignature \time 17/8 \U g8 -- \U g8 \U g8 \U g8 \U g8 \U
  g8 \U g8 \U g8 \U f8 \U e8 \U f8 -- \U f8 \U f8 \U f8 \U e8 \U d4 \bar "||" \break % 36
  \once \omit Staff.TimeSignature \time 9/4 \U d8 ^\markup "Лик 1:" \U d8 \U f8
  -- \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U e8 \U f8 \U g8 -- \U e8
  \U f8 \U f4 | \break % 37
  \once \omit Staff.TimeSignature \time 2/1 \U e8 \U e8 \U f8 \U g8 -- \U f8 \U
  e8 \U f8 -- \U f8 \U f8 \U f8 \U f8 \U e8 \U d8 \U d8 \U d4 \bar "||" \break % 38
  \once \omit Staff.TimeSignature \time 11/8 \U d8 ^\markup "Лик 2:" \U f8 -- \U
  f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \U f8 \bar "" \break \set Score.currentBarNumber = #39
  \once \omit Staff.TimeSignature \time 7/4 \U e8 \U f8 \U g8 -- \U g8 \U g8 \U
  g8 \U g8 \U f8 \U e8 \U f8 \U f8 \U f8 \U f4 | \break % 39

  \barNumberCheck #40
  \once \omit Staff.TimeSignature \time 17/8 \U f8 ^\markup "Вкупе:" ^\markup
  \italic "Конечная" \U g4 -- \U f8 \U g8 \U a4 \U a8 \U g8 \U f4 \U f8 \U e8 \U
  d2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "По" -- "ми" -- "луй" "мя," "Бо" -- "же," "по" "ве" -- "ли" -- "цей" "ми" --
  "ло" -- "сти" "Тво" -- "ей," "и" "по" "мно" -- "же" -- "ству" "ще" -- "дрот"
  "Тво" -- "их" "о" -- "чи" -- "сти" "бе" -- "зза" -- "ко" -- "ни" -- "е" "мо"
  -- "е." "На" -- "и" -- "па" -- "че" "о" -- "мый" "мя" "от" "бе" -- "зза" --
  "ко" -- "ни" -- "я" "мо" -- "е" -- "го" "и" "от" "гре" -- "ха" "мо" -- "е" --
  "го" "о" -- "чи" -- "сти" "мя:" "Я" -- "ко" "бе" -- "зза" -- "ко" -- "ни" --
  "е" "мо" -- "е" "аз" "зна" -- "ю," "и" "грех" "мой" "пре" -- "до" "мно" -- "ю"
  "есть" "вы" -- "ну." "Те" -- "бе" "е" -- "ди" -- "но" -- "му" "со" -- "гре" --
  "ших" "и" "лу" -- "ка" -- "во" -- "е" "пред" "То" -- "бо" -- "ю" "со" -- "тво"
  -- "рих:" "я" -- "ко" "да" "о" -- "пра" -- "вди" -- "ши" -- "ся" "во" "сло" --
  "ве" -- "сех" "Тво" -- "их" "и" "по" -- "бе" -- "ди" -- "ши," "вне" -- "гда"
  "су" -- "ди" -- "ти" "Ти." "Се" "бо," "в бе" -- "зза" -- "ко" -- "ни" -- "их"
  "за" -- "чат" "есмь," "и" "во" "гре" -- "сех" "ро" -- "ди" "мя" "ма" -- "ти"
  "мо" -- "я." "Се" "бо," "и" -- "сти" -- "ну" "во" -- "злю" -- "бил" "е" --
  "си," "бе" -- "зве" -- "стна" -- "я" "и" "тай" -- "на" -- "я" "пре" -- "му" --
  "дро" -- "сти" "Тво" -- "е" -- "я" "я" -- "вил" "ми" "е" -- "си." "О" -- "кро"
  -- "пи" -- "ши" "мя" "и" -- "ссо" -- "пом," "и" "о" -- "чи" -- "щу" -- "ся:"
  "о" -- "мы" -- "е" -- "ши" "мя," "и" "па" -- "че" "сне" -- "га" "у" -- "бе" --
  "лю" -- "ся." "Слу" -- "ху" "мо" -- "е" -- "му" "да" -- "си" "ра" -- "дость"
  "и" "ве" -- "се" -- "ли" -- "е:" "во" -- "зра" -- "ду" -- "ю" -- "тся" "ко" --
  "сти" "сми" -- "ре" -- "нны" -- "я." "О" -- "твра" -- "ти" "ли" -- "це" "Тво"
  -- "е" "от" "грех" "мо" -- "их" "и" "вся" "бе" -- "зза" -- "ко" -- "ни" -- "я"
  "мо" -- "я" "о" -- "чи" -- "сти." "Се" -- "рдце" "чи" -- "сто" "со" -- "зи" --
  "жди" "во" "мне," "Бо" -- "же," "и" "дух" "прав" "о" -- "бно" -- "ви" "во" "у"
  -- "тро" -- "бе" "мо" -- "ей." "Не" "о" -- "тве" -- "ржи" "ме" -- "не" "от"
  "ли" -- "ца" "Тво" -- "е" -- "го" "и" "Ду" -- "ха" "Тво" -- "е" -- "го" "Свя"
  -- "та" -- "го" "не" "о" -- "ти" -- "ми" "от" "ме" -- "не." "Во" -- "здаждь"
  "ми" "ра" -- "дость" "спа" -- "се" -- "ни" -- "я" "Тво" -- "е" -- "го" "и"
  "Ду" -- "хом" "Вла" -- "ды" -- "чним" "у" -- "тве" -- "рди" "мя." "На" -- "у"
  -- "чу" "бе" -- "зза" -- "ко" -- "нны" -- "я" "пу" -- "тем" "Тво" -- "им," "и"
  "не" -- "че" -- "сти" -- "ви" -- "и" "к Те" -- "бе" "о" -- "бра" -- "тя" --
  "тся." "И" -- "зба" -- "ви" "мя" "от" "кро" -- "вей," "Бо" -- "же," "Бо" --
  "же" "спа" -- "се" -- "ни" -- "я" "мо" -- "е" -- "го:" "во" -- "зра" -- "ду"
  -- "е" -- "тся" "я" -- "зык" "мой" "пра" -- "вде" "Тво" -- "ей." "Го" -- "спо"
  -- "ди," "у" -- "стне" "мо" -- "и" "о" -- "тве" -- "рзе" -- "ши," "и" "у" --
  "ста" "мо" -- "я" "во" -- "зве" -- "стят" "хва" -- "лу" "Тво" -- "ю." "Я" --
  "ко" "а" -- "ще" "бы" "во" -- "схо" -- "тел" "е" -- "си" "же" -- "ртвы," "дал"
  "бых" "у" -- "бо:" "все" -- "со" -- "жже" -- "ни" -- "я" "не" "бла" -- "го" --
  "во" -- "ли" -- "ши." "Же" -- "ртва" "Бо" -- "гу" "дух" "со" -- "кру" --
  "шен:" "се" -- "рдце" "со" -- "кру" -- "ше" -- "нно" "и" "сми" -- "ре" --
  "нно" "Бог" "не" "у" -- "ни" -- "чи" -- "жит." "У" -- "бла" -- "жи," "Го" --
  "спо" -- "ди," "бла" -- "го" -- "во" -- "ле" -- "ни" -- "ем" "Тво" -- "им"
  "Си" -- "о" -- "на," "и" "да" "со" -- "зи" -- "жду" -- "тся" "сте" -- "ны" "И"
  -- "е" -- "ру" -- "са" -- "ли" -- "мски" -- "я:" "То" -- "гда" "бла" -- "го"
  -- "во" -- "ли" -- "ши" "же" -- "ртву" "пра" -- "вды," "во" -- "зно" -- "ше"
  -- "ни" -- "е" "и" "все" -- "со" -- "же" -- "га" -- "е" -- "ма" -- "я:" "то"
  -- "гда" "во" -- "зло" -- "жат" "на" "о" -- "лтарь" "Твой" "те" -- "льцы."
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

