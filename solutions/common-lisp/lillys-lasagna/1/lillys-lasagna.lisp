(defpackage :lillys-lasagna
  (:use :cl)
  (:export :expected-time-in-oven
           :remaining-minutes-in-oven
           :preparation-time-in-minutes
           :elapsed-time-in-minutes))

(in-package :lillys-lasagna)

(defun expected-time-in-oven () 
  "Returns the integer number of minutes needed to cook a lasagna"
  337)

(defun remaining-minutes-in-oven (time-so-far) 
  "Returns the number of minutes left to cook a lasagna if it's been cooking for TIME-SO-FAR minutes"
  (- (expected-time-in-oven) time-so-far))

(defun preparation-time-in-minutes (layers)
  "Returns the number of minutes it takes to prepare a lasagna of LAYERS layers"
  (* 19 layers))

(defun elapsed-time-in-minutes (layers time-so-far)
  "Adds TIME-SO-FAR to the number of minutes it takes to prepare a lasagna of LAYERS layers"
  (+ (preparation-time-in-minutes layers) time-so-far))
