// English translation of И. Вознесенскій, «Осмогласные роспѣвы трехъ послѣднихъ вѣковъ Православной
// Русской Церкви. II. Болгарскій роспѣвъ или напѣвы на „Богъ Господь“ Юго-Западной Православной Церкви
// (техническое построеніе)», Kiev 1891 (public domain). Translated from the print, by the scan at azbyka.ru
// (https://azbyka.ru/otechnik/Ioann_Voznesenskij/osmoglasnye-rospevy-treh-poslednih-vekov-pravoslavnoj-russkoj-tserkvi-chast-2/).
// The fonts are those of the Metallov translation; build, in this directory:
//   typst compile --font-path ../metallov_translation/fonts osmoglasie2_en.typ   (makes osmoglasie2_en.pdf)

#import "common.typ": *
#show: edition
#set document(title: "The Eight-Tone Chants of the Last Three Centuries of the Orthodox Russian Church, II: Bulgarian Chant (I. Voznesensky, 1891) — English translation",
  author: "I. Voznesensky (translation)")
#include "front.typ"
#counter(page).update(1)
#include "s09.typ"
#include "s10.typ"
#include "s11.typ"
#include "s12.typ"
#include "s13.typ"
#include "s15.typ"
#include "s16.typ"
