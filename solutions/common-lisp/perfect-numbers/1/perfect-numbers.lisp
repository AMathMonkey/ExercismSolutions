(defpackage :perfect-numbers
  (:use :cl)
  (:export :classify))

(in-package :perfect-numbers)

(defun aliquot-sum (number)
  (flet ((coalesce (x) (if (= x number) 0 x)))
    (loop for i from 1 to (floor (sqrt number))
     for div-result = (/ number i)
     if (integerp div-result)
     sum (+ (coalesce i) (coalesce div-result)))))

(defun classify (n)
  (when (plusp n)
    (let ((aliquot-sum (aliquot-sum n)))
      (cond
        ((> aliquot-sum n) "abundant")
        ((= aliquot-sum n) "perfect")
        (t "deficient")))))
