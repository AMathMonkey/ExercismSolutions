(defpackage :acronym
  (:use :cl)
  (:export :acronym))

(in-package :acronym)

(defun acronym (str)
  "Returns the acronym for a noun of tech jargon."
  (coerce 
    (loop for take-next = t then (or (char= c #\Space) (char= c #\-))
     for c across str
     if (and take-next (alpha-char-p c)) collect (char-upcase c))
   'string))
