(defpackage :protein-translation
  (:use :cl)
  (:export :proteins :invalid-protein))

(in-package :protein-translation)

(define-condition invalid-protein (error) ((protein :initarg :protein)))

(defconstant +mappings+
  '((("AUG") . "Methionine")
    (("UUU" "UUC") . "Phenylalanine")
    (("UUA" "UUG") . "Leucine")
    (("UCU" "UCC" "UCA" "UCG") . "Serine")
    (("UAU" "UAC") . "Tyrosine")
    (("UGU" "UGC") . "Cysteine")
    (("UGG") . "Tryptophan")
    (("UAA" "UAG" "UGA") . :stop)))

(defun codon-to-protein (strand i)
  (when (> (+ i 3) (length strand)) (error 'invalid-protein :protein strand))
  (let* ((codon (subseq strand i (+ i 3)))
         (mapping (assoc codon +mappings+ :test #.(lambda (s list) (member s list :test #'string=)))))
    (when (not mapping) (error 'invalid-protein :protein strand))
    (cdr mapping)))

(defun proteins (strand)
  (loop for i from 0 below (length strand) by 3
   for mapping = (codon-to-protein strand i)
   until (eql mapping :stop)
   collect mapping))
