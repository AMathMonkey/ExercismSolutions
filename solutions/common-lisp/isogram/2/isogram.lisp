(defpackage :isogram
  (:use :cl)
  (:export :isogram-p))

(in-package :isogram)

(defun isogram-p (string)
  "Is string an Isogram?"
  (let ((alpha-lower (remove-if-not #'alpha-char-p (string-downcase string))))
    (string= alpha-lower (remove-duplicates alpha-lower))))
