\version "2.26.0"
\include "church_style.ily"
% automatically converted by musicxml2ly from znamenny/budi_imya_znamennyj.musicxml
% hand edits after conversion: the \include above and the \header title/subtitle (replacing musicxml2ly's title and composer)
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = "Буди имя Господне"
  composer = "Знаменный распев"
  "id: software" = "MuseScore Studio 4.7.5"
  "id: encoding-date" = "2026-10-28"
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
  \U g4 \U a4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U g4 \U f4 \U g4 \U a4
  | \break % 1
  \once \omit Staff.TimeSignature \time 9/4 \D bes4 \U a4 \U g4 \U f2 g1
  ^\markup \italic "[Трижды]" \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  "Бу" -- "ди" "и" -- "мя" "Го" -- "спо" -- "дне" "бла" -- "го" -- "сло" -- "ве"
  -- "но" "от" "ны" -- "не" "и" "до" "ве" -- "ка."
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
          \PartPOneVoiceOne
        }
        \new Lyrics \lyricsto "PartPOneVoiceOne" {
          \PartPOneVoiceOneLyricsOne
        }
      >>
    >>
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}

