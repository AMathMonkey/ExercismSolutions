#lang racket

(provide armstrong-number?)

(define (integer->digits n)
  (map (lambda (d) (- (char->integer d) (char->integer #\0))) 
    (string->list (number->string n))))

(define (armstrong-number? n)
  (let ([digits (integer->digits n)])
    (= n (foldl + 0 (map (curryr expt (length digits)) digits)))))
