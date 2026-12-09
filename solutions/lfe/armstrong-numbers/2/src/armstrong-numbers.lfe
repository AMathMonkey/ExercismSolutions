(defmodule armstrong-numbers
  (export (armstrong-number? 1)))

(defun armstrong-number? (n)
  (let* ((digits (integer_to_list n))
         (len (length digits)))
    (== n (lists:foldl (lambda (d acc) (+ acc (math:pow (list_to_integer (list d)) len))) 0 digits))))
