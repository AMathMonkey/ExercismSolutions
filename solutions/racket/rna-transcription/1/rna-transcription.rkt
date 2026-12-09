#lang racket

(provide to-rna)

(define (to-rna dna)
  (list->string
    (map (lambda (c) (case c [(#\G) #\C] [(#\C) #\G] [(#\T) #\A] [(#\A) #\U])) 
      (string->list dna))))
