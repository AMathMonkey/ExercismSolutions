(defpackage :collatz-conjecture
  (:use :cl)
  (:export :collatz))

(in-package :collatz-conjecture)

(defun collatz (n)
  (and (plusp n) (integerp n)
    (loop with val = n 
     for steps from 0
     until (= val 1)
     if (evenp val) do (setf val (/ val 2))
     else do (setf val (1+ (* 3 val)))
     finally (return steps))))
