#lang racket

(provide hamming-distance)

(define (hamming-distance source target)
  (count (negate char=?) (string->list source) (string->list target)))
