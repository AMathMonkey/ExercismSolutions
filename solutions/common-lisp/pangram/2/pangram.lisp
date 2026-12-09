(defpackage :pangram
  (:use :cl)
  (:export :pangramp))

(in-package :pangram)

(defun pangramp (sentence)
  (loop with chars = (make-hash-table :test #'equalp)
   for c across sentence
   if (alpha-char-p c) do (setf (gethash c chars) nil)
   finally (return (= 26 (hash-table-count chars)))))
