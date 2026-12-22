#!/bin/bash
# run-benchmarks.sh : the benchmarks of Scheme+ for Larceny (translated from examples/benchmarks of Scheme+ for Chez) :
# the four programs written five times (bench-scheme.sps , bench-scheme+.scm , bench-annotated+.scm , bench-infix+.scm ,
# bench-infix-annotated+.scm) , the files of Scheme+ converted by curly-infix2prefix4larceny , each program compiled , then
# run one after the other ; a table of the times (the median of 7 times in ms , bench-common.sls) by benchmark and
# version , and the check that all the versions give the same results.
# Usage : ./run-benchmarks.sh [directory]   (the converted and compiled programs are kept in the directory , by
# default .bench in this directory) ; to run on a machine at rest.
B=$(cd "$(dirname "$0")" && pwd)
R=$(cd "$B/../.." && pwd)                 # the directory of Scheme+ for Larceny
LARCENY=${LARCENY:-$(cat "$R/.larceny" 2>/dev/null || echo larceny)}
export LARCENY
T=${1:-$B/.bench}
mkdir -p "$T"
VERSIONS="bench-scheme bench-scheme+ bench-annotated+ bench-infix+ bench-infix-annotated+"
cp "$B/bench-common.sls" "$B/bench-scheme.sps" "$T/"
for v in $VERSIONS; do
  case $v in
    *+) "$R/curly-infix2prefix4larceny" "$B/$v.scm" > "$T/$v.sps" 2> "$T/$v.conv.log" || { cat "$T/$v.conv.log"; echo "$v : the conversion failed"; exit 1; } ;;
  esac
done
sleep 1 # a compiled library must be more recent than its source by one second at least (Larceny)
"$R/tools/compile-library.sh" "$T/bench-common.sls" > "$T/common.log" 2>&1 || { cat "$T/common.log"; exit 1; }
export LARCENY_LIBRARY_PATH=$T
for v in $VERSIONS; do
  (cd "$T" && "$R/tools/compile-program.sh" "$v.sps" > "$v.compile.log" 2>&1) &
done
wait
for v in $VERSIONS; do
  [ "$T/$v.sps.slfasl" -nt "$T/$v.sps" ] || { cat "$T/$v.compile.log"; echo "$v : the compilation failed"; exit 1; }
done
: > "$T/times.txt"
for v in $VERSIONS; do
  "$R/tools/run-program.sh" "$T/$v.sps.slfasl" >> "$T/times.txt" || exit 1
done
echo "$("$LARCENY" -help < /dev/null | head -1 | cut -d" " -f1,2) , compiled (times in ms) :"
awk -F' ; ' '
  { if (!($2 in seen)) { seen[$2] = 1; b[++nb] = $2 }
    if (!($1 in seenv)) { seenv[$1] = 1; v[++nv] = $1 }
    t[$2, $1] = $3 ; r[$2, $1] = $4 }
  END {
    for (i = 1; i <= nb; i++) {
      printf "  %s :\n", b[i]; same = "#t"
      for (j = 1; j <= nv; j++) { printf "    %-26s %6d\n", v[j], t[b[i], v[j]]; if (r[b[i], v[j]] != r[b[i], v[1]]) same = "#f" }
      printf "    same results : %s (%s)\n", same, r[b[i], v[1]]
    } }' "$T/times.txt"
