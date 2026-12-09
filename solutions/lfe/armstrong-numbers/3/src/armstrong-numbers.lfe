(defmodule armstrong-numbers
  (export (armstrong-number? 1)))

(defun armstrong-number? (n)
  (let* ((digits (integer_to_list n))
         (len (length digits)))
    (== n (lists:foldl (lambda (d acc) (+ acc (math:pow (- d #\0) len))) 0 digits))))
