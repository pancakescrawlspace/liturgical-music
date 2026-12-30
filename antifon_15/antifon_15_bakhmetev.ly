\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from antifon_15/antifon_15_bakhmetev.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Antiphon XV"
  subtitle = "Tone 6"
  composer = \markup \right-column { "Obikhod" "N. Bakhmetev" }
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
PartPOneVoiceOne = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 19/4 \key g \major \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U fis2
  \U fis4 \U fis4 \U g2 | \break % 1
  \once \omit Staff.TimeSignature \time 4/1 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4
  \U a4 \U a4 \U a4 \U a4 \U a2 \U g2 \U a2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  To -- day He who hung the earth up -- on the wa -- ters is hung on the "tree."
  The King of the an -- gels is decked with a crown of "thorns."
}

PartPOneVoiceTwo = \relative e' {
  \clef "treble" \once \omit Staff.TimeSignature \time 19/4 \key g \major \D e4
  \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D dis2
  \D dis4 \D dis4 \D e2 | % 1
  \once \omit Staff.TimeSignature \time 4/1 \D fis4 \D fis4 \D fis4 \D fis4 \D
  fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D fis2 \D e2 \D fis2 \bar "|."
}

PartPTwoVoiceOne = \relative b {
  \clef "bass" \once \omit Staff.TimeSignature \time 19/4 \key g \major \U b4 \U
  b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b2 \U
  b4 \U b4 \U b2 | % 1
  \once \omit Staff.TimeSignature \time 4/1 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d4 \U d4 \U d4 \U d2 \U d2 \U d2 \bar "|."
}

PartPTwoVoiceTwo = \relative e {
  \clef "bass" \once \omit Staff.TimeSignature \time 19/4 \key g \major \D e4 \D
  e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D e4 \D b2 \D
  b4 \D b4 \D e2 | % 1
  \once \omit Staff.TimeSignature \time 4/1 \D d4 \D d4 \D d4 \D d4 \D d4 \D d4
  \D d4 \D d4 \D d4 \D d4 \D d2 \D d2 \D d2 \bar "|."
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

