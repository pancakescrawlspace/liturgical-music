\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/gospodi_vozzvah_glas_3_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Господи, воззвах"
  subsubtitle = "глас 3"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 13/2 \key f \major \U f2
  \U f2 \U f2 \U f2 \U f2 \U f2 \U f4 ( \U e4 ) \U f4 ( \U g4 ) a1 \U g2 f1 | \break % 1
  \once \omit Staff.TimeSignature \time 33/4 \U f4 ( \U g4 ) \U a2. ( \U f4 \U g2.
  \U f4 ) \U g4 ( \U a4 ) \D bes2 \U a2. ( \U g4 \U f2 \U e4 \U f4 \U g2 ) \U f2
  ( \U g4 \U a4 \U g4 ) g1 | \break % 2
  \once \omit Staff.TimeSignature \time 11/4 \U f4 ^\fermata \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 3
  \once \omit Staff.TimeSignature \time 7/2 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 f1 | \break % 4
  \once \omit Staff.TimeSignature \time 9/2 \U f2 \U f4 ( \U e4 ) \U f4 ( \U g4
  ) \U a2 \U a2 \U a2 \U g2 f1 | \break % 5
  \once \omit Staff.TimeSignature \time 33/4 \U f4 ( \U g4 ) \U a2. ( \U f4 \U g2.
  \U f4 ) \U g4 ( \U a4 ) \D bes2 \U a2. ( \U g4 \U f2 \U e4 \U f4 \U g2 ) \U f2
  ( \U g4 \U a4 \U g4 ) g1 | \break % 6
  \once \omit Staff.TimeSignature \time 13/4 \U f4 \U f4 \U f2 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 7
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2 \U f4 \U f4 \U f4 \U f4 \U f4 | \break % 8
  \once \omit Staff.TimeSignature \time 21/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2
  \U f4 ( \U e4 ) \U f4 ( \U g4 ) a1 \U g2 f1 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 33/4 \U f4 ( \U g4 ) \U a2. ( \U f4 \U g2.
  \U f4 ) \U g4 ( \U a4 ) \D bes2 \U a2. ( \U g4 \U f2 \U e4 \U f4 \U g2 ) \U f2
  ( \U g4 \U a4 \U g4 ) g1 \bar "|." \break % 10
  \once \omit Staff.TimeSignature \time 9/2 \key c \major \U g4 ^\markup
  "На 10: Изведи из темницы душу мою,/" \U g4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U
  a4 ) \U a4 \U a4 \U g4 ( \U a4 ) \U g4 ( \U f4 ) e1 \bar "||" \break % 11
  \once \omit Staff.TimeSignature \time 3/1 \U a4 ^\markup
  "Мене ждут праведницы,/" \U a4 \U a4 \U a4 \U g4 ( \U a4 ) \U g4 ( \U f4 ) e1
  \bar "||" \break % 12
  \once \omit Staff.TimeSignature \time 7/2 \U a4 ^\markup
  "На 8: Из глубины воззвах к Тебе Господи,/" \U a4 \U a4 \U a4 \U a4 \U a4 \U g4
  ( \U a4 \U g4 \U f4 ) e1 \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 9/2 \U a4 ^\markup "Да будут уши Твои,/"
  \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U a4 ) \U a4 \U a4 \U g4 ( \U a4 ) \U g4
  ( \U f4 ) e1 \bar "||" \break % 14
  \once \omit Staff.TimeSignature \time 4/1 \U a4 ^\markup
  "На 6: Аще беззакония назриши Господи, Господи, кто постоит?/" \U a4 \U a4 \U
  a4 \U g4 ( \U a4 ) \U a4 \U a4 \U g4 ( \U a4 ) \U g4 \U f4 e1 \bar "||" \break % 15
  \U g4 ^\markup
  "Имене ради Твоего потерпех Тя Господи, потерпе душа моя в слово Твое,/" \U g4
  \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U a4 ) \U g4 ( \U f4 ) e1 \bar
  "||" \break % 16
  \once \omit Staff.TimeSignature \time 17/4 \U g4 ^\markup
  "На 4: От стражи утренния до нощи, от стражи утренния,/" \U g4 \U g4 \U a4 \U
  a4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U a4 ) \U g4 ( \U f4 ) e1 \bar "||" \break % 17
  \once \omit Staff.TimeSignature \time 11/2 \U g4 ^\markup
  "Яко у Господа милость, и многое у Него избавление,/" \U g4 \U g4 \U a4 \U a4
  \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U a4 ) \U a4 \U a4 \U g4 ( \U a4 ) \U g4
  \U f4 e1 \bar "||" \break % 18
  \once \omit Staff.TimeSignature \time 15/4 \U g4 ^\markup
  "Хвалите Господа вси языцы,/" \U g4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 ( \U a4
  ) \U g4 ( \U f4 ) e1 \bar "||" \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 17/4 \U g4 ^\markup
  "Яко утвердися милость Его на нас,/" \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U g4 ( \U a4 ) \U g4 \U f4 e1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Го" -- "спо" -- "ди," "во" -- "ззвах" "к Те" -- "бе," __ \skip1 "у" __ \skip1
  "слы" -- "ши" "мя." "У" __ \skip1 "слы" __ \skip1 \skip1 \skip1 "ши" __ \skip1
  "мя" "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 \skip1
  "ди." "Го" -- "спо" -- "ди," "во" -- "ззвах" "к Те" -- "бе," "у" -- "слы" --
  "ши" "мя:" "во" -- "нми" "гла" -- "су" "мо" -- "ле" -- "ни" -- "я" "мо" -- "е"
  -- "го," "вне" -- "гда" __ \skip1 "во" __ \skip1 "ззва" -- "ти" "ми" "к Те" --
  "бе." "У" __ \skip1 "слы" __ \skip1 \skip1 \skip1 "ши" __ \skip1 "мя" "Го" __
  \skip1 \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1 \skip1 \skip1 "ди." "Да"
  "и" -- "спра" -- "ви" -- "тся" "мо" -- "ли" -- "тва" "мо" -- "я," "я" -- "ко"
  "ка" -- "ди" -- "ло" "пред" "То" -- "бо" -- "ю," "во" -- "зде" -- "я" -- "ни"
  -- "е" "ру" -- "ку" "мо" -- "е" -- "ю," "же" -- "ртва" __ \skip1 "ве" __
  \skip1 "че" -- "рня" -- "я." "У" __ \skip1 "слы" __ \skip1 \skip1 \skip1 "ши"
  __ \skip1 "мя" "Го" __ \skip1 \skip1 \skip1 \skip1 \skip1 "спо" __ \skip1
  \skip1 \skip1 "ди." "и" -- "спо" -- "ве" -- "да" -- "ти" -- "ся" "и" __ \skip1
  "ме" -- "ни" "Тво" __ \skip1 "е" __ \skip1 "му." "до" -- "нде" -- "же" "во" --
  "зда" __ \skip1 "си" __ \skip1 "мне." "Го" -- "спо" -- "ди," "у" -- "слы" --
  "ши" "глас" __ \skip1 \skip1 \skip1 "мой." "вне" -- "млю" -- "ще" "гла" --
  "су" "мо" -- "ле" __ \skip1 "ни" -- "я" "мо" __ \skip1 "е" __ \skip1 "го." "я"
  -- "ко" "у" "Те" -- "бе" __ \skip1 "о" -- "чи" -- "ще" __ \skip1 "ни" -- "е"
  "есть." "у" -- "по" -- "ва" "ду" -- "ша" "мо" -- "я" "на" "Го" __ \skip1 "спо"
  __ \skip1 "да." "да" "у" -- "по" -- "ва" -- "ет" "И" -- "зра" -- "иль" "на"
  "Го" __ \skip1 "спо" __ \skip1 "да." "и" "Той" "и" -- "зба" -- "вит" "И" --
  "зра" -- "и" -- "ля" "от" "всех" __ \skip1 "бе" -- "зза" -- "ко" __ \skip1
  "ний" "е" -- "го." "по" -- "хва" -- "ли" -- "те" "Е" -- "го" "вси" "лю" __
  \skip1 "ди" __ \skip1 "е." "и" "и" -- "сти" -- "на" "Го" -- "спо" -- "дня"
  "пре" -- "бы" -- "ва" __ \skip1 "ет" "во" "век."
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

