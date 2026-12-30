\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/cheruvimskaya_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
hideNote =
  \tweak Dots.transparent ##t
  \tweak NoteHead.transparent ##t
  \tweak NoteHead.no-ledgers ##t
  \tweak Stem.transparent ##t
  \tweak Accidental.transparent ##t
  \tweak Rest.transparent ##t
  \tweak TabNoteHead.transparent ##t \etc

D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Херувимская песнь"
  composer = \markup \right-column { "Знаменный распев" "из репертуара Регентской школы" "при Московской духовной академии" }
  "id: software" = "MuseScore Studio 4.7.5"
  "id: encoding-date" = "2026-10-26"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 17/2 \key f \major
  \oneVoice \U g2 ( ^\markup \italic "унисон" \U a2 bes1 \U a4 \U bes4 c1 \U bes2
  \U a2 \U g2 \U a2 bes1 \U a4 \U bes4 \U c4 \U bes4 c1 ) | \break % 1
  \once \omit Staff.TimeSignature \time 9/1 \U bes2 ( \U a2 ) g1 ( a1 \U g4 \U f4
  \U g4 \U a4 g1 ) \voiceOne \U bes2. ( ^\markup \italic "исон" \U a4 \oneVoice
  \U bes2 ) g1 \voiceOne \U a4 ( \U bes4 \U c2. \oneVoice \U bes4 ) | \break % 2
  \once \omit Staff.TimeSignature \time 19/2 c1 ( \U bes4 \U a4 bes1 a1 \U g2.
  \U a4 g1 ) a1 ( g1 ) \voiceOne bes1 ( \oneVoice c1 | \break % 3
  \once \omit Staff.TimeSignature \time 17/2 \U bes4 \U a4 bes1 \U a2 \U bes2 c1
  d1 \U c4 \U bes4 c1 ) \voiceOne bes1 \oneVoice \U g4 ( ^\markup \italic
  "унисон" \U a4 g1 ) | \break % 4
  \once \omit Staff.TimeSignature \time 6/1 \U a2 bes1 ( a1 \U g4 \U f4 g1 ) f1
  g1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 7/2 \voiceOne \U g2 ( ^\markup \italic
  "исон" \U a2 ) bes1 ( \oneVoice \U a4 \U bes4 c1 ) | \break % 6
  \once \omit Staff.TimeSignature \time 8/1 \voiceOne \U bes2 \U a2 \U g2 ( \U a2
  \oneVoice bes1 \U a4 \U bes4 \U c4 \U bes4 c1 ) \voiceOne \U bes2 ( \U a2 )
  \oneVoice g1 ( ^\markup \italic "унисон" a1 | \break % 7
  \once \omit Staff.TimeSignature \time 9/1 \U g4 \U f4 \U g4 \U a4 ) g1
  \voiceOne \U bes2. ( ^\markup \italic "исон" \U a4 bes1 ) \oneVoice g1 \U a4 (
  \U bes4 \U c2. \U bes4 c1 \U bes4 \U a4 bes1 | \break % 8
  \once \omit Staff.TimeSignature \time 21/2 a1 ) \U g2. ( \U a4 g1 a1 g1 )
  \voiceOne bes1 ( \oneVoice c1 \U bes4 \U a4 bes1 \U a2 \U bes2 c1 | \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 19/2 d1 \U c4 \U bes4 c1 bes1 ) \U g4 (
  ^\markup \italic "унисон" \U a4 g1 ) a1 bes1 ( a1 \U g4 \U f4 g1 ) | \break % 10
  \once \omit Staff.TimeSignature \time 2/1 f1 g1 \bar "||" % 11
  \once \omit Staff.TimeSignature \time 13/2 \voiceOne \U g2 ( ^\markup \italic
  "исон" \U a2 \oneVoice bes1 \U a4 \U bes4 c1 \U bes2 \U a2 \U g2 \U a2 )
  \voiceOne bes1 ( | \break % 12
  \once \omit Staff.TimeSignature \time 9/1 \oneVoice \U a4 \U bes4 \U c4 \U bes4
  c1 ) \voiceOne \U bes2 ( \U a2 ) \oneVoice g1 ( ^\markup \italic "унисон" a1
  \U g4 \U f4 \U g4 \U a4 ) g1 \voiceOne \U bes2. ( ^\markup \italic "исон" \U a4
  \oneVoice bes1 ) | \break % 13
  \voiceOne g1 ( \oneVoice \U a4 \U bes4 \U c2. \U bes4 \voiceOne c1 \oneVoice
  \U bes4 \U a4 bes1 ) a1 \U g2. ( \U a4 g1 a1 | \break % 14
  \once \omit Staff.TimeSignature \time 10/1 g1 ) \voiceOne bes1 ( \oneVoice c1
  ) \voiceOne \U bes4 ( \U a4 bes1 \oneVoice a1 bes1 ) \voiceOne c1 ( \oneVoice
  d1 \U c4 \U bes4 c1 | \break % 15
  \once \omit Staff.TimeSignature \time 9/1 bes1 ) \U g4 ( ^\markup \italic
  "унисон" \U a4 g1 ) a1 bes1 ( a1 \U g4 \U f4 g1 ) f1 g1 \bar "||" % 16
  \once \omit Staff.TimeSignature \time 2/1 \U g2 ( ^\markup \italic "унисон" \U
  f2 ) g1 \bar "||" \break % 17
  \once \omit Staff.TimeSignature \time 8/1 \voiceOne \U g2 ( ^\markup \italic
  "исон до конца" \U a2 \oneVoice \U g4 \U a4 bes1 \U a4 \U bes4 c1 ) \voiceOne
  \U bes4 ( \U a4 bes1 \U bes4 \U c4 bes1 ) \oneVoice a1 | \break % 18
  \once \omit Staff.TimeSignature \time 9/1 \voiceOne bes1 ( \oneVoice \U c2. \U
  bes4 c1 ) \voiceOne d1 c1 \U bes4 ( \U c4 \U bes4 \U a4 \oneVoice bes1 a1 ) g1
  | \break % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 8/1 \voiceOne \U g4 ( \U a4 \U bes4 \U c4
  \oneVoice \U bes4 \U a4 bes1 ) \voiceOne \U g2 ( \U a2 \oneVoice g1 \U a2 )
  \voiceOne \U bes4 ( \U c4 \U bes4 \U a4 \oneVoice \U bes2 \U a2 ) g1 ( | \break % 20
  \once \omit Staff.TimeSignature \time 17/2 a1 ) \voiceOne \U g4 ( \U f4 \U g4
  \U a4 ) \oneVoice g1 f1 g1 \voiceOne \U bes2 \U a2 \U bes2 \U c2 \U bes2 \U c2.
  ( \U bes4 | \break % 21
  \once \omit Staff.TimeSignature \time 9/1 \oneVoice c1 \U bes4 \U a4 \voiceOne
  bes1 \oneVoice a1 ) g1 ( a1 ) \voiceOne \U g2 ( \U a2 ) bes1 ( \oneVoice \U a4
  \U bes4 c1 | \break % 22
  \U bes4 \U a4 bes1 c1 ) \voiceOne \U bes2 ( \U a2 ) \U g4 ( \U a4 g1 )
  \oneVoice a1 ^\markup \italic "унисон" bes1 ( a1 ) g1 | \break % 23
  \once \omit Staff.TimeSignature \time 17/2 \U c2. ( \U bes4 c1 ) \U bes4 ( \U
  c4 \U bes4 \U a4 ) g1 ( a1 \U g4 \U a4 g1 f1 ) g1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "И" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "же" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 "хе" __ \skip1 \skip1 "ру" -- "ви" __ \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "мы" __ \skip1
  "та" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "йно" "о" __ \skip1 \skip1 "бра" -- "зу" __ \skip1 \skip1 \skip1 \skip1
  "ю" -- "ще." "И" __ \skip1 "жи" __ \skip1 \skip1 \skip1 "во" -- "тво" -- "ря"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "щей" __ \skip1 "Тро" __
  \skip1 \skip1 \skip1 \skip1 \skip1 "йце" "три" __ \skip1 \skip1 "свя" -- "ту"
  __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "ю" __ \skip1
  \skip1 \skip1 \skip1 "песнь" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "при" __ \skip1 \skip1 "пе" -- "ва"
  __ \skip1 \skip1 \skip1 \skip1 "ю" -- "ще." "Вся" __ \skip1 \skip1 \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "ко" __ \skip1 \skip1 \skip1 \skip1
  \skip1 "е" __ \skip1 "ны" __ \skip1 \skip1 \skip1 \skip1 \skip1 "не" "жи" __
  \skip1 \skip1 "те" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1
  "ско" -- "е" __ \skip1 \skip1 \skip1 \skip1 "от" __ \skip1 "ло" __ \skip1
  \skip1 \skip1 \skip1 "жим" __ \skip1 \skip1 \skip1 \skip1 \skip1 "по" __
  \skip1 \skip1 "пе" -- "че" __ \skip1 \skip1 \skip1 \skip1 "ни" -- "е." "А" __
  \skip1 "минь." "Я" __ \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "ко" __
  \skip1 \skip1 "да" __ \skip1 \skip1 "ца" -- "ря" __ \skip1 \skip1 \skip1
  "всех" "по" -- "ды" __ \skip1 \skip1 \skip1 \skip1 \skip1 "мем" "а" __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "нге" __ \skip1 \skip1 \skip1 "льски" __
  \skip1 \skip1 \skip1 \skip1 \skip1 "ми" __ \skip1 "не" __ \skip1 \skip1 \skip1
  "ви" -- "ди" -- "мо" "до" -- "ри" -- "но" -- "си" -- "ма" "чи" __ \skip1
  \skip1 \skip1 \skip1 \skip1 \skip1 "нми." __ \skip1 "Ал" -- "ли" -- "лу" __
  \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 \skip1 "йя," __ \skip1 "а" __ \skip1
  \skip1 "лли" -- "лу" __ \skip1 "йа," "а" __ \skip1 \skip1 "лли" __ \skip1
  \skip1 \skip1 "лу" __ \skip1 \skip1 \skip1 \skip1 \skip1 "йа."
}

PartPOneVoiceTwo = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 17/2 \key f \major
  \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1
  \hideNote r1 \hideNote r1 \hideNote r2 | % 1
  \once \omit Staff.TimeSignature \time 9/1 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 g1 \hideNote r1 \hideNote r2 g1 \hideNote r2 | % 2
  \once \omit Staff.TimeSignature \time 19/2 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r2 g1
  \hideNote r1 | % 3
  \once \omit Staff.TimeSignature \time 17/2 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 \hideNote r1 g1 \hideNote r1 \hideNote r2 | % 4
  \once \omit Staff.TimeSignature \time 6/1 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 \hideNote r1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 7/2 g1 g1 \hideNote r1 \hideNote r2 | % 6
  \once \omit Staff.TimeSignature \time 8/1 g1 g1 \hideNote r1 \hideNote r1
  \hideNote r1 g1 \hideNote r1 \hideNote r1 | % 7
  \once \omit Staff.TimeSignature \time 9/1 \hideNote r1 \hideNote r1 g1 g1
  \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 | % 8
  \once \omit Staff.TimeSignature \time 21/2 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 g1 \hideNote r1 \hideNote r1 \hideNote r1
  \hideNote r1 \hideNote r2 | % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 19/2 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r2 | % 10
  \once \omit Staff.TimeSignature \time 2/1 \hideNote r1 \hideNote r1 \bar "||" % 11
  \once \omit Staff.TimeSignature \time 13/2 g1 \hideNote r1 \hideNote r1
  \hideNote r1 \hideNote r1 \hideNote r2 g1 | % 12
  \once \omit Staff.TimeSignature \time 9/1 \hideNote r1 \hideNote r1 g1
  \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 g1 \hideNote r1 | % 13
  g1 \hideNote r1 \hideNote r2 g1 \hideNote r1 \hideNote r1 \hideNote r1
  \hideNote r1 \hideNote r1 \hideNote r2 | % 14
  \once \omit Staff.TimeSignature \time 10/1 \hideNote r1 g1 \hideNote r1 g1
  \hideNote r1 \hideNote r1 \hideNote r2 g1 \hideNote r1 \hideNote r1 \hideNote
  r2 | % 15
  \once \omit Staff.TimeSignature \time 9/1 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote
  r1 \bar "||" % 16
  \once \omit Staff.TimeSignature \time 2/1 \hideNote r1 \hideNote r1 \bar "||" % 17
  \once \omit Staff.TimeSignature \time 8/1 g1 \hideNote r1 \hideNote r1
  \hideNote r1 g1 \hideNote r2 g1 \hideNote r1 \hideNote r2 | % 18
  \once \omit Staff.TimeSignature \time 9/1 g1 \hideNote r1 \hideNote r1 g1 g1 g1
  \hideNote r1 \hideNote r1 \hideNote r1 | % 19

  \barNumberCheck #20
  \once \omit Staff.TimeSignature \time 8/1 g1 \hideNote r1 \hideNote r2 g1
  \hideNote r1 \hideNote r2 g1 \hideNote r1 \hideNote r1 | % 20
  \once \omit Staff.TimeSignature \time 17/2 \hideNote r1 g1 \hideNote r1
  \hideNote r1 \hideNote r1 g1 \D g2 \D g2 \D g2 g1 | % 21
  \once \omit Staff.TimeSignature \time 9/1 \hideNote r1 \hideNote r2 g1
  \hideNote r1 \hideNote r1 \hideNote r1 g1 g1 \hideNote r1 \hideNote r2 | % 22
  \hideNote r1 \hideNote r1 \hideNote r2 g1 g1 \hideNote r1 \hideNote r1
  \hideNote r1 \hideNote r1 \hideNote r2 | % 23
  \once \omit Staff.TimeSignature \time 17/2 \hideNote r1 \hideNote r1 \hideNote
  r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote r1 \hideNote
  r2 \bar "|."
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
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}

