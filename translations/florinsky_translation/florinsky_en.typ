// Archpriest N. I. Florinsky, History of the Liturgical Hymns of the Orthodox, Catholic Eastern Church
// (Исторія богослужебныхъ пѣснопѣній православной, каѳолической восточной церкви, Kiev 1881),
// translated into English and typeset after the printed original.
//
// build, in this directory:
//   typst compile --font-path fonts --font-path ../metallov_translation/fonts florinsky_en.typ

#import "common.typ": *
#show: edition
#set document(title: "History of the Liturgical Hymns of the Orthodox, Catholic Eastern Church (N. I. Florinsky, 1881) — English translation",
  author: "N. I. Florinsky (translation)")
#include "front.typ"
#include "intro.typ"
#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "contents.typ"
