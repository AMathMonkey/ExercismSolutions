(defpackage :luhn
  (:use :cl)
  (:export :validp))

(in-package :luhn)

(defun divisible-by-p (divisor num)
  (zerop (rem num divisor)))

(defun coerce-to-vec (seq)
  (coerce seq 'vector))

(defun validp (input)
  (let ((nums (coerce-to-vec
                (loop for c across input if (digit-char-p c) collect it
                 else if (char/= c #\Space) return nil))))
    (when (> (length nums) 1)
      (divisible-by-p 10
        (loop for i from 0
         for num across (nreverse nums)
         if (oddp i) sum (let ((x2 (* num 2)))
                           (if (> x2 9) (- x2 9) x2))
         else sum num)))))
