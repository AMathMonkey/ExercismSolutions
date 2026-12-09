(defpackage :all-your-base
  (:use :cl)
  (:export :rebase))

(in-package :all-your-base)

(defun list-to-numeric (list-digits in-base)
  (loop for digit in (reverse list-digits)
   for place from 0 by 1
   sum (* digit (expt in-base place))))

(defun get-biggest-place (number base)
  (loop for i from 0 by 1
   if (> (expt base i) number)
   return (1- i)))

(defun rebase (list-digits in-base out-base)
  (and 
    (> in-base 1)
    (> out-base 1)
    (every (lambda (n) (<= 0 n (1- in-base))) list-digits)
    (or 
      (let ((numeric-form (list-to-numeric list-digits in-base)))
        (loop for i from (get-biggest-place numeric-form out-base) downto 0
         with n = numeric-form
         for place-value = (floor n (expt out-base i))
         collect place-value
         do (setf n (rem n (expt out-base i)))))
     (list 0))))