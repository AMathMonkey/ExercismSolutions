(defpackage :isogram
  (:use :cl)
  (:export :isogram-p))

(in-package :isogram)

(defun isogram-p (string)
  "Is string an Isogram?"
  (loop with my-set = (make-hash-table)
   for c across (remove-if-not #'alpha-char-p (string-downcase string))
   never (nth-value 1 (gethash c my-set))
   do (setf (gethash c my-set) nil)))
