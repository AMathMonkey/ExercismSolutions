(defpackage :roman-numerals
  (:use :cl)
  (:export :romanize))

(in-package :roman-numerals)

(defun romanize (number)
  "Returns the Roman numeral representation for a given number."
  (with-output-to-string (s)
    (loop with n = number
     while (plusp n)
     if (>= n 1000) do (progn (princ "M" s) (decf n 1000))
     else if (>= n 900) do (progn (princ "CM" s) (decf n 900))
     else if (>= n 500) do (progn (princ "D" s) (decf n 500))
     else if (>= n 400) do (progn (princ "CD" s) (decf n 400))
     else if (>= n 100) do (progn (princ "C" s) (decf n 100))
     else if (>= n 90) do (progn (princ "XC" s) (decf n 90))
     else if (>= n 50) do (progn (princ "L" s) (decf n 50))
     else if (>= n 40) do (progn (princ "XL" s) (decf n 40))
     else if (>= n 10) do (progn (princ "X" s) (decf n 10))
     else if (>= n 9) do (progn (princ "IX" s) (decf n 9))
     else if (>= n 5) do (progn (princ "V" s) (decf n 5))
     else if (>= n 4) do (progn (princ "IV" s) (decf n 4))
     else do (progn (princ "I" s) (decf n 1)))))
