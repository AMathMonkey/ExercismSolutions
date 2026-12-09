(defmodule armstrong-numbers
  (export (armstrong-number? 1)))

(defun armstrong-number? (n)
  (let* ((digits (integer_to_list n))
         (len (length digits)))
    (== n (lists:sum (lists:map (lambda (d) (math:pow (list_to_integer (list d)) len)) digits)))))
