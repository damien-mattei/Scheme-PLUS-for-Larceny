;; Translated from Scheme+ for Loko Scheme (lambda+-for-syntax.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (lambda+.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ lambda+) at expansion time (meta in Chez).

(library (Scheme+ lambda+-for-syntax)

  (export
	uses-symbol?)

  (import
	(only (rnrs)
	      begin car cdr define else eq? or pair? vector->list vector? ... _)
	(for (Scheme+ larceny-compat) run expand)
	(for (Scheme+ return) run expand))

(define (uses-symbol? sym d)
	    (cond ((eq? d sym) #t)
		  ((pair? d) (or (uses-symbol? sym (car d))
				 (uses-symbol? sym (cdr d))))
		  ((vector? d) (uses-symbol? sym (vector->list d)))
		  (else #f)))

) ; end library
