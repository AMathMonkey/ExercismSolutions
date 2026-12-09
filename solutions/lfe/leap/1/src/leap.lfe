(defmodule leap
  (export (leap-year 1)))

(defun leap-year (year)
  (andalso 
    (== 0 (rem year 4))
    (orelse (/= 0 (rem year 100)) (== 0 (rem year 400)))))
