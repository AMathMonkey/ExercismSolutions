(defpackage :twelve-days
  (:use :cl)
  (:export :recite))

(in-package :twelve-days)

(defconstant +gifts+
  #("a Partridge in a Pear Tree"
    "Turtle Doves"
    "French Hens"
    "Calling Birds"
    "Gold Rings"
    "Geese-a-Laying"
    "Swans-a-Swimming"
    "Maids-a-Milking"
    "Ladies Dancing"
    "Lords-a-Leaping"
    "Pipers Piping"
    "Drummers Drumming"))

(defun recite (&optional begin end)
  "Returns a string of the requested verses for the 12 Days of Christmas."
  (cond 
    ((and (not begin) (not end)) (setq begin 1 end 12))
    ((and begin (not end)) (setq end begin)))
  (format nil "~{~a~^~%~}"
      (loop for day from begin to end
       collect (format nil "On the ~:r day of Christmas my true love gave to me: ~{~a~#[~;, and ~:;, ~]~}."
                 day 
                 (loop for i from (1- day) downto 0 
                  if (= i 0) collect (elt +gifts+ i)
                  else collect (format nil "~r ~a" (1+ i) (elt +gifts+ i)))))))
