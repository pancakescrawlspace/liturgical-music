\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/gospodi_vozzvah_glas_8_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Господи, воззвах"
  subsubtitle = "глас 8"
  composer = \markup \right-column { "Знаменный распев" "из рукописи Кирилло-Белозерского монастыря (632/889)" }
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
  \clef "treble" \once \omit Staff.TimeSignature \time 7/1 \key f \major \U f2
  \U f2 \U f2 \U f2 \U f2 \U f2 \U e2 \U f2 \U g2. ( \U e4 \U f2 ) \U e2 d1 | \break % 1
  \once \omit Staff.TimeSignature \time 11/2 \U d2 \U f2 \U f2 \U f2 \U e2. ( \U
  d4 \U f2 ) \U e2 ( \U d4 ) \U c4 ( d1 ) | \break % 2
  \once \omit Staff.TimeSignature \time 11/4 \U f4 ^\fermata \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 3
  \once \omit Staff.TimeSignature \time 3/1 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f2 | \break % 4
  \once \omit Staff.TimeSignature \time 9/2 \U f2 \U e2 \U f2 \U g2 \U g4 ( \U e4
  ) \U f2 \U e2 d1 | \break % 5
  \once \omit Staff.TimeSignature \time 11/2 \U d4 ( \U e4 ) \U f2 \U f2 \U f2
  \U e2. ( \U d4 \U f2 ) \U e2 ( \U d4 ) \U c4 ( d1 ) | \break % 6
  \once \omit Staff.TimeSignature \time 13/4 \U d4 \U d4 \U f2 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 7
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 8
  \once \omit Staff.TimeSignature \time 23/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2
  \U e2 \U f2 \U g2. ( \U e4 \U f2 ) \U e2 d1 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 11/2 \U d4 ( \U e4 ) \U f2 \U f2 \U f2
  \U e2. ( \U d4 \U f2 ) \U e2 ( \U d4 ) \U c4 ( d1 ) \bar "|." \break % 10
  \once \omit Staff.TimeSignature \time 6/1 \U d4 ^\markup
  "На 10: Изведи из темницы душу мою,/" \U e4 \U f4 \U f4 \U f4 \U d4 \U e2 \U f4
  ( \U e4 ) \U f2 \U d4 ( \U e4 ) \U d4 ( \U c4 ) d1 c1 \bar "||" \break % 11
  \once \omit Staff.TimeSignature \time 11/2 \U f4 ^\markup
  "Мене ждут праведницы,/" \U f4 \U f4 \U d4 \U e2 ( \U f4 \U e4 ) \U f2 \U d4
  \U e4 \U d4 \U c4 d1 c1 \bar "||" \break % 12
  \once \omit Staff.TimeSignature \time 13/2 \U d4 ^\markup
  "На 8: Из глубины воззвах к Тебе Господи,/" \U d4 \U d4 \U e4 \U f2 \U d2 \U e2
  ( \U f4 \U e4 \U f2 ) \U d4 ( \U e4 \U d4 \U c4 d1 c1 ) \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 25/4 \U d4 ^\markup
  "Да будут уши Твои,/" \U d4 \U e4 \U f2 \U f4 \U d4 \U e2 \U f4 ( \U e4 ) \U f2
  \U d4 ( \U e4 ) \U d4 ( \U c4 ) d1 c1 \bar "||" \break % 14
  \once \omit Staff.TimeSignature \time 13/2 \U d4 ^\markup
  "На 6: Аще беззакония назриши Господи, Господи, кто постоит?/" \U d4 \U d4 \U
  e4 \U f2 \U f4 \U d4 \U e2 \U f4 ( \U e4 ) \U f2 \U d4 ( \U e4 \U d4 \U c4 d1
  c1 ) \bar "||" \break % 15
  \once \omit Staff.TimeSignature \time 25/4 \U d4 ^\markup
  "Имене ради Твоего потерпех Тя Господи, потерпе душа моя в слово Твое,/" \U e4
  \U f2 \U f4 \U f4 \U d4 \U e2 \U f4 ( \U e4 \U f2 ) \U d4 ( \U e4 \U d4 \U c4
  ) d1 c1 \bar "|." \break % 16
  \U d4 ^\markup "На 4: От стражи утренния до нощи, от стражи утренния,/" \U d4
  \U e4 \U f2 \U f4 \U d4 \U e2 \U f4 ( \U e4 ) \U f2 \U d4 ( \U e4 \U d4 \U c4
  ) d1 c1 \bar "||" \break % 17
  \once \omit Staff.TimeSignature \time 19/4 \U d4 ^\markup
  "Яко у Господа милость, и многое у Него избавление,/" \U d4 \U e4 \U f2 \U f4
  \U f4 \U f4 \U f4 \U f4 \U d4 \U e2 \U f4 \U e4 \U f2 \U d4 ( \U e4 ) | \break % 18
  \once \omit Staff.TimeSignature \time 5/2 \U d4 ( \U c4 ) d1 c1 \bar "||" \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 6/1 \U d4 ^\markup
  "Хвалите Господа вси языцы,/" \U e4 \U f2 \U f4 \U d4 \U e2 \U f4 ( \U e4 \U f2
  ) \U d4 ( \U e4 \U d4 \U c4 ) d1 c1 \bar "||" \break % 20
  \once \omit Staff.TimeSignature \time 7/1 \U d4 ^\markup
  "Яко утвердися милость Его на нас,/" \U d4 \U d4 \U d4 \U e4 \U f2 \U f4 \U f4
  \U d4 \U e2 ( \U f4 \U e4 ) \U f2 \U d4 ( \U e4 \U d4 \U c4 ) d1 c1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Го" -- "спо" -- "ди," "во" -- "ззвах" "к Те" -- "бе," "у" -- "слы" __ \skip1
  \skip1 "ши" "мя." "У" -- "слы" -- "ши" "мя" "Го" __ \skip1 \skip1 "спо" __
  \skip1 "ди." __ \skip1 "Го" -- "спо" -- "ди," "во" -- "ззвах" "к Те" -- "бе,"
  "у" -- "слы" -- "ши" "мя:" "во" -- "нми" "гла" -- "су" "мо" -- "ле" -- "ни" --
  "я" "мо" -- "е" -- "го," "вне" -- "гда" "во" -- "ззва" -- "ти" __ \skip1 "ми"
  "к Те" -- "бе." "У" __ \skip1 "слы" -- "ши" "мя" "Го" __ \skip1 \skip1 "спо"
  __ \skip1 "ди." __ \skip1 "Да" "и" -- "спра" -- "ви" -- "тся" "мо" -- "ли" --
  "тва" "мо" -- "я," "я" -- "ко" "ка" -- "ди" -- "ло" "пред" "То" -- "бо" --
  "ю," "во" -- "зде" -- "я" -- "ни" -- "е" "ру" -- "ку" "мо" -- "е" -- "ю," "же"
  -- "ртва" "ве" -- "че" __ \skip1 \skip1 "рня" -- "я." "У" __ \skip1 "слы" --
  "ши" "мя" "Го" __ \skip1 \skip1 "спо" __ \skip1 "ди." __ \skip1 "и" -- "спо"
  -- "ве" -- "да" -- "ти" -- "ся" "и" -- "ме" __ \skip1 "ни" "Тво" __ \skip1 "е"
  __ \skip1 "му." __ \skip1 "до" -- "нде" -- "же" "во" -- "зда" __ \skip1 \skip1
  "си" "мне." __ \skip1 \skip1 \skip1 \skip1 \skip1 "Го" -- "спо" -- "ди," "у"
  -- "слы" -- "ши" "глас" __ \skip1 \skip1 \skip1 "мой." __ \skip1 \skip1 \skip1
  \skip1 \skip1 "вне" -- "млю" -- "ще" "гла" -- "су" "мо" -- "ле" -- "ни" __
  \skip1 "я" "мо" __ \skip1 "е" __ \skip1 "го." __ \skip1 "я" -- "ко" "у" "Те"
  -- "бе" "о" -- "чи" -- "ще" -- "ни" __ \skip1 "е" "есть." __ \skip1 \skip1
  \skip1 \skip1 \skip1 "у" -- "по" -- "ва" "ду" -- "ша" "мо" -- "я" "на" __
  \skip1 \skip1 "Го" __ \skip1 \skip1 \skip1 "спо" -- "да." "да" "у" -- "по" --
  "ва" -- "ет" "И" -- "зра" -- "иль" __ \skip1 "на" "Го" __ \skip1 \skip1 \skip1
  "спо" -- "да." "и" "Той" "и" -- "зба" -- "вит" "И" -- "зра" -- "и" -- "ля"
  "от" "всех" "бе" -- "зза" -- "ко" -- "ний" __ \skip1 "е" __ \skip1 "го." __
  \skip1 "по" -- "хва" -- "ли" -- "те" "Е" -- "го" "вси" __ \skip1 \skip1 "лю"
  __ \skip1 \skip1 \skip1 "ди" -- "е." "и" "и" -- "сти" -- "на" "Го" -- "спо" --
  "дня" "пре" -- "бы" -- "ва" __ \skip1 \skip1 "ет" "во" __ \skip1 \skip1 \skip1
  "век." __ \skip1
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

