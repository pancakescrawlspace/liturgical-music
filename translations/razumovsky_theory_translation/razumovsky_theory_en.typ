// Archpriest D. V. Razumovsky, The Liturgical Singing of the Orthodox Graeco-Russian Church.
// I. Theory and Practice of Church Singing (Moscow 1886): English translation
// build, in this directory: typst compile --font-path .. razumovsky_theory_en.typ
#import "common.typ": *
#set document(title: "The Liturgical Singing of the Orthodox Graeco-Russian Church. I. Theory and Practice of Church Singing", author: "D. V. Razumovsky")
#show: edition
#include "front.typ"
#counter(page).update(1)
#include "theory1.typ"
#include "theory2.typ"
#include "practice1.typ"
#include "practice2.typ"
#include "practice3.typ"
#include "practice4.typ"
#include "app1.typ"
#include "app2.typ"
#include "app3.typ"
