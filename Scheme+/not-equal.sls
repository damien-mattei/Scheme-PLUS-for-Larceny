;; Translated from Scheme+ for Loko Scheme (not-equal.sls) for Larceny.
;; Translated from Scheme+ for Chez Scheme (not-equal.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (not-equal.rkt) for Guile.



(library (Scheme+ not-equal)

  (export
	<>
	≠
	fx≠
	fl≠)

  (import
	(only (rnrs)
	      = begin define define-syntax identifier? lambda not syntax syntax-case syntax-rules ... _)
	(for (only (Scheme+ larceny-names)
	      fl= fx=) run expand)
	(for (Scheme+ larceny-compat) run expand))


   ; or flonums

  


;; not equal operator for numbers

;; scheme@(guile-user)> (<> 1 2)
;; #t
;; scheme@(guile-user)> {1 <> 2}
;; #t
;; scheme@(guile-user)> {1 <> 1}
;; #f


;; Macros : called with two arguments , the code is in the program ; as a value (or with other arguments) , the name is the procedure.
(define-syntax define-not-equal
  (syntax-rules ()
    ((_ name procedure equal)
     (begin
       (define (procedure x y)
	 (not (equal x y)))
       (define-syntax name
	 (lambda (stx)
	   (syntax-case stx ()
	     ((_ a b) #'(not (equal a b)))
	     ((_ . args) #'(procedure . args))
	     (id (identifier? #'id) #'procedure))))))))

(define-not-equal <> <>-procedure =)

(define-not-equal ≠ ≠-procedure =)

;; specialized versions of ≠ (and <>) for fixnums and flonums
(define-not-equal fx≠ fx≠-procedure fx=)

(define-not-equal fl≠ fl≠-procedure fl=)





 ; end library

) ; end library
