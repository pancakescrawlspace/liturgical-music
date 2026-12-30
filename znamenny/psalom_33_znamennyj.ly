\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/psalom_33_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Псалом 33"
  subsubtitle = "глас 2"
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
PartPOneVoiceOne = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 19/4 \key f \major \U f4
  \U f4 \U f4 \U g4 ( \U a4 ) \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U g4 (
  \U a4 ) \U a4 ( g1 ) | \break % 1
  \once \omit Staff.TimeSignature \time 21/4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4
  \U g4 \U f4 \U g2 \U f4 ( \U e4 ) f1 \U f4 \U g4 ( \U a4 ) \U g4 \U g4 | \break % 2
  \once \omit Staff.TimeSignature \time 19/4 \U g4 \U g4 \U g4 \U g4 \U a4 \U g2
  \U g4 f1 \U f4 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 3
  \once \omit Staff.TimeSignature \time 5/1 \U g4 \U g4 \U g4 \U f4 \U e2 ( \U f2
  ) g1 \U f4 \U g4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 | \break % 4
  \once \omit Staff.TimeSignature \time 6/1 \U f4 \U g2 ( \U f4 \U e4 ) f1 \U f4
  \U f4 \U f4 \U g4 ( \U a4 ) \U g4 \U g4 \U g4 \U a4 \U g2 f1 | \break % 5
  \once \omit Staff.TimeSignature \time 5/1 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U f4 \U e2 \U f2 g1 \U f4 \U g4 \U a4 \U a4 \U a4 | \break % 6
  \U a4 \U g4 \U f4 \U g2 \U f4 ( \U e4 ) f1 \U f4 \U f4 \U g4 ( \U a4 ) \U g4
  \U g4 \U g4 \U g4 \U g4 | \break % 7
  \once \omit Staff.TimeSignature \time 6/1 \U a4 \U g2 \U g4 f1 \U f4 \U g4 \U
  g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U e2 ( \U f2 ) g1 | \break % 8
  \once \omit Staff.TimeSignature \time 21/4 \U g4 \U a4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U g4 \U f4 \U g2 \U f4 ( \U e4 ) f1 \U f4 \U f4 \U g4 ( \U a4 ) | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 5/1 \U g4 \U g4 \U g4 \U g4 \U a4 \U g2
  f1 \U f4 \U f4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 10
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U e2 \U f2 g1 \U g4 \U
  a4 \U a4 | \break % 11
  \U a4 \U a4 \U a4 \U a4 \U g4 \U f4 \U g2 \U f4 ( \U e4 ) f1 \U f4 \U g4 ( \U
  a4 ) \U g4 \U g4 \U g4 | \break % 12
  \once \omit Staff.TimeSignature \time 25/4 \U g4 \U a4 \U g2 \U g4 f1 \U g4 \U
  g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U e2 \U f4 \U f4 g1 | \break % 13
  \once \omit Staff.TimeSignature \time 11/2 \U f4 \U g4 \U a4 \U a4 \U a4 \U a4
  \U g4 \U f4 \U g2 \U g4 \U f4 \U e4 f1 \U f4 \U g4 ( \U a4 ) \U g4 \U g4 | \break % 14
  \once \omit Staff.TimeSignature \time 5/1 \U g4 \U g4 \U g4 \U g4 \U g4 \U a4
  \U g2 f1 \U f4 \U g4 \U g4 \U g4 \U g4 \U f4 \U e2 | \break % 15
  \once \omit Staff.TimeSignature \time 25/4 \U f2 g1 \U f4 \U f4 \U g4 \U g4 \U
  g4 \U g4 \U g4 \U a2. ( \U g4 \U a2 \U g2 ) f1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бла" -- "гос" -- "ло" -- "влю" __ \skip1 "Го" -- "спо" -- "да" "на" "вся" --
  "ко" -- "е" "вре" __ \skip1 "мя,/" __ \skip1 "вы" -- "ну" "хва" -- "ла" "Е" --
  "го" "во" "у" -- "стех" "мо" __ \skip1 "их./" "О" "Го" __ \skip1 "спо" -- "де"
  "по" -- "хва" -- "ли" -- "тся" "ду" -- "ша" "мо" -- "я:/" "да" "у" -- "слы" --
  "шат" "кро" -- "тцы" -- "и" "и" "воз" -- "ве" -- "се" -- "ля" __ \skip1
  "тся./" "Воз" -- "ве" -- "ли" -- "чи" -- "те" "Го" -- "спо" -- "да" "со" "мно"
  __ \skip1 \skip1 "ю,/" "и" "воз" -- "не" -- "сем" __ \skip1 "и" -- "мя" "Е" --
  "го" "вку" -- "пе./" "Взы" -- "сках" "Го" -- "спо" -- "да," "и" "у" -- "слы"
  -- "ша" "мя/" "и" "от" "всех" "ско" -- "рбей" "мо" -- "их" "из" -- "ба" --
  "ви" __ \skip1 "мя./" "При" -- "сту" -- "пи" __ \skip1 "те" "к Не" -- "му" "и"
  "про" -- "све" -- "ти" -- "те" -- "ся,/" "и" "ли" -- "ца" "ва" -- "ша" "не"
  "по" -- "сты" -- "дя" __ \skip1 "тся./" "Сей" "ни" -- "щий" "во" -- "ззва,"
  "и" "Го" -- "сподь" "у" -- "слы" -- "ша" __ \skip1 "и,/" "и" "от" "всех" __
  \skip1 "скор" -- "бей" "е" -- "го" "спа" -- "се" "и./" "О" -- "пол" -- "чит"
  -- "ся" "ан" -- "гел" "Гос" -- "по" -- "день" "о" -- "крест" "боя" -- "щих" --
  "ся" "Е" -- "го" "и" "из" -- "ба" -- "вит" "их./" "Вку" -- "си" -- "те" "и"
  "ви" -- "ди" -- "те," "я" -- "ко" "благ" "Го" __ \skip1 "сподь:/" "бла" --
  "жен" __ \skip1 "муж," "и" -- "же" "у" -- "по" -- "ва" -- "ет" "нань./" "Бой"
  -- "те" -- "ся" "Го" -- "спо" -- "да," "вси" "свя" -- "ти" -- "и" "Е" --
  "го,/" "я" -- "ко" "несть" "ли" -- "ше" -- "ни" -- "я" "бо" -- "я" -- "щым" --
  "ся" "Е" -- "го./" "Бо" -- "га" __ \skip1 "ти" -- "и" "об" -- "ни" -- "ща" --
  "ша" "и" "взал" -- "ка" -- "ша:/" "взыс" -- "ка" -- "ю" -- "щи" -- "и" "же"
  "Го" -- "спо" -- "да//" "не" "ли" -- "шат" -- "ся" "вся" -- "ка" -- "го" "бла"
  __ \skip1 \skip1 \skip1 "га."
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

