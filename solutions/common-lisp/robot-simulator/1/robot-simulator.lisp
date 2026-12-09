(defpackage :robot-simulator
  (:use :cl)
  (:export :+north+ :+east+ :+south+ :+west+ :execute-sequence
           :robot :robot-position :robot-bearing :make-robot))

(in-package :robot-simulator)

(defconstant +north+ :north)
(defconstant +east+ :east)
(defconstant +south+ :south)
(defconstant +west+ :west)

(defstruct robot
  (position '(0 . 0))
  (bearing :north))

(defun execute-sequence (robot seq)
  (loop for c across seq
   do (ecase c
        (#\L (rotate robot :left))
        (#\R (rotate robot :right))
        (#\A (advance robot)))))

(defun rotate (robot direction)
  (setf (robot-bearing robot)
    (ecase (robot-bearing robot)
      (:north (ecase direction (:right :east) (:left :west)))
      (:east (ecase direction (:right :south) (:left :north)))
      (:south (ecase direction (:right :west) (:left :east)))
      (:west (ecase direction (:right :north) (:left :south))))))

(defun advance (robot)
  (setf (robot-position robot)
    (destructuring-bind (x . y) (robot-position robot)
      (ecase (robot-bearing robot)
        (:north (cons x (1+ y)))
        (:east (cons (1+ x) y))
        (:south (cons x (1- y)))
        (:west (cons (1- x) y))))))
