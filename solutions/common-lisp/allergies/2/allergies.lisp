(defpackage :allergies
  (:use :cl)
  (:shadow :list)
  (:export :allergic-to-p :list))

(in-package :allergies)

(defconstant +items+
  '("eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats"))

(defun allergic-to-p (score allergen)
  "Returns true if given allergy score includes given allergen."
  (logbitp (position allergen +items+ :test #'string=) score))

(defun list (score)
  "Returns a list of allergens for a given allergy score."
  (remove-if-not (lambda (allergen) (allergic-to-p score allergen)) +items+))
