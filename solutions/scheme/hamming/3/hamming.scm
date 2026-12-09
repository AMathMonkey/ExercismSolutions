(import (rnrs))

(define (hamming-distance strand-a strand-b)
  (fold-left
    (lambda (result e) (+ result (if e 0 1)))
    0
    (map char=? (string->list strand-a) (string->list strand-b))))
