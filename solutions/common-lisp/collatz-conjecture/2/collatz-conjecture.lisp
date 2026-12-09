(defpackage :collatz-conjecture
  (:use :cl)
  (:export :collatz))

(in-package :collatz-conjecture)

(defun collatz (n)
  (and (plusp n) (integerp n)
    (loop with val = n 
     until (= val 1)
     count t
     do (setf val (if (evenp val) (/ val 2) (1+ (* 3 val)))))))
