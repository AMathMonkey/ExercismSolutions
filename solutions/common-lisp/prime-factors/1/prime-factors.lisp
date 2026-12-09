(defpackage :prime-factors
  (:use :cl)
  (:export :factors))

(in-package :prime-factors)

(defun factors (n)
  (when (>= n 2)
    (loop with n1 = n
     for (prime quotient) = (loop for p from 2 to n1
                             for (q rem) = (multiple-value-list (floor n1 p))
                             if (zerop rem) return (list p q))
     if prime collect it and do (setf n1 quotient)
     while prime)))
