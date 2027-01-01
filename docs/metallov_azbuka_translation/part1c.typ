#import "tables.typ": *

// § 13 — original pp. 32–42, each page of the table on a page of its own
#pagebreak(weak: true)
#sect("13", orig: 32, above: 0pt, note: n[In the _Krug_ the region in which the znamena set out here are used is considerably wider: so, for example, the simple strela is met with in the bright region, the zapyataya, the simple statya, the palka and others are met with in the simple region, at which they are usually underlined below, thus: #zz("43.11", "") #zz("43.12", ""), #zz("43.13", ""), #zz("43.14", ""), and so on.])[Systematic table of the usual use of the znamena in singing.]

#{
  let (x0, y0) = (215, 336)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1346, {
    txt(622, 357, size: 13pt, align: center, text(font: modern)[I.])
    head(622, 404)[A. Znamena of one degree of the voice, equal to a whole note, or a bar.]
    col(456, (417, agr.at(0)), (598, agr.at(1)), (773, agr.at(2)), (945, agr.at(3)))
    staff(328, 1025, 490.5, clef: 336, bars: (505, 684.5, 859), "385:G1 432:A1 486:B1 553:c1 600:d1 658:e1 712:f1 755:g1 811:a1 889:_b1 936:cc1 983:dd1")
    lab(213, 569)[1.~Kryuk with][an ottyazhka]
    row("43.0", "- kgn - k-n ts n s m p v mt pt vt g@520,564")
    lab(213, 628)[2.~Statya with a][zapyataya . .]
    row("43.1", "kg - k-n ts n s m p v g@523,627"); dash(634, 866, 925, 981)
    lab(213, 687)[3.~Statya with a][kryzh . . .]
    row("43.2", "kg - k-n ts n s g@523,686"); dash(694, 696, 747, 800, 866, 925, 981)
    lab(213, 736)[4.~Statya with a][kryzh and a][zapyataya . .]
    row("43.3", "kg n ts"); dash(752, 532, 590, 647, 696, 747, 800, 866, 925, 981)
    lab(213, 804)[5.~Zapyataya][with a kryzh]
    row("43.4", "n s g@526,803"); dash(811, 368, 422, 476, 696, 747, 800, 866, 925, 981)
    lab(213, 863)[6.~Simple][strela . . .]
    row("43.5", "n g@524,863 s@640,858"); dash(870, 368, 422, 476, 699, 747, 800, 866, 925, 981)

    head(622, 945)[B. Znamena of one degree of the voice, equal to a half note, or half a bar.]
    col(987, (426, agr.at(0)), (603, agr.at(1)), (776, agr.at(2)), (945, agr.at(3)))
    staff(328, 1027, 1021, clef: 338, bars: (512, 690, 857), g: 10.1, "383:G2 430:A2 472:B2 551:c2 598:d2 646:e2 719:f2 763:g2 809:a2 905:_b2 951:cc2 995:dd2")
    lab(213, 1109)[1.~Kryuk . . .]
    row("43.6", "- kgn - - k-n ts n s m p v mt pt vt g@525,1095")
    lab(213, 1168)[2.~Stopitsa . .]
    row("43.7", "n s m p v g@528,1153"); dash(1166, 368, 418, 461, 891, 941, 990)
    lab(213, 1227)[3.~Paraklit . .]
    row("43.8", "n s m p v g@528,1209"); dash(1225, 368, 418, 461, 891, 941, 990)
    lab(213, 1285)[4.~Zapyataya .]
    row("43.9", "- - - k-n ts n s kgn@362,1268 g@527,1268"); dash(1283, 708, 757, 805, 891, 941, 990)
    lab(213, 1344)[5.~Palka . . .]
    row("43.10", "n s m p v g@528,1329"); dash(1341, 368, 418, 461, 891, 941, 990)
  })
}
