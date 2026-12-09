(defpackage :matrix
  (:use :cl)
  (:export :row :column))

(in-package :matrix)

(defun row (input-matrix index)
  (with-input-from-string (in input-matrix)
    (loop for row from 1 below index
     do (read-line in)
     finally 
     (return 
       (let ((line (read-line in)))
         (with-input-from-string (in line)
           (loop for i = (read in nil)
            while i
            collect i)))))))

(defun column (input-matrix index)
  (with-input-from-string (in input-matrix)
    (loop for line = (read-line in nil)
     while line
     collect
       (with-input-from-string (in line)
         (loop for i from 1 below index
          do (read in)
          finally (return (read in)))))))
