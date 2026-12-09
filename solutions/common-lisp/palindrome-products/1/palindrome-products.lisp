(defpackage :palindrome-products
  (:use :cl)
  (:export :smallest
           :largest))

(in-package :palindrome-products)

(defun palindromep (number)
  (let* ((str (write-to-string number))
         (len (length str))
         (len/2 (floor len 2)))
    (string= (subseq str 0 len/2) (reverse (subseq str (funcall (if (evenp len) #'identity #'1+) len/2))))))

(defun smallest-or-largest (f min-factor max-factor)
  (loop with result
   with result-factors
   for i from min-factor to max-factor do
   (loop for j from i to max-factor
    for product = (* i j)
    for better = (or (not result) (funcall f product result))
    for equal = (when (not better) (= product result))
    if (and (or better equal) (palindromep product))
    do (setq result product
         result-factors (if better (list (list i j)) (cons (list i j) result-factors))))
   finally (return (values result (nreverse result-factors)))))

(defun smallest (min-factor max-factor)
  (smallest-or-largest #'< min-factor max-factor))

(defun largest (min-factor max-factor)
  (smallest-or-largest #'> min-factor max-factor))
