(defpackage :nucleotide-count
  (:use :cl)
  (:export :dna-count :nucleotide-counts :invalid-nucleotide))

(in-package :nucleotide-count)

(defconstant +valid-nucleotides+ "ACGT")

(define-condition invalid-nucleotide (error) ())

(defun dna-count (nucleotide strand)
  "Returns a count of the given nucleotide appearing in a DNA strand."
  (unless (find nucleotide +valid-nucleotides+) (error 'invalid-nucleotide))
  (loop for n across strand
   count (char= n nucleotide)))

(defun nucleotide-counts (strand)
  "Returns a hash of nucleotides and their counts in a given DNA strand."
  (let ((result (make-hash-table)))
    (map nil (lambda (c) (setf (gethash c result) 0)) +valid-nucleotides+)
    (loop for n across strand
     unless (find n +valid-nucleotides+) do (error 'invalid-nucleotide)
     do (incf (gethash n result))
     finally (return result))))
