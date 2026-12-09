(defpackage :sum-of-multiples
  (:use :cl)
  (:export :sum))

(in-package :sum-of-multiples)

(defun sum (factors limit)
  (apply #'+ 
    (remove-duplicates
      (loop for f in factors if (plusp f)
       nconc (loop for f1 from f by f below limit collect f1)))))
