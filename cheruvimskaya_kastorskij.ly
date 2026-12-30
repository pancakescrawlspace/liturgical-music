\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from cheruvimskaya_kastorskij.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Херувимская песнь"
  subtitle = "на подобен «Во всю землю»"
  composer = \markup \right-column { "Обиходная мелодия" "обр. А. В. Касторского" }
  "id: software" = "MuseScore Studio 4.7.5"
  "id: encoding-date" = "2026-10-27"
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
  \clef "treble" \time 4/4 \key g \major \U g4 ^\markup \italic "Медленно" \U g4
  \U g8 ( [ \U a8 ) ] \U b4 | % 1
  \U a4. ( \U g8 \U fis8 [ \U g8 ] \U a4 ) | % 2
  \U g2 \U g4 \U g8 ( [ \U a8 ) ] | % 3
  \U b4 \U c4 \U b8 ( [ \U a8 ] \U b4 ) | % 4
  \U a2 \U a8 ( [ \U g8 ) ] \U a8 ( [ \U b8 ) ] | % 5
  \U c4. ( \U b8 \U a8 [ \U b8 ] \U c4 ) | % 6
  \U b2 \U a4 \U g4 | % 7
  \U fis4. ( \U g8 \U a4 ) \U g8 ( [ \U fis8 ) ] | % 8
  \U e4 ( \U fis4 ) \U g4 \U g4 | % 9

  \barNumberCheck #10
  \U fis2. \U fis4 | % 10
  e1 ^\fermata \bar "||" % 11
  \U g4 \U g4 \U g8 ( [ \U a8 ) ] \U b4 | % 12
  \U a4. ( \U g8 \U fis8 [ \U g8 ] \U a4 ) | % 13
  \U g2 \U g8 [ \U g8 ] \U g8 [ \U a8 ] | % 14
  \U b4 \U c4 \U b8 ( [ \U a8 ) ] \U b4 | % 15
  \U a2 \U a8 ( [ \U g8 ) ] \U a8 ( [ \U b8 ) ] | % 16
  \U c4. ( \U b8 \U a8 [ \U b8 ) ] \U c4 | % 17
  \U b2 \U a4 \U g4 | % 18
  \U fis4. ( \U g8 \U a4 ) \U g8 ( [ \U fis8 ) ] | % 19

  \barNumberCheck #20
  \U e4 ( \U fis4 ) \U g4 \U g4 | % 20
  \U fis2. \U fis4 | % 21
  e1 ^\fermata \bar "||" % 22
  \U g2 \U g8 ( [ \U a8 ) ] \U b4 | % 23
  \U a4. ( \U g8 \U fis8 [ \U g8 ] \U a4 ) | % 24
  \U g2 \U g4. ( \U a8 ) | % 25
  \U b4 \U c4 \U b8 ( [ \U a8 ) ] \U b4 | % 26
  \U a2 \U a8 ( [ \U g8 ) ] \U a8 ( [ \U b8 ) ] | % 27
  \U c4. ( \U b8 \U a8 [ \U b8 ] \U c4 | % 28
  \U b2 ) \U a4 \U g4 | % 29

  \barNumberCheck #30
  \U fis4. ( \U g8 \U a4 \U g8 [ \U fis8 ] | % 30
  \U e4 ^\markup \italic "Медленно" \U fis4 ) \U g4 \U g4 | % 31
  \U fis2. \U fis4 | % 32
  e1 ^\fermata \bar "||" % 33
  \once \omit Staff.TimeSignature \time 2/4 \U a2 | % 34
  \once \omit Staff.TimeSignature \time 4/4 b1 \bar "||" % 35
  \U g4 ^\markup \italic "Умеренно" \U g4 \U g8 ( [ \U a8 ) ] \U b4 | % 36
  \U a4. ( \U g8 \U fis8 [ \U g8 ] \U a4 ) | % 37
  \U g2 \U g4 ( \U a4 ) | % 38
  \U b4 ( \U c4 \U b8 [ \U a8 ] \U b4 ) | % 39

  \barNumberCheck #40
  \U a2 \U a8 ( [ \U g8 ) ] \U a8 ( [ \U b8 ) ] | % 40
  \U c4. ( \U b8 \U a8 [ \U b8 ] \U c4 ) | % 41
  \U b2 ( \U a4 ) \U g4 | % 42
  \U fis4. ( \U g8 \U a4 ) \U g8 ( [ \U fis8 ) ] | % 43
  \U e4 ( \U fis4 ) \U g2 | % 44
  \U fis2 \U fis2 | % 45
  \U g2 r8 \U g8 \U g8 [ \U a8 ] | % 46
  \U b4 \U c4 \U b8 ( [ \U a8 ] \U b4 ) | % 47
  \U a2 \U a8 ( [ \U g8 ) ] \U a8 ( [ \U b8 ) ] | % 48
  \U c4. ( \U b8 \U a8 [ \U b8 ) ] \U c4 | % 49

  \barNumberCheck #50
  \U b2 \U a4 \U g4 | % 50
  \U fis4. ( \U g8 \U a4 ) \U g8 ( [ \U fis8 ) ] | % 51
  \U e4 ( \U fis4 ) \U g4 \U g4 | % 52
  \U fis2. \U fis4 | % 53
  e1 ^\fermata \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "И" -- "же" "Хе" __ \skip1 "ру" -- "ви" __ \skip1 \skip1 \skip1 \skip1 "мы,"
  "и" -- "же" __ \skip1 "Хе" -- "ру" -- "ви" __ \skip1 \skip1 "мы" "тай" __
  \skip1 "но," __ \skip1 "тай" __ \skip1 \skip1 \skip1 \skip1 "но" "об" -- "ра"
  -- "зу" __ \skip1 \skip1 "ю" __ \skip1 "ще," __ \skip1 "об" -- "ра" -- "зу" --
  "ю" -- "ще," "и" "Жи" -- "во" __ \skip1 "тво" -- "ря" __ \skip1 \skip1 \skip1
  \skip1 "щей," "и" "Жи" -- "во" -- "тво" -- "ря" -- "щей" "Тро" __ \skip1 "и"
  -- "це" "Три" __ \skip1 "свя" __ \skip1 "ту" __ \skip1 \skip1 \skip1 "ю"
  "песнь" "при" -- "пе" -- "ва" __ \skip1 \skip1 "ю" __ \skip1 "ще," __ \skip1
  "при" -- "пе" -- "ва" -- "ю" -- "ще," "вся" -- "ко" __ \skip1 "е" "ны" __
  \skip1 \skip1 \skip1 \skip1 "не," "ны" __ \skip1 "не" "жи" -- "тей" __ \skip1
  "ско" -- "е" "от" __ \skip1 "ло" __ \skip1 "жим," __ \skip1 \skip1 \skip1
  \skip1 \skip1 "от" -- "ло" -- "жим" __ \skip1 \skip1 \skip1 \skip1 \skip1
  \skip1 "по" -- "пе" -- "че" -- "ни" -- "е." "А" -- "минь." "Я" -- "ко" "да" __
  \skip1 "Ца" -- "ря" __ \skip1 \skip1 \skip1 \skip1 "всех" "по" __ \skip1 "ды"
  __ \skip1 \skip1 \skip1 \skip1 "мем," "ан" __ \skip1 "гель" __ \skip1 "ски" __
  \skip1 \skip1 \skip1 \skip1 "ми" __ \skip1 "не" -- "ви" __ \skip1 \skip1 "ди"
  __ \skip1 "мо," __ \skip1 "не" -- "ви" -- "ди" -- "мо" "до" -- "ри" -- "но" --
  "си" -- "ма" "чин" __ \skip1 \skip1 "ми." "Ал" __ \skip1 "ли" __ \skip1 "лу"
  __ \skip1 \skip1 \skip1 "и" -- "я," "ал" -- "ли" -- "лу" __ \skip1 \skip1 "и"
  __ \skip1 "я," __ \skip1 "ал" -- "ли" -- "лу" -- "и" -- "я."
}

PartPOneVoiceTwo = \relative e' {
  \clef "treble" \time 4/4 \key g \major \D e4 \D e4 \D e4 \D e4 | % 1
  e1 | % 2
  \D e2 \D e4 \D e4 | % 3
  \D d8 ( [ \D g8 ) ] \D e8 ( [ \D fis8 ) ] \D g2 | % 4
  \D fis2 \D fis8 ( [ \D e8 ) ] \D fis8 ( [ \D g8 ) ] | % 5
  \D e2 ( \D a2 ) | % 6
  \D a4 ( \D g4 ) \D fis4 \D e4 | % 7
  \D dis4. ( \D e8 \D fis4 ) \D e8 ( [ \D dis8 ) ] | % 8
  \D e2 \D e4 \D e4 | % 9

  \barNumberCheck #10
  \D e2 ( \D dis4 ) \D dis4 | % 10
  e1 _\fermata \bar "||" % 11
  \D e4 \D e4 \D e4 \D e4 | % 12
  e1 | % 13
  \D e2 \D e8 [ \D e8 ] \D e8 [ \D e8 ] | % 14
  \D d8 ( [ \D g8 ) ] \D e8 ( [ \D fis8 ) ] \D g4 \D g4 | % 15
  \D fis2 \D fis8 ( [ \D e8 ) ] \D fis8 ( [ \D g8 ) ] | % 16
  \D a2. \D a4 | % 17
  \D a4 ( \D g4 ) \D fis4 \D e4 | % 18
  \D dis4. ( \D e8 \D fis4 ) \D e8 ( [ \D dis8 ) ] | % 19

  \barNumberCheck #20
  \D e2 \D e4 \D e4 | % 20
  \D e2 ( \D dis4 ) \D dis4 | % 21
  e1 _\fermata \bar "||" % 22
  \D e2 \D e4 \D e4 | % 23
  e1 | % 24
  \D e2 \D e2 | % 25
  \D d8 ( [ \D g8 ) ] \D e8 ( [ \D fis8 ) ] \D g4 \D g4 | % 26
  \D fis2 \D fis8 ( [ \D e8 ) ] \D fis8 ( [ \D g8 ) ] | % 27
  a1 ~ | % 28
  \D a4 \D g4 \D fis4 \D e4 | % 29

  \barNumberCheck #30
  \D dis4. \=2( \D e8 \D fis4 \D e8 [ \D dis8 ] | % 30
  \D e2 \=2) \D e4 \D e4 | % 31
  \D e2 ( \D dis4 ) \D dis4 | % 32
  e1 _\fermata \bar "||" % 33
  \once \omit Staff.TimeSignature \time 2/4 \D fis2 | % 34
  \once \omit Staff.TimeSignature \time 4/4 g1 \bar "||" % 35
  \D g4 \D g4 \D d4 \D g4 | % 36
  \D fis4. ( \D g8 \D d2 ) | % 37
  \D d2 \D g2 | % 38
  \D g2. ~ ( \D g8 [ \D e8 ) ] | % 39

  \barNumberCheck #40
  \D fis2 \D fis8 ( [ \D e8 ) ] \D fis8 ( [ \D g8 ) ] | % 40
  a1 | % 41
  \D a4 ( \D g4 \D fis4 ) \D e4 | % 42
  \D dis4. ( \D e8 \D fis4 ) \D e8 ( [ \D dis8 ) ] | % 43
  \D e2 \D e2 | % 44
  \D e2 ( \D dis4 ) \D dis4 | % 45
  \D e2 r8 \D e8 \D e8 [ \D fis8 ] | % 46
  \D g4 \D g4 \D g2 | % 47
  \D fis2 \D fis8 ( [ \D e8 ) ] \D fis8 ( [ \D g8 ) ] | % 48
  \D a2. \D a4 | % 49

  \barNumberCheck #50
  \D a4 ( \D g4 ) \D fis4 \D e4 | % 50
  \D dis4. ( \D e8 \D fis4 ) \D e8 ( [ \D dis8 ) ] | % 51
  \D e2 \D e4 \D e4 | % 52
  \D e2 ( \D dis4 ) \D dis4 | % 53
  e1 _\fermata \bar "|."
}

PartPTwoVoiceOne = \relative b {
  \clef "bass" \time 4/4 \key g \major \U b4 \U b4 \U b4 \U b4 | % 1
  c1 | % 2
  \U b2 \U b4 \U b8 ( [ \U c8 ) ] | % 3
  \U d4 \U c4 \U d2 | % 4
  \U d2 \U d4 \U d4 | % 5
  \U c2 \U e2 | % 6
  \U e2 \U b4 \U b4 | % 7
  \U b2. \U b8 ( [ \U a8 ) ] | % 8
  \U g4 ( \U a4 ) \U b4 \U b4 | % 9

  \barNumberCheck #10
  \U c2 ( \U b4 ) \U a4 | % 10
  g1 ^\fermata \bar "||" % 11
  \U b4 \U b4 \U b4 \U b4 | % 12
  c1 | % 13
  \U b2 \U b8 [ \U b8 ] \U b8 [ \U c8 ] | % 14
  \U d4 \U c4 \U d4 \U d4 | % 15
  \U d2 \U d4 \U d4 | % 16
  \U e2. \U e4 | % 17
  \U e2 \U b4 \U b4 | % 18
  \U b2. \U b8 ( [ \U a8 ) ] | % 19

  \barNumberCheck #20
  \U g4 ( \U a4 ) \U b4 \U b4 | % 20
  \U c2 ( \U b4 ) \U a4 | % 21
  g1 ^\fermata \bar "||" % 22
  \U b2 \U b4 \U b4 | % 23
  c1 | % 24
  \U b2 \U b4. ( \U c8 ) | % 25
  \U d4 \U c4 \U d4 \U d4 | % 26
  \U d2 \U d4 \U d4 | % 27
  e1 ~ | % 28
  \U e2 \U b4 \U b4 | % 29

  \barNumberCheck #30
  \U b2. ~ ( \U b8 [ \U a8 ] | % 30
  \U g4 \U a4 ) \U b4 \U b4 | % 31
  \U c2 ( \U b4 ) \U a4 | % 32
  g1 ^\fermata \bar "||" % 33
  \once \omit Staff.TimeSignature \time 2/4 \U d'2 | % 34
  \once \omit Staff.TimeSignature \time 4/4 d1 \bar "||" % 35
  \U b4 \U b4 \U b8 ( [ \U c8 ) ] \U d4 | % 36
  \U c4. ( \U b8 \U a8 [ \U b8 ] \U c4 ) | % 37
  \U b2 \U b4 ( \U c4 ) | % 38
  \U d4 ( \U e4 \U d2 ) | % 39

  \barNumberCheck #40
  \U d2 \U d4 \U d4 | % 40
  e1 | % 41
  \U e2 ( \U b4 ) \U b4 | % 42
  \U b2. \U b8 ( [ \U a8 ) ] | % 43
  \U g4 ( \U a4 ) \U b2 | % 44
  \U c2 ( \U b4 ) \U b4 | % 45
  \U b2 r8 \U b8 \U b8 [ \U d8 ] | % 46
  \U d4 \U e4 \U d2 | % 47
  \U d2 \U d4 \U d4 | % 48
  \U e2. \U e4 | % 49

  \barNumberCheck #50
  \U e2 \U b4 \U b4 | % 50
  \U b2. \U b8 ( [ \U a8 ) ] | % 51
  \U g4 ( \U a4 ) \U b4 \U b4 | % 52
  \U c2 ( \U b4 ) \U a4 | % 53
  g1 ^\fermata \bar "|."
}

PartPTwoVoiceTwo = \relative e {
  \clef "bass" \time 4/4 \key g \major \D e4 \D e4 \D e8 ( [ \D fis8 ) ] \D g4 | % 1
  a1 | % 2
  \D e2 \D e4 \D d8 ( [ \D c8 ) ] | % 3
  \D b4 \D a4 \D g4 ( \D b4 ) | % 4
  \D d2 \D d4 \D c8 ( [ \D b8 ) ] | % 5
  \D a2 ( \D c2 ) | % 6
  \D e2 \D dis4 \D e4 | % 7
  \D b2. \D b4 | % 8
  \D c2 \D g4 \D g4 | % 9

  \barNumberCheck #10
  \D a2 ( \D b4 ) \D b4 | % 10
  e1 _\fermata \bar "||" % 11
  \D e4 \D e4 \D e8 ( [ \D fis8 ) ] \D g4 | % 12
  a1 | % 13
  \D e2 \D e8 [ \D e8 ] \D d8 [ \D c8 ] | % 14
  \D b4 \D a4 \D g4 \D b4 | % 15
  \D d2 \D d4 \D c8 ( [ \D b8 ) ] | % 16
  \D a2 ( \D c4 ) \D c4 | % 17
  \D e2 \D dis4 \D e4 | % 18
  \D b2. \D b4 | % 19

  \barNumberCheck #20
  \D c2 \D g4 \D g4 | % 20
  \D a2 ( \D b4 ) \D b4 | % 21
  e1 _\fermata \bar "||" % 22
  \D e2 \D e8 ( [ \D fis8 ) ] \D g4 | % 23
  a1 | % 24
  \D e2 \D e4 ( \D d8 [ \D c8 ) ] | % 25
  \D b4 \D a4 \D g4 \D b4 | % 26
  \D d2 \D d4 \D c8 ( [ \D b8 ) ] | % 27
  \D a2 ( \D c2 | % 28
  \D e2 ) \D dis4 \D e4 | % 29

  \barNumberCheck #30
  \D b2. \=2( \D b4 | % 30
  \D c2 \=2) \D g4 \D g4 | % 31
  \D a2 ( \D b4 ) \D b4 | % 32
  e1 _\fermata \bar "||" % 33
  \once \omit Staff.TimeSignature \time 2/4 \D d2 | % 34
  \once \omit Staff.TimeSignature \time 4/4 d1 \bar "||" % 35
  \D g4 \D g4 \D g4 \D g4 | % 36
  d1 | % 37
  \D g2 \D g2 | % 38
  g1 | % 39

  \barNumberCheck #40
  \D d2 \D d4 \D c8 ( [ \D b8 ) ] | % 40
  \D a2 ( \D c2 ) | % 41
  \D e2 ( \D dis4 ) \D e4 | % 42
  \D b2. \D b4 | % 43
  \D c2 \D g2 | % 44
  \D a2 ( \D b4 ) \D b4 | % 45
  \D e2 r8 \D e8 \D e8 [ \D d8 ] | % 46
  \D g4 \D g4 \D <g, g' ~>4 ( \D <b g'>4 ) | % 47
  \D d2 \D d4 \D c8 ( [ \D b8 ) ] | % 48
  \D a2 ( \D c4 ) \D c4 | % 49

  \barNumberCheck #50
  \D e2 \D dis4 \D e4 | % 50
  \D b2. \D b4 | % 51
  \D c2 \D g4 \D g4 | % 52
  \D a2 ( \D b4 ) \D b4 | % 53
  e1 _\fermata \bar "|."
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

