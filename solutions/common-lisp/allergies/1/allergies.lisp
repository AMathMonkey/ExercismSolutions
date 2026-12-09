(defpackage :allergies
  (:use :cl)
  (:shadow :list)
  (:export :allergic-to-p :list))

(in-package :allergies)

(defconstant +items+
  '("eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats"))

(defun allergic-to-p (score allergen)
  "Returns true if given allergy score includes given allergen."
  (plusp (logand 1 (ash score (- (position allergen +items+ :test #'equal))))))

(defun list (score)
  "Returns a list of allergens for a given allergy score."
  (remove-if-not (lambda (allergen) (allergic-to-p score allergen)) +items+))
