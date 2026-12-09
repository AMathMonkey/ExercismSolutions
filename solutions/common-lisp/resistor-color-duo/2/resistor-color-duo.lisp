(defpackage :resistor-color-duo
  (:use :cl)
  (:export :value))

(in-package :resistor-color-duo)

(defparameter *ORDER* (list "black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"))

(defun value (colors)
  (+ 
    (* 10 (position (car colors) *ORDER* :test #'string=))
    (position (cadr colors) *ORDER* :test #'string=)))
