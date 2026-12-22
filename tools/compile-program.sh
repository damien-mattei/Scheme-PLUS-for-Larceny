#!/bin/bash
# Compiles a program of Larceny with the libraries of Scheme+ : tools/compile-program.sh program.sps writes program.sps.slfasl ,
# then : tools/run-program.sh program.sps.slfasl [argument ...]
# LARCENY : the Larceny to use (by default the one of make , written in .larceny , else larceny) ; compile-larceny is a script
# for scheme-script , both in the directory of larceny
# LARCENY_LIBRARY_PATH : other directories of libraries , separated by :
D=$(cd "$(dirname "$0")/.." && pwd)
LARCENY=${LARCENY:-$(cat "$D/.larceny" 2>/dev/null || echo larceny)}
B=$(dirname "$(command -v "$LARCENY")")
W=$PWD
cd "$(dirname "$1")" || exit 1
n=$(basename "$1")
options=(-I "$D")
IFS=: read -r -a others <<< "$LARCENY_LIBRARY_PATH"
for d in "${others[@]}"; do [ -n "$d" ] && options+=(-I "$(cd "$W" && cd "$d" && pwd)"); done
PATH="$B:$PATH" "$B/compile-larceny" "${options[@]}" -o "$n.run" "$n" < /dev/null
rm -f "$n.run" # the script written by compile-larceny : it does not give the libraries
[ -s "$n.slfasl" ]
