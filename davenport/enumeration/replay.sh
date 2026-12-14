#!/bin/sh
# Run in this directory. Only the temporary build directory is modified.
set -eu
cd "$(dirname "$0")"
build=$(mktemp -d ./replay.XXXXXXXX)
cleanup() {
    rm -f "$build/scan" "$build/result.txt" "$build/result.log"
    rmdir "$build"
}
trap cleanup EXIT

"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra scan.cpp -o "$build/scan"
for n in 19 24 29; do
    "$build/scan" "$n" > "$build/result.txt" 2> "$build/result.log" || {
        cat "$build/result.log" >&2
        exit 1
    }
    cmp "S$n.txt" "$build/result.txt"
    cmp "S$n.log" "$build/result.log"
    printf 'S%s reproduced. ' "$n"
    tail -1 "$build/result.log"
done
