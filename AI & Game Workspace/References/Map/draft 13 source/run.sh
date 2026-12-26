# run.sh <repo-like root> <spec> <out>
cd "$1"; python tests/bundle.py "$2" > "$3.luau" && /c/Dev/gridfall/tools/.luau/luau.exe "$3.luau" > "$3.txt" 2>&1; cat "$3.txt"
