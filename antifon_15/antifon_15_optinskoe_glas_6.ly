\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from antifon_15/antifon_15_optinskoe_glas_6.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Днесь висит на древе"
  subtitle = "Антифон 15"
  composer = \markup \right-column { "Глас 6" "Напев Оптиной пустыни" }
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
PartPOneVoiceOne = \relative c'' {
  \clef "treble" \once \omit Staff.TimeSignature \time 23/4 \key c \major \U <c
    e>2 ( \U <a c>8 [ \U <b d>8 ] \U <c e>4 ) \U <c e>4 \U <c e>4 \U <c e>4 \U
  <c e>4 \U <c e>4 \U <c e>4 \U <c e>4 \U <c e>4 \U <c e>4 \U <c e>4 \U <c e>4
  \U <c e>4 \U <c e>4 \U <c e>4 ( \U <b d>2 ) \U <c e>4 \U <a c>2 | \break % 1
  \once \omit Staff.TimeSignature \time 19/4 \U <b d>4 \U <b d>4 \U <b d>4 \U <b
    d>4 \U <b d>4 \U <b d>4 \U <b d>4 \U <b d>4 \U <b d>4 \U <b d>4 \U <b d>4 \U
  <b d>4 \U <b d>4 \U <c e>4 ( \U <b d>4 ) \U <a c>4 \U <gis b>4 \U <a c>2 \bar
  "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Днесь" __ \skip1 \skip1 \skip1 "ви" -- "сит" "на" "дре" -- "ве" "и" -- "же"
  "на" "во" -- "дах" "зем" -- "лю" "по" -- "ве" __ \skip1 "си" -- "вый;" "вен"
  -- "цем" "от" "тер" -- "ни" -- "я" "об" -- "ла" -- "га" -- "ет" -- "ся" "и" --
  "же" "Ан" __ \skip1 "ге" -- "лов" "Царь:"
}

PartPOneVoiceTwo = \relative a' {
  \clef "treble" \once \omit Staff.TimeSignature \time 23/4 \key c \major a1 \D
  a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D
  g2. \D e4 \D e2 | % 1
  \once \omit Staff.TimeSignature \time 19/4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g2 \D e4 \D e4 \D e2 \bar "|."
}

PartPTwoVoiceOne = \relative a {
  \clef "bass" \once \omit Staff.TimeSignature \time 23/4 \key c \major a1 \U a4
  \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 \U c,4
  \U g'2 \U e4 \U e2 | % 1
  \once \omit Staff.TimeSignature \time 19/4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4
  \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U c,4 \U d4 \U e4 \U e4 \U a2 \bar
  "|."
}

PartPTwoVoiceTwo = \relative a, {
  \clef "bass" \once \omit Staff.TimeSignature \time 23/4 \key c \major a1 \D a4
  \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D a4 \D c4
  ( \D g2 ) \D e4 \D a2 | % 1
  \once \omit Staff.TimeSignature \time 19/4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4
  \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D g4 \D c4 ( \D d4 ) \D e4 \D e4 \D a,2
  \bar "|."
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

