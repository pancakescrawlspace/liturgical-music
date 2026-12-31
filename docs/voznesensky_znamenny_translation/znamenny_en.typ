// English translation of И. Вознесенскій, «О церковномъ пѣніи православной Греко-Россійской Церкви.
// Большой и малый знаменный роспѣвъ. Выпускъ первый», 2nd ed., Riga 1890 (public domain), made from
// the print (https://azbyka.ru/otechnik/Ioann_Voznesenskij/o-tserkovnom-penii-pravoslavnoj-greko-rossijskoj-tserkvi/).
// The fonts are those of the Metallov translation; build, in this directory:
//   typst compile --font-path ../metallov_translation/fonts znamenny_en.typ   (makes znamenny_en.pdf)

#import "common.typ": *
#show: edition
#set document(title: "On the Church Singing of the Orthodox Graeco-Russian Church: Great and Lesser Znamenny Chant (I. Voznesensky, 1890) — English translation",
  author: "I. Voznesensky (translation)")
#include "front.typ"
#counter(page).update(1)
#include "s01.typ"
#include "s02.typ"
#include "s03.typ"
#include "s04.typ"
#include "s05.typ"
#include "s06.typ"
#include "s07.typ"
#include "s08.typ"
#include "s09.typ"
#include "s10.typ"
#include "s11.typ"
#include "s12.typ"
#include "s13.typ"
#include "s14.typ"
