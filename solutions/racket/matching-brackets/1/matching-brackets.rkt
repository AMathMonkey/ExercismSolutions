#lang racket

(provide balanced?)

(define (balanced? str)
  (let/cc return
    (for/fold ([stack (list)] #:result (null? stack)) ([c (in-string str)])
      (case c
        [(#\{ #\[ #\() (cons c stack)]
        [(#\}) (if (or (null? stack) (not (char=? #\{ (car stack)))) (return #f) (cdr stack))]
        [(#\]) (if (or (null? stack) (not (char=? #\[ (car stack)))) (return #f) (cdr stack))]
        [(#\)) (if (or (null? stack) (not (char=? #\( (car stack)))) (return #f) (cdr stack))]
        [else stack]))))
