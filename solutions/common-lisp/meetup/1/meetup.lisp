(defpackage :meetup
  (:use :cl)
  (:export :meetup))

(in-package :meetup)

(defconstant +days+ 
  #(:monday :tuesday :wednesday :thursday :friday :saturday :sunday))

(defun find-teenth (month year day-num)
  (loop for seconds from (encode-universal-time 0 0 0 13 month year) 
   by #.(* 60 60 24)
   for day from 13 to 19
   if (= day-num (nth-value 6 (decode-universal-time seconds)))
   return (list year month day)))

(defun find-nth (n month year day-num)
  (loop with encountered = 0
   for seconds from (encode-universal-time 0 0 0 1 month year) 
   by #.(* 60 60 24)
   for day from 1
   if (= day-num (nth-value 6 (decode-universal-time seconds)))
     if (= (incf encountered) n) return (list year month day)))

(defun find-last (month year day-num)
  (loop with last-day
   for seconds from (encode-universal-time 0 0 0 1 month year) 
   by #.(* 60 60 24)
   for day from 1
   if (/= month (nth-value 4 (decode-universal-time seconds))) 
   return (list year month last-day)
   if (= day-num (nth-value 6 (decode-universal-time seconds)))
   do (setq last-day day)))

(defun meetup (month year dow schedule)
  "Returns a date in the format (y m d) for a given meetup date."
  (let ((day-num (position dow +days+)))
    (ecase schedule
      (:first (find-nth 1 month year day-num))
      (:second (find-nth 2 month year day-num))
      (:third (find-nth 3 month year day-num))
      (:fourth (find-nth 4 month year day-num))
      (:last (find-last month year day-num))
      (:teenth (find-teenth month year day-num)))))
