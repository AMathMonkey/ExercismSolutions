(defpackage :triangle
  (:use :cl)
  (:export :triangle-type-p))

(in-package :triangle)

(defun trianglep (a b c)
  (and (every #'plusp (list a b c))
    (>= (+ a b) c) (>= (+ b c) a) (>= (+ a c) b)))

(defun triangle-type-p (type a b c)
  "Deterimines if a triangle (given by side lengths A, B, C) is of the given TYPE"
  (when (trianglep a b c)
    (case type
      (:equilateral (= a b c))
      (:scalene (/= a b c))
      (:isosceles (or (= a b) (= b c) (= a c))))))
