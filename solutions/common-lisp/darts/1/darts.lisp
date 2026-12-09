(defpackage :darts
  (:use :cl)
  (:export :score))

(in-package :darts)

(defun score (x y)
  (let ((dist-from-centre (sqrt (+ (expt x 2) (expt y 2)))))
    (cond
      ((<= dist-from-centre 1) 10)
      ((<= dist-from-centre 5) 5)
      ((<= dist-from-centre 10) 1)
      (t 0))))
