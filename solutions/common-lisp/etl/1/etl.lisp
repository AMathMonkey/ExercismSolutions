(defpackage :etl
  (:use :cl)
  (:export :transform))

(in-package :etl)

(defun transform (data)
  "Transforms hash values into keys with their keys as their values."
  (let ((result (make-hash-table)))
    (maphash 
      (lambda (k v) (dolist (c v) (setf (gethash (char-downcase c) result) k)))
      data)
    result))
