;; Translated from Scheme+ for Loko Scheme (modulo.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (modulo.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (modulo.rkt) for Guile.



(library (Scheme+ modulo)

  (export
	%
	orig-%)

  (import
	(only (rnrs)
	      define ... _)
	(only (rnrs r5rs) modulo)
	(for (Scheme+ larceny-compat) run expand))


  


  (define % modulo)
  (define orig-% modulo)
  




 ;  end library

) ; end library
