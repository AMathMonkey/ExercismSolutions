(defpackage :raindrops
  (:use :cl)
  (:export :convert))

(in-package :raindrops)

(defun evenly-divides (dividend divisor) (integerp (/ dividend divisor)))

(defun convert (n)
  "Converts a number to a string of raindrop sounds."
  (destructuring-bind (f3 f5 f7) (mapcar (lambda (f) (evenly-divides n f)) '(3 5 7))
    (let ((result (concatenate 'string (and f3 "Pling") (and f5 "Plang") (and f7 "Plong"))))
      (if (zerop (length result)) (write-to-string n) result))))
