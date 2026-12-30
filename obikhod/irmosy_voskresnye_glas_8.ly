\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from obikhod/irmosy_voskresnye_glas_8.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ирмосы воскресные"
  subsubtitle = "глас 8"
  composer = \markup \right-column { "Сокращённый знаменный распев" "«Круг церковных песнопений», ч. I, 1911" }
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
PartPOneVoiceOne = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 5/2 \key f \major \U g4
  ^\markup \bold "Песнь 1" \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4
  | \break % 1
  \once \omit Staff.TimeSignature \time 3/1 \U a4 \U g4 \U f4 \U e4 \U d2 \U g4
  \U g4 \U a4 \D bes2 \U a4 | \break % 2
  \once \omit Staff.TimeSignature \time 7/2 \U a4 \U g2 \U g4 \U g4 \U g2 \U f4
  \U g4 \U a2 \U g4 \U g4 \U f4 | \break % 3
  \once \omit Staff.TimeSignature \time 25/8 \U a4 \U g4 \U f4 \U e4 \U d2 \U g4
  \U g4 \U g4 \U g4 \U d4 \U e4 \U f8 | \break % 4
  \once \omit Staff.TimeSignature \time 3/1 \U g2 \U f4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U a4 \U g2 \U f4 | \break % 5
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U a4 \D bes4 \U a4 \U a4 \U
  g2 \U f4 \U a2 \U g4 \U g4 \U g4 | \break % 6
  \once \omit Staff.TimeSignature \time 9/4 \U a4 \U f2 \U e2 d1 \bar "|." \break % 7
  \once \omit Staff.TimeSignature \time 3/1 \U g4 ^\markup \bold "Песнь 3" \U g4
  \U g2 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g2 | \break % 8
  \once \omit Staff.TimeSignature \time 11/4 \U g4 \U f2 \U f4 \U a4 \U a4 \U a4
  \U a4 \U a4 \U a4 \U a4 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 15/4 \U g2 \U f2 \U g2 \U a4 \D bes2 \U
  a4 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 10
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U g4 \U g4 \U e4 \U f4 \U g4
  \U f4 \U e4 \U d2 \U g4 \U g4 | \break % 11
  \U g2 \U f2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 12
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U a2 \U g4 \U a4 \U f2 \U e2
  d1 \bar "|." \break % 13
  \U g2 ^\markup \bold "Песнь 4" \U g4 \U g4 \U g4 \U g4 \U g2 \U g4 \U f2 \U a4
  \U a4 | \break % 14
  \once \omit Staff.TimeSignature \time 4/1 \U a4 \U a4 \U g2 \U f2 \U g2 \D bes2
  \U a4 \U g2 \U g4 \U g4 \U e4 | \break % 15
  \once \omit Staff.TimeSignature \time 13/4 \U f2 \U f4 \U f4 \U e4 \U d2 \U g4
  \U g4 \U g2 \U g4 \U g4 | \break % 16
  \U g2 \U f2 \U f4 \U a4 \U a4 \U a4 \U a4 \U g2 \U g4 \U g4 | \break % 17
  \once \omit Staff.TimeSignature \time 5/2 \U f2 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 | \break % 18
  \once \omit Staff.TimeSignature \time 7/2 \U e4 f1 \U d2 \U f4 \U f4 \U f4 \U
  f4 \U f4 \U f4 \U f4 | \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U a2 \U g4 \U a4 \U f2 \U e2
  d1 \bar "|." \break % 20
  \U g2 ^\markup \bold "Песнь 5" \U g4 \U g4 \U g4 \U g2 \U g4 \U g4 \U f2 \U f4
  \U g4 | \break % 21
  \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g2 \U f2 | \break % 22
  \U g2 \U g4 \U a4 \D bes2 \U a4 \U a4 \U g2 \U g4 \U g4 \U g4 | \break % 23
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U e4 \U f4 \U g4 \U f4
  \U e4 \U d2 \U g4 \U g4 \U g4 \U g2 | \break % 24
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U g4 \U g4 \U g4 \U g2 \U g4
  \U g4 \U g4 \U g4 \U f2 | \break % 25
  \once \omit Staff.TimeSignature \time 17/4 \U f4 \U f4 \U f4 \U f4 \U g4 \U a2
  \U g4 \U a4 \U f2 \U e2 d1 \bar "|." \break % 26
  \once \omit Staff.TimeSignature \time 13/4 \U g4 ^\markup \bold "Песнь 6" \U g2
  \U g4 \U g4 \U g2 \U f2 \U a4 \U a4 \U a4 \U a4 | \break % 27
  \once \omit Staff.TimeSignature \time 3/1 \U a4 \U g2 \U g4 \U g4 \U g4 \U f2
  \U g4 \U g4 \U g4 \U a4 | \break % 28
  \once \omit Staff.TimeSignature \time 15/4 \D bes2 \U a2 \U g4 \U g4 \U g4 \U
  e4 \U f4 \U g4 \U f4 \U e4 \U d2 \U g4 | \break % 29

  \barNumberCheck #30
  \once \omit Staff.TimeSignature \time 13/4 \U g2 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g2 \U g4 \U f2 | \break % 30
  \once \omit Staff.TimeSignature \time 15/4 \U f4 \U f4 \U g4 \U a2 \U g4 \U a4
  \U f2 \U e4 \U e4 d1 \bar "|." \break % 31
  \once \omit Staff.TimeSignature \time 7/2 \U g2 ^\markup \bold "Песнь 7" \U g4
  \U g4 \U g4 \U g4 \U g2 \U g4 \U e2 \U a2 \U a4 | \break % 32
  \once \omit Staff.TimeSignature \time 3/1 \U a4 \U a4 \U a4 \U a4 \U a4 \U g2
  \U g4 \U g4 \U g4 \U f2 | \break % 33
  \once \omit Staff.TimeSignature \time 11/4 \U g4 \U a4 \D bes2 \U a4 \U g4 \U
  g4 \U g4 \U g4 \U g4 \U g4 | \break % 34
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U g4 \U g4 \U g4 \U e4 f1 \U
  d2 \U g2 \U g4 \U g4 | \break % 35
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g2 \U f2 | \break % 36
  \U f4 \U f4 \U f4 \U f4 \U f4 \U g4 \U a2 \U g4 \U a4 \U f2 | \break % 37
  \once \omit Staff.TimeSignature \time 3/2 \U e2 d1 \bar "|." \break % 38
  \once \omit Staff.TimeSignature \time 3/1 \U g4 ^\markup \bold "Песнь 8" \U g4
  \U g2 \U g4 \U g4 \U f2 \U f4 \U a4 \U a4 \U a4 | \break % 39

  \barNumberCheck #40
  \once \omit Staff.TimeSignature \time 4/1 \U g2 \U f2 \U g2 \U g4 \U g4 \U a4
  \D bes2 \U a4 \U g4 \U f2 \U f4 | \break % 40
  \once \omit Staff.TimeSignature \time 7/2 \U f4 \U e4 \U d2 \U g2 \U g4 \U g4
  \U g4 \U g2 \U g4 \U f2 | \break % 41
  \once \omit Staff.TimeSignature \time 4/1 \U f4 \U a4 \U a4 \U a4 \U a4 \U g2
  \U f2 \U g2 \U g4 \U a4 \D bes2 \U a4 | \break % 42
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U e4 f1 \U d2 \U g2 | \break % 43
  \once \omit Staff.TimeSignature \time 3/1 \U g4 \U g4 \U g4 \U g4 \U g4 \U g2
  \U f2 \U f4 \U a4 \U a4 | \break % 44
  \U a4 \U a4 \U g2 \U f2 \U f4 \U f4 \U f4 \U f4 \U f4 \U g4 | \break % 45
  \U a2 \U g4 \U a4 \U f2 \U e2 d1 \bar "|." \break % 46
  \once \omit Staff.TimeSignature \time 13/4 \U g4 ^\markup \bold "Песнь 9" \U g4
  \U g2 \U g4 \U g4 \U g4 \U g2 \U f2 \U f4 \U g4 | \break % 47
  \U a2 \U a4 \U a4 \U g2 \U g4 \U g4 \U g4 \U f2 \U g4 \U a4 | \break % 48
  \once \omit Staff.TimeSignature \time 15/4 \U a2 \U a4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U e4 f1 \U d2 | \break % 49

  \barNumberCheck #50
  \once \omit Staff.TimeSignature \time 3/1 \U f4 \U g2 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g2 \U g4 \U g4 | \break % 50
  \once \omit Staff.TimeSignature \time 11/4 \U g4 \U g4 \U f2 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 | \break % 51
  \once \omit Staff.TimeSignature \time 5/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U g4 | \break % 52
  \once \omit Staff.TimeSignature \time 7/2 \U a2 \U g4 \U g4 \U g4 \U a4 \U f2
  \U e2 d1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Ко" -- "ле" -- "сни" -- "це" -- "го" -- "ни" -- "те" -- "ля" "Фа" -- "ра" --
  "о" -- "на" "по" -- "гру" -- "зи" "чу" -- "до" -- "тво" -- "ряй" "и" -- "но"
  -- "гда" "Мо" -- "и" -- "сей" -- "ский" __ \skip1 "жезл," "кре" -- "сто" --
  "об" -- "раз" -- "но" "по" -- "ра" -- "зив," "и" "раз" -- "де" -- "лив" "мо"
  __ \skip1 \skip1 "ре," "Из" -- "ра" -- "и" -- "ля" "же" "бег" -- "ле" -- "ца,"
  "пе" -- "ше" -- "ход" __ \skip1 "ца" "спа" -- "се," "песнь" "Бо" -- "го" --
  "ви" "вос" -- "пе" -- "ва" -- "ю" -- "ща." "У" -- "твер" -- "ждей" "вна" --
  "ча" -- "ле" "не" -- "бе" -- "са" "ра" -- "зу" -- "мом," "и" "зе" -- "млю"
  "на" "во" -- "дах" "о" -- "сно" -- "ва" __ \skip1 "вый," "на" "ка" -- "ме" --
  "ни" "мя," "Хри" -- "сте," "за" -- "по" -- "ве" -- "дей" "Тво" -- "их" __
  \skip1 "у" -- "твер" -- "ди," "я" -- "ко" "несть" "свят," "па" -- "че" "Те" --
  "бе," "е" -- "ди" -- "не" "Че" -- "ло" -- "ве" __ \skip1 "ко" -- "люб" __
  \skip1 "че." "Ты" "мо" -- "я" "кре" -- "пость," "Го" -- "спо" -- "ди," "Ты"
  "мо" -- "я" "и" "си" __ \skip1 "ла," "Ты" "мой" "Бог," "Ты" "мо" -- "е" "ра"
  -- "до" -- "ва" -- "ни" -- "е," "не" "о" -- "ставль" "не" -- "дра" "От" --
  "ча," "и" "на" -- "шу" "ни" -- "ще" -- "ту" "по" -- "се" -- "тив." "Тем"
  "с про" -- "ро" -- "ком" "Ав" -- "ва" -- "ку" -- "мом" "зо" -- "ву" "Ти:" "си"
  -- "ле" "Тво" -- "ей" "сла" -- "ва," "Че" -- "ло" -- "ве" __ \skip1 "ко" --
  "люб" __ \skip1 "че." "Вску" -- "ю" "мя" "от" -- "ри" -- "нул" "е" -- "си"
  "от" "ли" -- "ца" "Тво" -- "е" -- "го," "Све" -- "те" "не" -- "за" -- "хо" --
  "ди" __ \skip1 "мый," "и" "по" -- "кры" -- "ла" "мя" "есть" "чуж" -- "да" --
  "я" "тма" "о" -- "ка" -- "ян" __ \skip1 "на" __ \skip1 "го;" "но" "об" -- "ра"
  -- "ти" "мя" "и" "к све" -- "ту" "за" -- "по" -- "ве" -- "дей" "Тво" -- "их"
  "пу" -- "ти" "мо" -- "я" "на" -- "пра" -- "ви," "мо" -- "лю" __ \skip1 "ся."
  "О" -- "чи" -- "сти" "мя," "Спа" -- "се," "мно" -- "га" "бо" "без" -- "за" --
  "ко" -- "ни" -- "я" "мо" -- "я," "и" "из" "глу" -- "би" -- "ны" "зол" "воз" --
  "ве" -- "ди," "мо" -- "лю" __ \skip1 \skip1 \skip1 "ся:" "к Те" -- "бе" "бо"
  "во" -- "зо" -- "пих," "и" "у" -- "слы" -- "ши" "мя," "Бо" -- "же" "спа" --
  "се" __ \skip1 "ни" -- "я" "мо" -- "е" -- "го." "Бо" -- "жи" -- "я" "сниз" --
  "хо" -- "жде" -- "ни" -- "я" "огнь" "у" -- "сты" -- "де" -- "ся" "в Ва" --
  "ви" -- "ло" -- "не" "и" -- "но" -- "гда;" "се" -- "го" "ра" -- "ди" "от" --
  "ро" -- "цы" "в пе" -- "щи" "ра" -- "до" -- "ван" -- "но" -- "ю" "но" -- "го"
  -- "ю," "я" -- "ко" "во" "цвет" -- "ни" -- "це" "ли" -- "ку" -- "ю" -- "ще,"
  "по" -- "я" -- "ху:" "Бла" -- "го" -- "сло" -- "вен" "е" -- "си," "Бо" -- "же"
  "О" -- "тец" "на" -- "ших." "Сед" -- "ме" -- "ри" -- "це" -- "ю" "пещь" "хал"
  -- "дей" -- "ский" "му" -- "чи" __ \skip1 "тель" "бо" -- "го" -- "че" -- "сти"
  -- "вым" "не" -- "ис" -- "тов" -- "но" "раз" -- "жже," "си" -- "ло" -- "ю"
  "же" "луч" -- "ше" -- "ю" "спа" -- "се" -- "ны" "си" -- "я" "ви" __ \skip1
  "дев," "Твор" __ \skip1 "цу" "и" "Из" -- "ба" -- "ви" -- "те" -- "лю" "во" --
  "пи" -- "я" -- "ше:" "От" -- "ро" -- "цы," "бла" -- "го" -- "сло" -- "ви" --
  "те," "свя" -- "щен" -- "ни" -- "цы," "вос" -- "пой" -- "те," "лю" -- "ди" --
  "е," "пре" -- "воз" -- "но" -- "си" -- "те" "во" "вся" "ве" -- "ки." "У" --
  "жа" -- "се" -- "ся" "о" "сем" "не" -- "бо," "и" "зе" -- "мли" "у" -- "ди" --
  "ви" -- "ша" -- "ся" "кон" -- "цы," "я" -- "ко" "Бог" "я" -- "ви" -- "ся" "че"
  -- "ло" -- "ве" -- "ком" "плот" -- "ски," "и" "чре" -- "во" "Тво" -- "е"
  "бысть" "про" -- "стран" -- "ней" -- "ше" -- "е" "не" -- "бес." "Тем" "Тя,"
  "Бо" -- "го" -- "ро" -- "ди" -- "це," "Ан" -- "ге" -- "лов" "и" "че" -- "ло"
  -- "век" "чи" -- "но" -- "на" -- "ча" -- "ли" -- "я" "ве" -- "ли" -- "ча" __
  \skip1 "ют."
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

