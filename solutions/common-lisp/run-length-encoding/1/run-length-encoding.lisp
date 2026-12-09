(defpackage :run-length-encoding
  (:use :cl)
  (:export :encode :decode))

(in-package :run-length-encoding)

(defun encode (plain)
  (loop with len = (length plain)
   for i from 0 below len
   for char = (char plain i)
   nconc 
     (loop for run from 1
      while (and (< (1+ i) len) (char= char (char plain (1+ i))))
      do (incf i)
      finally (return (concatenate 'list (when (> run 1) (write-to-string run)) (string char))))
     into result-list
   finally (return (coerce result-list 'string))))

(defun decode (compressed)
  (loop with len = (length compressed)
   for i from 0 below len
   for run = 
     (loop while (and (< i len) (digit-char-p (char compressed i)))
      collect (char compressed i) into run-as-charlist
      do (incf i)
      finally (return (if (not run-as-charlist) 1 (parse-integer (coerce run-as-charlist 'string)))))
   for char = (char compressed i)
   nconc (loop repeat run collect char) into result
   finally (return (coerce result 'string))))

