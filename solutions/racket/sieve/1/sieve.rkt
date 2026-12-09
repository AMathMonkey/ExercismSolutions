#lang racket

(provide primes)

(define (primes limit)
 (let ([marks (make-vector (add1 limit) false)])
  (for ([i (in-inclusive-range 2 limit)])
   (unless (vector-ref marks i)
    (for ([j (in-inclusive-range (* i 2) limit i)])
     (vector-set! marks j #t))))
  (sequence->list (sequence-filter (negate (curry vector-ref marks)) (in-inclusive-range 2 limit)))))
