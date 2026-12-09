(defmodule square-root
  (export (calculate 1)))

(defun calculate (n)
  (letrec-function ((loop (lambda (i) (if (== (* i i) n) i (loop (+ 1 i))))))
    (loop 1)))
