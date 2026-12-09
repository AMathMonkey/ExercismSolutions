(defpackage :square-root
  (:use :cl)
  (:export :square-root))

(in-package :square-root)

(defun square-root (radicand)
  (loop 
   with left = 0 
   with right = radicand
   for middle = (+ left (floor (- right left) 2))
   for sqr = (expt middle 2)
   if (< sqr radicand) do (setq left (1+ middle))
   else if (> sqr radicand) do (setq right (1- middle))
   else do (return middle)))
