(defpackage :log-levels
  (:use :cl)
  (:export :log-message :log-severity :log-format))

(in-package :log-levels)

(defun log-message (log-string)
  (subseq log-string 8))

(defun log-severity (log-string)
  (let ((substr (subseq log-string 1 5)))
    (cond 
      ((string-equal substr "info") :everything-ok)
      ((string-equal substr "warn") :getting-worried)
      ((string-equal substr "ohno") :run-for-cover))))  

(defun log-format (log-string)
  (case (log-severity log-string)
    (:everything-ok (string-downcase (log-message log-string)))
    (:getting-worried (string-capitalize (log-message log-string)))
    (:run-for-cover (string-upcase (log-message log-string)))))
