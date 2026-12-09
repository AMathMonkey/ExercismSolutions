(defpackage :reporting-for-duty
  (:use :cl)
  (:export :format-quarter-value :format-two-quarters
           :format-two-quarters-for-reading))

(in-package :reporting-for-duty)

(defun format-quarter-value (quarter value)
  (format nil "The value ~a quarter: ~a" quarter value))

(defun format-two-quarters (stream quarter-1 value-1 quarter-2 value-2)
  (format stream "~%~a~%~a~%" (format-quarter-value quarter-1 value-1) (format-quarter-value quarter-2 value-2)))

(defun format-two-quarters-for-reading (stream quarter-1 value-1 quarter-2 value-2)
  (format stream "~s" (list (format-quarter-value quarter-1 value-1) (format-quarter-value quarter-2 value-2))))
