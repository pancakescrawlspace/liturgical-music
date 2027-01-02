// English translation of И. Вознесенскій, «Осмогласные роспѣвы трехъ послѣднихъ вѣковъ Православной
// Русской Церкви. III. Греческій роспѣвъ въ Россіи (историко-техническое изложеніе)», Kiev 1893 (public
// domain). Translated from the print, by the scan at azbyka.ru
// (https://azbyka.ru/otechnik/Ioann_Voznesenskij/osmoglasnye-rospevy-treh-poslednih-vekov-pravoslavnoj-russkoj-tserkvi-chast-3/).
// The fonts are those of the Metallov translation; build, in this directory:
//   typst compile --font-path ../metallov_translation/fonts osmoglasie3_en.typ   (makes osmoglasie3_en.pdf)

#import "common.typ": *
#show: edition
#set document(title: "The Eight-Tone Chants of the Last Three Centuries of the Orthodox Russian Church, III: Greek Chant in Russia (I. Voznesensky, 1893) — English translation",
  author: "I. Voznesensky (translation)")
#include "front.typ"
#counter(page).update(1)
#include "s1.typ"
#include "s2.typ"
#include "s3.typ"
#include "s4a.typ"
#include "s4b.typ"
#include "s5.typ"
#include "s6.typ"
#include "s7.typ"
#include "s8.typ"
