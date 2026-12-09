(defpackage :logans-numeric-partition
  (:use :cl)
  (:export :categorize-number :partition-numbers))

(in-package :logans-numeric-partition)

(defun categorize-number (pair-of-lists number)
  (if (oddp number) 
      (cons (cons number (car pair-of-lists)) (cdr pair-of-lists))
      (cons (car pair-of-lists) (cons number (cdr pair-of-lists)))))

(defun partition-numbers (numbers)
  (reduce #'categorize-number numbers :initial-value (cons nil nil)))
