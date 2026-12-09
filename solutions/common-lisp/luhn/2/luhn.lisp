(defpackage :luhn
  (:use :cl)
  (:export :validp))

(in-package :luhn)

(defun divisible-by-p (divisor num)
  (zerop (rem num divisor)))

(defun validp (input)
  (let* ((nums (loop for c across input if (digit-char-p c) collect it
                else if (char/= c #\Space) return nil))
         (len (length nums)))
    (when (> len 1)
      (divisible-by-p 10
        (loop for i from (1- len) downto 0
         for num in nums
         if (oddp i) sum (let ((x2 (* num 2))) (if (> x2 9) (- x2 9) x2))
         else sum num)))))
