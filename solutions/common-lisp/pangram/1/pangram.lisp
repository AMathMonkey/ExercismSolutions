(defpackage :pangram
  (:use :cl)
  (:export :pangramp))

(in-package :pangram)

(defun pangramp (sentence)
  (= 26 (length (delete-duplicates (remove-if (complement #'alpha-char-p) sentence) :test #'char-equal))))
