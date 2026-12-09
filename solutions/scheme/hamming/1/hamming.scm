(import (rnrs))

(define (hamming-distance strand-a strand-b)
  (when (not (= (string-length strand-a) (string-length strand-b))) (error))
  (length 
   (filter identity 
     (map (lambda (c1 c2) (not (char=? c1 c2))) (string->list strand-a) (string->list strand-b)))))
