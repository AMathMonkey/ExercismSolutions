(defpackage :eliuds-eggs
  (:use :cl)
  (:export :egg-count))

(in-package :eliuds-eggs)

(defun egg-count (number)
  (loop while (plusp number)
   count (= 1 (logand number 1))
   do (setf number (ash number -1))))
