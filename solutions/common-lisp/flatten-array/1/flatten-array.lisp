(defpackage :flatten-array
  (:use :cl)
  (:export :flatten))

(in-package :flatten-array)

(defun flatten (nested)
  (loop for elem in nested
   if elem
     if (atom elem) collect elem
     else nconc (flatten elem)))
