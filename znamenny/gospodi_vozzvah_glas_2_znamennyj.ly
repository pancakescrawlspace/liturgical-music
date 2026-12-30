\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/gospodi_vozzvah_glas_2_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Господи, воззвах"
  subsubtitle = "глас 2"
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
PartPOneVoiceOne = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 7/1 \key f \major \U g2
  \U g2 \U g2 \U g2 \U g2 \U g2 \U g2 \U a2 \D bes2. ( \U a4 \D bes2 ) \U a2 g1
  | \break % 1
  \once \omit Staff.TimeSignature \time 5/1 \U f2 \U a2 \U g4 ( \U f4 ) \U g4 (
  \U a4 ) \D bes2. ( \U a4 \D bes2 ) \U a2 g1 | \break % 2
  \once \omit Staff.TimeSignature \time 3/1 \U g2 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 3
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g2 ^\fermata | \break % 4
  \once \omit Staff.TimeSignature \time 9/2 \U g2 \U g2 \U a2 \D bes2 \D bes4 (
  \U a4 ) \D bes2 \U a2 g1 | \break % 5
  \once \omit Staff.TimeSignature \time 5/1 \U f2 \U a2 \U g4 ( \U f4 ) \U g4 (
  \U a4 ) \D bes2. ( \U a4 \D bes2 ) \U a2 g1 | \break % 6
  \once \omit Staff.TimeSignature \time 13/4 \U g4 \U g4 \U g2 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 7
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g2 \U g4 \U g4 \U g4 \U g4 \U g4 | \break % 8
  \once \omit Staff.TimeSignature \time 23/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g2
  \U g2 \U a2 \D bes2. ( \U a4 \D bes2 ) \U a2 g1 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 5/1 \U f4 ( \U g4 ) \U a2 \U g4 ( \U f4
  ) \U g4 ( \U a4 ) \D bes2. ( \U a4 \D bes2 ) \U a2 g1 \bar "|." \break % 10
  \once \omit Staff.TimeSignature \time 15/4 \key c \major \U g4 ^\markup
  "На 10: Изведи из темницы душу мою,/" \U g4 \U g4 \U g4 \U g4 \U f4 \U a4 \U a4
  \U a4 \U g4 \U g4 f1 \bar "||" \break % 11
  \once \omit Staff.TimeSignature \time 3/1 \U g4 ^\markup
  "Мене ждут праведницы,/" \U g4 \U g4 \U f4 \U a2 \U g2 f1 \bar "||" \break % 12
  \once \omit Staff.TimeSignature \time 7/2 \U g4 ^\markup
  "На 8: Из глубины воззвах к Тебе Господи,/" \U g4 \U g4 \U g4 \U g4 \U f4 \U a2
  ( \U g2 ) f1 \bar "||" \break % 13
  \once \omit Staff.TimeSignature \time 15/4 \U g4 ^\markup
  "Да будут уши Твои,/" \U g4 \U g4 \U g4 \U g4 \U f4 \U a4 \U a4 \U a4 \U g4 \U
  g4 f1 \bar "||" \break % 14
  \once \omit Staff.TimeSignature \time 7/2 \U g4 ^\markup
  "На 6: Аще беззакония назриши Господи, Господи, кто постоит?/" \U g4 \U g4 \U
  g4 \U g4 \U g4 \U f4 \U a4 \U a4 \U g4 f1 \bar "||" \break % 15
  \once \omit Staff.TimeSignature \time 4/1 \U g4 ^\markup
  "Имене ради Твоего потерпех Тя Господи, потерпе душа моя в слово Твое,/" \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U a2 \U g2 f1 \bar "||" \break % 16
  \once \omit Staff.TimeSignature \time 17/4 \U g4 ^\markup
  "На 4: От стражи утренния до нощи, от стражи утренния,/" \U g4 \U g4 \U g4 \U
  g4 \U g4 \U g4 \U g4 \U f4 \U a2 \U g2 f1 \bar "||" \break % 17
  \once \omit Staff.TimeSignature \time 5/1 \U g4 ^\markup
  "Яко у Господа милость, и многое у Него избавление,/" \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U a4 \U a4 \U g4 f1 \bar "||" \break % 18
  \once \omit Staff.TimeSignature \time 15/4 \U g4 ^\markup
  "Хвалите Господа вси языцы,/" \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U a2 \U g2
  f1 \bar "||" \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 4/1 \U g4 ^\markup
  "Яко утвердися милость Его на нас,/" \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U f4 \U a4 \U a4 \U g4 f1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Го" -- "спо" -- "ди," "во" -- "ззвах" "к Те" -- "бе," "у" -- "слы" __ \skip1
  \skip1 "ши" "мя." "У" -- "слы" -- "ши" __ \skip1 "мя" __ \skip1 "Го" __ \skip1
  \skip1 "спо" -- "ди." "Го" -- "спо" -- "ди," "во" -- "ззвах" "к Те" -- "бе,"
  "у" -- "слы" -- "ши" "мя:" "во" -- "нми" "гла" -- "су" "мо" -- "ле" -- "ни" --
  "я" "мо" -- "е" -- "го," "вне" -- "гда" "во" -- "ззва" -- "ти" __ \skip1 "ми"
  "к Те" -- "бе." "У" -- "слы" -- "ши" __ \skip1 "мя" __ \skip1 "Го" __ \skip1
  \skip1 "спо" -- "ди." "Да" "и" -- "спра" -- "ви" -- "тся" "мо" -- "ли" --
  "тва" "мо" -- "я," "я" -- "ко" "ка" -- "ди" -- "ло" "пред" "То" -- "бо" --
  "ю," "во" -- "зде" -- "я" -- "ни" -- "е" "ру" -- "ку" "мо" -- "е" -- "ю," "же"
  -- "ртва" "ве" -- "че" __ \skip1 \skip1 "рня" -- "я." "У" __ \skip1 "слы" --
  "ши" __ \skip1 "мя" __ \skip1 "Го" __ \skip1 \skip1 "спо" -- "ди." "и" --
  "спо" -- "ве" -- "да" -- "ти" -- "ся" "и" -- "ме" -- "ни" "Тво" -- "е" --
  "му." "до" -- "нде" -- "же" "во" -- "зда" -- "си" "мне." "Го" -- "спо" --
  "ди," "у" -- "слы" -- "ши" "глас" __ \skip1 "мой." "вне" -- "млю" -- "ще"
  "гла" -- "су" "мо" -- "ле" -- "ни" -- "я" "мо" -- "е" -- "го." "я" -- "ко" "у"
  "Те" -- "бе" "о" -- "чи" -- "ще" -- "ни" -- "е" "есть." "у" -- "по" -- "ва"
  "ду" -- "ша" "мо" -- "я" "на" "Го" -- "спо" -- "да." "да" "у" -- "по" -- "ва"
  -- "ет" "И" -- "зра" -- "иль" "на" "Го" -- "спо" -- "да." "и" "Той" "и" --
  "зба" -- "вит" "И" -- "зра" -- "и" -- "ля" "от" "всех" "бе" -- "зза" -- "ко"
  -- "ний" "е" -- "го." "по" -- "хва" -- "ли" -- "те" "Е" -- "го" "вси" "лю" --
  "ди" -- "е." "и" "и" -- "сти" -- "на" "Го" -- "спо" -- "дня" "пре" -- "бы" --
  "ва" -- "ет" "во" "век."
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

