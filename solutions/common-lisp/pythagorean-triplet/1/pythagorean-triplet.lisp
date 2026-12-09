(defpackage :pythagorean-triplet
  (:use :cl)
  (:export :triplets-with-sum))

(in-package :pythagorean-triplet)

(defun triplets-with-sum (n)
  (loop for a from 1 to n
   nconc (loop for b from (1+ a) to n
          for target = (- n a b)
          for c2 = (+ (* a a) (* b b))
          if (= c2 (* target target))
          collect (list a b (isqrt c2)))))
