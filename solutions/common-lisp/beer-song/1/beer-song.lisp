(defpackage :beer-song
  (:use :cl)
  (:export :verse :sing))

(in-package :beer-song)
(defun verse (n)
  "Returns a string verse for a given number."
  (case n
    (0 (format nil "No more bottles of beer on the wall, no more bottles of beer.~%Go to the store and buy some more, 99 bottles of beer on the wall.~%"))
    (1 (format nil "1 bottle of beer on the wall, 1 bottle of beer.~%Take it down and pass it around, no more bottles of beer on the wall.~%"))
    (otherwise (format nil "~a bottles of beer on the wall, ~:*~a bottles of beer.~%Take one down and pass it around, ~a bottle~:P of beer on the wall.~%" n (1- n)))))

(defun sing (start &optional (end 0))
  "Returns a string of verses for a given range of numbers."
  (loop for i from start downto end
   with result = ""
   do (setf result (concatenate 'string result (if (zerop (length result)) "" #.(string #\Newline)) (verse i)))
   finally (return (concatenate 'string result #.(string #\Newline)))))
