\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from antifon_15/antifon_15_optinskoe.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Днесь висит на древе"
  subtitle = "Антифон 15"
  composer = "Напев Оптиной пустыни"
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
PartPOneVoiceOne = \relative d'' {
  \clef "treble" \once \omit Staff.TimeSignature \time 7/2 \key bes \major \U <d
    f>2 ( \U <c es>4 \U <d f>4 \U <bes d>4 ) \U <bes d>4 \U <bes d>4 \U <bes d>4
  \U <bes d>4 ( \U <a c>4 \U <g bes>4 \U <a c>4 ) \U <bes d>2 | % 1
  \U <bes d>4 \U <bes d>4 \U <bes d>4 \U <bes d>4 \U <bes d>4 \U <bes d>4 \U
  <bes d>4 \U <bes d>4 \U <c es>2 \U <bes d>2 \U <a c>2 | \break % 2
  \once \omit Staff.TimeSignature \time 19/4 \U <c es>4 \U <c es>4 \U <c es>4 \U
  <c es>4 \U <c es>4 \U <c es>4 \U <c es>4 \U <c es>4 \U <c es>4 \U <c es>4 \U
  <c es>4 \U <c es>4 \U <c es>4 \U <c es>4 ( \U <d f>4 ) \U <bes d>4 \U <c es>4
  \U <d f>2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Днесь" __ \skip1 \skip1 \skip1 "ви" -- "сит" "на" "дре" __ \skip1 \skip1
  \skip1 "ве" "и" -- "же" "на" "во" -- "дах" "зем" -- "лю" "по" -- "ве" -- "си"
  -- "вый," "вен" -- "цем" "от" "тер" -- "ни" -- "я" "об" -- "ла" -- "га" --
  "ет" -- "ся" "и" -- "же" "ан" __ \skip1 "ге" -- "лов" "Царь,"
}

PartPOneVoiceTwo = \relative bes' {
  \clef "treble" \once \omit Staff.TimeSignature \time 7/2 \key bes \major bes1
  ( \D f4 ) \D f4 \D f4 \D f4 f1 \D f2 | % 1
  \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f2 \D f2 \D f2 | % 2
  \once \omit Staff.TimeSignature \time 19/4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4
  \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f2 \D bes4 \D bes4 \D bes2 \bar
  "|."
}

PartPTwoVoiceOne = \relative bes, {
  \clef "bass" \once \omit Staff.TimeSignature \time 7/2 \key bes \major bes1 \U
  bes4 \U bes4 \U bes4 \U bes4 f'1 \U bes,2 | % 1
  \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U bes4 \U a2 \U bes4
  \U d4 \U f2 | % 2
  \once \omit Staff.TimeSignature \time 19/4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f4 \U f2 \U bes4 \U bes4 \U bes2 \bar
  "|."
}

PartPTwoVoiceTwo = \relative bes, {
  \clef "bass" \once \omit Staff.TimeSignature \time 7/2 \key bes \major bes1 (
  \D bes4 ) \D bes4 \D bes4 \D bes4 f'1 \D bes,2 | % 1
  \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D bes4 \D a2 \D bes4
  ( \D d4 ) \D f2 | % 2
  \once \omit Staff.TimeSignature \time 19/4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4
  \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 \D f2 \D bes,4 \D bes4 \D bes2 \bar
  "|."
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

