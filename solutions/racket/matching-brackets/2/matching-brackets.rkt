#lang racket

(provide balanced?)

(define (balanced? str)
  (let ([paired
          (lambda (stack c ret)
            (if (or (null? stack) (not (char=? c (car stack)))) (ret #f) (cdr stack)))])
    (let/cc ret
      (for/fold ([stack (list)] #:result (null? stack)) ([c (in-string str)])
        (case c
          [(#\{ #\[ #\() (cons c stack)]
          [(#\}) (paired stack #\{ ret)]
          [(#\]) (paired stack #\[ ret)]
          [(#\)) (paired stack #\( ret)]
          [else stack])))))
