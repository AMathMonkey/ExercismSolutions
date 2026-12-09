(defpackage :binary-search
  (:use :cl)
  (:export :binary-find :value-error))

(in-package :binary-search)

(defun binary-find (arr el)
  (loop 
   with lp = 0
   with rp = (1- (length arr))
   until (< rp lp)
   for middle = (+ lp (floor (- rp lp) 2))
   for i = (aref arr middle)
   if (= i el) return middle
   if (< i el) do (setf lp (1+ middle))
   else do (setf rp (1- middle))))
