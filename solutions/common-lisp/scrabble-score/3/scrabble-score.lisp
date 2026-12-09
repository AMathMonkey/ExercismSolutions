(defpackage :scrabble-score
  (:use :cl)
  (:export :score-word))

(in-package :scrabble-score)

(defconstant +scores+ 
  (flet ((add-letters-with-score (hash letters score)
           (map nil (lambda (c) (setf (gethash c hash) score)) letters)))
    (let ((h (make-hash-table :test #'equalp)))
      (map nil (lambda (args) (apply #'add-letters-with-score h args))
           '(("aeioulnrst" 1)
             ("dg" 2)
             ("bcmp" 3)
             ("fhvwy" 4)
             ("k" 5)
             ("jx" 8)
             ("qz" 10)))
      h)))

(defun score-word (word)
  "Computes the score for an entire word."
  (reduce #'+ word :key (lambda (c) (gethash c +scores+ 0)) :initial-value 0))