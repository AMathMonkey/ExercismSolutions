#lang racket

(provide collatz)

(define (collatz num)
  (when (< num 1) (error))
  (let recur ([n num] [steps 0])
    (if (= 1 n) 
      steps
      (recur (if (even? n) (/ n 2) (add1 (* n 3))) (add1 steps)))))
