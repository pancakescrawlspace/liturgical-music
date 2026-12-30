\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/moleben_kanon_bogoroditse.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Канон молебный ко Пресвятой Богородице"
  composer = \markup \right-column { "Ирмосы: греческий распев" "«Спутник псаломщика», 1914" }
  "id: software" = "MuseScore Studio 4.7.5"
  "id: encoding-date" = "2026-10-25"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 11/4 \key f \major \U f4
  ^\markup \bold "Бог Господь, глас 4" \U f4 \U f4 \U f4 \U f4 \U a2 \U g2 \U f2
  | \break % 1
  \once \omit Staff.TimeSignature \time 5/1 \U g4 \U g4 \U f4 \U f2 \U g4 \U f2
  \U f4 \U f4 \U f4 \U f4 \U f2 \U e2 f1 \bar "|." \break % 2
  \once \omit Staff.TimeSignature \time 15/4 \U f4 ^\markup \bold
  "Тропари Богородице, глас 4" \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U g2
  \U g4 \U g4 \U g4 \U f2 | \break % 3
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U g4 \U g4 \U f4 \U g2
  \U f4 \U f4 \U g4 \U g4 \U g4 \U f2 | \break % 4
  \once \omit Staff.TimeSignature \time 5/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 | \break % 5
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U a2 \U g2 \U e2 \U f4 \U f4
  \U f4 \U f4 \U f4 \U g4 \U g4 \U g4 \U g4 | \break % 6
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U f4 \U g2 \U f4 \U f4 \U e2
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 7
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U g2 \U g2 \U f2 \U g4 \U g4 \U g4 \U g4 | \break % 8
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U g4 \U f4 \U g2 \U e2 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 11/4 \U f4 \U f4 \U f4 \U e2 \U e2 e1
  \bar "|." \break % 10
  \once \omit Staff.TimeSignature \time 15/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U a2 \U g2 \U f2 | \break % 11
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U g2 \U g4 \U f2
  | \break % 12
  \once \omit Staff.TimeSignature \time 17/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U a2 \U g2 \U f2 | \break % 13
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U f4 \U g2 \U g4 \U f2 | \break % 14
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U g2 \U g2 \U f2 | \break % 15
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U g4 \U g4 \U g4 \U f4 \U g2
  \U g4 \U g4 \U g4 \U g4 \U f2 | \break % 16
  \once \omit Staff.TimeSignature \time 3/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 17
  \once \omit Staff.TimeSignature \time 5/2 \U f4 \U f4 \U e2 \U e2 f1 \bar "|." \break % 18
  \once \omit Staff.TimeSignature \time 17/4 \U f4 ^\markup \bold "Припев" \U f4
  \U f4 \U f4 \U e4 \U f4 \U g2 \U g4 \U f4 \U g4 \U a2 f1 \bar "|." \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 11/4 \U g4 ^\markup \bold
  "Ирмосы. Песнь 1" \U g4 \U g4 \U g2 \U g4 \U a4 \U a4 \U g4 \U f2 | \break % 20
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U a4 \D bes4 \D bes4 \D bes4
  \U a4 \D bes4 \D c4 \D bes4 \U a4 \U g2 \U f4 \U g4 \U g4 | \break % 21
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U g4 \U a4 \U a4 \U g4
  \U f2 \U a4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 | \break % 22
  \once \omit Staff.TimeSignature \time 15/4 \U a4 \U g4 \U a2 \U g2 \U f4 \U g2
  \U g2 f1 \bar "|." \break % 23
  \once \omit Staff.TimeSignature \time 13/4 \U g4 ^\markup \bold "Песнь 3" \U g2
  \U g4 \U a4 \U a4 \U g4 \U f2 \U g4 \U a4 \D bes4 \D c4 | \break % 24
  \D bes4 \U a4 \U g2 \U e4 \U g2 \U g4 \U a4 \U a4 \U g4 \U f2 | \break % 25
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U a4 \D bes4 \D c4 \D bes4 \U
  a4 \U g2 \U e4 \U g4 \U g4 \U g4 | \break % 26
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U a4 \U a4 \U g4 \U f2
  \U g4 \U g4 \U g4 \U a4 \D bes4 \D bes4 \D bes4 | \break % 27
  \once \omit Staff.TimeSignature \time 15/4 \D bes4 \D bes4 \D bes4 \D bes4 \D
  bes4 \U a2 \U g4 \U f4 \U g2 f1 \bar "|." \break % 28
  \once \omit Staff.TimeSignature \time 13/4 \U g4 ^\markup \bold "Песнь 4" \U g2
  \U g4 \U a4 \U a4 \U g4 \U f2 \U a4 \D bes4 \D bes4 \D bes4 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 17/4 \D bes4 \D bes4 \U a4 \D bes4 \U a4
  \U g2 \U e4 \U f4 \U g2 \U g4 \U a4 \U a4 \U g4 \U e2 | \break % 30
  \once \omit Staff.TimeSignature \time 7/2 \D bes'4 \D bes4 \U g2 \U g4 \U f4
  \U g2 \U g4 \U g4 f1 \bar "|." \break % 31
  \once \omit Staff.TimeSignature \time 9/4 \U g4 ^\markup \bold "Песнь 5" \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 32
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U g4 \U a4 \U a4 \U g4 \U f2
  \U a4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes2 \D bes4 | \break % 33
  \once \omit Staff.TimeSignature \time 3/1 \U a4 \D bes4 \U a4 \U g2 \U g4 \U g4
  \U a4 \D bes4 \D bes4 \D bes4 \D bes4 | \break % 34
  \once \omit Staff.TimeSignature \time 5/2 \U a2 \U g4 \U f4 \U g2 f1 \bar "|." \break % 35
  \once \omit Staff.TimeSignature \time 11/4 \U g4 ^\markup \bold "Песнь 6" \U g4
  \U g4 \U g4 \U g4 \U g4 \U a4 \U a4 \U g4 \U f2 | \break % 36
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U a4 \D bes4 \D bes4 \D bes4
  \D bes4 \U a4 \D bes4 \D c4 \D bes4 \U a4 \U g2 | \break % 37
  \once \omit Staff.TimeSignature \time 3/1 \U e4 \U f4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U a4 \U a4 \U g4 \U e2 | \break % 38
  \U g4 \U a4 \D bes4 \D bes4 \D bes2 \D bes4 \U a4 \D bes4 \U a4 \U g2 | \break % 39

  \barNumberCheck #40
  \once \omit Staff.TimeSignature \time 4/1 \U e4 \U f4 \U g4 \U g4 \U g4 \U g4
  \U a4 \U a4 \U g4 \U f2 \D bes4 \D bes4 \U a2 \U a4 | \break % 40
  \once \omit Staff.TimeSignature \time 2/1 \U g4 \U f4 \U g2 f1 \bar "|." \break % 41
  \once \omit Staff.TimeSignature \time 3/1 \U g4 ^\markup \bold "Песнь 7" \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U a4 \U a4 \U g4 \U e2 | \break % 42
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U a4 \D bes4 \D c4 \D bes4 \U
  a4 \U g2 \U e4 \U e4 \U f4 \U g4 \U g4 \U g4 | \break % 43
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U a4 \U a4 \U g4 \U f2
  | \break % 44
  \once \omit Staff.TimeSignature \time 4/1 \D bes4 \D bes4 \U a2 \U a4 \U a4 \U
  g4 \U f4 \U g2 \U g2 f1 \bar "|." \break % 45
  \once \omit Staff.TimeSignature \time 7/2 \U g4 ^\markup \bold "Песнь 8" \U g2
  \U g4 \U a4 \U a4 \U g4 \U e2 \U a4 \D bes4 \D bes4 \D bes4 \D bes4 | \break % 46
  \once \omit Staff.TimeSignature \time 3/1 \D bes4 \U a4 \D bes4 \D c4 \D bes4
  \U a4 \U g2 \U a4 \D bes4 \D bes4 \D bes4 | \break % 47
  \once \omit Staff.TimeSignature \time 15/4 \D bes4 \U a4 \U g4 \U a2 \U g4 \U
  f4 \U g2 \U g2 f1 \bar "|." \break % 48
  \once \omit Staff.TimeSignature \time 11/4 \U g4 ^\markup \bold "Песнь 9" \U g2
  \U g4 \U g4 \U g4 \U a4 \U a4 \U g4 \U f2 | \break % 49

  \barNumberCheck #50
  \once \omit Staff.TimeSignature \time 15/4 \D bes2 \D bes4 \U a4 \D bes4 \U a4
  \U g2 \U e4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 50
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U a4 \U a4 \U g4 \U f2 \U a4
  \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \U a2 | \break % 51
  \once \omit Staff.TimeSignature \time 5/2 \U g4 \U f4 \U g2 \U g2 f1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бог" "Го" -- "сподь," "и" "я" -- "ви" -- "ся" "нам," "бла" -- "го" -- "сло"
  -- "вен" "гря" -- "дый" "во" "и" -- "мя" "Го" -- "спод" __ \skip1 "не." "К Бо"
  -- "го" -- "ро" -- "ди" -- "це" "при" -- "леж" -- "но" "ны" -- "не" "при" --
  "те" -- "цем," "греш" -- "ни" -- "и" "и" "сми" -- "рен" -- "ни" -- "и," "и"
  "при" -- "па" -- "дем," "в по" -- "ка" -- "я" -- "ни" -- "и" "зо" -- "ву" --
  "ще" "из" "глу" -- "би" -- "ны" "ду" -- "ши:" "Вла" -- "ды" -- "чи" -- "це,"
  "по" -- "мо" -- "зи," "на" "ны" "ми" -- "ло" -- "сер" -- "до" -- "вав" --
  "ши." "По" -- "тщи" -- "ся," "по" -- "ги" -- "ба" -- "ем" "от" "мно" -- "же"
  -- "ства" "пре" -- "гре" -- "ше" __ \skip1 "ний," "не" "от" -- "вра" -- "ти"
  "Тво" -- "я" "ра" -- "бы" "тщи:" "Тя" "бо" "и" "е" -- "ди" -- "ну" "на" --
  "деж" -- "ду" "и" -- "ма" -- "мы." "Не" "у" -- "мол" -- "чим" "ни" -- "ко" --
  "гда," "Бо" -- "го" -- "ро" -- "ди" -- "це," "си" -- "лы" "Тво" -- "я" "гла"
  -- "го" -- "ла" -- "ти" "не" -- "до" -- "стой" -- "ни" -- "и:" "а" -- "ще"
  "бо" "Ты" "не" "бы" "пред" -- "сто" -- "я" -- "ла" "мо" -- "ля" __ \skip1
  "щи," "кто" "бы" "нас" "из" -- "ба" -- "вил" "от" "то" -- "ли" -- "ких" "бед?"
  "кто" "же" "бы" "со" -- "хра" -- "нил" "до" "ны" -- "не" "сво" -- "бод" __
  \skip1 "ны?" "Не" "от" -- "сту" -- "пим," "Вла" -- "ды" -- "чи" -- "це," "от"
  "Те" -- "бе:" "Тво" -- "я" "бо" "ра" -- "бы" "спа" -- "са" -- "е" -- "ши"
  "при" -- "сно" "от" "вся" -- "ких" "лю" __ \skip1 "тых." "Пре" -- "свя" --
  "та" -- "я" "Бо" -- "го" -- "ро" -- "ди" -- "це," "спа" -- "си" "нас." "Во" --
  "ду" "про" -- "шед" "я" -- "ко" "су" __ \skip1 "шу," "и" "е" -- "ги" -- "пет"
  -- "ска" -- "го" "зла" __ \skip1 "из" -- "бе" -- "жав," "Из" -- "ра" -- "иль"
  -- "тя" -- "нин" "во" -- "пи" -- "я" __ \skip1 "ше:" "Из" -- "ба" -- "ви" --
  "те" -- "лю" "и" "Бо" -- "гу" "на" __ \skip1 "ше" -- "му" "по" -- "им." "Не"
  -- "бес" -- "на" -- "го" "кру" __ \skip1 "га" "Вер" -- "хо" -- "твор" -- "че"
  "Го" -- "спо" -- "ди," "и" "цер" -- "кве" "Зи" -- "жди" -- "те" -- "лю," "Ты"
  "ме" -- "не" __ \skip1 "у" -- "твер" -- "ди" "в люб" -- "ви" "Тво" -- "ей,"
  "же" -- "ла" -- "ний" "кра" __ \skip1 "ю," "вер" -- "ных" "у" -- "твер" --
  "жде" -- "ни" -- "е," "е" -- "ди" -- "не" "Че" -- "ло" -- "ве" __ \skip1 "ко"
  -- "люб" -- "че." "У" -- "слы" -- "шах," __ \skip1 "Го" -- "спо" -- "ди,"
  "смо" -- "тре" -- "ни" -- "я" "Тво" -- "е" -- "го" "та" -- "ин" -- "ство,"
  "ра" -- "зу" -- "мех" "де" __ \skip1 "ла" "Тво" -- "я," "и" "про" -- "сла" --
  "вих" "Тво" -- "е" "Бо" -- "же" -- "ство." "Про" -- "све" -- "ти" "нас" "по"
  -- "ве" -- "ле" -- "ни" -- "и" "Тво" -- "и" -- "ми," "Го" -- "спо" -- "ди,"
  "и" "мыш" -- "це" -- "ю" "Тво" -- "е" -- "ю" "вы" -- "со" -- "ко" -- "ю"
  "Твой" "мир" "по" -- "даждь" "нам," "Че" -- "ло" -- "ве" __ \skip1 "ко" --
  "люб" -- "че." "Мо" -- "лит" -- "ву" "про" -- "ли" -- "ю" "ко" "Го" -- "спо"
  -- "ду," "и" "То" -- "му" "воз" -- "ве" -- "щу" "пе" -- "ча" __ \skip1 "ли"
  "мо" -- "я," "я" -- "ко" "зол" "ду" -- "ша" "мо" -- "я" "ис" -- "пол" -- "ни"
  -- "ся," "и" "жи" -- "вот" "мой" "а" -- "ду" "при" -- "бли" -- "жи" -- "ся,"
  "и" "мо" -- "лю" -- "ся" "я" -- "ко" "И" -- "о" __ \skip1 "на:" "от" "тли,"
  "Бо" -- "же," "воз" -- "ве" -- "ди" "мя." "От" "И" -- "у" -- "де" -- "и" "до"
  -- "шед" -- "ше" "от" -- "ро" -- "цы" "в Ва" -- "ви" -- "ло" -- "не" "и" --
  "но" -- "гда," "ве" -- "ро" -- "ю" "Тро" -- "и" -- "че" -- "ско" -- "ю" "пла"
  -- "мень" "пещ" -- "ный" "по" -- "пра" -- "ша," "по" -- "ю" __ \skip1 "ще:"
  "от" -- "цев" "Бо" -- "же," "бла" -- "го" -- "сло" -- "вен" "е" -- "си." "Ца"
  -- "ря" "Не" __ \skip1 "бес" -- "на" -- "го," "Е" -- "го" -- "же" "по" -- "ют"
  "во" -- "и" "ан" __ \skip1 "гель" -- "сти" -- "и," "хва" -- "ли" -- "те" "и"
  "пре" -- "воз" -- "но" -- "си" -- "те" "во" "вся" "ве" -- "ки." "Во" -- "ис"
  -- "тин" -- "ну" "Бо" -- "го" -- "ро" -- "ди" -- "цу" "Тя" "ис" -- "по" --
  "ве" -- "ду" -- "ем," "спа" -- "сен" -- "ни" -- "и" "То" -- "бо" -- "ю," "Де"
  -- "во" "Чи" -- "ста" -- "я," "с без" -- "плот" -- "ны" -- "ми" "ли" -- "ки"
  "Тя" "ве" -- "ли" -- "ча" -- "ю" -- "ще."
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

