(defmodule collatz-conjecture
  (export (steps 1)))

(defun steps 
  ((x) (when (< x 1)) (error 'badarg))
  ((x) (steps x 0)))

(defun steps 
  ((1 acc) acc)
  ((x acc) (when (== 0 (rem x 2))) (steps (div x 2) (+ acc 1)))
  ((x acc) (steps (+ (* x 3) 1) (+ acc 1))))
