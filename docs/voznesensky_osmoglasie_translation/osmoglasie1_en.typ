// English translation of И. Вознесенскій, «Осмогласные роспѣвы трехъ послѣднихъ вѣковъ Православной
// Русской Церкви. I. Кіевскій роспѣвъ и дневные стихирные напѣвы на „Господи воззвахъ“ (техническое
// построеніе)», Kiev 1888 (public domain). Text checked against the 1888 print and the transcription
// of azbyka.ru (https://azbyka.ru/otechnik/Ioann_Voznesenskij/osmoglasnye-rospevy-treh-poslednih-vekov-pravoslavnoj-russkoj-tserkvi-chast-1/).
// The fonts are those of the Metallov translation; build, in this directory:
//   typst compile --font-path ../metallov_translation/fonts osmoglasie1_en.typ   (makes osmoglasie1_en.pdf)

#import "common.typ": *
#show: edition
#set document(title: "The Eight-Tone Chants of the Last Three Centuries of the Orthodox Russian Church, I: Kievan Chant (I. Voznesensky, 1888) — English translation",
  author: "I. Voznesensky (translation)")
#include "front.typ"
#counter(page).update(1)
#include "s1.typ"
#include "s1b.typ"
#include "s1c.typ"
#include "s1d.typ"
#include "s2.typ"
#include "s3a.typ"
#include "s4.typ"
#include "s5.typ"
#include "s6.typ"
#include "sup1.typ"
#include "sup2.typ"
#include "s7.typ"
