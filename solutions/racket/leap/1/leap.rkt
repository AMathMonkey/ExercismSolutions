#lang racket

(provide leap-year?)

(define (divisor? n cand) 
  (zero? (remainder n cand)))

(define (leap-year? year)
  (and 
    (divisor? year 4)
    (or (not (divisor? year 100)) (divisor? year 400))))
