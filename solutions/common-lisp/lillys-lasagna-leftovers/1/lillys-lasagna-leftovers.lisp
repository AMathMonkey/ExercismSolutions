(defpackage :lillys-lasagna-leftovers
  (:use :cl)
  (:export
   :preparation-time
   :remaining-minutes-in-oven
   :split-leftovers))

(in-package :lillys-lasagna-leftovers)

(defun preparation-time (&rest layer-names)
  (* 19 (length layer-names)))

(defun remaining-minutes-in-oven (&optional (modifier nil modifier-supplied-p))
  (+ 337
    (case modifier
      (:normal 0)
      (:shorter -100)
      (:very-short -200)
      (:longer 100)
      (:very-long 200)
      (otherwise (if modifier-supplied-p -337 0)))))

(defun split-leftovers (&key (weight nil weight-supplied-p) (human 10) (alien 10))
  (cond
    (weight (- weight human alien))
    (weight-supplied-p :looks-like-someone-was-hungry)
    (t :just-split-it)))
