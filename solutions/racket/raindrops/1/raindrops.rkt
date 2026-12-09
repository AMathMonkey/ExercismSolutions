#lang racket

(provide convert)

(define mappings '((3 . "Pling") (5 . "Plang") (7 . "Plong")))

(define (convert number)
  (let ([s (string-join (map cdr (filter (lambda (m) (zero? (remainder number (car m)))) mappings)) "")])
    (if (non-empty-string? s) s (number->string number))))
