#lang racket

(provide nucleotide-counts)

(define (nucleotide-counts nucleotides)
 (sort
  (hash->list
   (foldl
    (lambda (n h) (hash-update h n add1))
    (make-immutable-hash
     (map
      (lambda (c) `(,c . 0))
      (string->list "ACGT")))
    (string->list nucleotides)))
  char<? #:key car))
