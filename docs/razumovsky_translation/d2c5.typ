#import "common.typ": *

#chapter("V", sub: [The technical construction of the chant.])[Znamenny chant.]
#pg(121)Znamenny chant, as it is called in Russian historical records, in the written and printed notated books and in the oral tradition of the Russian people everywhere, received its name from the _znamena_ (#ru[знамена], "signs"), or notes. A note or sign is in Greek #sym.Sigma;ῆμα. The capital initial letter of this word belonged to the family of the other notes of Znamenny chant, and by its use held the first place among them. The foremost importance of the letter _sigma_ in the family of the first staffless notes in Russia led people to call the other notes too that belong to the same family by the word _sima_, or _znamena_. Hence the singing itself by such _simy_, or signs, was called in Russia singing by _znamena_, or simply _znamenny_. Thus _znamenny singing_ (#ru[_знаменное пѣніе_]) means in general _singing from notes_, in contrast to ordinary singing without notes, by habit or by ear. Today, too, the word #ru[_пѣвчій_] ("chorister") does not mean everyone who has a voice and sings, but only one who belongs to a choir and sings together with others from notes.

The same Znamenny singing is also called _stolp singing_ (#ru[_пѣніе столповое_]). This new name of Znamenny chant is equivalent to the name of _znamenny_ singing, that is, singing set to musical signs; for in the Slavonic language every _sign_ is called a _stolp_ (#ru[_столпъ_], "pillar"). Stolp singing also means above all the singing of the Church, that is, singing in the eight tones; for in the church Typikon, as we have already seen, the whole order of the church tones is arranged, for liturgical use, #pg(122)in eight-tone _stolpy_, which follow one another repeatedly in the circle of the church year.

The names _znamenny_ and _stolp_ singing together make up the general, generic name of all _notated church singing_. It would be more natural to call Znamenny chant the _Graeco-Slavonic_ chant: this name would distinguish it completely from the other chants known to the Orthodox Graeco-Russian Church, and would match the names accepted for them, which are likewise local and national, such as Greek chant, Bulgarian chant and so on.

Znamenny chant, as a chant of the Church, is subject to the general fundamental law of the liturgical singing of the Christian Church, the law of the eight tones. Each of the eight tones of Znamenny chant has its own particular technical construction.

The _first tone_ of Znamenny chant moves chiefly in the range _re, mi, fa, sol_. Melodies of the first tone that fall to low _la_ and end on low _sol_ are the only exception to the main rule. The dominant sound in the first tone is _mi_, and the final one _re_.

#mhead[Znamenny chant, tone 1, ode 1, Irmos.]
#for k in range(1, 6) { mus("s122-" + str(k), (2568, 2568, 2566, 2566, 2570).at(k - 1), gap: 5pt) }
#mend

#mcap(at-start: 123)[or, set for four voices:]
#mus("s123-1", 2543, gap: 6pt)
#mus("s123-2", 2544, gap: 13pt)
#mus("s123-3", 2547, gap: 13pt)
#mus("s124-1", 2558, gap: 13pt, at-start: 124)
#mus("s124-2", 2588, gap: 13pt)
#mus("s124-3", 2566, gap: 13pt)
