(defpackage :knapsack
  (:use :cl)
  (:export :maximum-value))

(in-package :knapsack)

(defun weight (item)
  (cdr (assoc :weight item)))

(defun value (item)
  (cdr (assoc :value item)))

(defun maximum-value (maximum-weight items)
  (labels 
   ((recur (curr-weight curr-value remaining)
      (cond 
        ((> curr-weight maximum-weight) 0)
        ((null remaining) curr-value)
        (t (destructuring-bind (item . rest) remaining
             (max
              (recur curr-weight curr-value rest)
              (recur (+ curr-weight (weight item)) (+ curr-value (value item)) rest)))))))
   (recur 0 0 items)))
