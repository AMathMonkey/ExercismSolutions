(defpackage :all-your-base
  (:use :cl)
  (:export :rebase))

(in-package :all-your-base)

(defun list-to-numeric (list-digits in-base)
  (loop for digit in list-digits
   for place from (1- (length list-digits)) downto 0
   sum (* digit (expt in-base place))))

(defun get-biggest-place (number base)
  (loop for i from 0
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
         for (place-value rem) = (multiple-value-list (floor n (expt out-base i)))
         do (setf n rem)
         collect place-value))
     (list 0))))