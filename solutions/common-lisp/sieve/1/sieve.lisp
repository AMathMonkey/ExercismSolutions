(defpackage :sieve
  (:use :cl)
  (:export :primes-to)
  (:documentation "Generates a list of primes up to a given limit."))

(in-package :sieve)

(defun primes-to (n)
  "List primes up to `n' using sieve of Eratosthenes."
  (loop with primes = (make-array (1+ n) :initial-element t)
   for i from 2 to n
   if (elt primes i)
   do (loop for j from (* 2 i) to n by i do (setf (elt primes j) nil))
   finally (return (loop for i from 2 to n if (elt primes i) collect i))))
