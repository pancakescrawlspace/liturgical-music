cd "$(dirname "$0")/.." || exit 1
typst compile --font-path fonts --font-path ../metallov_osmoglasie_translation/fonts --font-path ../metallov_translation/fonts azbuka_en.typ || exit 1
pdfinfo azbuka_en.pdf | grep Pages
O=$(mktemp -d); pdftoppm -r ${3:-75} -f $1 -l $2 -png azbuka_en.pdf $O/o; magick montage $O/o-*.png -tile ${4:-6}x -geometry +5+5 -background gray $O/all.png; echo $O/all.png
