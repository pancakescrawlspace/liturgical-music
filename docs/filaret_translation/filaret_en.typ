// Philaret (Gumilevsky), Archbishop of Chernigov, Historical Survey of the Hymnographers and of the
// Hymnody of the Greek Church (Историческій обзоръ пѣснопѣвцевъ и пѣснопѣнія греческой Церкви,
// 3rd ed., St Petersburg 1902), translated into English and typeset after the printed original.
//
// build, in this directory:
//   typst compile --font-path ../metallov_translation/fonts filaret_en.typ

#import "common.typ": *
#show: edition
#set document(title: "Historical Survey of the Hymnographers and of the Hymnody of the Greek Church (Philaret of Chernigov, 1902) — English translation",
  author: "Philaret (Gumilevsky), Archbishop of Chernigov (translation)")
#include "front.typ"
#include "part1a.typ"
#include "part1b.typ"

#include "part2.typ"

#include "part3.typ"

#include "lists.typ"
#include "contents.typ"
