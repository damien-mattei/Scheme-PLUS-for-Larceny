#!/bin/bash
# run-tests.sh : the tests of Scheme+ for Larceny
# each tests/<name>+.scm (Scheme+) is converted by curly-infix2prefix4larceny (sweet-infix2prefix4larceny for the files
# <name>-sweet+.scm , written in sweet-expressions) , then run by larceny as a program (default) or compiled by compile-larceny
# and run (--compiled) , 4 tests at the same time ; the failed checks are printed (tests/rackunit.sls) , then the counts of each
# test ; the known differences of Larceny (tests/larceny-differences.scm) are counted apart. Then the test suite of the
# sweet-expression reader (run-sweet-testsuite.sps) when all the tests are run.
# Usage : tests/run-tests.sh [--compiled] [name ...]   (default : all the tests)
# LARCENY : the Larceny to use (by default the one of make , written in .larceny) ; compile-larceny is in the same directory
R=$(cd "$(dirname "$0")/.." && pwd)
LARCENY=${LARCENY:-$(cat "$R/.larceny" 2>/dev/null || echo larceny)}
mode=program
[ "$1" = --compiled ] && { mode=compiled; shift; }
OUT=$R/tests/.out
mkdir -p "$OUT"
export R LARCENY OUT mode
one() {
  local n=$1 parser program
  if [ $n = run-sweet-testsuite ]; then
    cp "$R/tests/run-sweet-testsuite.sps" "$R/tests/sweet-testsuite.txt" "$OUT/"
  else
    case $n in *-sweet) parser=sweet-infix2prefix4larceny ;; *) parser=curly-infix2prefix4larceny ;; esac
    (cd "$R/tests" && "$R/$parser" $n+.scm > "$OUT/$n.sps" 2> "$OUT/$n.err") || { echo "$n : conversion failed" ; tail -5 "$OUT/$n.err" ; return 1 ; }
  fi
  program=$OUT/$n.sps
  if [ $mode = compiled ]; then
    rm -f "$program.slfasl"
    (cd "$OUT" && "$R/tools/compile-program.sh" $n.sps > $n.comp 2>&1)
    program=$program.slfasl
    [ -s "$program" ] || { echo "$n : compilation failed" ; grep -v '^$' "$OUT/$n.comp" | head -6 ; return 1 ; }
  fi
  (cd "$R/tests" && "$R/tools/run-program.sh" "$program")
}
export -f one
names="$*"
[ -z "$names" ] && names="$(cd "$R/tests" && ls *+.scm | sed 's/+\.scm$//') run-sweet-testsuite"
run() { one $1 > "$OUT/$1.out" 2>&1; echo $? > "$OUT/$1.exit"; }
export -f run
echo $names | tr ' ' '\n' | xargs -P 4 -I{} bash -c 'run {}'
status=0
for n in $names; do
  if [ $n = run-sweet-testsuite ]; then grep "tests ," "$OUT/$n.out" || cat "$OUT/$n.out"; else cat "$OUT/$n.out"; fi
  [ "$(cat "$OUT/$n.exit")" = 0 ] || { echo "$n : exit code $(cat "$OUT/$n.exit")"; status=1; }
done
exit $status
