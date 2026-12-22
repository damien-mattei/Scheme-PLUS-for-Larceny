# Makefile of the examples of Scheme+ for Larceny
# author: Damien Mattei

# make : converts the Scheme+ files of this directory (*+.scm) in output_files_directory/ (the files *-sweet+.scm ,
#        written in sweet-expressions (SRFI 110) , with sweet-infix2prefix4larceny , the other ones with
#        curly-infix2prefix4larceny) : the programs in <name>+.sps , the library (matrix-by-vectors) of
#        matrix-by-vectors+.scm in matrix-by-vectors.sls ; then compiles the library (matrix-by-vectors.slfasl) and the
#        programs (<name>+.sps.slfasl)
# make sssdyna        : runs the compiled program SssDyna (the subset sum problem)
# make sssdyna-script : runs the converted program (Larceny compiles it in memory)
# make sweet          : runs the compiled program example-sweet (written in sweet-expressions , SRFI 110)
# make sweet-script   : runs the converted program
# make retro          : runs the compiled program of the back propagation v3 (by vectors , translated from Scheme+ for
#                       Racket by the way of Guile and Chez , the library of matrices (matrix-by-vectors) , a record , a
#                       fixed seed) : the networks NOT , XOR and SINE (SINE : 50000 iterations of a network 1-70-70-1)
# make retro-script   : runs the converted program
# make clean
# Scheme+ for Larceny is in the directory SCHEME_PLUS_FOR_LARCENY (make there first : it compiles its libraries and
# writes the larceny to use in .larceny) :
#   make SCHEME_PLUS_FOR_LARCENY=/path/to/Scheme+/for/Larceny
# The benchmarks are in benchmarks/ (benchmarks/run-benchmarks.sh).

SHELL := /bin/bash

# the directory of Scheme+ for Larceny
SCHEME_PLUS_FOR_LARCENY = ..
SP := $(abspath $(SCHEME_PLUS_FOR_LARCENY))

# the Larceny of the make of Scheme+ for Larceny (written in .larceny)
LARCENY ?= $(or $(shell cat $(SP)/.larceny 2>/dev/null),larceny)
export LARCENY

PARSER = $(SP)/curly-infix2prefix4larceny
SWEET_PARSER = $(SP)/sweet-infix2prefix4larceny
RUN = $(SP)/tools/run-program.sh

# sub directory where the converted files and the compiled programs are written
MODULE_DIRECTORY = output_files_directory
MD := $(abspath $(MODULE_DIRECTORY))

# the libraries of the directory (found by Larceny in the file of their name) ; those of Scheme+ are given by the scripts
export LARCENY_LIBRARY_PATH = $(MD)

# the programs (the other Scheme+ files of the directory are libraries)
RETRO = exo_retropropagationNhidden_layers_matrix_v3_by_vectors4larceny+
PROGRAMS = SssDyna+ example-sweet+ $(RETRO)
LIBRARY = $(MODULE_DIRECTORY)/matrix-by-vectors

CONVERTED = $(addprefix $(MODULE_DIRECTORY)/,$(addsuffix .sps,$(PROGRAMS))) $(LIBRARY).sls
COMPILED = $(LIBRARY).slfasl $(addprefix $(MODULE_DIRECTORY)/,$(addsuffix .sps.slfasl,$(PROGRAMS)))

all: $(CONVERTED) $(COMPILED)

$(MODULE_DIRECTORY):
	mkdir $@

# an empty file after an error would stop the next calls of make
.DELETE_ON_ERROR:

# the library of the matrices : (matrix-by-vectors) in the file of its name
$(LIBRARY).sls: matrix-by-vectors+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(PARSER) $< > $@

# a file in sweet-expressions (the rule with the shorter stem is chosen by make)
$(MODULE_DIRECTORY)/%-sweet+.sps: %-sweet+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(SWEET_PARSER) $< > $@

$(MODULE_DIRECTORY)/%+.sps: %+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(PARSER) $< > $@

# the compiled library , more recent than its source by one second at least (Larceny) , compiled again with Scheme+
$(LIBRARY).slfasl: $(LIBRARY).sls $(SP)/.libraries-compiled
	@echo COMPILING $< :
	@sleep 1
	$(SP)/tools/compile-library.sh $<

# a program
$(MODULE_DIRECTORY)/%.sps.slfasl: $(MODULE_DIRECTORY)/%.sps $(LIBRARY).slfasl $(SP)/.libraries-compiled
	@echo COMPILING $< :
	$(SP)/tools/compile-program.sh $<

sssdyna: $(MODULE_DIRECTORY)/SssDyna+.sps.slfasl
	$(RUN) $<

sssdyna-script: $(MODULE_DIRECTORY)/SssDyna+.sps
	$(RUN) $<

sweet: $(MODULE_DIRECTORY)/example-sweet+.sps.slfasl
	$(RUN) $<

sweet-script: $(MODULE_DIRECTORY)/example-sweet+.sps
	$(RUN) $<

retro: $(MODULE_DIRECTORY)/$(RETRO).sps.slfasl
	$(RUN) $<

retro-script: $(MODULE_DIRECTORY)/$(RETRO).sps $(LIBRARY).slfasl
	$(RUN) $<

clean:
	rm -rf $(MODULE_DIRECTORY)

.PHONY: all clean sssdyna sssdyna-script sweet sweet-script retro retro-script
