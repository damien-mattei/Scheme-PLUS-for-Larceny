;; larceny-differences.scm : the known differences of Larceny in the tests of Scheme+ (with Racket , the reference)
;; Each entry is (reason form expected actual) , the texts that (tests rackunit) writes for a failed check. A failed check
;; equal to an entry is counted as a known difference of Larceny , not as a failure ; a check that fails with another value
;; is a failure.
;; This file is part of Scheme+ for Larceny

;; (sin 0) and (exp 0) : Larceny gives 0.0 and 1.0 , Racket the exact 0 and 1 (R6RS lets the choice)
(inexact-sin-and-exp-of-zero
 "(* (+ 3 1) (- (* 2 (+ 2 1)) (sin 0)))"
 "24"
 "24.0")
(inexact-sin-and-exp-of-zero
 "(p28-generic -4.0 0)"
 "(0 0.0+2.0i 2)"
 "(0.0 0.0+2.0i 2.0)")

;; (+ x i 1.0) : the generic + of Larceny with three arguments computes (+ x (+ i 1.0)) , Racket and the annotated code
;; compute (fl+ (fl+ x i) 1.0) : the last digit differs with numbers as large as 2^53 ; the annotated code gives the result
;; of Racket
(n-ary-sum-from-the-right
 "(p46-on x i)"
 "(9.00719925474099e15 9.00719925474099e15 -9.0071992547409940e15 9.0071992547409940e15 -1.3510798882111488e16 -1.3510798882111488e16 -6.004799503160661e15 -1.5 -1.5 #t #f #f #t #t 9.00719925474099e15 -1.3510798882111488e16)"
 "(9.00719925474099e15 9.00719925474099e15 -9.0071992547409940e15 9.0071992547409940e15 -1.3510798882111488e16 -1.3510798882111488e16 -6.004799503160661e15 -1.5 -1.5 #t #f #f #t #t 9.007199254740991e15 -1.3510798882111488e16)")
(n-ary-sum-from-the-right
 "(p46-on x i)"
 "(9.007199254740992e15 9.007199254740992e15 9.007199254740991e15 -9.007199254740991e15 9.007199254740992e15 9.007199254740992e15 1.1102230246251565e-16 1.0 1.0 #f #t #f #t #f 9.0071992547409940e15 9.007199254740992e15)"
 "(9.007199254740992e15 9.007199254740992e15 9.007199254740991e15 -9.007199254740991e15 9.007199254740992e15 9.007199254740992e15 1.1102230246251565e-16 1.0 1.0 #f #t #f #t #f 9.007199254740992e15 9.007199254740992e15)")

;; (log -0.0) : the generic log of Larceny gives the complex -inf.0+3.141592653589793i , the fllog of the annotation gives
;; -inf.0 (as Racket for both)
(fllog-of-minus-zero
 "(p43-pos -0.0 +nan.0)"
 "(-0.0 -inf.0+3.141592653589793i 0.0 +nan.0 +nan.0 +nan.0)"
 "(-0.0 -inf.0 0.0 +nan.0 +nan.0 +nan.0)")

;; (/ x 0) , x a flonum , 0 the exact zero : Racket raises exn:fail:contract:divide-by-zero , Larceny returns an infinity or
;; a NaN (as (/ 1.5 0.)) , with and without annotation : the check-exn of the test fails
(no-divide-by-zero-error
 "((λ () (p46-divide-on x i)))"
 "an-error"
 "no-error")

;; (min +nan.0 i) , i an exact integer : the generic min of Larceny returns i for one order of the arguments (the NaN is lost) ,
;; the flmin of the annotation returns +nan.0 , as Racket
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 0.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 1.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 -3.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 9.007199254740992e15 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 -9.007199254740992e15 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")

;; fx+ of R6RS takes two arguments (fx+ of Racket and of Chez takes any number) : the test applies fx+ to a list of four
;; numbers , in the user code (the annotation writes binary fixnum operations for Larceny)
(fx+-two-arguments
 "(fx* (apply fx+ (list 1 2 3 4)) 2)"
 "20"
 "(error (\"fx+: wrong number of arguments: \\n    expected 2  but got 4 \\n\"))")
