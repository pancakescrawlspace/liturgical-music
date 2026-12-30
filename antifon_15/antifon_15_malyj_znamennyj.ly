\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from antifon_15/antifon_15_malyj_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Антифон 15"
  subtitle = "Глас 6"
  composer = "Малый знаменный распев"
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
PartPOneVoiceOne = \relative b' {
  \clef "treble" \once \omit Staff.TimeSignature \time 11/2 \key g \major \U b2
  \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4 \U b4
  \U a4 ( \U b4 \U a4 ) \U g2 \U a2 | \break % 1
  \once \omit Staff.TimeSignature \time 21/4 \U a4 \U a2 \U a4 \U a4 \U a4 \U a4
  \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U g4 \U a4 ( \U b4 \U a4 ) \U g4 \U a4 \U
  b2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Днесь" "ви" -- "сит" "на" "дре" -- "ве," "И" -- "же" "на" "во" -- "дах" "зем"
  -- "лю" "по" -- "ве" __ \skip1 \skip1 "си" -- "вый:" "вен" -- "цем" "от" "тер"
  -- "ни" -- "я" "об" -- "ла" -- "га" -- "ет" -- "ся," "И" -- "же" "Ан" __
  \skip1 \skip1 "ге" -- "лов" "Царь:"
}

PartPOneVoiceTwo = \relative g' {
  \clef "treble" \once \omit Staff.TimeSignature \time 11/2 \key g \major \D g2
  \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4
  \D fis4 \D g4 ( \D fis4 ) \D e2 \D fis2 | % 1
  \once \omit Staff.TimeSignature \time 21/4 \D fis4 \D fis2 \D fis4 \D fis4 \D
  fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D e4 \D fis4 \D
  g4 ( \D fis4 ) \D e4 \D fis4 \D g2 \bar "|."
}

PartPTwoVoiceOne = \relative d' {
  \clef "bass" \once \omit Staff.TimeSignature \time 11/2 \key g \major \U d2 \U
  d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U
  d4 \U d2 \U b2 \U d2 | % 1
  \once \omit Staff.TimeSignature \time 21/4 \U d4 \U d2 \U d4 \U d4 \U d4 \U d4
  \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 \U b4 \U d4 \U d2 \U b4 \U d4 \U d2 \bar
  "|."
}

PartPTwoVoiceTwo = \relative g {
  \clef "bass" \once \omit Staff.TimeSignature \time 11/2 \key g \major \D g2 \D
  g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D
  a4 \D g4 ( \D d4 ) \D e2 \D d2 | % 1
  \once \omit Staff.TimeSignature \time 21/4 \D d4 \D d2 \D d4 \D d4 \D d4 \D d4
  \D d4 \D d4 \D d4 \D d4 \D d4 \D d4 \D e4 \D d4 \D g4 ( \D d4 ) \D e4 \D d4 \D
  g2 \bar "|."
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

