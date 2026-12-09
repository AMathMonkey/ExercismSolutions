(defpackage :leap
  (:use :cl)
  (:export :leap-year-p))
(in-package :leap)

(defun divides-evenly-p (dividend divisor)
  (zerop (mod dividend divisor)))

(defun leap-year-p (year)
  (and 
   (divides-evenly-p year 4)
   (or 
    (not (divides-evenly-p year 100))
    (divides-evenly-p year 400))))
