\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/irmosy_rozhdestva_lavra.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ирмосы первого канона Рождества Христова"
  subsubtitle = "глас 1"
  composer = \markup \right-column { "Напев Троице-Сергиевой лавры" "«Ирмологий», ч. 2, 1982" }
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
  \clef "treble" \once \omit Staff.TimeSignature \time 11/2 \key bes \major \U
  bes2 ^\markup "Песнь 1" \U bes2 \U c2 d1 \U c2 \U d2 \U es2 \U d2 es1 | % 1
  \once \omit Staff.TimeSignature \time 9/2 \U d2 \U d2 \U c2 \U d2 ( \U es2 )
  \U d2 \U c2 bes1 | \break % 2
  \once \omit Staff.TimeSignature \time 13/2 \U d2 f1 \U d2 \U es2 f1 \U f2 \U f2
  \U f2 \U d2 es1 | % 3
  \once \omit Staff.TimeSignature \time 11/2 f1 \U f2 \U f2 \U f2 \U f2 \U f2 f1
  ( \U es2 ) \U d2 | \break % 4
  \once \omit Staff.TimeSignature \time 4/4 es1 | % 5
  \once \omit Staff.TimeSignature \time 3/1 \U d2 \U es2 \U f2 \U d2 es1 | % 6
  \once \omit Staff.TimeSignature \time 8/1 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2
  \U d2 ( \U c2 ) \U d2 \U es2 d1 c1 bes1 ^\fermata \bar "||" \break % 7
  \once \omit Staff.TimeSignature \time 10/1 bes1 ( ^\markup "Песнь 3" \U c2 )
  \U d2 es1 \U d2 \U es2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 f1 es1
  | \break % 8
  \once \omit Staff.TimeSignature \time 5/1 \U d2 \U d2 \U d2 \U d2 \U c2 \U d2
  \U es2 ( \U d2 ) es1 | % 9

  \barNumberCheck #10
  \U d2 \U es2 \U f2 \U f2 \U f2 \U f2 \U f2 \U d2 es1 | \break % 10
  \U d2 \U es2 d1 \U d2 \U d2 \U c2 \U d2 es1 | % 11
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U es2 f1 f1 es1 | % 12
  \once \omit Staff.TimeSignature \time 5/1 \U d2 ( \U c2 ) \U d2 \U es2 d1 c1
  bes1 ^\fermata \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 6/1 \U bes2 ^\markup "Песнь 4" \U c2 d1
  \U d2 \U d2 \U c2 \U bes2 \U c2 \U d2 es1 | % 14
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U f2 \U f2 \U f2 \U f2 \U d2
  es1 | \break % 15
  \once \omit Staff.TimeSignature \time 9/2 \U d2 d1 \U c2 \U d2 \U es2 \U d2 es1
  | % 16
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U es2 \U f2 ( \U g2 ) f1 es1
  | % 17
  \once \omit Staff.TimeSignature \time 5/2 \U d2 \U d2 \U d2 \U d2 \U c2 | \break % 18
  \U d2 \U es2 ( \U d2 ) es1 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 9/2 \U d2 \U f2 \U f2 \U f2 \U f2 f1 es1
  | % 20
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2
  \U d2 \U d2 | \break % 21
  \once \omit Staff.TimeSignature \time 5/1 \U d2 \U d2 \U d2 \U d2 \U d2 \U es2
  f1 es1 | % 22
  \once \omit Staff.TimeSignature \time 6/1 \U d2 \U d2 \U d2 \U c2 \U d2 \U es2
  d1 c1 bes1 ^\fermata \bar "||" \break % 23
  \once \omit Staff.TimeSignature \time 5/1 \U bes2 ^\markup "Песнь 5" \U c2 d1
  \U c2 \U bes2 \U c2 \U d2 es1 | % 24
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U f2 \U f2 \U f2 \U f2 \U f2
  \U f2 \U f2 | \break % 25
  \once \omit Staff.TimeSignature \time 3/1 \U f2 \U f2 \U f2 \U d2 d1 | % 26
  \once \omit Staff.TimeSignature \time 7/1 d1 \U d2 \U d2 \U d2 \U d2 \U d2 \U
  d2 d1 \U c2 \U d2 es1 | \break % 27
  \once \omit Staff.TimeSignature \time 8/1 f1 \U f2 \U f2 \U f2 \U f2 \U d2 \U
  es2 f1 \U f2 \U f2 \U f2 \U d2 es1 | % 28
  \once \omit Staff.TimeSignature \time 2/1 \U bes2 \U d2 \U d2 \U d2 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 5/2 \U bes2 \U c2 \U d2 es1 | % 30
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U es2 f1 f1 es1 | % 31
  \once \omit Staff.TimeSignature \time 5/1 \U d2 \U c2 \U d2 \U es2 d1 ( c1 )
  bes1 ^\fermata \bar "||" \break % 32
  \U bes2 ^\markup "Песнь 6" \U c2 d1 \U c2 \U bes2 \U c2 ( \U d2 ) es1 | % 33
  \once \omit Staff.TimeSignature \time 11/2 \U d2 \U f2 \U f2 \U f2 \U f2 \U f2
  \U f2 f1 es1 | \break % 34
  \once \omit Staff.TimeSignature \time 4/1 \U d2 \U es2 f1 d1 es1 | % 35
  \once \omit Staff.TimeSignature \time 6/1 d1 \U d2 \U d2 \U d2 \U d2 \U c2 \U
  d2 \U es2 ( \U d2 ) es1 | % 36
  \once \omit Staff.TimeSignature \time 4/4 \U d2 \U f2 | \break % 37
  \once \omit Staff.TimeSignature \time 8/1 \U f2 \U f2 \U f2 \U f2 f1 \U f2 \U
  d2 \U d2 \U d2 \U d2 \U es2 f1 es1 | % 38
  \once \omit Staff.TimeSignature \time 3/1 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2
  | \break % 39

  \barNumberCheck #40
  \once \omit Staff.TimeSignature \time 7/2 \U d2 \U d2 \U d2 \U c2 \U d2 es1 | % 40
  \once \omit Staff.TimeSignature \time 8/1 f1 \U f2 \U f2 \U f2 \U f2 es1 \U d2
  \U es2 d1 ( c1 ) bes1 ^\fermata \bar "||" \break % 41
  \once \omit Staff.TimeSignature \time 15/2 \U bes2 ^\markup "Песнь 7" \U bes2
  \U bes2 \U bes2 \U c2 \U d2 \U d2 \U d2 \U d2 \U c2 \U d2 \U es2 ( \U d2 ) es1
  | \break % 42
  \once \omit Staff.TimeSignature \time 7/1 \U d2 \U es2 \U f2 \U f2 \U f2 \U f2
  \U f2 \U f2 \U d2 \U es2 f1 es1 | % 43
  \once \omit Staff.TimeSignature \time 5/2 \U d2 \U d2 \U d2 \U d2 \U d2 | \break % 44
  \once \omit Staff.TimeSignature \time 5/1 \U d2 \U d2 \U d2 \U d2 \U c2 \U d2
  \U es2 \U d2 es1 | % 45
  \U es2 \U d2 \U es2 \U f2 \U f2 \U f2 \U f2 \U f2 f1 | \break % 46
  \once \omit Staff.TimeSignature \time 3/1 \U f2 \U es2 f1 es1 | % 47
  \once \omit Staff.TimeSignature \time 4/1 \U d2 ( \U es2 ) \U f2 ( \U g2 ) f1
  es1 | % 48
  \once \omit Staff.TimeSignature \time 5/1 \U d2 ( \U c2 ) \U d2 \U es2 d1 c1
  bes1 ^\fermata \bar "||" \break % 49

  \barNumberCheck #50
  \U f'2 ^\markup "Песнь 8" \U f2 \U d2 \U es2 f1 \U f2 \U d2 es1 | % 50
  \once \omit Staff.TimeSignature \time 3/1 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2
  | \break % 51
  \once \omit Staff.TimeSignature \time 9/2 \U d2 \U d2 \U d2 \U d2 \U d2 \U c2
  ( \U d2 ) es1 | % 52
  \once \omit Staff.TimeSignature \time 6/1 \U d2 \U es2 \U f2 \U f2 \U f2 \U f2
  \U f2 \U f2 \U f2 \U d2 es1 | \break % 53
  \U d2 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2 \U c2 ( \U d2 ) es1 | % 54
  \once \omit Staff.TimeSignature \time 9/2 \U d2 \U es2 \U f2 \U f2 \U f2 f1 es1
  | \break % 55
  \once \omit Staff.TimeSignature \time 6/1 d1 \U bes2 \U c2 d1 \U d2 \U d2 \U c2
  \U d2 es1 | % 56
  \once \omit Staff.TimeSignature \time 7/2 \U d2 \U d2 \U d2 \U es2 \U f2 \U f2
  \U f2 | \break % 57
  \once \omit Staff.TimeSignature \time 2/1 \U f2 \U d2 es1 | % 58
  \once \omit Staff.TimeSignature \time 13/2 \U d2 \U d2 \U d2 \U d2 \U d2 \U d2
  \U es2 d1 ( c1 ) bes1 ^\fermata \bar "||" \break % 59

  \barNumberCheck #60
  \once \omit Staff.TimeSignature \time 7/1 \U f'2 ^\markup "Песнь 9" \U d2 \U
  es2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U f2 \U d2 es1 | \break % 60
  \once \omit Staff.TimeSignature \time 3/1 d1 \U c2 \U d2 es1 | % 61
  \once \omit Staff.TimeSignature \time 5/1 \U d2 \U f2 \U f2 \U f2 \U f2 \U f2
  f1 es1 | % 62
  \once \omit Staff.TimeSignature \time 4/4 d1 | \break % 63
  \once \omit Staff.TimeSignature \time 3/1 \U d2 \U d2 \U c2 \U d2 es1 | % 64
  \once \omit Staff.TimeSignature \time 9/2 \U f2 \U f2 \U d2 \U es2 \U f2 \U f2
  \U f2 \U f2 \U f2 | \break % 65
  \once \omit Staff.TimeSignature \time 5/2 \U f2 f1 es1 | % 66
  \once \omit Staff.TimeSignature \time 17/2 \U d2 \U d2 \U d2 \U d2 \U d2 \U c2
  \U d2 es1 \U d2 \U es2 d1 ( c1 ) bes1 ^\fermata \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Хри" -- "стос" "ра" -- "жда" -- "е" -- "тся," "сла" -- "ви" -- "те!" "Хри" --
  "стос" "с Не" -- "бес," __ \skip1 "сря" -- "щи" -- "те!" "Хри" -- "стос" "на"
  "зем" -- "ли," "во" -- "зно" -- "си" -- "те" -- "ся!" "Пой" -- "те" "Го" --
  "спо" -- "де" -- "ви" "вся" __ \skip1 "зе" -- "мля" "и" "ве" -- "се" -- "ли"
  -- "ем" "во" -- "спой" -- "те," "лю" -- "ди" -- "е," "я" __ \skip1 "ко" "про"
  -- "сла" -- "ви" -- "ся." "Пре" __ \skip1 "жде" "век" "от" "От" -- "ца" "рож"
  -- "ден" -- "но" -- "му" "не" -- "тлен" -- "но" "Сы" -- "ну" "и" "в по" --
  "сле" -- "дня" -- "я" "от" "Де" __ \skip1 "вы" "во" -- "пло" -- "щен" -- "но"
  -- "му" "без" -- "се" -- "мен" -- "но," "Хри" -- "сту" "Бо" -- "гу" "во" --
  "зо" -- "пи" -- "им:" "воз" -- "не" -- "сый" "рог" "наш," "Свят" __ \skip1 "е"
  -- "си," "Го" -- "спо" -- "ди." "Жезл" "из" "ко" -- "ре" -- "не" "И" -- "е" --
  "ссе" -- "о" -- "ва" "и" "цвет" "от" "не" -- "го," "Хри" -- "сте," "от" "Де"
  -- "вы" "про" -- "зябл" "е" -- "си," "из" "го" -- "ры," __ \skip1 "Хваль" --
  "ный," "при" -- "о" -- "се" -- "нен" -- "ны" -- "я" "ча" __ \skip1 "щи," "при"
  -- "шел" "е" -- "си," "во" -- "площ" -- "ся" "от" "Не" -- "и" -- "ску" -- "со"
  -- "муж" -- "ны" -- "я," "Не" -- "ве" -- "ще" -- "ствен" -- "ный" "и" "Бо" --
  "же." "Сла" -- "ва" "си" -- "ле" "Тво" -- "ей," "Го" -- "спо" -- "ди." "Бог"
  "сый" "ми" -- "ра," "О" -- "тец" "щед" -- "рот," "Ве" -- "ли" -- "ка" -- "го"
  "Со" -- "ве" -- "та" "Тво" -- "е" -- "го" "Ан" -- "ге" -- "ла," "мир" "по" --
  "да" -- "ва" -- "ю" -- "ща," "по" -- "слал" "е" -- "си" "нам;" "тем," "Бо" --
  "го" -- "ра" -- "зу" -- "ми" -- "я" "к све" -- "ту" "на" -- "ставль" -- "ше"
  -- "ся," "от" "но" -- "щи" "ут" -- "ре" -- "ню" -- "ю" -- "ще," "сла" -- "во"
  -- "сло" -- "вим" "Тя," "Че" -- "ло" -- "ве" -- "ко" -- "лю" __ \skip1 "бче."
  "Из" "у" -- "тро" -- "бы" "И" -- "о" __ \skip1 "ну" "мла" -- "ден" -- "ца"
  "из" -- "бле" -- "ва" "мор" -- "ский" "зверь," "я" -- "ко" -- "ва" "при" --
  "ят:" "в Де" -- "ву" "же" "всель" -- "ше" -- "е" -- "ся" "Сло" __ \skip1 "во"
  "и" "плоть" "при" -- "ем" -- "ше" -- "е" "прой" -- "де," "со" -- "хран" --
  "ше" -- "е" "не" -- "тлен" -- "ну:" "Е" -- "го" -- "же," "бо" "не" "по" --
  "стра" -- "да" "ис" -- "тле" -- "ни" -- "я," "Рожд" -- "шу" -- "ю" "со" --
  "хра" -- "ни" "не" -- "вреж" -- "ден" __ \skip1 "ну." "От" -- "ро" -- "цы,"
  "бла" -- "го" -- "че" -- "сти" -- "ю" "со" -- "во" -- "спи" -- "та" __ \skip1
  "ни," "зло" -- "че" -- "сти" -- "ва" -- "го" "ве" -- "ле" -- "ни" -- "я" "не"
  -- "брег" -- "ше," "о" -- "гнен" -- "на" -- "го" "пре" -- "ще" -- "ни" -- "я"
  "не" "у" -- "бо" -- "я" -- "ша" -- "ся," "но" "по" -- "сре" -- "ди" "пла" --
  "ме" -- "не" "сто" -- "я" -- "ще," "по" -- "я" -- "ху:" "от" __ \skip1 "цев"
  __ \skip1 "Бо" -- "же," "бла" __ \skip1 "го" -- "сло" -- "вен" "е" -- "си."
  "Чу" -- "да" "пре" -- "е" -- "сте" -- "ствен" -- "на" -- "го" "ро" -- "со" --
  "да" -- "тель" -- "на" -- "я" "и" -- "зо" -- "бра" -- "зи" "пещь" "о" __
  \skip1 "браз:" "не" "бо," "я" -- "же" "при" -- "ят," "па" -- "лит" "ю" -- "ны"
  -- "я," "я" -- "ко" "ни" -- "же" "огнь" "Бо" -- "же" -- "ства" "Де" __ \skip1
  "вы," "в Ню" -- "же" "вни" -- "де" "у" -- "тро" -- "бу." "Тем," "во" -- "спе"
  -- "ва" -- "ю" -- "ще," "во" -- "спо" -- "ем:" "да" "бла" -- "го" -- "сло" --
  "вит" "тварь" "вся" "Го" -- "спо" -- "да" "и" "пре" -- "воз" -- "но" -- "сит"
  "во" "вся" "ве" __ \skip1 "ки." "Та" -- "ин" -- "ство" "стран" -- "но" -- "е"
  "ви" -- "жу" "и" "пре" -- "слав" -- "но" -- "е:" "Не" -- "бо" "вер" -- "теп,"
  "пре" -- "стол" "Хе" -- "ру" -- "вим" -- "ский" "Де" -- "ву," "яс" -- "ли"
  "вме" -- "сти" -- "ли" -- "ще," "в них" -- "же" "воз" -- "ле" -- "же" "Не" --
  "вме" -- "сти" -- "мый" "Хри" -- "стос" "Бог:" "Е" -- "го" -- "же," "вос" --
  "пе" -- "ва" -- "ю" -- "ще," "ве" -- "ли" -- "ча" __ \skip1 "ем."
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

