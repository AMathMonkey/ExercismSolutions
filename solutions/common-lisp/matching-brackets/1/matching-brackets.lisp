(defpackage :matching-brackets
  (:use :cl)
  (:export :pairedp))

(in-package :matching-brackets)

(defconstant +opening+ "{[(")
(defconstant +closing+ ")]}")

(defun corresponding (closing)
  (ecase closing
    (#\] #\[)
    (#\) #\()
    (#\} #\{)))

(defun pairedp (value)
  (loop with stack = (list)
   for c across value
   if (find c +opening+) do (push c stack)
   else if (find c +closing+)
     unless (and stack (char= (pop stack) (corresponding c))) return nil 
   finally (return (not stack))))
