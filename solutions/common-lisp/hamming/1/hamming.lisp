(defpackage :hamming
  (:use :cl)
  (:export :distance))

(in-package :hamming)

(defun distance (dna1 dna2)
  "Number of positional differences in two equal length dna strands."
  (let ((l (length dna1)) 
        (l2 (length dna2)))
    (and (= l l2)
      (loop for i below l
       count (not (char= (aref dna1 i) (aref dna2 i)))))))