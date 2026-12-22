# Scheme+ for Larceny
#
# make       : compiles the libraries of Scheme+ (Scheme+/*.sls and the root Scheme+.sls , the library (Scheme+)) and of
#              its parsers (SRFI-105/*.sls , SRFI-110/kernel.sls) : each x.sls in x.slfasl , that Larceny loads (without
#              them a program runs also , but Larceny compiles the libraries again in memory at each run : 15 s)
# make test  : the tests (tests/run-tests.sh) : each test converted , then run by larceny ; then the test suite of the
#              sweet-expression reader ; the known differences of Larceny are counted apart
#              (tests/larceny-differences.scm)
# make test-compiled : the same , each test compiled by compile-larceny and run
# make examples : converts and compiles the examples (examples/Makefile)
# make clean : removes what make , the tests and the examples wrote
#
# A program in Scheme+ (curly infix) is converted by the parser (SRFI 105) , a script that runs larceny :
#   ./curly-infix2prefix4larceny program+.scm > program.sps
# and a program in sweet-expressions (SRFI 110) by ./sweet-infix2prefix4larceny program-sweet+.scm > program.sps
# A program in prefix Scheme+ is run by one of :
#   tools/run-program.sh program.sps
#   larceny -r7 -path /path/to/Scheme-PLUS-for-Larceny -program program.sps
# or compiled , then run :
#   tools/compile-program.sh program.sps
#   tools/run-program.sh program.sps.slfasl
#
# LARCENY is the Larceny to use , version 2.0 or later (make LARCENY=/path/to/larceny) : by default the one of the
# previous make (written in .larceny , where the scripts of the parsers , of the tests and of the examples find it) ,
# else larceny ; another Larceny given by LARCENY compiles the libraries again.

LARCENY ?= $(or $(shell cat .larceny 2>/dev/null),larceny)

# the version of LARCENY , checked (except for make clean) , in the first line that it always writes
ifneq ($(MAKECMDGOALS),clean)
LARCENY_VERSION := $(shell $(LARCENY) -help < /dev/null 2>/dev/null | sed -n '1s/^Larceny v\([0-9][0-9.]*\).*/\1/p')
ifneq ($(shell v='$(LARCENY_VERSION)' && maj=$${v%%.*} && [ "$$maj" -ge 2 ] 2>/dev/null && echo ok),ok)
$(error Scheme+ for Larceny needs Larceny 2.0 or later : '$(LARCENY)' gives the version '$(LARCENY_VERSION)' ; give the path of a Larceny 2.0 : make LARCENY=/path/to/larceny)
endif
endif

# the libraries of Scheme+ , from the leaves to the root ; x-for-syntax : the procedures used by the macros of x at
# expansion time (meta in Chez) ; overload-runtime : the state of the overloaded procedures
ORDER = larceny-names larceny-datum larceny-syntax larceny-compat larceny-known-names larceny-library-exports match \
	srfi-9 while-do when-unless syntax \
	square-and-cubic-root source-locations slice set-values-plus return replace recursive-apply not-equal \
	multiply modulo map-nested little-greater-or-equal list int insert increment flonum-fixnum factorial \
	exponentiation exponential disjunction defvar declare conjunction condx-for-syntax condx block bitwise atom \
	alternating-parameters overload-runtime overload-for-syntax overload infix lambda+-for-syntax lambda+ \
	def-function range operators-list for-next-step-for-syntax for-next-step if-parser superscript program-type \
	operators array if-then-else type superscript-parser plus-minus-parser parser-declarations n-arity \
	infix-prefix infix-prefix-postfix in-equalities pratt-infix-parser infix-with-precedence-to-prefix \
	parse-square-brackets nfx care-of-quotes bracket-apply-for-syntax bracket-apply repeat-until-for-syntax \
	repeat-until defun def-for-syntax def def-nfx assignment

# the libraries of the parser (SRFI 105) , the reader of SRFI 110 , in the order of their dependencies , and the library
# of the tests
PARSER_ORDER = SRFI-105/scheme-types SRFI-105/racket-types SRFI-105/loops SRFI-105/SRFI-105-curly-infix SRFI-105/annot+ \
	SRFI-105/parser-common SRFI-110/kernel tests/rackunit

LIBRARY_FILES = $(patsubst %,Scheme+/%.sls,$(ORDER)) Scheme+.sls $(patsubst %,%.sls,$(PARSER_ORDER))

all: .larceny .libraries-compiled

# the full path of LARCENY , for the next make and the scripts , rewritten only when it changes (then the libraries are
# compiled again)
.larceny: FORCE
	@p=$$(command -v $(LARCENY)) || { echo "$(LARCENY) not found" ; exit 1 ; } ; \
	  p=$$(cd $$(dirname $$p) && pwd)/$$(basename $$p) ; \
	  [ "$$(cat $@ 2>/dev/null)" = "$$p" ] || echo "$$p" > $@

# all the libraries together , in their order : Larceny refuses a library compiled with another build of a library that it
# imports ; a compiled library must be more recent than its source by one second at least (sleep : after a git clone)
.libraries-compiled: $(LIBRARY_FILES) .larceny
	@sleep 1
	LARCENY=$(LARCENY) tools/compile-library.sh $(LIBRARY_FILES)
	@touch .libraries-compiled

test: all
	LARCENY=$(LARCENY) tests/run-tests.sh

test-compiled: all
	LARCENY=$(LARCENY) tests/run-tests.sh --compiled

examples: all
	$(MAKE) -C examples LARCENY=$(LARCENY)

clean:
	rm -f .larceny .libraries-compiled Scheme+.slfasl Scheme+/*.slfasl SRFI-105/*.slfasl SRFI-110/*.slfasl tests/*.slfasl
	rm -rf tests/.out examples/output_files_directory examples/benchmarks/.bench

FORCE:

.PHONY: all test test-compiled examples clean FORCE
