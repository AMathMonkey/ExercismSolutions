(defpackage :proverb
  (:use :cl)
  (:export :recite))

(in-package :proverb)

(defun recite (strings)
  (if (not strings) ""
    (loop with result = ""
     for (s1 s2) on strings
     do (setf result 
          (if s2 
            (format nil "~a~&For want of a ~a the ~a was lost." result s1 s2)
            (format nil "~a~&And all for the want of a ~a." result (car strings))))
     finally (return result))))
  
