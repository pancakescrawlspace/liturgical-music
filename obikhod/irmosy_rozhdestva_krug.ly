\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/irmosy_rozhdestva_krug.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ирмосы первого канона Рождества Христова"
  subsubtitle = "глас 1"
  composer = \markup \right-column { "Обычный напев Московской епархии" "«Круг церковных песнопений», ч. II, 1910" }
  "id: software" = "MuseScore Studio 4.7.7"
  "id: encoding-date" = "2026-11-22"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 3/1 \key f \major \U f4
  ^\markup \bold "Песнь 1" \U f4 \U g4 \U a2 \U a4 \U a4 \U g4 \U a4 \D bes2 \U
  f4 | \break % 1
  \U a4 \U a4 \U a2 \U g4 \U a4 \D bes2 \U a4 \D c2 \U a4 | \break % 2
  \once \omit Staff.TimeSignature \time 13/4 \D bes4 \D c2 \D c4 \D d4 \D c4 \U
  a4 \D bes2 \U a2 \U a4 \U a4 | \break % 3
  \U a4 \U a4 \U a4 \U a2 \U g4 \U a4 \D bes2 \U a4 \D bes4 \D c4 \U a4 | \break % 4
  \once \omit Staff.TimeSignature \time 3/1 \D bes2 \U a4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U a2 \U g4 \D bes4 | \break % 5
  \once \omit Staff.TimeSignature \time 2/1 \U a2 \U g2 f1 \bar "|." \break % 6
  \once \omit Staff.TimeSignature \time 7/2 \U a2 ^\markup \bold "Песнь 3" \U g4
  \U f4 \U g4 \U a4 \D bes2 \U a4 \D bes4 \D c4 \D c4 \D c4 \D c4 | \break % 7
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c4 \D c4 \D d4 \D c2 \D bes2
  \U a4 \U a4 \U a4 \U a4 | \break % 8
  \once \omit Staff.TimeSignature \time 11/4 \U a4 \U a4 \U g4 \U a4 \D bes2 \U
  a4 \D bes4 \D c4 \D c4 \D c4 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c4 \D c4 \D bes2 \U a4 \D
  bes4 \D c2 \D c4 \D c4 \D c4 | \break % 10
  \once \omit Staff.TimeSignature \time 15/4 \D c4 \D bes2 \U a4 \D bes4 \D c4
  \D d4 \D c2 \D bes2 \U a2 \U g4 \D bes4 | \break % 11
  \once \omit Staff.TimeSignature \time 2/1 \U a2 \U g2 f1 \bar "|." \break % 12
  \once \omit Staff.TimeSignature \time 3/1 \U f4 ^\markup \bold "Песнь 4" \U g4
  \U a2 \U a4 \U a4 \U g4 \U f4 \U g4 \U a4 \D bes2 | \break % 13
  \U a4 \D c4 \D c4 \D c4 \D c4 \D c4 \D bes2 \U a4 \U a2 \U g4 | \break % 14
  \once \omit Staff.TimeSignature \time 7/2 \D bes4 \U a4 \U g4 \U f2 \U a4 \D
  bes4 \D c4 \D d4 \D c2 \D bes2 \U a4 | \break % 15
  \once \omit Staff.TimeSignature \time 3/1 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4
  \U a4 \D bes2 \U a4 \D c4 \D c4 | \break % 16
  \D c4 \D c4 \D c2 \D bes2 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 | \break % 17
  \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \D bes4 \D c2 \D bes2 | \break % 18
  \once \omit Staff.TimeSignature \time 7/2 \U a4 \U a4 \U a4 \U a4 \U a4 \D bes4
  \U a2 \U g2 f1 \bar "|." \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 3/1 \U f4 ^\markup \bold "Песнь 5" \U g4
  \U a2 \U g4 \U f4 \U g4 \U a4 \D bes2 \U a4 \D c4 | \break % 20
  \once \omit Staff.TimeSignature \time 5/2 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D d4 \D c4 \U a4 | \break % 21
  \once \omit Staff.TimeSignature \time 13/4 \D bes2 \U a2 \U a4 \U a4 \U a4 \U
  a4 \U a4 \U a4 \U a2 \U g4 | \break % 22
  \U a4 \D bes2 \D c2 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c2 | \break % 23
  \once \omit Staff.TimeSignature \time 11/4 \D c4 \D d4 \D c4 \U a4 \D bes2 \U
  a4 \D c4 \D c4 \D c4 \D c4 | \break % 24
  \once \omit Staff.TimeSignature \time 7/2 \D c4 \D c4 \D bes2 \U a4 \D bes4 \D
  c2 \D c2 \D bes2 \U a4 \U a4 | \break % 25
  \once \omit Staff.TimeSignature \time 5/2 \U a4 \D bes4 \U a2 \U g2 f1 \bar
  "|." \break % 26
  \once \omit Staff.TimeSignature \time 13/4 \U f4 ^\markup \bold "Песнь 6" \U g4
  \U a2 \U g4 \U f4 \U g4 \U a4 \D bes2 \U a4 \U a4 \U a4 | \break % 27
  \once \omit Staff.TimeSignature \time 7/2 \U a4 \U a4 \U a4 \U a4 \U g4 \U a4
  \D bes2 \U a4 \D bes4 \D c2 \D c2 | \break % 28
  \D bes2 \U a2 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 \U a4 \D bes2 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 11/4 \U a4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c2 \D c4 \D c4 \D c4 | \break % 30
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c4 \D d4 \D c2 \D bes2 \U a4
  \U a4 \U a4 \U a4 \U a4 | \break % 31
  \U a4 \U a4 \U a4 \U a4 \U g4 \U a4 \D bes2 \D c2 \D c4 \D c4 | \break % 32
  \once \omit Staff.TimeSignature \time 7/2 \D c4 \D c4 \D bes2 \U a4 \D bes4 \U
  a2 \U g2 f1 \bar "|." \break % 33
  \once \omit Staff.TimeSignature \time 5/2 \U f4 ^\markup \bold "Песнь 7" \U f4
  \U f4 \U f4 \U g4 \U a4 \U a4 \U a4 \U a4 \U a4 | \break % 34
  \once \omit Staff.TimeSignature \time 3/1 \U a4 \U g4 \U a4 \D bes2 \U a4 \D
  bes4 \D c4 \D c4 \D c4 \D c4 \D c4 | \break % 35
  \D c4 \D c4 \D d4 \D c4 \U a4 \D bes2 \U a4 \U a4 \U a4 \U a4 \U a4 | \break % 36
  \once \omit Staff.TimeSignature \time 11/4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4
  \U g4 \U a4 \D bes2 \U a4 | \break % 37
  \D bes4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c2 \D c4 \D bes4 | \break % 38
  \once \omit Staff.TimeSignature \time 9/2 \D c2 \D bes2 \U a4 \D bes4 \D c2 \D
  c2 \D bes2 \U a2 \U g4 \D bes4 \U a2 | \break % 39

  \barNumberCheck #40
  \once \omit Staff.TimeSignature \time 3/2 \U g2 f1 \bar "|." \break % 40
  \once \omit Staff.TimeSignature \time 3/1 \U f4 ^\markup \bold "Песнь 8" \U f4
  \U f4 \U g4 \U a2 \U g4 \U a4 \D bes2 \U a4 \D bes4 | \break % 41
  \once \omit Staff.TimeSignature \time 11/4 \D c4 \D c4 \D c4 \D c4 \D c4 \D c4
  \D c4 \D c4 \D d4 \D c2 | \break % 42
  \once \omit Staff.TimeSignature \time 7/2 \D bes2 \U a4 \U a4 \U a2 \U g4 \U a4
  \D bes2 \U a4 \D bes4 \D c2 | \break % 43
  \once \omit Staff.TimeSignature \time 11/4 \D c4 \D bes2 \U a4 \U a4 \U a4 \U
  a4 \U a4 \U a4 \U a4 \U a4 | \break % 44
  \once \omit Staff.TimeSignature \time 4/1 \U g4 \U a4 \D bes2 \U a4 \D bes4 \D
  c2 \D c4 \D d4 \D c2 \D bes2 \D c2 | \break % 45
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c4 \D c2 \D c4 \D c4 \D c4
  \D c4 \D bes2 \U a4 \U a4 | \break % 46
  \once \omit Staff.TimeSignature \time 11/4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4
  \U a4 \D bes2 \U a4 \U a4 | \break % 47
  \once \omit Staff.TimeSignature \time 13/4 \U a4 \U a4 \U a4 \U a4 \D bes4 \U
  a2 \U g2 f1 \bar "|." \break % 48
  \once \omit Staff.TimeSignature \time 5/2 \U f4 ^\markup \bold "Песнь 9" \U f4
  \U g4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 \U f4 | \break % 49

  \barNumberCheck #50
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U a4 \D bes2 \U a2 \U g4 \U
  a4 \D bes2 \U a4 \D c4 \D c4 | \break % 50
  \D c4 \D c4 \D d4 \D c2 \D bes2 \U a2 \U a4 \U a4 \U g4 \U a4 | \break % 51
  \once \omit Staff.TimeSignature \time 11/4 \D bes2 \U a4 \U a4 \U a4 \U a4 \U
  a4 \U a4 \D bes4 \D c4 \D c4 | \break % 52
  \once \omit Staff.TimeSignature \time 3/1 \D c4 \D c2 \D bes2 \U a4 \U a4 \U a4
  \U a4 \U a4 \U a4 \U a4 | \break % 53
  \once \omit Staff.TimeSignature \time 11/4 \U a4 \U a4 \D bes4 \U a2 \U g2 f1
  \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Хри" -- "стос" "раж" -- "да" -- "ет" -- "ся," "сла" -- "ви" -- "те:" "Хри" --
  "стос" "с не" -- "бес," "сря" -- "щи" -- "те:" "Хри" -- "стос" "на" "зем" --
  "ли," "воз" -- "но" -- "си" -- "те" -- "ся." "Пой" -- "те" "Гос" -- "по" --
  "де" -- "ви" "вся" __ \skip1 "зем" -- "ля," "и" "ве" -- "се" -- "ли" -- "ем"
  "вос" -- "пой" -- "те," "лю" -- "ди" -- "е," "я" -- "ко" "про" -- "сла" --
  "ви" -- "ся." "Преж" __ \skip1 \skip1 \skip1 "де" "век" "от" "От" -- "ца"
  "рож" -- "ден" -- "но" -- "му" "не" -- "тлен" -- "но" "Сы" -- "ну," "и" "в по"
  -- "след" -- "ня" -- "я" "от" "Де" __ \skip1 "вы" "во" -- "пло" -- "щен" --
  "но" -- "му" "без" -- "се" -- "мен" -- "но," "Хри" -- "сту" "Бо" -- "гу" "во"
  -- "зо" -- "пи" -- "им:" "воз" -- "не" -- "сый" __ \skip1 "рог" "наш," "свят"
  "е" -- "си," "Гос" -- "по" -- "ди." "Жезл" "из" "ко" -- "ре" -- "не" "И" --
  "ес" -- "се" -- "о" -- "ва," "и" "цвет" "от" "не" -- "го," "Хри" -- "сте,"
  "от" "Де" -- "вы" "про" -- "зябл" "е" -- "си," "из" "го" -- "ры" __ \skip1
  "хваль" -- "ный," "при" -- "о" -- "се" -- "нен" -- "ны" -- "я" "ча" __ \skip1
  "щи," "при" -- "шел" "е" -- "си" "во" -- "площ" -- "ся" "от" "не" -- "ис" --
  "ку" -- "со" -- "муж" -- "ны" -- "я" "не" -- "ве" -- "ще" -- "ствен" -- "ный"
  "и" "Бо" -- "же:" "сла" -- "ва" "си" -- "ле" "Тво" -- "ей" "Гос" -- "по" --
  "ди." "Бог" "сый" "ми" -- "ра," "О" -- "тец" "щед" -- "рот," "ве" -- "ли" --
  "ка" -- "го" "со" -- "ве" -- "та" "Тво" -- "е" -- "го" "Ан" -- "ге" -- "ла,"
  "мир" "по" -- "да" -- "ва" -- "ю" -- "ща," "по" -- "слал" "е" -- "си" "нам:"
  "тем" "бо" -- "го" -- "ра" -- "зу" -- "ми" -- "я" "к све" -- "ту" "на" --
  "ставль" -- "ше" -- "ся," "от" "но" -- "щи" "у" -- "тре" -- "ню" -- "ю" --
  "ще," "сла" -- "во" -- "сло" -- "вим" "Тя" "че" -- "ло" -- "ве" -- "ко" --
  "люб" __ \skip1 "че." "Из" "у" -- "тро" -- "бы" "И" -- "о" __ \skip1 "ну"
  "мла" -- "ден" -- "ца" "из" -- "бле" -- "ва" "мор" -- "ский" __ \skip1
  "зверь," "я" -- "ко" -- "ва" "при" -- "ят:" "в Де" -- "ву" "же" "всель" --
  "ше" -- "е" -- "ся" "Сло" __ \skip1 "во," "и" "плоть" "при" -- "ем" -- "ше" --
  "е," "прой" -- "де" "со" -- "хран" -- "ше" -- "е" "не" -- "тлен" -- "ну:" "е"
  -- "го" -- "же" "бо" "не" "по" -- "стра" -- "да" "ис" -- "тле" -- "ни" -- "я,"
  "рожд" -- "шу" -- "ю" "со" -- "хра" -- "ни" "не" -- "вреж" -- "ден" __ \skip1
  "ну." "От" -- "ро" -- "цы" "бла" -- "го" -- "че" -- "сти" -- "ю" "со" -- "вос"
  -- "пи" -- "та" __ \skip1 "ни," "зло" -- "че" -- "сти" -- "ва" -- "го" "ве" --
  "ле" -- "ни" -- "я" "не" -- "брег" __ \skip1 "ше," "ог" -- "нен" -- "на" --
  "го" "пре" -- "ще" -- "ни" -- "я" "не" "у" -- "бо" -- "я" -- "ша" -- "ся,"
  "но" "по" -- "сре" -- "ди" "пла" -- "ме" -- "не" "сто" -- "я" -- "ще" "по" --
  "я" -- "ху:" "От" __ \skip1 "цев" "Бо" -- "же," "бла" -- "го" -- "сло" --
  "вен" "е" -- "си." "Чу" -- "да" "пре" -- "ес" -- "те" -- "ствен" -- "на" --
  "го" "ро" -- "со" -- "да" -- "тель" -- "на" -- "я" "из" -- "о" -- "бра" --
  "зи" "пещь" "об" -- "раз:" "не" "бо," "я" -- "же" "при" -- "ят" "па" -- "лит"
  "ю" -- "ны" -- "я," "я" -- "ко" "ни" -- "же" "огнь" "Бо" -- "же" -- "ства"
  "Де" __ \skip1 "вы," "в ню" -- "же" "вни" -- "де" "у" -- "тро" -- "бу." "Тем"
  "вос" -- "пе" -- "ва" -- "ю" -- "ще" "вос" -- "по" -- "ем:" "да" "бла" -- "го"
  -- "сло" -- "вит" "тварь" "вся" "Гос" -- "по" -- "да," "и" "пре" -- "воз" --
  "но" -- "сит" "во" "вся" "ве" __ \skip1 "ки." "Та" -- "ин" -- "ство" "стран"
  -- "но" -- "е" "ви" -- "жу" "и" "пре" -- "слав" -- "но" -- "е:" "не" -- "бо,"
  "вер" -- "теп:" "пре" -- "стол" "Хе" -- "ру" -- "вим" -- "ский," "Де" -- "ву:"
  "я" -- "сли," "вме" -- "сти" -- "ли" -- "ще," "в них" "же" "воз" -- "ле" --
  "же" "не" -- "вме" -- "сти" -- "мый" "Хри" -- "стос" "Бог:" "е" -- "го" --
  "же" "вос" -- "пе" -- "ва" -- "ю" -- "ще" "ве" -- "ли" -- "ча" __ \skip1 "ем."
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

