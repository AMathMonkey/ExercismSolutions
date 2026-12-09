(defpackage :space-age
  (:use :cl)
  (:export :on-mercury
           :on-venus
           :on-earth
           :on-mars
           :on-jupiter
           :on-saturn
           :on-uranus
           :on-neptune))

(in-package :space-age)

(defconstant +seconds-in-a-year+ (* 60 60 24 365.25))

(defun on-planet-with-ratio (ratio-to-earth age-in-seconds)
  (/ age-in-seconds +seconds-in-a-year+ ratio-to-earth))

(defun on-mercury (age-in-seconds) 
  (on-planet-with-ratio 0.2408467 age-in-seconds))
(defun on-venus (age-in-seconds)
  (on-planet-with-ratio 0.61519726 age-in-seconds))
(defun on-earth (age-in-seconds) 
  (on-planet-with-ratio 1.0 age-in-seconds))
(defun on-mars (age-in-seconds) 
  (on-planet-with-ratio 1.8808158 age-in-seconds))
(defun on-jupiter (age-in-seconds) 
  (on-planet-with-ratio 11.862615 age-in-seconds))
(defun on-saturn (age-in-seconds)
  (on-planet-with-ratio 29.447498 age-in-seconds))
(defun on-uranus (age-in-seconds) 
  (on-planet-with-ratio 84.016846 age-in-seconds))
(defun on-neptune (age-in-seconds) 
  (on-planet-with-ratio 164.79132 age-in-seconds))