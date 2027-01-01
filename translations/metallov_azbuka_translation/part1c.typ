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

// p. 33
#pagebreak(weak: true)
#{
  let (x0, y0) = (113, 172)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1385, {
    at(113, 184, pg(33))
    head(522, 194, size: 8.4pt)[C. Znamena of one degree of the voice, equal to a quarter note, or a quarter-bar.]
    col(233, (326, agr.at(0)), (504, agr.at(1)), (675, agr.at(2)), (846, agr.at(3)))
    staff(229, 929, 263.9, clef: 238, bars: (416, 589, 762,), g: 9.9, "285:G4 331:A4 377:B4 455:c4 499:d4 543:e4 619:f4 666:g4 711:a4 790:_b4 837:cc4 885:dd4")
    lab(113, 340)[1.~Kryuk with][an otseka . .]
    row("44.0", "kgn@258,334 k-n@305,334 ts@354,338 g@425,335 n@476,337 s@523,338 m@591,337 p@646,338 v@690,338 mt@766,338 pt@823,335 vt@870,336")
    lab(113, 409)[2.~Stopitsa with][an otseka . .]
    row("44.1", "g@425,405 n@474,407 s@522,408 m@588,407 p@643,407 v@688,408")
    dash(416, 265, 314, 362, 776, 831, 880)
    lab(113, 468)[3.~Paraklit][with an][otseka . . . .]
    row("44.2", "g@428,474 n@474,475 s@524,476 m@590,475 p@643,475 v@694,475")
    dash(485, 266, 315, 362, 776, 830, 880)
    lab(113, 546)[4.~Palka with][an otseka . .]
    row("44.3", "g@424,542 n@474,542 s@530,544 m@591,542 p@645,543 v@697,543")
    dash(553, 266, 314, 362, 776, 828, 880)
    at(477, 608, line(length: 84 * px, stroke: .4pt))
    txt(522, 667, size: 13pt, align: center, text(font: modern)[II.])
    head(522, 707, size: 8.8pt)[A. Znamena of two degrees downwards, equal to a dotted half-bar and a quarter.]
    col(747, (415, agr.at(1)), (765, agr.at(2)))
    staff(229, 931, 768.4, clef: 238, bars: (595,), g: 9.8, "267:c2. 315:B4 354:d2. 405:c4 443:e2. 490:d4 687:f2. 731:e4 775:g2. 819:f4 858:a2. 914:g4")
    lab(113, 846)[1.~Closed small][statya#n[Sometimes the closed middle statya also is met with having the same napev, but in such a case without the tikhaya mark.] . . . .]
    row("44.4", "g@284,856 n@374,858 s@462,859")
    lab(532, 836)[Closed middle][statya with a][sorochya][nozhka . . .]
    row("44.5", "m@681,859 p@768,859 v@858,859")
    lab(113, 924)[2.~Dark statya][with an][oblachko . .]
    row("44.6", "g@275,937 n@365,939 s@450,940")
    lab(532, 924)[Bright statya][with an][oblachko . . .]
    row("44.7", "m@682,939 p@771,939 v@863,939")
    lab(113, 1002)[3.~Simple strela][with an][oblachko . .]
    row("44.8", "g@276,1015 n@365,1016 s@450,1017")
    dash(1007, 697, 779, 875)
    head(522, 1083)[B. Znamena equal to two half-bars.]
    col(1123, (326, agr.at(0)), (503, agr.at(1)), (679, agr.at(2)), (847, agr.at(3)))
    staff(230, 931, 1154.1, clef: 239, bars: (410, 586, 758,), g: 9.8, "276:A2 313:G2 351:B2 380:A2 420:c2 439:B2 485:d2 504:c2 549:e2 568:d2 597:f2 618:e2 666:g2 685:f2 722:a2 740:g2 778:_b2 806:a2")
    lab(113, 1232)[1.~Kryuk with a][podchashie . .]
    row("44.9", "k-n@270,1228 ts@340,1230 g@403,1227 n@467,1228 s@528,1229 m@578,1228 p@646,1228 v@701,1228 mt@760,1225")
    lab(113, 1291)[2.~Paraklit][with a][podchashie . .]
    row("44.10", "g@406,1296 n@470,1296 s@530,1297 m@576,1296 p@648,1296 v@701,1296")
    dash(1306, 278, 351, 769)
    lab(113, 1360)[3.~Simple][statya with a][podvertka . .]
    row("44.11", "g@413,1371 n@471,1371 s@537,1372")
    dash(1374, 280, 353, 594, 663, 715, 774)
  })
}

// p. 34
#pagebreak(weak: true)
#{
  let (x0, y0) = (211, 186)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1448, {
    at(211, 198, pg(34))
    head(622, 202)[C. Znamena equal to two quarters.]
    staff(419, 1026, 228.6, clef: 429, bars: (597, 770, 941,), g: 9.9, "475:A4 501:G4 538:B4 567:A4 606:c4 626:B4 672:d4 691:c4 734:e4 752:d4 781:f4 801:e4 847:g4 866:f4 895:a4 925:g4 962:_b4 989:a4")
    lab(211, 312)[1.~Kryuk with a podvertka]
    row("45.0", "k-n@464,300 ts@529,302 g@595,300 n@659,300 s@722,302 m@769,301 p@836,301 v@891,301 mt@949,301")
    lab(211, 361)[2.~Podchashie . . . . . . .]
    row("45.1", "")
    lab(211, 410)[3.~Stopitsa with an ochko]
    row("45.2", "g@593,398 n@657,399 s@720,400 m@768,400 p@833,400 v@887,400")
    dash(407, 474, 536, 958)
    lab(211, 459)[4.~Palka with a podvertka]
    row("45.3", "g@595,450 n@661,450 s@721,452 m@770,451 p@832,451 v@892,451")
    dash(457, 476, 532, 956)
    lab(211, 499)[5.~Slozhitya. Znamya][without a priznak . . . .]
    row("45.4", "n@656,502 s@716,503 m@762,503")
    dash(505, 475, 530, 596, 834, 899, 958)
    lab(211, 558)[6.~Chashka. Without a priznak]
    row("45.5", "n@656,552 s@716,552 m@763,552")
    dash(554, 475, 530, 596, 840, 900, 958)
    head(622, 618)[D. Znamena equal to a bar with a dot and a half-bar.]
    staff(446, 1023, 644.6, g: 10.0, "565:c1 584:c2 604:B2 712:d1 729:d2 748:c2 857:e1 877:e2 897:d2")
    txt(211, 705)[Closed middle statya]
    txt(230, 725)[with the tikhaya mark . .]
    row("45.6", "line@564,721.3,584 s@572,702 line@711,721.8,730 n@716,703 line@861,722.2,880 g@867,703")
    at(576, 770, line(length: 84 * px, stroke: .4pt))
    txt(622, 823, size: 13pt, align: center, text(font: modern)[III.])
    head(622, 862)[A. Znamena of two degrees of the voice upwards, equal to two half-bars.]
    col(898, (561, agr.at(1)), (768, agr.at(2)), (942, agr.at(3)))
    staff(444, 1022, 924.3, clef: 463, bars: (668, 863,), g: 9.9, "489:B2 517:c2 544:c2 574:d2 602:d2 632:e2 679:e2 715:f2 742:f2 769:g2 798:g2 826:a2 893:a2 922:_b2")
    lab(211, 1003)[1.~Dark strela . . . . . .]
    row("45.7", "line@465,1005.9,484 g@468,986 line@529,1005.9,548 n@534,987 line@592,1006.1,613 s@616,988")
    dash(999, 687, 741, 799, 897)
    lab(211, 1052)[2.~Slow skameitsa . . . .]
    row("45.8", "n@525,1038 s@586,1039 m@671,1039 p@733,1039 v@785,1039 mt@883,1040")
    dash(1047, 470)
    lab(211, 1091)[3.~Slow golubchik. Znamya][without a priznak . . . .]
    row("45.9", "sl@471,1094,490,1100 sl@536,1094,556,1100 sl@600,1093,619,1100 sl@686,1093,704,1100 sl@743,1093,761,1100 sl@799,1093,818,1100 sl@895,1093,914,1100")
    row("45.14", "")
    txt(938, 1108)[#text(size: 10pt)[or]]
    lab(211, 1140)[4.~Slow perevodka. Znamya][without a priznak . . . .]
    row("45.10", "line@465,1147.1,483 line@527,1147.3,547 line@589,1147.8,610 line@677,1148.2,696 line@733,1148.4,752 line@787,1148.8,807 line@888,1149.6,908")
    head(622, 1216)[B. Znamena equal to two quarters.]
    col(1253, (551, agr.at(1)), (757, agr.at(2)), (935, agr.at(3)))
    staff(442, 1021, 1278.6, clef: 461, bars: (660, 850,), g: 9.9, "488:B4 507:c4 545:c4 564:d4 604:d4 624:e4 689:e4 707:f4 743:f4 763:g4 801:g4 821:a4 898:a4 935:_b4")
    lab(211, 1353)[1.~Skameitsa#n[In the _Krug_ the dark skameitsa is marked with one dot below.] . . . . . . .]
    row("45.11", "g@494,1342 n@547,1344 s@611,1345 m@686,1344 p@745,1345 v@804,1345 mt@912,1346")
    lab(211, 1392)[2.~Quick golubchik. Znamya][without a priznak . . . .]
    row("45.12", "")
    lab(211, 1441)[3.~Perevodka. Znamya][without a priznak . . . .]
    row("45.13", "")
  })
}

// p. 35
#pagebreak(weak: true)
#{
  let (x0, y0) = (112, 192)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1362, {
    at(112, 204, pg(35))
    head(520, 196)[C. Znamena equal to a quarter and a half-bar with a dot.]
    col(236, (553, agr.at(1)))
    staff(341, 752, 256.7, clef: 351, g: 9.9, "380:B4 409:c2. 516:c4 545:d2. 654:d4 683:e2.")
    lab(112, 333)[1.~Strela kryzhevaya with][the borzaya mark#n[In the _Krug_ the marks _borzaya, udarka, kachka, lomka_, the _cinnabar tikhaya_ and _zevok_ are not used at all\; the cinnabar tikhaya mark is replaced by a _black_ one, all of which has no antiquity behind it, and is nothing more than an innovation.] . .]
    row("46.0", "b@361,346 p@381,326 b@504,347 n@525,328 b@637,348 s@657,330")
    head(520, 416)[D. Znamena equal to a half-bar with a dot and a quarter.]
    col(456, (555, agr.at(2)))
    staff(343, 752, 477.0, clef: 353, g: 9.9, "384:f2. 413:g4 519:g2. 546:a4 656:a2. 682:_b4")
    lab(112, 545)[1.~Bright statya with a][sorochya nozhka and][a zevok . . . . . . .]
    row("46.1", "m@373,564 z@434,567 p@519,565 z@569,567 v@646,565 z@701,567")
    lab(112, 613)[2.~Simple strela with a][sorochya nozhka and][a zevok . . . . . . .]
    row("46.2", "z@457,629 z@592,628 z@724,628")
    at(481, 691, line(length: 84 * px, stroke: .4pt))
    txt(522, 754, size: 13pt, align: center, text(font: modern)[IV.])
    head(522, 794)[Vospyatoglasnye znamena of three degrees of the voice.]
    col(835, (460, agr.at(1)), (818, agr.at(1)))
    staff(347, 571, 855.1, clef: 357, g: 9.8, "378:c4 398:d4 419:c4 448:d4 467:e4 486:d4 514:e4 533:f4 553:e4")
    staff(708, 927, 855.3, clef: 717, g: 9.9, "736:c2 754:d2 774:c4 801:d2 821:e2 840:d4 870:e2 890:f2 910:e4")
    lab(112, 933)[1.~Skameitsa with an][oblachko . . . . . . .]
    row("46.3", "n@386,933 s@460,933 m@525,933")
    lab(572, 933)[Slow skameitsa][with an oblachko]
    row("46.4", "n@730,932 s@794,934 m@865,932")
    col(1010, (505, agr.at(1)), (789, agr.at(2)))
    staff(346, 927, 1030.9, clef: 356, bars: (648,), g: 9.8, "376:c2 396:d4 417:c4 471:d2 490:e4 508:d4 560:e2 580:f4 600:e4 679:f2 699:g4 717:f4 768:g2 787:a4 807:g4 861:a2 888:_b4 910:a4")
    lab(112, 1099)[1.~Simple strela and]
    lab(112, 1119)[2.~Strela kryzhevaya with][a drawn-out][oblachko . . . . . . .]
    row("46.5", "g@367,1127 n@461,1128 s@550,1129 m@666,1127 p@760,1126 v@860,1126")
    lab(112, 1187)[3.~Strela mrachnotikhaya][with a drawn-out][oblachko . . . . . . .]
    row("46.6", "m@543,1205 line@552,1209.4,567")
    dash(1202, 375, 466, 675, 770, 872)
    staff(345, 668, 1255.1, g: 9.8, "450:f4 503:g2 554:f4")
    lab(112, 1323)[4.~Strela kryzhevaya with][a podvertka and the][borzaya mark . . . . .]
    row("46.7", "b@470,1343 p@490,1324")
  })
}

// p. 36
#pagebreak(weak: true)
#{
  let (x0, y0) = (215, 160)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1470, {
    at(215, 172, pg(36))
    txt(619, 194, size: 13pt, align: center, text(font: modern)[V.])
    head(619, 235)[A. Znamena of three degrees of the voice upwards: strely, equal to two]
    head(619, 267)[quarters and a half-bar.]
    col(319, (522, [Dark agr.]), (719, agr.at(2)), (931, [Thrice-bright agreement.]))
    staff(447, 1022, 349.5, clef: 457, bars: (584, 839,), g: 10.0, "481:c4 503:d4 527:e2 600:d4 626:e4 650:f2 679:e4 702:f4 725:g2 752:f4 777:g4 801:a2 861:g4 886:a4 910:_b2 948:a4 971:_b4 995:cc2")
    lab(215, 430)[1.~Bright strela and][thrice-bright . . . . .]
    row("47.0", "b@477,438 s@494,419 b@596,438 m@613,419 b@679,439 p@695,419 b@938,440 pt@960,420")
    dash(435, 752, 864)
    lab(215, 489)[2.~Strela gromosvetlaya][and gromotresvetlaya]
    row("47.1", "b@593,505 m@613,486 b@672,505 p@690,486 b@744,506 v@761,486 b@850,507 mt@874,484")
    dash(494, 487, 953)
    lab(215, 538)[3.~Strela gromomrachnaya.][Znamya without a][priznak . . . . . . . .]
    row("47.2", "b@593,563 m@609,544")
    dash(553, 487, 683, 753, 864, 953)
    lab(215, 616)[4.~Strela povodnaya . .]
    row("47.3", "b@473,614 s@492,596 b@593,614 m@610,595 b@680,615 p@695,595")
    dash(612, 755, 864, 953)
    head(619, 693, size: 8.1pt)[B. Strely of three degrees of the voice, represented by notes of different duration.]
    col(742, (620, agr.at(2)), (910, [Thrice-bright agreement.]))
    staff(449, 1023, 772.8, clef: 458, bars: (790,), g: 9.9, "482:d2 505:e4 529:f2 592:e2 616:f4 641:g2 697:f2 721:g4 744:a2 872:g2 915:a4 957:_b2")
    lab(215, 843)[1.~Strela gromosvetlaya][with a kryzh and the][cinnabar tikhaya mark]
    row("47.4", "line@471,869.0,483 m@488,850 line@581,869.5,602 p@601,850 line@690,869.5,708 v@706,850 line@886,870.8,905 mt@899,849")
    col(929, (636, agr.at(2)))
    staff(449, 821, 949.7, clef: 458, g: 9.8, "486:d4 515:e1 543:f4 602:e4 633:f1 661:g4 716:f4 745:g1 773:a4")
    lab(215, 1025)[2.~Strela kryzhevaya with][a sorochya nozhka and][a zevok . . . . . . . .]
    row("47.5", "b@478,1044 s@497,1026 z@536,1056 b@592,1044 m@610,1024 z@651,1056 b@712,1044 p@729,1024 z@768,1057")
    col(1111, (638, agr.at(1)))
    staff(450, 821, 1131.3, clef: 459, g: 9.9, "487:B2 515:c2. 544:d4 603:c2 632:d2. 661:e4 717:d2 744:e2. 773:f4")
    lab(215, 1201)[3.~Dark strela with a][sorochya nozhka and][a zevok . . . . . . . .]
    row("47.6", "line@488,1219.2,503 g@502,1199 z@540,1222 line@604,1218.8,624 n@619,1200 z@658,1222 line@714,1220.2,733 s@733,1202 z@771,1222")
    col(1283, (551, agr.at(2)), (948, agr.at(2)))
    staff(432, 665, 1303.3, clef: 441, g: 9.9, "465:c2 483:d2 502:e2 535:d2 555:e2 574:f2 608:e2 628:f2 647:g2")
    staff(883, 1024, 1302.9, clef: 893, g: 9.9, "931:f4 955:e4 978:f2")
    lab(215, 1382)[4.~Strela svetlotikhaya][with the tikhaya mark]
    row("47.7", "line@459,1393.0,479 s@473,1375 line@530,1393.0,549 m@539,1374 line@603,1393.0,620 p@616,1374")
    lab(672, 1382)[6.~Strela gromnaya.][Without a priznak . . .]
    row("47.8", "ka@922,1397 m@940,1378")
    lab(215, 1451)[5.~Strela gromosvetlaya][slow, with the][tikhaya mark . . . . .]
    row("47.9", "line@532,1478.3,554 m@543,1454 line@601,1471.3,623 p@615,1452")
    dash(1468, 466)
  })
}

// p. 37
#pagebreak(weak: true)
#{
  let (x0, y0) = (118, 166)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1436, {
    at(118, 178, pg(37))
    col(186, (438, agr.at(2)), (847, agr.at(2)))
    staff(349, 524, 205.8, clef: 359, g: 9.9, "399:d2 440:e4 478:f2.")
    staff(759, 933, 208.7, clef: 768, g: 9.9, "806:e2 845:f4 885:g4")
    lab(118, 282)[7.~Strela gromomrachnaya][with a kryzh and a][sorochya nozhka#n[_Note._ For the performance of the same strela with a zevok see further on.] . . .]
    row("48.0", "line@404,302.5,423 m@419,283")
    lab(541, 305)[8.~Strela svetlotikhaya]
    row("48.1", "p@817,298")
    lab(541, 373)[9.~Strela povodnaya][with the tikhaya mark]
    row("48.2", "line@814,387.8,833 p@816,370")
    col(420, (439, agr.at(2)))
    staff(348, 522, 441.2, clef: 358, g: 9.9, "398:e2 438:f2 477:g1")
    lab(118, 508)[10.~Strela gromosvetlaya][with the tikhaya][mark . . . . . . . . .]
    row("48.3", "line@415,540.4,433 p@425,521")
    at(482, 557, line(length: 84 * px, stroke: .4pt))
    txt(525, 619, size: 13pt, align: center, text(font: modern)[VI.])
    head(525, 660, size: 8.7pt)[Strely of four degrees of the voice (upwards) and turning back in four degrees,]
    head(525, 695)[represented by notes of different duration.]
    col(740, (430, agr.at(1)), (617, agr.at(2)))
    staff(350, 842, 761.3, clef: 359, bars: (510,), g: 9.9, "385:c4 410:d4 435:e4 459:f4 530:d4 554:e4 577:f4 603:g4 643:e4 668:f4 693:g4 716:a4 754:f4 777:g4 801:a4 826:_b4")
    lab(118, 832)[1.~Bright strela with a][sorochya nozhka . . . .]
    row("48.4", "b@390,844 s@410,824 b@529,845 m@548,825 b@644,845 p@660,826")
    dash(842, 768)
    lab(118, 881)[2.~Strela gromosvetlaya][with a sorochya nozhka][and a zevok . . . . . .]
    row("48.5", "b@535,912 m@553,893 z@595,914 b@646,912 p@666,893 z@708,914 b@765,913 v@784,894 z@823,921")
    dash(895, 400)
    col(951, (441, agr.at(1)), (688, agr.at(2)))
    staff(352, 842, 971.6, clef: 360, bars: (525,), g: 9.8, "386:c4 411:d4 436:e2. 460:f4 573:d4 599:e4 623:f2. 649:g4 689:e4 712:f4 736:g2. 759:a4")
    lab(118, 1047)[3.~Strela povodnaya with][a sorochya nozhka . . .]
    row("48.6", "b@390,1058 s@408,1039 b@570,1058 m@589,1038 b@690,1060 p@722,1040")
    lab(118, 1097)[4.~Strela gromomrachnaya][with a sorochya nozhka][and a zevok. Znamya][without a priznak . . .]
    row("48.7", "b@567,1137 m@591,1118 z@633,1138")
    dash(1124, 402, 702)
    col(1186, (577, agr.at(2)))
    staff(352, 842, 1206.4, clef: 362, g: 9.7, "387:d2 412:e4 437:f2. 466:g4 531:e2 555:f4 580:g2. 609:a4 679:f2 703:g4 726:a2. 754:_b4")
    lab(118, 1273)[5.~Strela gromosvetlaya][with a kryzh, a][sorochya nozhka and][a zevok . . . . . . . .]
    row("48.8", "line@389,1304.4,411 m@407,1285 z@455,1316 line@501,1304.7,520 p@517,1285 z@562,1316 line@614,1304.9,635 v@629,1286 z@680,1316")
    lab(118, 1360)[6.~Strela gromomrachnaya][with a kryzh, a][sorochya nozhka and][a zevok. Znamya][without a priznak . . .]
    row("48.9", "line@391,1401.0,410 m@406,1383 z@453,1414")
    dash(1398, 510, 624)
  })
}

// p. 38
#pagebreak(weak: true)
#{
  let (x0, y0) = (221, 188)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1395, {
    at(221, 200, pg(38))
    col(186, (533, agr.at(1)), (715, agr.at(2)))
    staff(454, 948, 211.1, clef: 463, bars: (613,), g: 9.9, "487:c4 510:d4 534:e2 558:d2 634:d4 659:e4 683:f2 707:e2 744:e4 768:f4 792:g2 817:f2 857:f4 882:g4 907:a2 931:g2")
    lab(231, 279)[7.~Bright strela with a][podchashie . . . . . . .]
    row("49.0", "b@494,289 s@514,270 b@637,289 m@654,269 b@751,290 p@771,270")
    dash(286, 880)
    lab(231, 328)[8.~Strela gromosvetlaya][with a podchashie . . .]
    row("49.1", "b@635,348 m@657,328 b@749,349 p@773,329 b@866,349 v@886,329")
    dash(336, 506)
    col(398, (531, agr.at(2)), (891, agr.at(3)))
    staff(454, 948, 422.9, clef: 464, g: 9.9, "487:d2 511:e4 535:f2 559:e2 614:e2 639:f4 664:g2 687:f2 724:f2 748:g4 772:a2 797:g2 836:g2 862:a4 886:_b2 911:a2")
    lab(231, 480)[9.~Strela gromosvetlaya][with a kryzh and a][podchashie . . . . . . .]
    row("49.2", "line@494,502.1,512 m@504,483 line@621,502.5,639 p@638,483 line@732,503.2,750 v@744,484 line@841,503.7,862 mt@855,481")
    col(540, (976, [Thrice-bright]))
    col(560, (522, [Dark agr.]), (708, agr.at(2)), (976, [agreement.]))
    staff(453, 1034, 585.4, clef: 463, bars: (586,), g: 10.0, "486:c4 510:d4 534:e2. 558:d4 608:d4 634:e4 657:f2. 683:e4 720:e4 743:f4 767:g2. 793:f4 833:f4 859:g4 883:a2. 909:g4 947:g4 970:a4 992:_b2. 1017:a4")
    lab(221, 653)[10.~Strela povodnaya with][an oblachko . . . . . .]
    row("49.3", "b@489,663 s@508,644 b@614,664 m@631,644 b@725,664 p@757,644")
    dash(661, 855, 961)
    lab(221, 692)[11.~Strela gromomrachnaya][with an oblachko.][Without a priznak . . .]
    row("49.4", "b@619,723 m@639,703")
    dash(710, 501, 742, 855, 961)
    lab(221, 751)[12.~Strela gromosvetlaya][with an oblachko . . .]
    row("49.5", "b@616,773 m@637,753 b@729,773 p@752,753 b@838,773 v@864,753 b@953,774 mt@974,751")
    dash(759, 501)
    col(821, (638, [Bright]), (880, [Thrice-bright]))
    col(840, (638, [agreement.]), (880, [agreement.]))
    staff(453, 947, 865.9, clef: 462, bars: (819,), g: 9.9, "486:d2 509:e4 533:f2. 559:e4 598:e2 623:f4 648:g2. 672:f4 710:f2 733:g4 756:a2. 781:g4 841:g2 866:a4 889:_b2. 915:a4")
    lab(221, 923)[13.~Strela gromosvetlaya][with a kryzh and an][oblachko . . . . . . . .]
    row("49.6", "line@490,954.8,508 m@498,930 line@598,954.8,617 p@613,930 line@710,954.8,728 v@725,930 line@848,955.2,866 mt@855,928")
    lab(221, 982)[14.~Strela gromomrachnaya][with a kryzh and an][oblachko. Znamya][without a priznak . . .]
    row("49.7", "line@490,1013.4,509 m@502,994")
    dash(1010, 612, 725, 859)
    col(1079, (523, [Dark]), (754, [Bright]), (975, [Thrice-bright]))
    col(1098, (523, [agreement.]), (754, [agreement.]), (975, [agreement.]))
    staff(452, 1033, 1123.8, clef: 462, bars: (596, 923,), g: 9.9, "486:c4 509:d4 534:e4 557:d4 608:d4 633:e4 657:f4 681:e4 714:e4 737:f4 761:g4 785:f4 819:f4 845:g4 870:a4 896:g4 943:g4 967:a4 990:_b4 1014:a4")
    lab(221, 1191)[15.~Strela povodnaya with][a podvertka . . . . . .]
    row("49.8", "b@489,1203 s@508,1184 b@614,1203 m@632,1184 b@720,1204 p@740,1184")
    dash(1199, 851, 967)
    lab(221, 1240)[16.~Bright strela with a][podvertka . . . . . . . .]
    row("49.9", "b@487,1250 s@503,1231 b@614,1250 m@634,1230 b@718,1250 p@736,1231")
    dash(1248, 850, 967)
    lab(221, 1279)[17.~Strela gromomrachnaya][with a podvertka.][Without a priznak . . .]
    row("49.10", "b@619,1309 m@639,1289")
    dash(1297, 500, 735, 851, 967)
    lab(221, 1338)[18.~Strela gromosvetlaya][with a podvertka . . . .]
    row("49.11", "b@614,1358 m@637,1338 b@720,1358 p@744,1338 b@837,1358 v@857,1338 b@952,1358 mt@976,1336")
    dash(1346, 497)
    lab(221, 1397)[19.~Strela poezdnaya#n[The strela poezdnaya is used in the _Krug_ and other books both with three dots and with two, according to the agreement.] . . .]
    row("49.12", "b@487,1399 s@508,1380 b@618,1399 m@637,1380 b@724,1399 p@738,1380")
    dash(1395, 848, 966)
  })
}

// p. 39
#pagebreak(weak: true)
#{
  let (x0, y0) = (106, 162)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1390, {
    at(106, 174, pg(39))
    col(180, (425, agr.at(2)), (838, agr.at(2)))
    staff(338, 509, 196.5, clef: 348, g: 9.9, "373:f4 404:e4 434:f2 463:e2")
    staff(754, 923, 194.6, clef: 764, g: 9.9, "788:f4 817:e4 846:f4 876:e4")
    lab(106, 259)[20.~Strela gromnaya with][a podchashie. Znamya][without a priznak . . .]
    row("50.0", "ka@384,288 m@403,268")
    lab(529, 259)[21.~Strela gromnaya][with a podvertka.][Without a priznak . . .]
    row("50.1", "ka@796,286 m@814,267")
    col(318, (428, agr.at(2)), (837, agr.at(1)))
    staff(339, 511, 334.1, clef: 349, g: 10.0, "374:f4 405:e4 435:f2. 465:g4")
    staff(755, 924, 332.8, clef: 764, g: 9.8, "788:d2. 818:e4 846:f2. 877:e4")
    lab(106, 416)[22.~Strela gromnaya with a][sorochya nozhka and][a zevok. Znamya][without a priznak . . .]
    row("50.2", "ka@377,457 m@399,438 z@444,460")
    lab(529, 407)[23.~Strela gromomrachnaya][with a kryzh and][a drawn-out oblachko.][Znamya without a][priznak . . . . . . . . .]
    row("50.3", "ka@788,452 line@794,457.2,812 m@808,436")
    at(475, 526, line(length: 84 * px, stroke: .4pt))
    txt(519, 580, size: 13pt, align: center, text(font: modern)[VII.])
    head(519, 620)[Znamena of many degrees of the voice and of different chant.]
    col(661, (481, agr.at(1)))
    staff(343, 787, 677.0, clef: 353, g: 9.8, "383:c4 413:B4 444:c2 533:d4 562:c4 591:d2 685:e4 713:d4 741:e2")
    lab(118, 745)[1.~Dva v chelnu with a][kachka . . . . . . . . .]
    row("50.4", "ka@391,760 g@392,740 n@541,742 ka@541,762 ka@691,762 s@691,742")
    staff(342, 786, 789.5, clef: 352, g: 9.8, "378:c4 403:B4 428:c2 452:B2 523:d4 546:c4 570:d2 595:c2 670:e4 694:d4 718:e2 741:d2")
    lab(118, 858)[2.~Dva v chelnu with a][podchashie . . . . . . .]
    row("50.5", "ka@394,873 g@395,852 n@537,854 ka@537,874 ka@686,874 s@687,855")
    col(911, (480, agr.at(2)))
    staff(343, 787, 931.3, clef: 353, g: 9.9, "383:f4 414:e4 445:f1 534:g4 562:f4 592:g1 686:a4 714:g4 742:a1")
    lab(118, 1000)[3.~Dva v chelnu with a][kachka and a][zaderzhka . . . . . . .]
    row("50.6", "v@388,995 ka@391,1015 p@534,995 ka@535,1015 m@678,996 ka@682,1015")
    staff(344, 789, 1043.8, clef: 354, g: 9.8, "380:c4 405:B4 430:c4 454:B4 524:d4 549:c4 572:d4 598:c4 672:e4 696:d4 720:e4 743:d4")
    lab(118, 1113)[4.~Dva v chelnu with a][podvertka . . . . . . .]
    row("50.7", "ka@392,1127 g@393,1107 ka@544,1127 n@544,1107 ka@686,1127 s@688,1108")
    staff(342, 526, 1156.3, clef: 352, g: 9.9, "381:[a 403:g] 432:f4 461:g2")
    staff(745, 925, 1154.0, clef: 755, g: 9.8, "783:[a 801:g] 831:f4 861:g4 890:f4")
    lab(118, 1225)[5.~Strela tryasoglasnaya.#n[It is used in the _Krug_ also an agreement lower, with the mark _slovo_, tone 8, fol.~283 verso, tone 4, fol.~53.]][Znamya without a][priznak . . . . . . . . .]
    row("50.8", "u@390,1254 v@403,1233")
    lab(543, 1223)[6.~Strela tryasoglasnaya][with a podvertka.][Without a priznak . . .]
    row("50.9", "u@804,1254 v@818,1234")
    staff(343, 527, 1297.6, clef: 353, g: 9.9, "370:[a 391:g] 408:f4 426:g2 444:c4 460:d4 477:e4 493:d4 510:e1")
    staff(743, 924, 1296.1, clef: 752, g: 9.9, "776:f2 802:e/c 832:d4 857:c4 882:d4 907:e1")
    lab(118, 1356)[7.~Strela tryasopovodnaya.][Znamya without a][priznak . . . . . . . . .]
    row("50.10", "u@405,1386 v@425,1364")
    lab(543, 1356)[8.~Strela tryasostrelnaya.][Znamya without a][priznak . . . . . . . . .]
    row("50.11", "m@817,1365")
  })
}

// p. 40
#pagebreak(weak: true)
#{
  let (x0, y0) = (228, 160)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1470, {
    at(228, 172, pg(40))
    staff(433, 635, 172.7, clef: 442, g: 9.9, "480:d2 517:f2")
    staff(838, 1040, 170.1, clef: 849, g: 9.8, "889:e4 927:f4")
    lab(238, 242)[9.~Strela mrachnotikhaya][with the tikhaya mark]
    row("51.0", "line@474,262.7,493 m@483,243 n@503,272")
    lab(653, 250)[10.~Strela kryzhevaya][with an otseka . . .]
    row("51.1", "b@897,261 m@918,242")
    staff(432, 635, 315.1, clef: 442, bars: (513,), g: 10.0, "466:c4 490:f1 531:d4 557:f1")
    staff(839, 1041, 312.7, clef: 850, g: 9.9, "880:e2 909:f2. 938:e4")
    txt(537, 304)[or:]
    lab(230, 404)[11.~Strela kryzhevaya][with an ottyazhka]
    row("51.2", "b@467,417 m@489,397")
    lab(653, 382)[12.~Strela kryzhevaya][with an oblachko][and the tikhaya][mark . . . . . . .]
    row("51.3", "line@896,418.8,915 m@914,396")
    staff(433, 635, 462.8, clef: 443, g: 9.9, "471:e4 499:f2. 528:e4")
    staff(841, 1042, 460.6, clef: 851, g: 9.9, "881:d2 911:f2")
    lab(230, 522)[13.~Strela svetlo-][kryzhevaya with][the borzaya mark][and an oblachko . .]
    row("51.4", "b@471,554 m@486,540")
    lab(653, 530)[14.~Strela mrachno-][kryzhevaya with][the tikhaya mark]
    row("51.5", "line@899,552.8,916 m@916,528")
    staff(434, 636, 605.4, clef: 444, g: 9.8, "472:d2. 500:e4 528:f2 558:e2")
    staff(842, 1043, 603.3, clef: 852, g: 9.9, "882:d2 912:e4 940:f4 968:g1")
    lab(230, 690)[15.~Duda. Znamya][without a priznak . .]
    row("51.6", "m@508,677")
    row("51.7", "m@607,677")
    txt(534, 698)[or]
    lab(653, 697)[16.~Truba . . . . . . .]
    row("51.8", "b@897,696 p@920,676")
    staff(435, 637, 748.1, clef: 445, g: 9.8, "473:f4 501:g4 530:a1")
    staff(842, 1045, 745.7, clef: 852, g: 9.9, "878:d2 903:e4 926:f4 951:g1 974:g4 997:f4")
    lab(232, 826)[17.~Nemka . . . . . .]
    row("51.9", "b@471,830 v@496,810")
    lab(656, 815)[18.~Truba with an][oblachko . . . . .]
    row("51.10", "b@902,828 p@925,808")
    staff(436, 637, 875.1, clef: 445, g: 9.8, "476:e/c 510:d4 539:c4")
    staff(843, 1046, 873.0, clef: 853, g: 9.9, "879:[g 899:f] 923:g2 946:f2 970:e4 994:c4 1019:d1")
    lab(232, 954)[19.~Mechik . . . . . .]
    row("51.11", "b@474,957 s@493,942")
    lab(656, 952)[20.~Osoka . . . . . .]
    row("51.12", "u@898,956 p@920,935")
    staff(436, 639, 998.0, clef: 446, bars: (532,), g: 9.9, "469:[f 488:e] 511:d4 540:[e 560:d] 580:e4 605:d2")
    staff(845, 1047, 996.0, clef: 855, g: 9.9, "885:f4 915:e4 942:d2")
    lab(232, 1068)[21.~Slozhitya with a][zapyataya and the][borzaya mark . . . .]
    row("51.13", "m@476,1069 b@478,1089")
    row("51.14", "s@549,1089 u@559,1070")
    lab(656, 1065)[22.~Slozhitya with a][zapyataya and the][tikhaya mark . . .]
    row("51.15", "m@904,1068 line@908,1082.1,928")
    staff(437, 639, 1140.7, clef: 446, g: 9.8, "477:f/d 511:e4 540:d4")
    staff(844, 1048, 1138.4, clef: 854, g: 9.8, "884:f4 914:e4 942:d4 971:c4")
    lab(232, 1210)[23.~Small slozhitya][with a chashka . . .]
    row("51.16", "ka@477,1221 m@485,1202")
    lab(656, 1208)[24.~Slozhitya with a][zapyataya and a][chashka . . . . . .]
    row("51.17", "b@900,1220 m@919,1200")
    staff(438, 640, 1263.5, clef: 448, g: 9.8, "475:f4 504:e2")
    staff(846, 1049, 1261.4, clef: 856, bars: (942,), g: 9.8, "887:d4 916:c4 958:e4 987:c4")
    lab(232, 1333)[25.~Slozhitya with a][zaderzhka . . . . .]
    row("51.18", "line@485,1346.2,504 m@495,1324")
    lab(656, 1331)[26.~Chashka (chant][downwards) . . . .]
    row("51.19", "n@904,1323")
    row("51.20", "lo@976,1342 s@980,1322")
    staff(439, 642, 1386.3, clef: 448, g: 9.8, "476:e2 504:d4 534:c4")
    staff(847, 1050, 1384.2, clef: 857, g: 9.8, "887:[d 906:c] 935:d4 965:A1")
    lab(232, 1474)[27.~Chashka polnaya . .]
    row("51.21", "line@482,1480.2,501 s@491,1466")
    lab(656, 1453)[28.~Chelyustka with a][palka preceding it][and a slozhitya . .]
    row("51.22", "u@901,1478 n@904,1457 r@928,1468 k-n@952,1467")
  })
}

// p. 41
#pagebreak(weak: true)
#{
  let (x0, y0) = (115, 166)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1480, {
    at(115, 178, pg(41))
    col(190, (423, agr.at(1)), (835, agr.at(2)))
    staff(318, 523, 211.0, clef: 328, g: 9.8, "358:B4 388:c4 419:d4 449:e4")
    staff(732, 933, 211.3, clef: 741, g: 9.8, "769:e4 797:f4 827:g4 856:a4")
    lab(115, 292)[29.~Derbitsa . . . . . . . .]
    row("52.0", "b@338,292 s@353,272")
    lab(543, 294)[30.~Derbitsa . . . . . . .]
    row("52.1", "b@765,292 v@777,272")
    staff(320, 525, 337.7, clef: 330, g: 9.9, "360:f4 391:e4 421:f4 451:e4")
    staff(734, 934, 337.9, clef: 743, g: 9.8, "771:a4 800:g4 828:f4 858:g4")
    lab(115, 404)[31.~Palka vozdernutaya . .]
    row("52.2", "m@352,404 ka@356,423")
    lab(543, 396)[32.~Zmiytsa with a][slozhitya. Znamya][without a priznak . .]
    row("52.3", "v@775,403")
    col(464, (516, agr.at(2)))
    staff(323, 935, 484.3, clef: 333, bars: (520, 722,), g: 9.8, "364:e4 393:f4 424:e4 453:d4 575:f4 605:g4 634:f4 664:e4 777:g4 804:a4 835:g4 864:f4")
    lab(115, 567)[33.~Zmiytsa with a statya]
    row("52.4", "m@366,559 p@604,558 v@800,557")
    staff(326, 937, 610.7, clef: 336, bars: (521, 723,), g: 9.9, "366:g4 396:a4 427:g4 456:e4 577:g4 606:a4 635:g2 777:f4 806:a4 836:g2")
    txt(145, 694)[Other chants of it . . .]
    row("52.5", "v@371,681 v@599,681 v@791,679")
    staff(327, 529, 737.9, clef: 337, g: 9.8, "367:g4 396:a4 427:g4 455:f4")
    staff(737, 939, 736.3, clef: 747, g: 9.8, "775:g4 802:a4 832:g2")
    lab(122, 805)[34.~Middle polukulizma . . .]
    row("52.6", "v@365,806 ka@367,825")
    txt(549, 815)[Another chant of it . .]
    row("52.7", "v@791,803 ka@792,823")
    staff(328, 531, 859.5, clef: 338, g: 9.8, "368:e4 398:d4 429:e4 457:f4")
    staff(740, 940, 857.8, clef: 748, g: 9.8, "776:f4 804:g2 834:f4")
    lab(122, 927)[35.~Small polukulizma . . .]
    row("52.8", "ka@372,948 m@380,928")
    txt(545, 936)[Another chant of it . .]
    row("52.9", "p@772,928")
    staff(327, 740, 980.5, clef: 337, bars: (531,), g: 9.8, "368:e4 397:f4 428:g2 581:g4 610:f4 640:e2")
    txt(125, 1040)[Other chants of the]
    txt(144, 1060)[small polukulizma . . .]
    row("52.10", "p@388,1045 p@607,1043")
    staff(330, 533, 1102.2, clef: 340, g: 9.8, "370:d4 401:e4 431:f2. 479:e4")
    staff(742, 942, 1100.2, clef: 751, g: 9.8, "779:c4 808:e4")
    lab(126, 1161)[36.~Strela poezdnaya][with an oblachko and][a zaderzhka . . . . . .]
    row("52.11", "b@367,1189 m@392,1169")
    lab(555, 1169)[37.~Chashka with a lomka][(chant upwards) . . .]
    row("52.12", "lo@794,1180 s@799,1165")
    staff(332, 535, 1228.9, clef: 342, g: 9.7, "372:c4 402:e4")
    staff(743, 942, 1226.8, clef: 752, g: 9.7, "781:e4 809:f4 839:e4")
    lab(129, 1298)[38.~Perevodka with a][lomka. Without a][priznak . . . . . . . .]
    row("52.13", "lo@372,1304")
    lab(553, 1286)[39.~Perevodka with a][podvertka, in three][degrees. Znamya][without a priznak . .]
    row("52.14", "b@791,1302")
    staff(334, 536, 1369.8, clef: 344, g: 9.8, "374:e4 404:f4 434:d4")
    staff(744, 943, 1367.9, clef: 753, g: 9.8, "781:d4 810:f4 839:d4")
    lab(132, 1429)[40.~Perevodka with a][podvertka and a][lomka. Znamya][without a priznak . . .]
    row("52.15", "lo@372,1443 b@373,1462")
    txt(555, 1446)[Another chant. Znamya]
    txt(584, 1466)[without a priznak . .]
    row("52.16", "lo@792,1440 b@792,1460")
  })
}

// p. 42
#pagebreak(weak: true)
#{
  let (x0, y0) = (221, 190)
  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)
  tpage(y0, 1405, {
    at(221, 202, pg(42))
    staff(424, 625, 205.5, clef: 434, g: 9.8, "462:c4 490:A4")
    staff(832, 1032, 205.3, clef: 841, bars: (928,), g: 10.0, "872:e4 902:g4 943:e4 972:g4")
    col(183, (945, [Another outline of the kryuk,]))
    col(200, (945, [with a stroke downwards.]))
    lab(221, 263)[41.~Stopitsa with an][ochko and a lomka.][Without a priznak . .]
    row("53.0", "lo@459,288 g@463,267")
    lab(645, 283)[42.~Kryuk with a lomka . .]
    row("53.1", "lo@865,289 p@867,269")
    txt(417, 338)[Skameitsa, its chant downwards.]
    staff(424, 625, 358.1, clef: 434, bars: (516,), g: 9.9, "461:c4 489:e4 532:e4 561:d4")
    staff(832, 1032, 358.0, clef: 841, g: 9.9, "872:d4 901:f4")
    lab(221, 435)[43.~Skameitsa with][a lomka . . . . . . .]
    row("53.2", "lo@462,452 s@488,432 s@554,433")
    lab(643, 426)[44.~Small golubchik][with a lomka. Znamya][without a priznak . .]
    row("53.3", "lo@866,448")
    col(500, (574, [After a palka in the 1st, 5th]), (801, [In the 2nd, 6th]))
    col(520, (574, [and 8th tone.]), (801, [and 8th tone.]), (961, [In the 4th, 8th tone.]))
    staff(422, 1032, 540.4, clef: 432, bars: (558, 719, 879,), g: 9.9, "460:d4 488:e4 516:d2 589:e2 619:d4 649:e4 678:d2 748:c2 776:B4 806:B4 835:A2 910:e2 938:d4 966:c4 994:d2")
    lab(221, 616)[45.~Khamila . . . . . . .]
    row("53.4", "ka@461,613 s@480,594")
    col(667, (506, [1st tone.]), (645, [2nd tone.]), (789, [4th tone and 6th.]), (951, [5th tone.#n[The same pauk is met with also in the 1st tone, according to the fitniki.]]))
    staff(422, 1032, 687.3, clef: 431, bars: (578, 705, 865,), g: 9.9, "456:e4 478:f4 502:g2 525:f2 550:e2 595:e4 619:f4. 649:g2 680:f1 716:e4 738:f4 762:g2 786:f4 811:e4 836:d2 881:d4 906:e4 934:f2 962:e2 990:d2")
    lab(221, 763)[46.~Pauk . . . . . . . . .]
    row("53.5", "")
    let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0 + 6) // the lower parts of this page a little closer together than in the print
    col(814, (505, [In the 2nd and 6th]), (905, [Great pauk, in the 2nd]))
    col(834, (505, [tone.]), (688, [In the 2nd tone.#n[The same pauk is met with in the 8th tone, e.g. in the _Krug_, fol.~640.]]), (905, [and 6th tone.]))
    staff(423, 1032, 854.2, clef: 432, bars: (604, 776,), g: 9.9, "456:c4 479:d4 503:e4 526:d4 550:c2 577:d1 615:f2. 650:d4 674:e4 697:f4 721:g2 745:f1 792:c2. 821:B4 847:c4 872:d4 902:e4 930:d4 958:c2 988:d1")
    txt(249, 931)[Pauk with a statya . .]
    row("53.6", "")
    let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0 + 12) // the lower parts of this page a little closer together than in the print
    col(981, (591, [In the 1st and 5th tone.]), (891, [In the 2nd and 6th tone, at the end.]))
    staff(423, 1033, 1001.2, clef: 432, bars: (752,), g: 9.9, "456:e4 479:f4 502:g2 527:e4 550:f4 576:e4 601:d4 626:c4 650:d4 675:c4 698:B4 724:A1 768:d4 793:e4 822:f2 852:f4 882:e2 911:f4 939:d2 968:c2 997:d1")
    lab(221, 1058)[47.~Middle kulizma with][a golubchik and a][palka preceding it .]
    row("53.7", "")
    let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0 + 18) // the lower parts of this page a little closer together than in the print
    col(1138, (515, [In the 3rd and 4th tone.]), (693, [In the 7th tone.]), (905, [In the 8th tone.]))
    staff(424, 1032, 1158.4, clef: 433, bars: (616, 767,), g: 10.0, "451:d4 470:e4 489:f2 508:e4 527:d4 546:e2 563:d2 580:c2 600:d1 626:e4 643:f4 660:g2 677:e4 693:d4 712:e2 732:d1 750:c1 774:e4 793:f4 813:g2 833:f4. 854:e/c 882:d4 902:f4 922:c4 940:d2 959:e4 977:d4 996:c4 1017:d1")
    row("53.8", "")
    let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0 + 24) // the lower parts of this page a little closer together than in the print
    col(1286, (518, [In the 2nd and 6th tone]), (737, [In the 1st and 4th tone]))
    col(1305, (518, [in the middle.]), (737, [after a slozhitya.]), (945, [Or else thus:]))
    staff(424, 1032, 1325.4, clef: 433, bars: (620, 856,), g: 9.9, "457:e4 480:f4 504:g2 528:f2 552:e2 578:d1 602:c1 637:f4 661:g4 684:[f 704:e] 726:d4 750:f4 774:g2 798:f4 819:e1 840:d1 868:f4 888:e4 907:d2 926:f4 945:g2 968:f4 991:e1 1017:d1")
    row("53.9", "p@649,1392 b@682,1408 m@684,1387 p@727,1398 line@865,1407.4,886 m@877,1392 p@914,1398")
  })
}
