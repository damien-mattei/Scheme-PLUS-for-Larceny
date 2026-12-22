#!/bin/bash
# Compiles libraries of Larceny that import the libraries of Scheme+ : tools/compile-library.sh library.sls ... writes
# library.slfasl next to each one ; the libraries are given in the order of their dependencies
# LARCENY : the Larceny to use (by default the one of make , written in .larceny , else larceny)
# LARCENY_LIBRARY_PATH : other directories of libraries , separated by :
T=$(cd "$(dirname "$0")" && pwd)
exec "$T/run-program.sh" "$T/compile-libraries.sps" "$@"
