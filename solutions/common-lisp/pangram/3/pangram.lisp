(defpackage :pangram
  (:use :cl)
  (:export :pangramp))

(in-package :pangram)

(defun pangramp (sentence)
  (loop with bitset = 0
   for c across sentence
   if (alpha-char-p c) do (setf (ldb (byte 1 (- (char-code (char-downcase c)) #.(char-code #\a))) bitset) 1)
   finally (return (= 26 (logcount bitset)))))
