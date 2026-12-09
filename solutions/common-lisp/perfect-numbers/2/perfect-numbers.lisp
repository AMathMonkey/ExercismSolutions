(defpackage :perfect-numbers
  (:use :cl)
  (:export :classify))

(in-package :perfect-numbers)

(defun aliquot-sum (n)
  (flet ((coalesce (x) (if (= x n) 0 x)))
    (loop for factor? from 1 to (isqrt n)
     for quotient = (/ n factor?)
     if (integerp quotient)
     sum (+ (coalesce factor?) (coalesce quotient)))))

(defun classify (n)
  (when (plusp n)
    (let ((a (aliquot-sum n)))
      (cond
        ((> a n) "abundant")
        ((= a n) "perfect")
        (t "deficient")))))
