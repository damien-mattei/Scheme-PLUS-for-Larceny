;; Translated from Scheme+ for Loko Scheme (bracket-apply-for-syntax.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (bracket-apply.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ bracket-apply) at expansion time (meta in Chez).

(library (Scheme+ bracket-apply-for-syntax)

  (export
	typed-indexes)

  (import
	(only (rnrs)
	      * + - / begin cons define fx* fx+ fx- list quote syntax ... _)
	(for (only (Scheme+ larceny-names)
	      fxquotient) run expand)
	(for (Scheme+ larceny-compat) run expand)
	(for (Scheme+ parse-square-brackets) run expand)
	(for (Scheme+ for-next-step) run expand)
	(for (Scheme+ array) run expand)
	(for (Scheme+ slice) run expand)
	(for (Scheme+ overload) run expand)
	(for (Scheme+ block) run expand))

;; the indexes between [ ] , parsed as by $bracket-apply-vector$ (an infix expression in [ ] : {v[i + 1]})
  (define (typed-indexes arg-brackets)
    (parse-square-brackets-arguments-lister-syntax arg-brackets
                                                   (list (cons '* #'fx*)
                                                         (cons '- #'fx-)
                                                         (cons '+ #'fx+)
                                                         (cons '/ #'fxquotient))))

) ; end library
