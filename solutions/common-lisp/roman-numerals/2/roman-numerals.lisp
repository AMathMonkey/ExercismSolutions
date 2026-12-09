(defpackage :roman-numerals
  (:use :cl)
  (:export :romanize))

(in-package :roman-numerals)

(defconstant +mappings+
  '((1000 . "M")
    (900 . "CM")
    (500 . "D")
    (400 . "CD")
    (100 . "C")
    (90 . "XC")
    (50 . "L")
    (40 . "XL")
    (10 . "X")
    (9 . "IX")
    (5 . "V")
    (4 . "IV")
    (1 . "I")))

(defun romanize (number)
  "Returns the Roman numeral representation for a given number."
  (with-output-to-string (s)
    (loop with n = number
     while (plusp n)
     for (num . str) = (find-if (lambda (pair) (>= n (car pair))) +mappings+)
     do (progn (princ str s) (decf n num)))))
