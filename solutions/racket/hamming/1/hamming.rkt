#lang racket

(provide hamming-distance)

(define (hamming-distance source target)
  (count (lambda (p) (not (char=? (car p) (cdr p)))) 
    (map cons (string->list source) (string->list target))))
