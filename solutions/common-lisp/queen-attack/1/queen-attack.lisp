(defpackage :queen-attack
  (:use :cl)
  (:export :valid-position-p
           :attackp))

(in-package :queen-attack)

(defun valid-position-p (coordinates)
  (destructuring-bind (x . y) coordinates
    (and 
       (<= 0 x 7)
       (<= 0 y 7))))

(defun attackp (white-queen black-queen)
  (when (and 
          (valid-position-p white-queen)
          (valid-position-p black-queen))
    (destructuring-bind ((w-row . w-col) (b-row . b-col)) 
                        (list white-queen black-queen)
      (or
         (= w-row b-row)
         (= w-col b-col)
         (= (abs (- w-row b-row)) (abs (- w-col b-col)))))))
      