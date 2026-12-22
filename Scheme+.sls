;; Translated from Scheme+ for Loko Scheme (Scheme+.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (Scheme+.scm) for Loko Scheme.
;; deprecated libraries def+ , lambda-x and rec+ ; exports λ , define-syntax-rule and the arrays of SRFI 25 (chez-compat).

;; Translated from Scheme+ for Racket (Scheme+.rkt) for Guile.

;; This file is part of Scheme+

;; Copyright 2023-2025 Damien MATTEI

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;; version 23.0

;; use: (use-modules (Scheme+))

;; in case of rare bug (only when modifying the language itself, so not for user but developers of Scheme+) like 'undefined something'
;; which is defined and provided remove all the 'compiled' directories from Scheme+ and restart Racket
;; this is not a Scheme+ bug but a Racket bug !


(library (Scheme+)

  (export
	λ define-syntax-rule ; Chez : Racket and Guile have them , Chez not (given by chez-compat)
	shape make-array array? array-rank array-start array-end array-ref array-set! ; Chez : the arrays of SRFI 25 that [ ] reads (chez-compat ; Guile and Kawa : in their core)
	def
	return
	return-rec
	define+
	lambda+
	defun
	<+
	+>
	⥆
	⥅
	:+
	+:
	declare
	$>
	$+>
	begin-def
	:
	$nfx$
	$bracket-apply$
	$bracket-apply-vector$
	$bracket-apply-string$
	$bracket-apply-vector-natural$
	$bracket-apply-vector-integer$
	$bracket-apply-string-natural$
	$bracket-apply-string-integer$
	$bracket-apply-hash-table$
	$bracket-apply-array$
	$bracket-apply-overloaded$
	<-
	->
	<-vector-vector*
	<-string-string*
	←
	→
	:=
	=:
	:=>
	<v
	v>
	⇜
	⇝
	for
	continue
	break
	for-basic
	for-next
	for-basic/break
	for-basic/break-cont
	for/break-cont
	for-each-in
	condx
	repeat
	<>
	≠
	fx≠
	fl≠
	≤
	≥
	**
	%
	<<
	>>
	&
	∣
	^
	·
	×
	~
	√
	∛
	&&
	∣∣
	int
	!
	overload-procedure
	require-overload-procedure
	define-overload-operator
	overload-operator
	define-overload-existing-operator
	define-overload-existing-operator-annot
	require-overload-operator
	overload-unary-operator
	require-overload-unary-operator
	define-overloaded-operator
	overload-existing-operator
	define-overload-n-ary-associative-operator
	overload-n-ary-operator
	define-overload-existing-n-ary-associative-operator
	define-overload-existing-n-ary-associative-operator-annot
	overload-existing-n-ary-operator
	overload-square-brackets
	require-overload-square-brackets
	find-getter-for-overloaded-square-brackets
	find-setter-for-overloaded-square-brackets
	!*prec-generic-infix-parser-runtime
	infix-operators-lst-for-parser
	declare-postfix-operator
	declare-prefix-operator
	declare-literal
	type
	orig-*
	orig--
	orig-·
	orig-×
	orig-/
	orig-**
	orig-expt
	orig-+
	orig-%
	orig-<
	orig->
	orig-<=
	orig->=
	orig-=
	orig-≠
	orig-<>
	flabs
	flmin
	flmax
	flsin
	flcos
	fltan
	flatan
	flexp
	flsqrt
	fllog
	flexpt
	flfloor
	flceiling
	flround
	fltruncate
	fl+
	fl-
	fl*
	fl/
	fl<
	fl>
	fl<=
	fl>=
	fl=
	fx+
	fx-
	fx*
	fxquotient
	fxmodulo
	fxnot
	fxremainder
	fxabs
	fxmin
	fxmax
	fx->fl
	fx<
	fx>
	fx<=
	fx>=
	fx=
	fl+/fx
	fx/fl+
	fl-/fx
	fx/fl-
	fl*/fx
	fx/fl*
	fl//fx
	fx/fl/
	flmin/fx
	fx/flmin
	fl</fx
	fx/fl<
	fl>/fx
	fx/fl>
	fl<=/fx
	fx/fl<=
	fl>=/fx
	fx/fl>=
	fl=/fx
	fx/fl=
	fl≠/fx
	fx/fl≠
	ANNOTATION-ON
	ANNOTATION-OFF
	LOOPS-ON
	LOOPS-OFF
	:print-type
	ℕ
	ℤ
	ℝ
	ℚ
	ℂ
	ℝ⁺
	ℤ*
	ℕ*
	||
	in-range
	reversed
	rest
	define-overload-procedure
	define-overload-existing-procedure
	overload-existing-procedure
	overload-function
	define-overload-n-arity-operator
	define-overload-existing-n-arity-operator
	overload-n-arity-operator
	overload-existing-n-arity-operator
	when
	unless
	define
	if
	do
	while)

  (import
	(only (rnrs)
	      begin display fl* fl+ fl- fl/ flabs flatan flceiling flcos flexp flexpt flfloor fllog flmax flmin
	      flround flsin flsqrt fltan fltruncate fx* fx+ fx- fxmax fxmin fxnot newline string-append ... _)
	(rename (only (rnrs) * + - / < <= = > >= expt)
	      (- orig--) (= orig-=) (< orig-<) (>= orig->=) (expt orig-expt) (/ orig-/) (> orig->) (+ orig-+) (* orig-*) (<= orig-<=))
	(for (only (Scheme+ larceny-names) void) run expand)
	(for (only (Scheme+ larceny-names)
	      fl< fl<= fl= fl> fl>= fx< fx<= fx= fx> fx>= fxabs fxmodulo fxquotient fxremainder) run expand)
	(for (except (Scheme+ larceny-compat) do) run expand)
	(for (Scheme+ def) run expand)
	(for (Scheme+ defvar) run expand)
	(for (Scheme+ def-nfx) run expand)
	(for (Scheme+ declare) run expand)
	(for (Scheme+ block) run expand)
	(for (Scheme+ return) run expand)
	(for (Scheme+ lambda+) run expand)
	(for (Scheme+ defun) run expand)
	(for (Scheme+ slice) run expand)
	(for (Scheme+ bracket-apply) run expand)
	(for (Scheme+ assignment) run expand)
	(for (Scheme+ nfx) run expand)
	(for (Scheme+ if-then-else) run expand)
	(for (Scheme+ for-next-step) run expand)
	(for (Scheme+ condx) run expand)
	(for (Scheme+ while-do) run expand)
	(for (Scheme+ repeat-until) run expand)
	(for (Scheme+ not-equal) run expand)
	(for (Scheme+ exponentiation) run expand)
	(for (Scheme+ bitwise) run expand)
	(for (Scheme+ modulo) run expand)
	(for (Scheme+ multiply) run expand)
	(for (Scheme+ little-greater-or-equal) run expand)
	(for (Scheme+ conjunction) run expand)
	(for (Scheme+ disjunction) run expand)
	(for (Scheme+ square-and-cubic-root) run expand)
	(for (Scheme+ int) run expand)
	(for (Scheme+ overload) run expand)
	(for (Scheme+ infix-with-precedence-to-prefix) run expand)
	(for (Scheme+ operators-list) run expand)
	(for (Scheme+ factorial) run expand)
	(for (only (Scheme+ parser-declarations) declare-postfix-operator declare-prefix-operator declare-literal) run expand)
	(for (Scheme+ type) run expand)
	(for (Scheme+ flonum-fixnum) run expand)
	(for (rename (only (Scheme+ multiply) · ×) (· orig-·) (× orig-×)) run expand)
	(for (rename (only (Scheme+ exponentiation) **) (** orig-**)) run expand)
	(for (rename (only (Scheme+ not-equal) ≠ <>) (≠ orig-≠) (<> orig-<>)) run expand)
	(for (only (Scheme+ range) in-range reversed) run expand)
	(for (only (Scheme+ larceny-compat) rest) run expand)) ; the do of Scheme+ (while-do) is exported

   ; the types nonzero-fixnum? and positive-fixnum? , reserved names


  

   ; end import



  ;; Chez : the version of Scheme+ (in Racket it is read in info.rkt)
  (define version "23.0")

  (define verbose #f) ; otherwise make garbage in curly-infix2prefix4racket
  
  (define dummy-expr-1 (begin (when verbose
    (newline)
    (display (string-append "Scheme+ v" version " by Damien Mattei.")) (newline)
    (newline)) (void)))


  


;; Guile : the names of the previous versions of Scheme+ for Guile , kept for the programs written for them

(define || ∣∣) ; the procedure or (∣∣ is U+2223 , | is reserved in Racket)


;; when and unless with definitions allowed in the body : the ones of (Scheme+ racket-compat)



 ; end library


;; note: under Linux and on a PC (french) keyboard superscript characters
;; can be generated with the keystroke sequence: ^ n where n is  a number or sign
;; under MacOS the keystroke sequence is : Command Shift + n (you really need to type + key for superscript)

;; Using the text editor vim, one can produce subscripted and superscripted numbers by using the digraphs control-k-ns for subscription and control-k-nS for superscription, where n is an Arabic numeral.

) ; end library
