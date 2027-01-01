python3 mkdata.py; i=0
for g in "55 61 62" "64 65 66 67 68" "69 70 71 72" "73 74 76" "77 78" "79 80" "81" "82" "83" "84" "85" "86" "87" "88"; do i=$((i+1)); python3 sfcmp.py g$i.png ${=g} 2>&1 | grep error; done; identify -format '%f %wx%h\n' g?.png g??.png
