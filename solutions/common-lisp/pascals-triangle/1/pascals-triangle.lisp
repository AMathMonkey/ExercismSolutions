(defpackage :pascals-triangle
  (:use :cl)
  (:export :rows))
(in-package :pascals-triangle)

(defun list-vec (list) (coerce list 'vector))
(defun vec-list (vec) (coerce vec 'list))
(defun safe-elt (seq i) (or (ignore-errors (elt seq i)) 0))

(defun rows (n)
  (when (plusp n)
    (loop for prev = #(1) then (list-vec 
                                 (loop for j from 0 to (length prev)
                                  collect (+ (safe-elt prev j) (safe-elt prev (1- j)))))
     for i from 1 to n
     collect (vec-list prev))))