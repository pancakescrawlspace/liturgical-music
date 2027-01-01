#!/bin/sh
# Downloads the sources of the notes in docs/ and of znamenny/znamenny_sources.md
# into references/ (gitignored). Each note says which of the files it uses.
#
# usage: download-references.sh
#
# Two downloads are indirect. ecmr.fi was down (HTTP 503) on 2026-10-23, so
# Bakhmetev's Obikhod comes from the Wayback Machine; the "id_" in its URL
# gives the file itself, not the archive's viewer page. The 1914 Court
# Obikhod is on Google Drive, whose share link opens a viewer;
# "uc?export=download" gives the file.

set -e
cd "$(dirname "$0")"

A=https://azbyka.ru/kliros/wp-content/uploads; O=https://www.oca.org/PDF/Music; T=https://media.oca.org/chanting-tutorial
d=references/bogoroditse_dievo; mkdir -p $d
curl -sSL -o $d/kpds42_arkhangelsky_greek.pdf https://kpds42.ru/files/content/bogorodice_devo_grecheskiy_arhangelskiy.pdf
curl -sSL -o $d/kpds42_arkhangelsky_greek.mid https://kpds42.ru/files/content/bogorodice_devo_grecheskiy_arhangelskiy.mid
curl -sSL -o $d/azbyka_grecheskaya.pdf $A/2023/05/bogorodicze-devo-grecheskaya.pdf
curl -sSL -o $d/azbyka_grecheskogo_raspeva_gl4.pdf $A/2023/05/bogoroditse_devo_grecheskogo_raspeva_gl_4.pdf
curl -sSL -o $d/azbyka_arkhangelsky_op39_no8.pdf "$A/2026/05/bogorodicze-devo-arhangelskij-or-39-%E2%84%96-8-4g-smh.pdf"
curl -sSL -o $d/azbyka_valaamsky.pdf $A/2023/12/po_nine_otpushaeshi_valaam.pdf
d=references/heer_ik_roep; mkdir -p $d/oca $d/obikhod_azbyka $d/obikhod_arkhangelsk $d/smirnov
for n in 1 2 3 4 5 6 7 8; do
  curl -sSL -o $d/oca/t$n-lic-obikhod-tt.pdf $O/Tone$n/t$n-lic-obikhod-tt.pdf
  case $n in 2|5|7) curl -sSL -o $d/oca/t$n-lic-obikhod-yy.pdf $O/Tone$n/t$n-lic-obikhod-yy.pdf;; esac
  curl -sSL -o $d/obikhod_azbyka/gospodi-vozzvah-glas-$n-4g-smh.pdf $A/2025/09/gospodi-vozzvah-glas-$n-4g-smh.pdf
done
curl -sSL -o $d/oca/t1-lic-kievan-tt.pdf $O/Tone1/t1-lic-kievan-tt.pdf
curl -sSL -o $d/oca/LIC-T1-serb-tt.pdf $O/Tone1/LIC-T1-serb-tt.pdf
for f in Tutorial-Intro-Obikhod-Tone1-Explanation Tutorial-Obikhod-Tone2-Explanation Tutorial-Common-Tone3-Explanation Tutorial-Obikhod-Tone4-Explanation Tutorial-Common-Tone5-Explanation Tutorial-Common-Tone6-Explanation Tutorial-Common-Tone7-Explanation Tutorial-Obikhod-Tone8-Explanation Tutorial-Intro-Kievan-Tone1-Explanation Tutorial-Kievan-Tone2-Explanation Tutorial-Kievan-Tone7-Explanation; do
  curl -sSL -o $d/oca/$f.pdf $T/$f.pdf
done
curl -sSL -o $d/obikhod_arkhangelsk/obihod1_arhangelsk.pdf http://kliros.ru/noty/obihod1_arhangelsk.pdf
mkdir -p $d/moscow_osmoglasie $d/mrps
for f in glas1 glas2 glas3 glas4 glas4a glas5 glas6 glas7 glas8 glashelp; do
  curl -sSL -o $d/moscow_osmoglasie/$f.pdf $A/kliros/kust/pdf/osmoglas/$f.pdf
done
curl -sSL -o $d/moscow_osmoglasie/posobie-po-izucheniyu-osmoglasiya-e.-kustovskij-n.-potemkina.pdf $A/2024/12/posobie-po-izucheniyu-osmoglasiya-e.-kustovskij-n.-potemkina.pdf
curl -sSL -o $d/mrps/g1.pdf $A/2022/10/g1.pdf
for n in 1 2 3 4 5 6 7 8; do
  curl -sSL -o $d/mrps/pesnopenia_voskresnoy_sluzhby_glas_$n.pdf $A/2022/10/pesnopenia_voskresnoy_sluzhby_glas_$n.pdf
done
curl -sSL -o $d/smirnov/glas-1-red-smirnova.pdf $A/2024/02/na-gospodi-vozzvah-stihiry-voskresnye-glas-1.-red.-g.-smirnova.pdf
curl -sSL -o $d/smirnov/glas-2-lavrskogo-napeva.pdf $A/2024/02/na-gospodi-vozzvah-stihiry-voskresnye-glas-2-lavrskogo-napeva.pdf
curl -sSL -o $d/smirnov/glas-2-sokr-kievskogo-rospeva.pdf $A/2024/02/na-gospodi-vozzvah-stihiry-voskresnye-glas-2-sokrashhennogo-kievskogo-rospeva.pdf
for n in 3 4 5 6 7 8; do
  curl -sSL -o $d/smirnov/glas-$n-red-smirnova.pdf $A/2024/02/na-gospodi-vozzvah-stihiry-voskresnye-glas-$n-red.-g.-smirnova.pdf
done
P=https://precentor.ru/s_g; mkdir -p $d/smirnov/precentor/men $d/smirnov/precentor/mix
for f in tone_1/01_vozzvax tone_2/01b_na_gv_glas_2_lavrsky tone_2/01_na_gv_glas_2_obihod tone_2/01b_na_gv_glas_2_lavrsky_tesn tone_2/01c_na_gv_glas_2_tesn tone_3/glas_3_na_gv tone_5/01_glas_5_na_gospodi_vozzvah tone_6/01_glas_6_gospodi_vozzvah tone_7/01_glas_7_gospodi_vozzvah tone_8/01_gospodi_vozzvah; do
  curl -sSL -o $d/smirnov/precentor/mix/$(echo $f | tr / _).pdf $P/octoechos_mix/$f.pdf
done
for f in tone_1/tone_1_00_titul tone_2/glas_2_00_titul_soderzanie tone_3/tone_3_00_titul_soderzanie tone_4/tone_4_00_titul tone_5/glas_5_00_titul tone_6/glas_6_00_titul tone_7/00_titul_soderzanie tone_8/tone_8_00_titul tone_1/tone_1_01_na_gospodi_vozzvah tone_4/tone_4_01_na_gospodi_vozzvah; do
  curl -sSL -o $d/smirnov/precentor/men/$(echo $f | tr / _).pdf $P/octoechos/$f.pdf
done
curl -sSL -o $d/bakhmetev_obikhod_1869_vol1_ecmr.pdf 'https://web.archive.org/web/2025id_/https://ecmr.fi/Scanned_Chantbooks/Obihod1869Bahm1.pdf'
curl -sSL -o $d/court_obikhod_1914_djukliros.pdf 'https://drive.google.com/uc?export=download&id=1oRzhP6P_ELtLYkSjQFdhvKzYBculR1F7'
d=references/svete_tihij; mkdir -p $d
curl -sSL -o $d/azbyka_dvoretsky.pdf $A/2024/02/svete-tihij-i.-dvoreczkij.pdf
curl -sSL -o $d/azbyka_kievan_dvoretsky_ttbb.pdf $A/2024/02/svete-tihij-kievskogo-rospeva.pdf
d=references/milost_mira; mkdir -p $d
curl -sSL -o $d/azbyka_feofan_smirnov_ttbb.pdf $A/2023/11/milost-mira-feofan-v-obrabotke-g.-smirnova.pdf
curl -sSL -o $d/azbyka_feofan_diveevo.pdf $A/2023/11/milost-mira-feofana-diveev.-m-rya.pdf
curl -sSL -o $d/azbyka_feofan_zazvonov.pdf $A/2023/03/milost-mira-feofan-obr.-zazvonova-m.h..pdf
curl -sSL -o $d/azbyka_feofan_bolshoe.pdf $A/2023/03/milost-mira-arh.-feofan-bolshoe.pdf
curl -sSL -o $d/azbyka_ziborov_smirnov_ttbb.pdf $A/2023/11/milost-mira-feofan-ziborov-tenor-v-obrabotke-g.-smirnova.pdf
d=references/dostojno_est; mkdir -p $d
curl -sSL -o $d/azbyka_kievan.pdf $A/2025/07/dostojno-est-kievski-raspev-4g-smh.pdf
d=references/blazhen_muzh; mkdir -p $d
curl -sSL -o $d/azbyka_obychnyj_napev.pdf $A/2025/03/blazhen-muzh_obychnyj.pdf
curl -sSL -o $d/azbyka_obihod.pdf $A/2024/02/blazhen-muzh-obihod.pdf
curl -sSL -o $d/azbyka_obihod_2023.pdf $A/2023/04/blazhen-muzh-obihod.pdf
curl -sSL -o $d/azbyka_kievan_kastorsky.pdf $A/2023/04/blazhen-muzh-kievskij.pdf
G=http://quadratum.glagol-verbum.com/biblioteka; d=references/obihod_1909; mkdir -p $d
curl -sSL -o $d/obihod_1909_ch1_vsenoshchnoe.pdf $G/Obikhod_1909_-_vsenoschnoe.pdf
curl -sSL -o $d/obihod_1909_ch2_liturgiya.pdf $G/obihod1909_lit.pdf
d=references/znamenny; mkdir -p $d
curl -sSL -o $d/kutuzov_obihod_znamennogo_peniya.pdf $A/2024/12/obihod-znamennogo-peniya-b.-kutuzov.pdf
curl -sSL -o $d/azbyka_vsenoshchnaya_i_liturgiya_znamennogo_rospeva.pdf $A/2024/12/vsenoshhnaya-i-liturgiya-znamennogo-rospeva.pdf
curl -sSL -o $d/azbyka_vsenoshchnoe_bdenie_pakhtunova.pdf $A/2024/12/vsenoshhnoe-bdenie-znamennogo-raspeva-sost.-t.-pahtunova.pdf
curl -sSL -o $d/azbyka_milost_mira_znamennyj_51.pdf $A/2025/04/51_milost-mira_znam_rasp-znamen.pdf
curl -sSL -o $d/azbyka_dostojno_est_velichanie_znamennyj.pdf $A/2025/04/06_dostojno-est.pdf
curl -sSL -o $d/azbyka_milost_mira_znamennyj_lilypond.pdf $A/2024/01/milost-mira_znam_vl.pdf
curl -sSL -o $d/azbyka_tsaryu_nebesnyj_malyj_znamennyj.pdf $A/2023/05/czaryu-nebesnyj-malyj-znamennyj-napev.pdf
curl -sSL -o $d/ikliros_solovki1912_dostojno_est.pdf https://ikliros.com/sites/default/files/4688/25_dostoyno_est_znamennogo.pdf
curl -sSL -o $d/ikliros_solovki1912_milost_mira.pdf https://ikliros.com/sites/default/files/4688/24_mm_znamennogo_medium.pdf
curl -sSL -o $d/otpm_it_is_truly_meet_znamenny_t7.pdf https://orthodoxtwopartmusic.org/files/OM-Itistruly-znamt7.pdf
curl -sSL -o $d/otpm_anaphora_tikhonovsky_znamenny_t7.pdf https://orthodoxtwopartmusic.org/files/01-tik-anaphora.pdf
curl -sSL -o $d/stl_sunday_prokeimena_znamenny_unison.pdf https://music.russianorthodox-stl.org/music/prokeimenon/Prokeimenon_Znam_Unison_untrans_110805.pdf
mkdir -p $d/azbyka_series
for f in 08_1_psalom-gospodi-vozzvah-i-zapevy-glas-1 08_2_psalom-gospodi-vozzvah-i-zapevy-glas-2 08_3_psalom-gospodi-vozzvah-i-zapevy-glas-3 08_4_psalom-gospodi-vozzvah-i-zapevy-glas-4 08_5_psalom-gospodi-vozzvah-i-zapevy-glas-5 08_6_psalom-gospodi-vozzvah-i-zapevy-glas-6 08_7_psalom-gospodi-vozzvah-i-zapevy-glas-7 08_8_psalom-gospodi-vozzvah-i-zapevy-glas-8 09_1_svete-tihij 09_2_svete-tihij-glas-2 09_3_svete-tihij-glas-3 09_4_svete-tihij-glas-6 16_bogorodicze-devo.-kirillo-beloezerskij-monastyr 08_50-psalom_znamennyj-raspev_poglasicza 08_po-50-m-psalme_znamennyj-raspev 02_1_psalom-103.-valaamskij-monastyr 02_2_psalom-103.-supraslskij-irmologion 04_1_blazhen-muzh.-valaamskij-monastyr 04_2_blazhen-muzh.-kirillo-beloezerskij-monastyr 17_budi-imya-gospodne 18_psalom-33-glas-2 02_bog-gospod_znamennyj-raspev 03_angelskij-sobor_znamennyj-raspev 04_stepenna_glas-4_znamennyj-raspev 07_vsyakoe-dyhanie-na-8-glasov_znamennyj-raspev 13_svyat-gospod_znamennyj-raspev; do
  curl -sSL -o $d/azbyka_series/$f.pdf $A/2025/04/$f.pdf
done
d=references/blagoslovi; mkdir -p $d
curl -sSL -o $d/azbyka_11_grecheskij_raspev.pdf $A/2025/02/11_prednachinatelnyj-psalom_grecheskogo-raspeva.pdf
curl -sSL -o $d/azbyka_grecheskij_raspev_smirnov_ttbb.pdf $A/2024/02/prednachinatelnyj-psalom-grecheskogo-raspeva-2.pdf
d=references/triod_1899; mkdir -p $d
curl -sSL -o $d/triod_1899_ch2_cvetnaya.pdf $G/triod_col.pdf
# «Царю Небесный» (p. 311 = PDF page 108) as a page of its own, if mutool is there
command -v mutool >/dev/null && mutool convert -o references/znamenny/triod_1899_tsaryu_nebesnyj_p311.pdf $d/triod_1899_ch2_cvetnaya.pdf 108
# Znamenny hymns in common use, festal troparia and kontakia, «Елицы» (znamenny_sources.md, 2026-10-24)
d=references/znamenny; mkdir -p $d/festal $d/eliczy $d/collections
for f in 2025/11/czaryu-nebesnyj.-znamennyj-raspev-odnogolose-1g 2025/05/voznesenie-tropar-znamennyj-raspev-1g 2025/05/voznesenie-kondak-znamennyj-raspev-1g 2025/05/voznesenie-tropar-krasnogorskaya-rukopis-znam-1g 2025/05/voznesenie-kondak-krasnogorskaya-rukopis-znam-1g 2023/07/kondak-znamennyj-raspev 2023/07/kondak-iz-obihoda-soloveczkogo-monastyrya 2023/09/znamenn-tropar-useknovenie-glavy-sv.-ioanna_29-avgusta 2023/05/tropar-znamennyj-raspev 2025/11/voskresenie-hristovo-videvshe-znamennyj-1g 2023/03/pod-tvoyu-milost-znamennoe; do
  curl -sSL -o $d/festal/$(basename $f).pdf $A/$f.pdf
done
for f in 2024/01/elici_krestu_trisvatoe_vl 2025/09/eliczy-soloveczkoe-s-isonom-garm-ierod-afanasiya-saveleva-2g; do
  curl -sSL -o $d/eliczy/$(basename $f).pdf $A/$f.pdf
done
for f in 2023/07/denisov 2025/11/sbornik-liturgiya-znamennogo-rospeva-sostavitel-denisov 2025/11/vsenoshhnoe-bdenie-i-liturgiya-znamennogo-rospeva-sostavitel-egoreva 2025/11/sbornik-liturgiya-znamennogo-rospeva-missionerskij-otdel-mda 2025/11/sbornik-liturgiya-znamennogo-rospeva-sostavitel-ustinova-um 2025/11/sbornik-liturgiya-znamennogo-rospeva-sostavitel-sayapin 2025/11/sbornik-vsnoshhnaya-liturgiya-triod-postnaya-i-trebnik; do
  curl -sSL -o $d/collections/$(basename $f).pdf $A/$f.pdf
done
d=references/prazdniki_1900; mkdir -p $d
curl -sSL -o $d/prazdniki_1900.pdf $G/prazdniki.pdf
# The Synodal Octoechos (1900); its Gospel stichera (PDF pp. 237-250) as a file of their own, if qpdf is there
d=references/oktoih_1900; mkdir -p $d
curl -sSL -o $d/oktoih_1900.pdf $G/oktoih.pdf
command -v qpdf >/dev/null && qpdf $d/oktoih_1900.pdf --pages . 237-250 -- $d/stihiry_evangelskie.pdf
# Reading square notation (docs/square_notation.md); Simmons' primer only survives in the Wayback Machine
d=references/square_notation; mkdir -p $d
curl -sSL -o $d/unicode_L2-12-327_kievan.pdf https://www.unicode.org/L2/L2012/12327-kievan.pdf
curl -sSL -o $d/simmons_kievan_notation.pdf "https://web.archive.org/web/2012id_/http://www.synaxis.info/psalom/research/simmons/Kievan_notation.pdf"
# The Moscow diocese's «Круг» (docs/obikhod_lineage_sources.md); part II is moscow_irm.pdf, not the file the library page links
d=references/moscow_krug; mkdir -p $d
curl -sSL -o $d/krug_ch1_vsenoshchnoe_1911.pdf $G/moscow_vsen.pdf
curl -sSL -o $d/krug_ch2_irmosy_1910.pdf $G/moscow_irm.pdf
curl -sSL -o $d/krug_ch3_triod_postnaya_1883.pdf $G/moscow_lent.pdf
curl -sSL -o $d/krug_ch4_liturgiya_1915.pdf $G/moscow_lit.pdf
# «Спутник псаломщика» (1914): the moleben, irmoi of the supplicatory canon (docs/moleben_kanon_bogoroditse_sources.md)
d=references/sputnik_1914; mkdir -p $d
curl -sSL -o $d/sputnik_psalomshchika_1914.pdf "$G/%D0%A1%D0%BF%D1%83%D1%82%D0%BD%D0%B8%D0%BA%20%D0%BF%D1%81%D0%B0%D0%BB%D0%BE%D0%BC%D1%89%D0%B8%D0%BA%D0%B0.pdf"
# the third edition (the 1914 scan lacks p. 18): docs/sputnik_psalomshchika_1914.md
d=references/sputnik_3rd_ed; mkdir -p $d
curl -sSL -o $d/sputnik_psalomshchika_3rd_ed.djvu "https://minei.ru/djvu/sputnik_ps.djvu"
# The supplicatory canon elsewhere: Mosyagina's edition (excerpt), and the Greek Small Paraklesis in Byzantine chant
d=references/troparen; mkdir -p $d/oca $d/pages
for f in Tone2/t2-res-tropar-obikhod-tt Tone3/t3-res-tropar-obikhod Tone4/t4-res-tropar-obikhod-tt \
         Tone5/t5-lic-stichera-obikhod-tt Tone6/t6-res-tropar-obikhod-tt Tone7/t7-res-tropar-obikhod-tt \
         Tone8/t8-res-tropar-obikhod-tt; do
  curl -sSL -o $d/oca/${f#*/}.pdf $O/$f.pdf
done
for n in 2 3 4 5 6 7 8; do
  curl -sSL -o $d/pages/tone$n.html https://www.oca.org/liturgics/music-downloads/tone-$n
done
d=references/otche_nash; mkdir -p $d/azbyka
curl -sSL -A "Mozilla/5.0" -o $d/azbyka_tag_page.html https://azbyka.ru/kliros/metka/nazvanie-otche-nash/
# the tag page's PDFs, except the daily service books and two unrelated scores it also links (see docs/otche_nash_sources.md)
grep -o 'https://azbyka.ru/kliros/wp-content/uploads/[^"]*\.pdf' $d/azbyka_tag_page.html | sort -u |
  grep -v -E '2026/10/|milost-mira|tihvinskoj|zadostojnik' | while read u; do
  curl -sSL -A "Mozilla/5.0" -o "$d/azbyka/$(python3 -c 'import sys, urllib.parse; print(urllib.parse.unquote(sys.argv[1].split("/")[-1]))' "$u")" "$u"
done
curl -sSL -A "Mozilla/5.0" -o "$d/azbyka/17.-m.-s.-konstantinov.-otche-nash_2024-12.pdf" $A/2024/12/17.-m.-s.-konstantinov.-otche-nash.pdf
d=references/moleben_kanon; mkdir -p $d
curl -sSL -o $d/mosyagina_moleben_kanon_2023_excerpt.pdf "https://www.conservatory.ru/sites/default/files/uploads/rio/academic%20publictions/%D0%9C%D0%BE%D1%81%D1%8F%D0%B3%D0%B8%D0%BD%D0%B0_%D0%9C%D0%BE%D0%BB%D0%B5%D0%B1%D0%BD%D1%8B%D0%B9%20%D0%BA%D0%B0%D0%BD%D0%BE%D0%BD_2023.pdf"
curl -sSL -o $d/mikra_paraklisis_melodos.pdf "https://melodos.com/bibliothiki/wp-content/uploads/2014/07/%CE%9C%CE%B9%CE%BA%CF%81%CE%AC-%CE%A0%CE%B1%CF%81%CE%AC%CE%BA%CE%BB%CE%B7%CF%83%CE%B9%CF%82.pdf"
curl -sSL -o $d/small_paraklesis_psilacos_2008.pdf "https://web.archive.org/web/2020id_/https://www.sagotc.edu.au/ckfinder/userfiles/files/2008version.pdf"
curl -sSL -o $d/small_paraclisis_melkite_newton.pdf "https://web.archive.org/web/2024id_/https://www.stjohnmelkite.org/wp-content/uploads/2023/11/The-Small-Paraclisis-to-the-Most-Holy-Theotokos.pdf"
# its irmoi for four-part choir, from ikliros.com («Воду прошед яко сушу»; docs/moleben_kanon_bogoroditse_sources.md)
d=references/moleben_kanon/harmonizations; mkdir -p $d
I=https://ikliros.com/sites/default/files
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_greek_denisova.pdf $I/5/kanon_vodu_proshed_gl8_grech_Denisova.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_greek_anon_p1.pdf $I/4456/1_strani.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_greek_anon.mus $I/4456/kanon_vodu_proshed.mus   # Finale 2010 binary, no reader
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_vladikavkaz_semyanko.pdf $I/62/kanon_bogoroditsi_gl8_vladikavkaz.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_pobedimsky.pdf $I/56/vodu_proshed_izlozh._pobedimskogo.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_esin.pdf $I/59/vodu_proshed_yako_sushu_0.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_matfej_lavra.pdf $I/4668/voduproshed_matfey_0.pdf
# the same irmoi elsewhere: as the Transfiguration's second canon and the moleben canon to St Theodore Tiron, and in English
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_tiron_bakhmetev_rubanovich.pdf $I/5/kanon_feodoru_tironu_po_bahmetevu_-_prot._g._rubanovich.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_preobrazhenie_sinodalnyj.pdf $I/5/02_sinod.pdf
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_preobrazhenie_solovki_afanasij.pdf $I/4688/na_preobrazhenie_irmosy_vtorogo_kaonona_afanasiy_soloveckogo_240324_final.pdf
curl -sSL -A "Mozilla/5.0" -o $d/kpds42_greek.pdf https://kpds42.ru/files/content/vodu_proshed_8_gl_grech.r.pdf
curl -sSL -A "Mozilla/5.0" -o $d/kpds42_penie_na_molebne.pdf https://kpds42.ru/files/content/penie_na_molebne_a-m.pdf   # the moleben's refrains, not the irmoi
# Greek chant of the moleben and canon from RNB Solov. 1192/1304 (late 17th c.), Afanasij (Savel'ev), in square notation
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_069.pdf $I/4688/069.pdf   # canon «Многими содержим напастьми»
curl -sSL -A "Mozilla/5.0" -o $d/ikliros_070.pdf $I/4688/070.pdf   # «Последование общего молебна», adapted to the modern text
curl -sSL -o $d/stl_surgant_english.pdf https://music.russianorthodox-stl.org/music/vigil/canons/Vigil_Canon_SuplTheotokos_062206.pdf
# Bakhmetev's Court Chapel Obikhod (1869), both parts, from ecmr.fi (when that is down: the Wayback copy)
d=references/bakhmetev_obikhod; mkdir -p $d
for v in 1 2; do
  curl -sSL -A "Mozilla/5.0" -o $d/obikhod_bakhmetev_1869_ch$v.pdf https://ecmr.fi/Scanned_Chantbooks/Obihod1869Bahm$v.pdf
  head -c 4 $d/obikhod_bakhmetev_1869_ch$v.pdf | grep -q %PDF || curl -sSL -A "Mozilla/5.0" -o $d/obikhod_bakhmetev_1869_ch$v.pdf \
    https://web.archive.org/web/2025id_/https://ecmr.fi/Scanned_Chantbooks/Obihod1869Bahm$v.pdf
done
# Psalm 50 in staff notation (docs/psalm_sources.md, "Ps 50"; the Znamenny reciting tone is in azbyka_series/)
d=references/psalm_50; mkdir -p $d
curl -sSL -o $d/azbyka_matfej_psalom_50.pdf $A/2023/06/psalom-50-arh.matfej.pdf
curl -sSL -o $d/azbyka_feofan_ziborov_pomiluj_mya_bozhe.pdf $A/2024/05/ig.-feofan-ziborov-pomiluj-mya-bozhe-psalom-50.pdf
curl -sSL -o $d/azbyka_degtyarev_pomiluj_mya_bozhe.pdf $A/2023/02/pomiluj-mya-bozhe-degtyarev.pdf
curl -sSL -o $d/azbyka_nasaev_bogodaeva_pomiluj_mya_bozhe.pdf "$A/2023/02/pomiluj-mya-bozhe-nasaev-perel.-dlya-smesh.-hora-bogodaevoj.pdf"
# «Се Жених грядет» (docs/se_zhenih_sources.md)
d=references/se_zhenih; mkdir -p $d
K=https://kamertonoti.ru/images/vel_pn-cht
curl -sSL -o $d/kamerton_kievskij_raspev.pdf "$K/%D0%A1%D0%B5%20%D0%96%D0%B5%D0%BD%D0%B8%D1%85%20%D0%B3%D1%80%D1%8F%D0%B4%D0%B5%D1%82%20%D0%9A%D0%B8%D0%B5%D0%B2%D1%81%D0%BA%D0%B8%D0%B9%20%D1%80%D0%B0%D1%81%D0%BF%D0%B5%D0%B2.pdf"
curl -sSL -o $d/kamerton_kievskij_raspev_mh.pdf "$K/%D0%A1%D0%B5%20%D0%96%D0%B5%D0%BD%D0%B8%D1%85%20%D0%B3%D1%80%D1%8F%D0%B4%D0%B5%D1%82%20%D0%9A%D0%B8%D0%B5%D0%B2%D1%81%D0%BA%D0%B8%D0%B9%20%D1%80%D0%B0%D1%81%D0%BF%D0%B5%D0%B2%20(%D0%BC.%D1%85.).pdf"
curl -sSL -o $d/kamerton_kievskij_raspev_azeev.pdf "$K/%D0%A1%D0%B5%20%D0%96%D0%B5%D0%BD%D0%B8%D1%85%20%D0%B3%D1%80%D1%8F%D0%B4%D0%B5%D1%82%20%D0%9A%D0%B8%D0%B5%D0%B2%D1%81%D0%BA%D0%B8%D0%B9%20%D1%80%D0%B0%D1%81%D0%BF%D0%B5%D0%B2%20%D0%90%D0%B7%D0%B5%D0%B5%D0%B2.pdf"
curl -sSL -o $d/azbyka_rimskij_korsakov.pdf $A/2024/06/n.-rimskij-korsakov.-se-zhenih-gryadet.pdf
curl -sSL -o $d/archangelvoices_kievan_anon_18c.pdf https://archangelvoices.com/Music/BeholdBridegroomKievan_Anon.pdf
# the litany of fervent supplication (ektenii/README.md); the ikliros.com one
# (ektenii_ikliros/5__sekt_ki.pdf) has to be saved from its page in a browser
d=references/sugubaya_azbyka; mkdir -p $d
curl -sSL -o $d/ekteniya-sugubaya-kievskaya.pdf $A/2023/06/ekteniya-sugubaya-kievskaya.pdf
curl -sSL -o $d/ekteniya-sugubaya-umilitelnaya.pdf $A/2023/06/ekteniya-sugubaya-umilitelnaya.pdf
d=references/ektenii_azbyka; mkdir -p $d
curl -sSL -o $d/14_sugubaya-ekteniya_krymskaya-isaakievskaya_01.pdf $A/2025/02/14_sugubaya-ekteniya_krymskaya-isaakievskaya_01.pdf
# «Днесь висит на древе», the 15th antiphon
d=references/antifon_15; mkdir -p $d
# O. V. Anufrieva's introduction on the Optina model melodies (docs/antifon_15_optina_tridneven.md)
curl -sSL -o "$d/Вступительная-статья.pdf" 'https://permseminaria.ru/wp-content/uploads/2020/03/%D0%92%D1%81%D1%82%D1%83%D0%BF%D0%B8%D1%82%D0%B5%D0%BB%D1%8C%D0%BD%D0%B0%D1%8F-%D1%81%D1%82%D0%B0%D1%82%D1%8C%D1%8F.pdf'
curl -sSL -o $d/azbyka_antifony_i_sedalny_polnostyu.pdf $A/2023/04/antifony-i-sedalny-velikogo-pyatka-polnostyu.pdf
curl -sSL -o $d/azbyka_antifony_po_kastalskomu.pdf $A/2023/04/antifony-velikogo-pyatka-po-kastalskomu.pdf
curl -sSL -o $d/azbyka_optinskoe.pdf $A/2023/04/dnes-visit-na-dreve-optinskoe.pdf
curl -sSL -o $d/azbyka_optinskoe_gl6.pdf $A/2023/04/dnes-visit-na-dreve-optinskoe-gl.6.pdf
curl -sSL -o $d/kpds42_optina_tridneven.pdf https://kpds42.ru/files/content/iz_15_antifona_dnes_visit.pdf
# other texts on Optina's «Тридневен»
curl -sSL -o $d/azbyka_dostojno_est_optinskoe_tridneven.pdf $A/2023/03/dostojno-est-gl.6-optinskoe-podoben-tridneven.pdf
curl -sSL -o $d/azbyka_uspenie_hvalitny_optinskoe_tridneven.pdf $A/2024/02/na-hvaliteh-stihiry-predprazdnstva-uspeniya-glas-6.-podoben-tridneven-voskresl-esi-napeva-op-dlya-mh.pdf
curl -sSL -o $d/svs_holy_week_vol2_1983.pdf https://www.svots.edu/sites/default/files/2021-04/holy_week_vol2.pdf
curl -sSL -o $d/azbyka_trubachev_smesh.pdf $A/2023/04/15-trubachev-smesh-polnostyu.pdf
curl -sSL -o $d/kpds42_trubachev_matfej.pdf https://kpds42.ru/files/content/dnes-visit-na-dreve-trubachev-s-arhim-matfey-mormyl_1.pdf
curl -sSL -o $d/archangelvoices_trubachov_satb.pdf "https://archangelvoices.com/Music/Holy_Friday_Matins.AntiphonXV_Trubachov%2015_SATB.pdf"
curl -sSL -o $d/azbyka_galiev_po_trubachevu.pdf $A/2025/01/r.-galiev-dnes-visit-na-dreve.pdf
curl -sSL -o $d/azbyka_verhanovskij.pdf $A/2023/04/dnes-visit-na-dreve-verhanovskij.pdf
curl -sSL -o $d/azbyka_verhanovskij_zhbanova.pdf $A/2023/04/15-antifon-verhanovskij-perel.-zhbanovoj.pdf
curl -sSL -o $d/azbyka_kustovskij_strastnaya.pdf $A/2024/12/pesnopeniya-strastnoj-sedmiczy-e.-kustovskij.pdf
curl -sSL -o $d/azbyka_svete_tihij_podoben.pdf $A/2023/05/svete-tihij-podoben-dnes-visit-na-dreve.pdf
curl -sSL -o $d/azbyka_blazheny_podoben.pdf $A/2022/12/blazheny-podoben-dnes-visit-na-dreve.pdf
mkdir -p references/triod_1899
curl -sSL -o references/triod_1899/triod_1899_ch1_postnaya.pdf http://quadratum.glagol-verbum.com/biblioteka/triod_lent.pdf
# SVS Press «Holy Week», vol. 3 (Holy Saturday, 2005); vol. 2 is in antifon_15/, vol. 1 is not free (docs/se_zhenih_sources.md)
d=references/svs_holy_week; mkdir -p $d
curl -sSL -o $d/svs_holy_week_vol3_2005.pdf https://www.svots.edu/sites/default/files/2021-04/holy_week_vol3.pdf
# Trisagion: azbyka's «Святый Боже», «арх. Феофан»
d=references/trisagion; mkdir -p $d
curl -sSL -A "Mozilla/5.0" -o $d/azbyka_feofan_svyatyj_bozhe.pdf $A/2023/02/svyatyj-bozhe-feofan-.pdf
# Nowa radost' stała
d=references/nowa_radost; mkdir -p $d
IA=https://archive.org/download/sucho-id-eif-0000001-print-hist-porchaiv-1790/EIF0000001_PrintHist_Porchaiv_%D0%91%D0%BE%D0%B3%D0%BE%D0%B3%D0%BB%D0%B0%D1%81%D0%BD%D0%B8%D0%BA%20%5B%D0%B7%20%D0%BD%D0%BE%D1%82%D0%B0%D0%BC%D0%B8%5D1790
curl -sSL -o $d/bohohlasnik_1790.pdf "$IA.pdf"
curl -sSL -o $d/bohohlasnik_1790_text.pdf "${IA}_text.pdf"
curl -sSL -o $d/chubynsky_1872_vol3.pdf http://labs.lnu.edu.ua/folklore-studies/wp-content/uploads/sites/3/2016/02/IRGO_Trudy_etn_stat_eksp_Yugo_Zapadnyj_otdel_03_1872.pdf
curl -sSL -o $d/ratzin_kolady_1952.pdf https://mci.archpitt.org/songs/sources/Ratzin_Kolady_1952.pdf
curl -sSL -o $d/mci_nativity_hymnal_2007.pdf https://mci.archpitt.org/sheetmusic/general/NativityHymnal.pdf
curl -sSL -o $d/papp_1969_p136.gif https://mci.archpitt.org/books/PappHymnal/pages/136.gif
curl -sSL -A "Mozilla/5.0" -o $d/nova_radist_stala_1946.jpg "https://upload.wikimedia.org/wikipedia/commons/2/21/Nova_radist_stala_%281946%29.jpg"
# Voznesensky, Церковное пение ... Юго-Западной Руси (1898), vols. 1–2 (translations/voznesensky_translation/):
# azbyka.ru's web text. The 1898 scans («оригинал») and azbyka's text PDFs need an azbyka.ru login.
d=references/voznesensky; mkdir -p $d
curl -sSL -A "Mozilla/5.0" -o $d/voznesensky_v1_azbyka.html https://azbyka.ru/otechnik/Ioann_Voznesenskij/tserkovnoe-penie-pravoslavnoj-yugo-zapadnoj-rusi-po-notno-linejnym-irmologam-xvii-xviii-vekov/
curl -sSL -A "Mozilla/5.0" -o $d/voznesensky_v2_azbyka.html https://azbyka.ru/otechnik/Ioann_Voznesenskij/tserkovnoe-penie-yugo-zapadnoj-rusi-po-irmologam-17-18-vekov-vypusk-2/
# Lovyagin, Богослужебные каноны на греческом, славянском и русском языках (docs/festal_canon_tones.md):
# azbyka.ru's web text, the contents page and chapters 1–18. Its scan («оригинал») needs an azbyka.ru login.
d=references/lovyagin; mkdir -p $d
L=https://azbyka.ru/otechnik/Evgraf_Lovyagin/bogosluzhebnye-kanony-na-grecheskom-slavjanskom-i-russkom-jazykah
curl -sSL -A "Mozilla/5.0" -o $d/lovyagin_00_contents.html "$L/"
i=0
for s in rozhdestvo_khristovo bogoyavlenie sretenie blagoveshchenie nedelya_vaij pascha voznesenie pyatidesyatnitsa preobrazhenie uspenie rozhdestvo_bogoroditsy vozdvizhenie vvedenie kanon_velikij akafist strastnaya_sedmitsa primechanie raznosti; do
  i=$((i+1)); curl -sSL -A "Mozilla/5.0" -o $d/$(printf 'lovyagin_%02d_%s.html' $i $s) "$L/$i"
done
# Valyaev, Vologda edition, Abbreviated Kievan tone 4: the Entry
# canon I irmoi and the «Отверзу уста моя» irmoi, mixed choir, ikliros.com
d=references/tempelgang; mkdir -p $d
for f in irmosy_1-ogo_kanona_vvedeniya_vo_hram__po_napevu_kpl_dlya_smeshannogo_hora otverzu_usta_moya_sokrashchyonnogo_kievskogo_raspeva_dlya_smeshannogo_hora; do
  curl -sSL -A "Mozilla/5.0" -o $d/$f.pdf "https://ikliros.com/sites/default/files/441/$f.pdf"
done
# Not fetched above: Valyaev's Vologda Christmas irmoi № 1 and № 2 (ikliros.com),
# and the simplified Court Obikhod, part I, 1914 (ECMR; when ecmr.fi is down, the Wayback Machine copy)
d=references/kerstmis_irmos; mkdir -p $d
curl -sSL -A "Mozilla/5.0" -o $d/valyaev_vologodskie_1.pdf https://ikliros.com/sites/default/files/441/irmosy_rozhdestva_hristova_vologodskie_dlya_smeshannogo_hora.pdf
curl -sSL -A "Mozilla/5.0" -o $d/valyaev_vologodskie_2.pdf https://ikliros.com/sites/default/files/441/irmosy_rozhdestva_hristova_vologodskie_no_2__dlya_sm._hora.pdf
curl -sSL -A "Mozilla/5.0" -o $d/sobolevsky_vologodskie.pdf https://ikliros.com/sites/default/files/4526/irmosy_rozhdestva_vologodskie_obr._a._sobolevskiy.pdf
d=references/lineage/ecmr; mkdir -p $d
curl -fsSL -A "Mozilla/5.0" -o $d/COb1914.pdf https://ecmr.fi/Scanned_Chantbooks/COb1914.pdf || \
  curl -sSL -o $d/COb1914.pdf 'https://web.archive.org/web/2025id_/https://ecmr.fi/Scanned_Chantbooks/COb1914.pdf'
# The Lavra Irmologion (1982 reissue, parts 2 and 3) and Voznesensky's 1898 scans need an azbyka.ru login: by hand,
# into references/lavra_irmologion/ and references/voznesensky/
# Music of the Liturgy prokeimena and alleluias (docs/prokimen_alleluia_music_sources.md), azbyka.ru's choir library
d=references/prokimny_azbyka; mkdir -p $d
for f in 2023/03/prokimen-na-liturgii-gl.-4-emelyanov 2023/04/prokimen-na-liturgii-davydov 2023/04/prokimen-na-liturgii-gl.-4 \
  2024/09/prokimen_blagoveshheniya_gafarov 2024/09/prokimen_svyatym_gafarov 2024/10/prokimny-raznye 2024/10/prokimnye-dnevnii \
  2024/11/ruchkin-sbornik-prokimny-raznye 2024/12/prokimny-e.-kustovskij 2025/09/pasha-prokimen-degtyareva-4g-smh \
  2025/07/prokimen-glas-1-svyatitelyu-edinomu-4g-smh 2025/07/prokimen-glas-3-myasopustnaya-nedelya-fomy-indikta-4g-smh \
  2025/07/prokimen-glas-4-mucheniczam-i-prepodobnym-zhenam-obshhij-4g-smh 2025/07/prokimen-glas-4-sv-praotecz-otecz-i-torzhestva-pravoslaviya-4g-smh \
  2025/07/prokimen-glas-7-svyashhennomuch-edinomu-prepodobnomuch-i-ispovednikam-obshhij-4g-smh \
  2025/07/prokimen-glas-7-svyatitelyam-prepodobnym-yurodivym-svyashhennomuchenikam-4g-smh 2025/07/prokimen-glas-7-voznesenie-4g-smh \
  2025/07/prokimen-na-nedele-3-sreda-glas-3-4g-smh 2025/07/prokimen-na-nedele-4-chetverg-glas-8-4g-smh 2025/07/prokimen-na-nedele-5-pyatnicza-glas-7-4g-smh \
  2025/09/prokimny-raznye-soloveczkoe-s-isonom-garm-ierod-afanasiya-saveleva-2g 2025/09/prokimnye-dnevnye-liturgii-soloveczkoe-s-isonom-garm-ierod-afanasiya-saveleva-2g \
  2025/09/alliluiya-po-glasam-soloveczkoe-s-isonom-garm-ierod-afanasiya-saveleva-2g 2026/08/prokimny_liturgii_stolp_raspev_perelozh_d_solovyov_3g_zhh \
  2025/10/ledkovskij-sbornik-prokimnov 2025/10/oglavlenie-sbornika-prokimnov-v-garmledkovskogo 2025/10/prokimny-obshhie-i-svyatym \
  2025/10/alliluarii-znamennogo-raspeva-v-garm-ledkovskogo-1-8-glasy; do
  curl -sSL -A "Mozilla/5.0" -o $d/$(basename $f).pdf $A/$f.pdf
done
