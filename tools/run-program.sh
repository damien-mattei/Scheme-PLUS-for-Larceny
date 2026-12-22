#!/bin/bash
# Runs a program of Larceny with the libraries of Scheme+ : tools/run-program.sh program.sps [argument ...]
# - Larceny 2.0.1 always writes its banner on the standard output : the first line is removed ;
# - after an error that is not caught , Larceny enters its debugger , that reads the standard input , and its exit code is 0 :
#   the standard input is /dev/null and the exit code is 70 (the debugger ends by "Error while loading" on the standard
#   output , the error itself is on the standard error).
# LARCENY : the Larceny to use (by default the one of make , written in .larceny , else larceny)
# LARCENY_LIBRARY_PATH : other directories of libraries , separated by :
D=$(cd "$(dirname "$0")/.." && pwd)
LARCENY=${LARCENY:-$(cat "$D/.larceny" 2>/dev/null || echo larceny)}
program=$1; shift
"$LARCENY" -r7 -path "$D${LARCENY_LIBRARY_PATH:+:$LARCENY_LIBRARY_PATH}" -program "$program" -- "$@" < /dev/null |
  awk 'NR == 1 && /^Larceny v/ { next } /^Error while loading src\/Build\// { error = 1 } !error { print; fflush() } END { exit error ? 70 : 0 }'
codes=("${PIPESTATUS[@]}")
[ "${codes[1]}" -ne 0 ] && exit "${codes[1]}"
exit "${codes[0]}"
