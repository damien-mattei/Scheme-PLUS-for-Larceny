;; Translated from Scheme+ for Loko Scheme (repeat-until-for-syntax.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (repeat-until.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ repeat-until) at expansion time (meta in Chez).

(library (Scheme+ repeat-until-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier? ... _)
	(for (only (Scheme+ larceny-datum)
	      syntax->datum) run expand)
	(for (Scheme+ larceny-compat) run expand)
	(for (Scheme+ nfx) run expand))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
