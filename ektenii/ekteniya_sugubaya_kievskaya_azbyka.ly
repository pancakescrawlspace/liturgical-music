\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from ektenii/ekteniya_sugubaya_kievskaya_azbyka.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Ектения сугубая"
  composer = \markup \right-column { "Киевская" "(азбука певческая)" }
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
  \clef "treble" \once \omit Staff.TimeSignature \time 3/1 \key c \major \U <a
    c>4. ^\markup \bold "а" \U <a c>8 \U <a c>4 \U <b d>4 \U <c e>2 ( \U <b d>2
  ) <a c>1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 4/1 \U <c e>2 ( ^\markup \bold "б" \U <d
    f>4 \U <c e>4 \U <b d>4. ) \U <a c>8 \U <gis b>4 \U <g b>4 \U <a e'>4. ( \U
  <b d>8 \U <a c>4 \U <g b>4 ) <a c>1 \bar "||" \break % 2
  \once \omit Staff.TimeSignature \time 5/2 \U <a c>4 ^\markup \bold "1" <a c>\breve
  \U <a c>4 | % 3
  \once \omit Staff.TimeSignature \time 3/1 \U <a c>4. \U <a c>8 \U <a c>4 \U <b
    d>4 \U <c e>2 ( \U <b d>2 ) <a c>1 \bar "||" \break % 4
  \once \omit Staff.TimeSignature \time 55/8 \U <c e>2 ( ^\markup \bold "2" \U
  <d f>4 \U <c e>4 \U <b d>4. ) \U <b d>4 <b d>\breve \U <b d>4 \U <b d>4. \U <a
    c>8 \U <gis b>4 \U <g b>4 \U <a e'>4. ( \U <b d>8 \U <a c>4 \U <g b>4 ) <a
    c>1 \bar "||" \break % 5
  \once \omit Staff.TimeSignature \time 57/8 \U <c e>2 ( ^\markup \bold "3" \U
  <b f'>4 \U <c e>4 \U <b d>4. ) \U <b d>4 <b d>\breve \U <b d>4 \U <b d>4. \U
  <a c>8 \U <gis b>2 \U <a c>4 \U <c e>2 ( \U <b d>2 ) <a c>1 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Го" -- "спо" -- "ди" "по" -- "ми" -- \skip1 "луй." "Го" -- \skip1 \skip1
  \skip1 "спо" -- "ди" "по" -- "ми" -- \skip1 \skip1 \skip1 "луй."
  "Господи помилуй," "Господи поми" -- "луй," "Го" -- "спо" -- "ди" "по" -- "ми"
  -- \skip1 "луй." "Го" -- \skip1 \skip1 \skip1 "споди помилуй," "Господи поми"
  -- "луй," "Го" -- "спо" -- "ди" "по" -- "ми" -- \skip1 \skip1 \skip1 "луй."
  "Го" -- \skip1 \skip1 \skip1 "споди помилуй," "Господи поми" -- "луй," "Го" --
  "спо" -- "ди" "по" -- "ми" -- \skip1 "луй."
}

PartPOneVoiceTwo = \relative e' {
  \clef "treble" \once \omit Staff.TimeSignature \time 3/1 \key c \major \D e4.
  \D e8 \D e4 \D g4 \D g2 ( \D gis2 ) e1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 4/1 g1 \D g4. \D e8 \D e4 \D e4 \D e4. (
  \D f8 ) \D e2 e1 \bar "||" % 2
  \once \omit Staff.TimeSignature \time 5/2 \D e4 e\breve \D e4 | % 3
  \once \omit Staff.TimeSignature \time 3/1 \D e4. \D e8 \D e4 \D g4 \D g2 ( \D
  gis2 ) e1 \bar "||" % 4
  \once \omit Staff.TimeSignature \time 55/8 g1 \D g4. \D g4 g\breve \D g4 \D g4.
  \D e8 \D e4 \D e4 \D e4. ( \D f8 ) \D e2 e1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 57/8 g1 \D g4. \D g4 g\breve \D g4 \D g4.
  \D e8 \D e2 \D e4 \D e4 ( \D a4 ) \D gis2 e1 \bar "|."
}

PartPTwoVoiceOne = \relative a {
  \clef "bass" \once \omit Staff.TimeSignature \time 3/1 \key c \major \U a4. \U
  a8 \U a4 \U g4 \U c,2 ( \U e2 ) a1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 4/1 \U c,2 ( \U b4 \U c4 \U g'4. ) \U g8
  \U e4 \U e4 \U c4. ( \U d8 \U e2 ) a1 \bar "||" % 2
  \once \omit Staff.TimeSignature \time 5/2 \U a4 a\breve \U a4 | % 3
  \once \omit Staff.TimeSignature \time 3/1 \U a4. \U a8 \U a4 \U g4 \U c,2 ( \U
  e2 ) a1 \bar "||" % 4
  \once \omit Staff.TimeSignature \time 55/8 \U c,2 ( \U b4 \U c4 \U g'4. ) \U g4
  g\breve \U g4 \U g4. \U a8 \U e4 \U e4 \U c4. ( \U d8 \U e2 ) a1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 57/8 \U c,2 ( \U d4 \U c8 [ \U e8 ] \U g4.
  ) \U g4 g\breve \U g4 \U g4. \U a8 \U e2 \U a4 \U a,8 ( [ \U b8 ] \U c8 [ \U d8
  ) ] \U e2 a1 \bar "|."
}

PartPTwoVoiceTwo = \relative a, {
  \clef "bass" \once \omit Staff.TimeSignature \time 3/1 \key c \major \D a4. \D
  a8 \D a4 \D g4 \D c2 ( \D e,2 ) a1 \bar "||" % 1
  \once \omit Staff.TimeSignature \time 4/1 \D c2 ( \D b4 \D c4 \D g4. ) \D g8
  \D e'4 \D e4 \D c4. ( \D d8 \D e2 ) a,1 \bar "||" % 2
  \once \omit Staff.TimeSignature \time 5/2 \D a4 a\breve \D a4 | % 3
  \once \omit Staff.TimeSignature \time 3/1 \D a4. \D a8 \D a4 \D g4 \D c2 ( \D
  e,2 ) a1 \bar "||" % 4
  \once \omit Staff.TimeSignature \time 55/8 \D c2 ( \D b4 \D c4 \D g4. ) \D g4
  g\breve \D g4 \D g4. \D a8 \D e4 \D e4 \D c'4. ( \D d8 \D e2 ) a,1 \bar "||" % 5
  \once \omit Staff.TimeSignature \time 57/8 \D c2 ( \D d4 \D c8 [ \D e8 ] \D g,4.
  ) \D g4 g\breve \D g4 \D g4. \D a8 \D e'2 \D a,4 \D a8 ( [ \D b8 ] \D c8 [ \D
  d8 ) ] \D e2 a,1 \bar "|."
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

