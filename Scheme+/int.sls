;; Translated from Scheme+ for Loko Scheme (int.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (int.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (int.rkt) for Guile.

(library (Scheme+ int)

  (export
	int)

  (import
	(only (rnrs)
	      define truncate ... _)
	(only (rnrs r5rs) inexact->exact)
	(for (Scheme+ larceny-compat) run expand))


  


;; (int -3.7)
;; -3
(define (int x)
  (inexact->exact (truncate x)))

) ; end library
