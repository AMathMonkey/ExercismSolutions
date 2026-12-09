(import (rnrs))

(define (hamming-distance strand-a strand-b)
  (when (not (= (string-length strand-a) (string-length strand-b))) (error))
  (fold-left
    (lambda (result e) (+ result (if e 0 1)))
    0
    (map char=? (string->list strand-a) (string->list strand-b))))
