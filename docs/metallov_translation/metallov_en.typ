// English translation of Свящ. В. Металловъ, «Очеркъ исторіи православнаго церковнаго пѣнія въ
// Россіи», Saratov: Типографія Губернскаго Земства, 1893 (public domain).
// Text checked against the 1893 print and the transcription of azbyka.ru
// (https://azbyka.ru/otechnik/Vasili_Metallov/ocherk-istorii-pravoslavnogo-tserkovnogo-penija-v-rossii/).
// build, in this directory: typst compile --font-path fonts metallov_en.typ   (makes metallov_en.pdf)

#import "common.typ": *
#show: edition
#set document(title: "Outline of the History of Orthodox Church Singing in Russia (V. Metallov, 1893) — English translation",
  author: "Fr. Vasily Metallov (translation)")

#include "front.typ"
#include "part1.typ"
#include "part2.typ"
#include "part3.typ"
#include "part4.typ"
