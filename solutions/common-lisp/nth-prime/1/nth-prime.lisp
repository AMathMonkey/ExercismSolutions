(defpackage :nth-prime
  (:use :cl)
  (:export :find-prime))

(in-package :nth-prime)

(defun is-prime (num)
  (when (> num 1)
    (loop for i from 2 to (isqrt num)
     never (zerop (rem num i)))))

(defun find-prime (number)
  (when (plusp number)
    (loop with primes-seen = 0 
     for i from 2
     if (is-prime i) do (incf primes-seen)
     and if (= primes-seen number) return i)))
  