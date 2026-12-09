(defpackage :saddle-points
  (:use :cl)
  (:export :saddle-points))

(in-package :saddle-points)

(defun boolean-2d-array (rows cols)
  (make-array (list rows cols) :initial-element nil :element-type 'boolean))

(defun get-row-maxes (matrix rows cols)
  (let ((maxes (boolean-2d-array rows cols)))
    (loop for row from 0 below rows
     for max = (loop for col from 0 below cols maximize (aref matrix row col))
     do (loop for col from 0 below cols
         if (= (aref matrix row col) max)
         do (setf (aref maxes row col) t)))
    maxes))

(defun get-col-mins (matrix rows cols)
  (let ((mins (boolean-2d-array rows cols)))
    (loop for col from 0 below cols
     for min = (loop for row from 0 below rows minimize (aref matrix row col))
     do (loop for row from 0 below rows
         if (= (aref matrix row col) min)
         do (setf (aref mins row col) t)))
    mins))

(defun saddle-points (matrix)
  (let* ((rows (array-dimension matrix 0))
         (cols (array-dimension matrix 1))
         (maxes (get-row-maxes matrix rows cols))
         (mins (get-col-mins matrix rows cols)))
    (loop for row from 0 below rows
     nconc (loop for col from 0 below cols
            if (and (aref maxes row col) (aref mins row col))
            collect (list (1+ row) (1+ col))))))
