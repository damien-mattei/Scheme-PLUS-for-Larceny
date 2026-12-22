;; Compiles the libraries given on the command line (files .sls , in the order of their dependencies) , each x.sls in
;; x.slfasl , written again when it exists
;; usage , from the repository (make does it) : tools/run-program.sh tools/compile-libraries.sps library.sls ...
(import (only (rnrs)
	      - and begin car cdr condition-message define display exit for-each guard if lambda let message-condition? newline
	      string-append string-length substring ... _)
	(only (scheme process-context) command-line)
	(only (larceny compiler) compile-library issue-warnings))

(issue-warnings #f)

(define (compile-one f)
  (guard (e (#t (display f) (display " : ")
		(display (if (message-condition? e) (condition-message e) e))
		(newline)
		(exit 1)))
    (compile-library f (string-append (substring f 0 (- (string-length f) 4)) ".slfasl"))))

(for-each compile-one (cdr (command-line)))
(display "libraries compiled") (newline)
