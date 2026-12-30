\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from ektenii/ekteniya_sugubaya_krymskaya.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ектения сугубая"
  composer = \markup \right-column { "Крымская" "(азбука певческая)" }
  "id: software" = "MuseScore Studio 4.7.6"
  "id: encoding-date" = "2026-11-02"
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
  \clef "treble" \once \omit Staff.TimeSignature \time 5/2 \key bes \major \U
  bes4. \U bes8 \U bes4 \U c4 \U d2 ( \U c2 ) \U bes2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 2/1 \U bes4 \U d4 \U c8 ( [ \U d8 ) ] \U
  c8 ( [ \U bes8 ) ] \U a2 \U bes2 \bar "||" \break % 2
  \once \omit Staff.TimeSignature \time 9/4 \U bes8 ^\markup \bold "1" bes\breve
  \U bes8 | % 3
  \once \omit Staff.TimeSignature \time 5/2 \U bes4. \U bes8 \U bes4 \U c4 \U d2
  ( \U c2 ) \U bes2 \bar "||" \break % 4
  \once \omit Staff.TimeSignature \time 9/4 \U bes8 ^\markup \bold "2" bes\breve
  \U bes8 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \U bes4 \U d4 \U c8 ( [ \U d8 ) ] \U
  c8 ( [ \U bes8 ) ] \U a2 \U bes2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Гос" -- "по" -- "ди," "по" -- "ми" -- \skip1 "луй." "Гос" -- "по" -- "ди," __
  \skip1 "по" -- \skip1 "ми" -- "луй." "Гос" -- "поди, помилуй, Господи, поми"
  -- "луй," "Гос" -- "по" -- "ди," "по" -- "ми" -- \skip1 "луй." "Гос" --
  "поди, помилуй, Господи, поми" -- "луй," "Гос" -- "по" -- "ди," __ \skip1 "по"
  -- \skip1 "ми" -- "луй."
}

PartPOneVoiceTwo = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 5/2 \key bes \major \D g4.
  \D g8 \D g4 \D a4 \D bes2 ( \D a2 ) \D g2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D bes4 \D a8 ( [ \D bes8 ) ]
  \D a8 ( [ \D g8 ) ] \D fis2 \D g2 \bar "||" % 2
  \once \omit Staff.TimeSignature \time 9/4 \D g8 g\breve \D g8 | % 3
  \once \omit Staff.TimeSignature \time 5/2 \D g4. \D g8 \D g4 \D a4 \D bes2 (
  \D a2 ) \D g2 \bar "||" % 4
  \once \omit Staff.TimeSignature \time 9/4 \D g8 g\breve \D g8 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D bes4 \D a8 ( [ \D bes8 ) ]
  \D a8 ( [ \D g8 ) ] \D fis2 \D g2 \bar "|."
}

PartPTwoVoiceOne = \relative d' {
  \clef "bass" \once \omit Staff.TimeSignature \time 5/2 \key bes \major \U d4.
  \U d8 \U d4 \U d4 d1 \U d2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 2/1 \U d4 \U d4 \U es4 \U es4 \U d2 \U d2
  \bar "||" % 2
  \once \omit Staff.TimeSignature \time 9/4 \U d8 d\breve \U d8 | % 3
  \once \omit Staff.TimeSignature \time 5/2 \U d4. \U d8 \U d4 \U d4 d1 \U d2
  \bar "||" % 4
  \once \omit Staff.TimeSignature \time 9/4 \U d8 d\breve \U d8 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \U d4 \U d4 \U es4 \U es4 \U d2 \U d2
  \bar "|."
}

PartPTwoVoiceTwo = \relative g {
  \clef "bass" \once \omit Staff.TimeSignature \time 5/2 \key bes \major \D g4.
  \D g8 \D g4 \D g4 \D g2 ( \D d2 ) \D g2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D g4 \D c,4 \D c4 \D d2 \D g2
  \bar "||" % 2
  \once \omit Staff.TimeSignature \time 9/4 \D g8 g\breve \D g8 | % 3
  \once \omit Staff.TimeSignature \time 5/2 \D g4. \D g8 \D g4 \D g4 \D g2 ( \D
  d2 ) \D g2 \bar "||" % 4
  \once \omit Staff.TimeSignature \time 9/4 \D g8 g\breve \D g8 | % 5
  \once \omit Staff.TimeSignature \time 2/1 \D g4 \D g4 \D c,4 \D c4 \D d2 \D g2
  \bar "|."
}


% The score definition
\score {
  <<
    \new StaffGroup <<
      \new Staff = "P1" <<
        \set Staff.instrumentName = "Women"
        \context Staff <<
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
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}

