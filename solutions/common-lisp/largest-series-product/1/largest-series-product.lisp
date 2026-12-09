(defpackage :largest-series-product
  (:use :cl)
  (:export :largest-product))

(in-package :largest-series-product)

(defun largest-product (digits span)
  (let ((len (length digits)))
    (when (and (plusp span) (<= span len))
      (loop with keyfunc = (lambda (c) (or (digit-char-p c) (return nil)))
       for i from 0 to (- len span)
       maximize (reduce #'* digits :start i :end (+ i span) :key keyfunc)))))