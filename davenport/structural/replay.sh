#!/bin/sh
# Checks the saved certificates, then independently regenerates the offsets.
set -eu
cd "$(dirname "$0")"
build=$(mktemp -d ./replay.XXXXXXXX)
cleanup() {
    rm -f "$build/covers" "$build/rows.txt" "$build/check.txt"
    rmdir "$build"
}
trap cleanup EXIT
python3 check.py > "$build/check.txt"
cmp verified.txt "$build/check.txt"
cat "$build/check.txt"
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra covers.cpp -o "$build/covers"
for n in 19 24 29; do
    "$build/covers" < "../enumeration/S$n.txt" > "$build/rows.txt"
    cmp "C$n.txt" "$build/rows.txt"
    printf 'C%s reproduced.\n' "$n"
done
