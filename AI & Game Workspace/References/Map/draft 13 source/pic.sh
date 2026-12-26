SP="$1"; cat $SP/draft13.luau $SP/read.luau.txt > $SP/read13.luau; cp $SP/read.luau.txt $SP/read12.luau
[ -f $SP/pic12.txt ] || bash $SP/run.sh "$(pwd -W)" $SP/read12.luau $SP/pic12 >/dev/null
bash $SP/run.sh "$(pwd -W)" $SP/read13.luau $SP/pic13 >/dev/null; grep -vE "^[MRJ] " $SP/pic13.txt | head
python $SP/draw.py $SP/photo.html $SP/pic12.txt $SP/pic13.txt
E="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
"$E" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$SP/e1" --window-size=1600,1820 --virtual-time-budget=60000 --screenshot="$SP/one.png" "file:///$SP/photo.html#one" >/dev/null 2>&1
"$E" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$SP/e1" --window-size=1600,992 --virtual-time-budget=60000 --screenshot="$SP/both.png" "file:///$SP/photo.html#both" >/dev/null 2>&1; ls -la $SP/*.png
