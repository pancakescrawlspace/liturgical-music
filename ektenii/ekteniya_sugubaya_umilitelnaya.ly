\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from ektenii/ekteniya_sugubaya_umilitelnaya.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ектения сугубая"
  composer = \markup \right-column { "Умилительная" "(азбука певческая)" }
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
PartPOneVoiceOne = \relative f' {
  \clef "treble" \once \omit Staff.TimeSignature \time 7/2 \key f \major \U f4
  \U f4 \U f4 \U f4 \U e2 \U d4 \U f4 \U e4 ( \U g4 ) \U f4 \U e4 \U f2 \bar
  "||" % 1
  \once \omit Staff.TimeSignature \time 3/2 \U f8 [ ^\markup \bold "а" \U f8 ]
  \U f8 [ \U g8 ] \U a4 ( \U g4 ) \U f2 \bar "||" \break % 2
  \U e8 [ ^\markup \bold "б" \U e8 ] \U e8 [ \U f8 ] \U g2 \U f2 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 9/4 \U f8 ( [ ^\markup \bold "1" \U g8 ]
  \U a4. ) \U a8 \U a4 \U g8 ( [ \U a8 ) ] \U bes4. ( \U a8 \U g4 ) \U f4 | \break % 4
  \U e8 ( [ \U f8 ] \U g4. ) \U g8 \U g4 \U f8 ( [ \U g8 ) ] \U a4. ( \U g8 \U f4
  ) \U e4 | % 5
  \once \omit Staff.TimeSignature \time 11/4 \U f8 ( [ \U g8 ] \U a4. ) \U a8 \U
  g4 \U f4 \U e8 ( [ \U f8 ] \U g4 \U f4 \U e4 ) \U f2 \bar "||" \break % 6
  \once \omit Staff.TimeSignature \time 3/2 \U f4 ^\markup \bold "2" \U f4 \U f4
  \U f4 \U f4 \U g4 | % 7
  \U a4 \U a4 \U a4 \U a4 \U a4 \U a4 | % 8
  \once \omit Staff.TimeSignature \time 5/2 \U bes4. \U a8 \U g4 \U g4 \U a4. (
  \U g8 \U f4 \U e4 ) \U f2 \bar "||" \break % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/2 \U f4. ^\markup \bold "3" \U e8 \U f8
  ( \U g8 ) \U a4 \U g4 \U f4 | % 10
  \U g4. \U g8 \U g8 ( \U a8 ) \U bes4 \U a4 \U g8 ( [ \U a8 ) ] | \break % 11
  \once \omit Staff.TimeSignature \time 13/4 \U f4. ( \U e8 \U f4 \U g4 \U a4. )
  \U a8 \U g4 \U f4 \U e8 ( [ \U f8 ] \U g2 ) \U f2 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 2/1 \U a4. ^\markup \bold "4" \U g8 \U f4.
  \U a8 \U g4. ( \U f8 ) \U e2 | \break % 13
  \U g4 \U g4 \U a8 ( [ \U g8 ) ] \U f8 ( [ \U e8 ) ] \U f2 \U f4 ( \U g4 ) | % 14
  \once \omit Staff.TimeSignature \time 7/2 \U a2 ( \U f4 \U a4 \U g4. ) \U f8
  \U e4. \U g8 \U g4 ( \U f8 [ \U g8 ] \U a4 \U g4 ) \U f2 \bar "||" \break % 15
  \once \omit Staff.TimeSignature \time 3/2 \U f4. ^\markup \bold "5" \U e8 \U f8
  ( \U g8 ) \U a4 \U g4 \U f4 | % 16
  \once \omit Staff.TimeSignature \time 2/1 \U g4. \U g8 \U g4 \U g4 \U c4 ( \U
  bes4 \U a4 ) \U g4 | \break % 17
  \once \omit Staff.TimeSignature \time 13/4 \U f4. \U g8 \U a4 \U a4 \U a4. (
  \U bes8 \U g4 \U f2 \U e2 ) \U f2 \bar "||" % 18
  \once \omit Staff.TimeSignature \time 2/1 \U a4. ^\markup \bold "6" \U a8 \U a4
  \U a4 \U g8 ( [ \U f8 ] \U g8 [ \U a8 ] \U g4 ) \U f4 | \break % 19

  \barNumberCheck #20
  \U e4. \U e8 \U e4 \U f4 \U g2 ( \U a4 ) \U g4 | % 20
  \U f4. \U f8 \U f4 \U f4 \U e2 \U f2 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Сла" -- "ва" "Те" -- "бе," "Го" -- "спо" -- "ди," "сла" -- \skip1 "ва" "Те"
  -- "бе." "Го" -- "спо" -- "ди" "по" -- "ми" -- \skip1 "луй." "Го" -- "спо" --
  "ди" "по" -- "ми" -- "луй." "Го" -- \skip1 \skip1 "спо" -- "ди," "по" --
  \skip1 "ми" -- \skip1 \skip1 "луй," "Го" -- \skip1 \skip1 "спо" -- "ди," "по"
  -- \skip1 "ми" -- \skip1 \skip1 "луй," "Го" -- \skip1 \skip1 "спо" -- "ди,"
  "по" -- "ми" -- \skip1 \skip1 \skip1 \skip1 "луй." "Го" -- "спо" -- "ди," "по"
  -- "ми" -- "луй," "Го" -- "спо" -- "ди," "по" -- "ми" -- "луй," "Го" -- "спо"
  -- "ди," "по" -- "ми" -- \skip1 \skip1 \skip1 "луй." "Го" -- "спо" -- "ди," __
  \skip1 "по" -- "ми" -- "луй," "Го" -- "спо" -- "ди," __ \skip1 "по" -- "ми" --
  "луй," __ \skip1 "Го" -- \skip1 \skip1 \skip1 \skip1 "спо" -- "ди," "по" --
  "ми" -- \skip1 \skip1 "луй." "Го" -- "спо" -- "ди," "по" -- "ми" -- \skip1
  "луй," "Го" -- "спо" -- "ди," __ \skip1 "по" -- \skip1 "ми" -- "луй," __
  \skip1 "Го" -- \skip1 \skip1 \skip1 "спо" -- "ди," "по" -- "ми" -- \skip1
  \skip1 \skip1 \skip1 "луй." "Го" -- "спо" -- "ди," __ \skip1 "по" -- "ми" --
  "луй," "Го" -- "спо" -- "ди," "по" -- "ми" -- \skip1 \skip1 "луй," "Го" --
  "спо" -- "ди," "по" -- "ми" -- \skip1 \skip1 \skip1 \skip1 "луй." "Го" --
  "спо" -- "ди," "по" -- "ми" -- \skip1 \skip1 \skip1 \skip1 "луй," "Го" --
  "спо" -- "ди," "по" -- "ми" -- \skip1 "луй," "Го" -- "спо" -- "ди," "по" --
  "ми" -- "луй."
}

PartPOneVoiceTwo = \relative d' {
  \clef "treble" \once \omit Staff.TimeSignature \time 7/2 \key f \major \D d4
  \D d4 \D d4 \D d4 \D cis2 \D a4 \D d4 \D e2 \D d4 \D cis4 \D d2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 3/2 \D d8 [ \D d8 ] \D d8 [ \D e8 ] \D f4
  ( \D e4 ) \D d2 \bar "||" % 2
  \D cis8 [ \D cis8 ] \D cis8 [ \D d8 ] \D e4 ( \D cis4 ) \D d2 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 9/4 \D d8 ( [ \D e8 ] \D f4. ) \D f8 \D
  f4 \D e8 ( [ \D f8 ) ] \D g4. ( \D f8 \D e4 ) \D d4 | % 4
  \D cis8 ( [ \D d8 ] \D e4. ) \D e8 \D e4 \D d8 ( [ \D e8 ) ] \D f4. ( \D e8 \D
  d4 ) \D cis4 | % 5
  \once \omit Staff.TimeSignature \time 11/4 \D d8 ( [ \D e8 ] \D f4. ) \D f8 \D
  e4 \D d4 \D cis8 ( [ \D d8 ] \D e4 \D d4 \D cis4 ) \D d2 \bar "||" % 6
  \once \omit Staff.TimeSignature \time 3/2 \D d4 \D d4 \D d4 \D d4 \D d4 \D e4
  | % 7
  \D f4 \D f4 \D f4 \D f4 \D f4 \D f4 | % 8
  \once \omit Staff.TimeSignature \time 5/2 \D g4. \D f8 \D e4 \D e4 \D f4. ( \D
  e8 \D d4 \D cis4 ) \D d2 \bar "||" % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/2 \D d4. \D cis8 \D d8 ( \D e8 ) \D f4
  \D e4 \D d4 | % 10
  \D e4. \D e8 \D e8 ( \D f8 ) \D g4 \D f4 \D e8 ( [ \D f8 ) ] | % 11
  \once \omit Staff.TimeSignature \time 13/4 \D d4. ( \D cis8 \D d4 \D e4 \D f4.
  ) \D f8 \D e4 \D d4 \D cis8 ( [ \D d8 ] \D e2 ) \D d2 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 2/1 \D f4. \D e8 \D d4. \D f8 \D e4. (
  \D d8 ) \D cis2 | % 13
  \D e4 \D e4 \D f8 ( [ \D e8 ) ] \D d8 ( [ \D cis8 ) ] \D d2 \D d4 ( \D e4 ) | % 14
  \once \omit Staff.TimeSignature \time 7/2 \D f2 ( \D d4 \D f4 \D e4. ) \D d8
  \D cis4. \D e8 \D e4 ( \D d8 [ \D e8 ] \D f4 \D e4 ) \D d2 \bar "||" % 15
  \once \omit Staff.TimeSignature \time 3/2 \D d4. \D cis8 \D d8 ( \D e8 ) \D f4
  \D e4 \D d4 | % 16
  \once \omit Staff.TimeSignature \time 2/1 \D e4. \D e8 \D e4 \D e4 \D a4 ( \D
  g4 \D f4 ) \D e4 | % 17
  \once \omit Staff.TimeSignature \time 13/4 \D d4. \D e8 \D f4 \D f4 \D f4. (
  \D g8 \D e4 \D d2 \D cis2 ) \D d2 \bar "||" % 18
  \once \omit Staff.TimeSignature \time 2/1 \D f4. \D f8 \D f4 \D f4 \D e8 ( [
  \D d8 ] \D e8 [ \D f8 ] \D e4 ) \D d4 | % 19

  \barNumberCheck #20
  \D cis4. \D cis8 \D cis4 \D d4 \D e2 ( \D f4 ) \D e4 | % 20
  \D d4. \D d8 \D d4 \D d4 \D cis2 \D d2 \bar "|."
}

PartPTwoVoiceOne = \relative a {
  \clef "bass" \once \omit Staff.TimeSignature \time 7/2 \key f \major \U a4 \U
  a4 \U a4 \U a4 \U a2 \U a4 \U a4 \U bes2 \U a4 \U a4 \U a2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 3/2 \U a8 [ \U a8 ] \U a8 [ \U cis8 ] \U
  d4 ( \U cis4 ) \U a2 \bar "||" % 2
  \U a8 [ \U a8 ] \U a8 [ \U a8 ] \U a2 \U a2 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 9/4 \U a4 ( \U d4. ) \U d8 \U d4 \U d4
  \U d2. \U a4 | % 4
  \U cis4 ~ \U cis4. \U cis8 \U cis4 \U cis4 \U d2. \U a4 | % 5
  \once \omit Staff.TimeSignature \time 11/4 \U a4 ( \U d4. ) \U d8 \U d4 \U a4
  \U a4 ( \U cis4 \U d4 \U cis4 ) \U a2 \bar "||" % 6
  \once \omit Staff.TimeSignature \time 3/2 \U a4 \U a4 \U a4 \U a4 \U a4 \U a4
  | % 7
  \U d4 \U d4 \U d4 \U d4 \U d4 \U d4 | % 8
  \once \omit Staff.TimeSignature \time 5/2 \U d4. \U d8 \U cis4 \U cis4 \U d2.
  ( \U a4 ) \U a2 \bar "||" % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/2 \U a4. \U a8 \U a4 \U d4 \U cis4 \U
  a4 | % 10
  \U cis4. \U cis8 \U a4 \U cis4 \U d4 \U a4 | % 11
  \once \omit Staff.TimeSignature \time 13/4 a1 ( \U d4. ) \U d8 \U cis4 \U a4
  \U cis2. \U a2 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 2/1 \U d4. \U d8 \U d4. \U d8 \U a2 \U a2
  | % 13
  \U cis4 \U cis4 \U d8 [ \U cis8 ] \U a4 \U a2 \U a2 | % 14
  \once \omit Staff.TimeSignature \time 7/2 a1 ( \U cis4. ) \U a8 \U a4. \U cis8
  \U cis4 ( \U d8 [ \U cis8 ] \U d4 \U cis4 ) \U a2 \bar "||" % 15
  \once \omit Staff.TimeSignature \time 3/2 \U a4. \U a8 \U a4 \U d4 \U a4 \U a4
  | % 16
  \once \omit Staff.TimeSignature \time 2/1 \U c4. \U c8 \U c4 \U c4 \U c4 ( \U
  d2 ) \U cis4 | % 17
  \once \omit Staff.TimeSignature \time 13/4 \U a4. \U a8 \U d4 \U d4 \U d2. ( a1
  ) \U a2 \bar "||" % 18
  \once \omit Staff.TimeSignature \time 2/1 \U c4. \U c8 \U c4 \U c4 \U c2. \U d4
  | % 19

  \barNumberCheck #20
  \U a4. \U a8 \U a4 \U a4 \U cis4 ( \U a4 \U d4 ) \U a4 | % 20
  \U bes4. \U bes8 \U bes4 \U bes4 \U a2 \U a2 \bar "|."
}

PartPTwoVoiceTwo = \relative d {
  \clef "bass" \once \omit Staff.TimeSignature \time 7/2 \key f \major \D d4 \D
  d4 \D d4 \D d4 \D a'4 ( \D g4 ) \D f4 \D d4 \D g2 \D a4 \D a4 \D d,2 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 3/2 \D d8 [ \D d8 ] \D d8 [ \D a'8 ] \D
  d,4 ( \D a'4 ) \D d,2 \bar "||" % 2
  \D a'8 [ \D a8 ] \D a8 [ \D a8 ] \D a2 \D d,2 \bar "||" % 3
  \once \omit Staff.TimeSignature \time 9/4 \D d4 ~ \D d4. \D d8 \D d4 \D d4 \D
  g4. ( \D a8 [ \D bes8 ] \D g8 ) \D d4 | % 4
  \D a'4 ~ \D a4. \D a8 \D a4 \D a4 \D d,2. \D a'4 | % 5
  \once \omit Staff.TimeSignature \time 11/4 \D d,4 ~ \D d4. \D d8 \D d4 \D f4
  \D a2 ( \D a,2 ) \D d2 \bar "||" % 6
  \once \omit Staff.TimeSignature \time 3/2 \D d4 \D d4 \D d4 \D d4 \D d4 \D d4
  | % 7
  \D d4 \D d4 \D d4 \D d4 \D d4 \D d4 | % 8
  \once \omit Staff.TimeSignature \time 5/2 \D g4. \D d8 \D a'4 \D a4 \D d,2. (
  \D a4 ) \D d2 \bar "||" % 9

  \barNumberCheck #10
  \once \omit Staff.TimeSignature \time 3/2 \D d4. \D a8 \D d4 \D d4 \D a'4 \D
  d,4 | % 10
  \D a'4. \D a8 \D a4 \D a4 \D a4 \D d,4 | % 11
  \once \omit Staff.TimeSignature \time 13/4 \D d4. ( \D cis8 \D d4 \D a'4 ) \D
  d,4. \D d8 \D a'4 \D d,4 \D a'2. \D d,2 \bar "||" % 12
  \once \omit Staff.TimeSignature \time 2/1 \D d4. \D d8 \D d4. \D d8 \D a2 \D a2
  | % 13
  \D a'4 \D a4 \D a4 \D a4 \D d,2 \D d2 | % 14
  \once \omit Staff.TimeSignature \time 7/2 d1 ( \D a'4. ) \D d,8 \D a'4. \D a8
  \D a2 ( \D a,2 ) \D d2 \bar "||" % 15
  \once \omit Staff.TimeSignature \time 3/2 \D d4. \D a8 \D d4 \D d4 \D d4 \D d4
  | % 16
  \once \omit Staff.TimeSignature \time 2/1 \D c4. \D c8 \D c4 \D c4 \D f4 ( \D
  g4 \D a4 ) \D a4 | % 17
  \once \omit Staff.TimeSignature \time 13/4 \D d,4. \D d8 \D d4 \D d4 \D d4. (
  \D g8 ~ \D g4 \D d2 \D a2 ) \D d2 \bar "||" % 18
  \once \omit Staff.TimeSignature \time 2/1 \D f4. \D f8 [ \D f8 ( ] \D g8 ) [
  \D a8 ( ] \D bes8 ) \D c2. \D c,4 | % 19

  \barNumberCheck #20
  \D a4. \D a8 \D a4 \D a4 \D a2. \D a4 | % 20
  \D bes4. \D bes8 \D g4 \D g4 \D a2 \D d2 \bar "|."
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

