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

(defvar *seconds-in-a-year* (* 60 60 24 365.25))

(defvar *ratios* 
  (pairlis
    '(mercury venus earth mars jupiter saturn uranus neptune)
    '(0.2408467 0.61519726 1.0 1.8808158 11.862615 29.447498 84.016846 164.79132)))

(defun on (planet age-in-seconds)
  (/ age-in-seconds *seconds-in-a-year* (cdr (assoc planet *ratios*))))

(defun on-mercury (age-in-seconds) (on 'mercury age-in-seconds))
(defun on-venus (age-in-seconds) (on 'venus age-in-seconds))
(defun on-earth (age-in-seconds) (on 'earth age-in-seconds))
(defun on-mars (age-in-seconds) (on 'mars age-in-seconds))
(defun on-jupiter (age-in-seconds) (on 'jupiter age-in-seconds))
(defun on-saturn (age-in-seconds) (on 'saturn age-in-seconds))
(defun on-uranus (age-in-seconds) (on 'uranus age-in-seconds))
(defun on-neptune (age-in-seconds) (on 'neptune age-in-seconds))