(defmodule series
  (export (from-string 2)))

(defun from-string ((n s) (when (and (>= n 1) (=< n (length s))))
  (let ((len (length s)))
    (lc ((<- start (lists:seq 1 (- len n -1))))
      (lists:sublist s start n)))))
