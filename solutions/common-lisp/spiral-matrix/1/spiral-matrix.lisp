(defpackage :spiral-matrix
  (:use :cl)
  (:export :spiral-matrix))

(in-package :spiral-matrix)

(defconstant +directions+ #(:right :down :left :up))

(defun next-direction (direction)
  (svref +directions+ (rem (1+ (position direction +directions+)) #.(length +directions+))))

(defun next-coord (row col direction)
  (ecase direction
    (:right (list row (1+ col)))
    (:down (list (1+ row) col))
    (:left (list row (1- col)))
    (:up (list (1- row) col))))

(defun spiral-matrix (size)
  (when (> size 0)
    (loop with result = (make-array (list size size))
     with direction = :right
     with row = 0
     with col = 0
     for i from 1 to (expt size 2)
     for (new-row new-col) = (next-coord row col direction)        
     do (setf (aref result row col) i)
     if (or (< new-row 0) (>= new-row size) 
          (< new-col 0) (>= new-col size) 
          (/= 0 (aref result new-row new-col)))
     do (setq direction (next-direction direction))
     and do (destructuring-bind (new-row new-col) (next-coord row col direction) 
              (setq row new-row col new-col))
     else do (setq row new-row col new-col)
     finally (return result))))
