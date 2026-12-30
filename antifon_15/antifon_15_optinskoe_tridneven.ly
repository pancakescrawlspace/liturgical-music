\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from antifon_15/antifon_15_optinskoe_tridneven.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Днесь висит на древе"
  subtitle = "Антифон 15"
  composer = \markup \right-column { "6 гл., на подобен «Тридневен воскресл еси»" "нап. Оптиной пустыни" }
  "id: software" = "MuseScore Studio 4.7.5"
  "id: encoding-date" = "2026-10-29"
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
PartPOneVoiceOne = \relative a' {
  \clef "treble" \once \omit Staff.TimeSignature \time 13/4 \key f \major \U a2
  ( \U f8 [ \U g8 ] \U a4 ) \U a4 \U a4 \U a4 \U a4 ( \U g2 \U a4 ) \U f2 | % 1
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U f4 \U g4 \U a4 ( \U g4 ) \U f4 ( \U e4 ) \U f2 | \break % 2
  \once \omit Staff.TimeSignature \time 11/2 \U f4 \U f4 \U g4 \U a2 ( \U f8 [
  \U g8 ] \U a4 ) \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 (
  \U g4 ) \U g4 \U a4 \U f2 | % 3
  \once \omit Staff.TimeSignature \time 25/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U g4
  \U a4 ( \U g4 \U f4 ) \U e4 \U f2 | % 4
  \once \omit Staff.TimeSignature \time 7/1 \U f4 \U g4 \U a2 ( \U f8 [ \U g8 ]
  \U a4 ) \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U a4 \U a4 \U a4 \U a4 ( \U g2 \U a4 ) \U f2 | % 5
  \once \omit Staff.TimeSignature \time 15/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U f4 \U g4 \U a4 ( \U g4 \U f4 \U e4 ) \U f2 | % 6
  \once \omit Staff.TimeSignature \time 17/4 \U f4 \U g4 \U a2 ( \U f8 [ \U g8 ]
  \U a4 ) \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 ( \U g2 \U a4 ) \U f2 | \break % 7
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U a4 ( \U g4 \U f4 ) \U e4 \U f2 | % 8
  \once \omit Staff.TimeSignature \time 17/4 \U f4 \U g4 \U a2 ( \U f8 [ \U g8 ]
  \U a4 ) \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 ( \U g2 ) \U a4 \U f2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 7/2 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U a4 ( \U g4 \U f4 ) \U e4 \U f2 | \break % 10
  \once \omit Staff.TimeSignature \time 5/1 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U a4 \U g4 \U f4 \U e8 ( [ \U f8 ] \U g4 \U f4 ) \U e4 f1
  \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Днесь" __ \skip1 \skip1 \skip1 "ви" -- "сит" "на" "дре" __ \skip1 \skip1
  "ве," "И" -- "же" "на" "во" -- "дах" "зем" -- "лю" "по" -- "ве" __ \skip1 "си"
  __ \skip1 "вый;" "вен" -- "цем" "от" "тер" __ \skip1 \skip1 \skip1 "ни" -- "я"
  "об" -- "ла" -- "га" -- "ет" -- "ся," "И" -- "же" "Ан" __ \skip1 "ге" -- "лов"
  "Царь;" "в" "лож" -- "ну" -- "ю" "ба" -- "гря" -- "ни" -- "цу" "об" -- "ла" --
  "ча" -- "ет" -- "ся," "о" -- "де" -- "ва" -- "яй" "не" -- "бо" "о" __ \skip1
  \skip1 "бла" -- "ки;" "за" -- "у" -- "ше" __ \skip1 \skip1 \skip1 "ни" -- "е"
  "при" -- "ят," "И" -- "же" "во" "И" -- "ор" -- "да" -- "не" "сво" -- "бо" --
  "ди" -- "вый" "А" -- "да" __ \skip1 \skip1 "ма;" "гвоз" -- "дьми" "при" --
  "гвоз" -- "ди" -- "ся" "Же" -- "них" "цер" -- "ко" __ \skip1 \skip1 \skip1
  "вный;" "ко" -- "пи" -- "ем" __ \skip1 \skip1 \skip1 "про" -- "бо" -- "де" --
  "ся" "Сын" "Де" __ \skip1 \skip1 "вы." "По" -- "кла" -- "ня" -- "ем" -- "ся"
  "стра" -- "стем" "Тво" -- "им," __ \skip1 \skip1 "Хри" -- "сте," "по" -- "кла"
  -- "ня" __ \skip1 \skip1 \skip1 "ем" -- "ся" "стра" -- "стем" "Тво" -- "им,"
  __ \skip1 "Хри" -- "сте," "По" -- "кла" -- "ня" -- "ем" -- "ся" "стра" --
  "стем" "Тво" -- "им," __ \skip1 \skip1 "Хри" -- "сте," "по" -- "ка" -- "жи"
  "нам" "и" "слав" -- "но" -- "е" "Тво" -- "е" "во" -- "скре" -- "се" __ \skip1
  \skip1 \skip1 "ни" -- "е."
}

PartPOneVoiceTwo = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 13/4 \key f \major \D f2
  ( \D d8 [ \D e8 ] \D f4 ) \D f4 \D f4 \D f4 \D f4 ( \D e2. ) \D d2 | % 1
  \once \omit Staff.TimeSignature \time 7/2 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4
  \D d4 \D e4 \D f4 ( \D e4 ) \D d4 ( \D cis4 ) \D d2 | % 2
  \once \omit Staff.TimeSignature \time 11/2 \D d4 \D d4 \D e4 \D f2 ( \D d8 [
  \D e8 ] \D f4 ) \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 (
  \D e4 ) \D e4 \D e4 \D d2 | % 3
  \once \omit Staff.TimeSignature \time 25/4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4
  \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D d4 \D e4
  \D f4 ( \D e4 \D d4 ) \D cis4 \D d2 | % 4
  \once \omit Staff.TimeSignature \time 7/1 \D d4 \D e4 \D f2 ( \D d8 [ \D e8 ]
  \D f4 ) \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4
  \D f4 \D f4 \D f4 \D f4 \D f4 ( \D e2. ) \D d2 | % 5
  \once \omit Staff.TimeSignature \time 15/4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4
  \D e4 \D d4 \D e4 \D f4 ( \D e4 \D d4 \D cis4 ) \D d2 | % 6
  \once \omit Staff.TimeSignature \time 17/4 \D d4 \D e4 \D f2 ( \D d8 [ \D e8 ]
  \D f4 ) \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 ( \D e2. ) \D d2 | % 7
  \once \omit Staff.TimeSignature \time 7/2 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4
  \D e4 \D e4 \D f4 ( \D e4 \D d4 ) \D cis4 \D d2 | % 8
  \once \omit Staff.TimeSignature \time 17/4 \D d4 \D e4 \D f2 ( \D d8 [ \D e8 ]
  \D f4 ) \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 ( \D e2 ) \D e4 \D d2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 7/2 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4
  \D e4 \D e4 \D f4 ( \D e4 \D d4 ) \D cis4 \D d2 | % 10
  \once \omit Staff.TimeSignature \time 5/1 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4
  \D e4 \D e4 \D e4 \D f4 \D e4 \D d4 \D cis8 ( [ \D d8 ] \D e4 \D d4 ) \D cis4
  d1 \bar "|."
}

PartPTwoVoiceOne = \relative d' {
  \clef "bass" \once \omit Staff.TimeSignature \time 13/4 \key f \major d1 \U d4
  \U d4 \U d4 c1 \U a2 | % 1
  \once \omit Staff.TimeSignature \time 7/2 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 ( \U bes4 ) \U a2 \U a2 | % 2
  \once \omit Staff.TimeSignature \time 11/2 \U a4 \U a4 \U <a d>4 d1 \U d4 \U d4
  \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U c2 \U c4 \U c4 \U a2 | % 3
  \once \omit Staff.TimeSignature \time 25/4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 ( \U bes4 \U a4 ) \U a4 \U a2 | % 4
  \once \omit Staff.TimeSignature \time 7/1 \U <a d>4 \U <a d>4 d1 \U d4 \U d4
  \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 c1 \U a2 | % 5
  \once \omit Staff.TimeSignature \time 15/4 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 ( \U bes4 ) \U a2 \U a2 | % 6
  \once \omit Staff.TimeSignature \time 17/4 \U <a d>4 \U <a d>4 d1 \U d4 \U d4
  \U d4 \U d4 \U d4 c1 \U a2 | % 7
  \once \omit Staff.TimeSignature \time 7/2 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 ( \U bes4 \U a4 ) \U a4 \U a2 | % 8
  \once \omit Staff.TimeSignature \time 17/4 \U <a d>4 \U <a d>4 d1 \U d4 \U d4
  \U d4 \U d4 \U d4 \U c2. \U c4 \U a2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 7/2 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 ( \U bes4 \U a4 ) \U a4 \U a2 | % 10
  \once \omit Staff.TimeSignature \time 5/1 \U c4 \U c4 \U c4 \U c4 \U c4 \U c4
  \U c4 \U c4 \U c4 \U c4 \U c4 \U a4 \U a2. \U a4 a1 \bar "|."
}

PartPTwoVoiceTwo = \relative d, {
  \clef "bass" \once \omit Staff.TimeSignature \time 13/4 \key f \major <d d'>1
  \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <f f'>4 ( \D c'2 \D a4 ) \D <d, d'>2 | % 1
  \once \omit Staff.TimeSignature \time 7/2 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <f f'>4 ( \D <g g'>4 )
  \D <a a'>2 \D <d, d'>2 | % 2
  \once \omit Staff.TimeSignature \time 11/2 \D <d d'>4 \D <d d'>4 \D <d d'>4 <d
    d'>1 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d
    d'>4 \D <d d'>4 \D <d d'>4 \D <f f'>4 ( \D c'4 ) \D c4 \D a4 \D <d, d'>2 | % 3
  \once \omit Staff.TimeSignature \time 25/4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <f f'>4 ( \D <g g'>4 \D a4 ) \D a4 \D <d, d'>2 | % 4
  \once \omit Staff.TimeSignature \time 7/1 \D <d d'>4 \D <d d'>4 <d d'>1 \D <d
    d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d
    d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d
    d'>4 \D <d d'>4 \D <f f'>4 ( \D c'2 \D a4 ) \D <d, d'>2 | % 5
  \once \omit Staff.TimeSignature \time 15/4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <f f'>4 ( \D
  <g g'>4 \D a4 \D a4 ) \D <d, d'>2 | % 6
  \once \omit Staff.TimeSignature \time 17/4 \D <d d'>4 \D <d d'>4 <d d'>1 \D <d
    d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <f f'>4 ( \D c'2 \D a4 )
  \D <d, d'>2 | % 7
  \once \omit Staff.TimeSignature \time 7/2 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <f f'>4 ( \D <g g'>4 \D
  a4 ) \D a4 \D <d, d'>2 | % 8
  \once \omit Staff.TimeSignature \time 17/4 \D <d d'>4 \D <d d'>4 <d d'>1 \D <d
    d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <d d'>4 \D <f f'>4 ( \D c'2 ) \D a4
  \D <d, d'>2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 7/2 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <f f'>4 ( \D <g g'>4 \D
  a4 ) \D a4 \D <d, d'>2 | % 10
  \once \omit Staff.TimeSignature \time 5/1 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D
  <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <c c'>4 \D <f f'>4 \D
  <c c'>4 \D <d d'>4 \D a'2. \D a4 <d, d'>1 \bar "|."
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

