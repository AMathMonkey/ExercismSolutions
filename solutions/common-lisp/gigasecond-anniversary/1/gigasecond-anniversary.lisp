(defpackage :gigasecond-anniversary
  (:use :cl)
  (:export :from))
(in-package :gigasecond-anniversary)

(defun from (year month day hour minute second)
  (nreverse 
    (subseq 
      (multiple-value-list
        (decode-universal-time
          (+ 
            (encode-universal-time second minute hour day month year) 
            1000000000)))
      0 6)))
