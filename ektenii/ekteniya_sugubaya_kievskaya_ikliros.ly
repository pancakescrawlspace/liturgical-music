\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from ektenii/ekteniya_sugubaya_kievskaya_ikliros.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ектения сугубая"
  composer = \markup \right-column { "Киевский распев" "(ikliros)" }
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
PartPOneVoiceOne = \relative a' {
  \clef "treble" \once \omit Staff.TimeSignature \time 21/4 \key f \major \U a2
  \U a4 \U a4 \U bes4 \U c2 \U bes4 \U c4 d1 \U c2 \U bes2 a1 \bar "||" \break % 1
  \once \omit Staff.TimeSignature \time 13/4 \U a2 \U a4 \U a4 \U g4 bes1 a1 | % 2
  \once \omit Staff.TimeSignature \time 17/4 \U c2 \U c4 \U bes4 \U c4 d1 ( \U c2
  \U bes2 ) a1 \bar "||" \break % 3
  \once \omit Staff.TimeSignature \time 7/1 \U a4 \U a4 \U a4 \U bes4 \U c4 \U c4
  \U c4 \U bes4 \U a4 \U bes4 \U c2 \U c2 \U d2 \U d4 \U c4 \U bes4 ( \U d4 ) \U
  c2 ( \U bes2 ) a1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Сла" -- "ва" "Те" -- "бе" "Гос" -- "по" -- "ди," "сла" -- "ва" "Те" -- "бе."
  "Гос" -- "по" -- "ди" "по" -- "ми" -- "луй." "Гос" -- "по" -- "ди" "по" --
  "ми" -- \skip1 \skip1 "луй." "Гос" -- "по" -- "ди," "по" -- "ми" -- "луй,"
  "Гос" -- "по" -- "ди," "по" -- "ми" -- "луй," "Гос" -- "по" -- "ди" "по" --
  \skip1 "ми" -- \skip1 "луй."
}

PartPOneVoiceTwo = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 21/4 \key f \major \D f2
  \D f4 \D f4 \D g4 \D a2 \D g4 \D a4 bes1 \D a2 \D g2 f1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 13/4 \D f2 \D f4 \D f4 \D e4 g1 f1 | % 2
  \once \omit Staff.TimeSignature \time 17/4 \D a2 \D a4 \D g4 \D a4 bes1 ( \D a2
  \D g2 ) f1 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 7/1 \D f4 \D f4 \D f4 \D g4 \D a4 \D a4
  \D a4 \D g4 \D f4 \D g4 \D a2 \D a2 \D bes2 \D bes4 \D a4 \D g4 ( \D bes4 ) \D
  a2 ( \D g2 ) f1 \bar "|."
}

PartPTwoVoiceOne = \relative c' {
  \clef "bass" \once \omit Staff.TimeSignature \time 21/4 \key f \major \U c2 \U
  c4 \U c4 \U c4 \U f2 \U d4 \U f4 f1 \U f2 \U e2 c1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 13/4 \U c2 \U c4 \U c4 \U c4 c1 c1 | % 2
  \once \omit Staff.TimeSignature \time 17/4 \U f2 \U f4 \U d4 \U f4 f1 ~ ( \U f2
  \U e2 ) c1 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 7/1 \U c4 \U c4 \U c4 \U c4 \U f4 \U f4
  \U f4 \U f4 \U f4 \U f4 \U f2 \U f2 \U f2 \U f4 \U f4 \U d4 ( \U f4 ) \U f2 (
  \U e2 ) c1 \bar "|."
}

PartPTwoVoiceTwo = \relative f {
  \clef "bass" \once \omit Staff.TimeSignature \time 21/4 \key f \major \D f2 \D
  f4 \D f4 \D f4 \D f2 \D g4 \D f4 <bes, bes'>1 \D <c c'>2 \D c2 f1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 13/4 \D f2 \D f4 \D f4 \D c4 c1 f1 | % 2
  \once \omit Staff.TimeSignature \time 17/4 \D f2 \D f4 \D g4 \D f4 bes,1 ( c1
  ) f1 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 7/1 \D f4 \D f4 \D f4 \D f4 \D f4 \D f4
  \D f4 \D f4 \D f4 \D f4 \D f2 \D f2 \D bes2 \D bes4 \D f4 \D g4 ( \D bes4 ) \D
  c2 ( \D c,2 ) f1 \bar "|."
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

