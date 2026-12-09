(defpackage :resistor-color-duo
  (:use :cl)
  (:export :value))

(in-package :resistor-color-duo)

(defparameter *ORDER* (list "black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"))

(defun value (colors)
  (destructuring-bind (a b &rest _) colors
    (+ (* 10 (position a *ORDER* :test #'equal)) (position b *ORDER* :test #'equal))))
