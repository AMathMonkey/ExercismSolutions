(defpackage :bob
  (:use :cl)
  (:export :response))
(in-package :bob)

(defun string-upcase-p (string)
  "Returns true if STRING contains at least one upper-case letter and no lower-case letters"
  (and 
    (every (lambda (c) (or (not (alpha-char-p c)) (upper-case-p c))) string)
    (some (lambda (c) (upper-case-p c)) string)))

(defun response (hey-bob)
  "Returns a string - Bob's response to input string HEY-BOB"
  (let ((hey-bob (string-trim (list #\Newline #\Tab #\Space) hey-bob)))
    (if (zerop (length hey-bob)) "Fine. Be that way!"
      (let ((question-p (char= #\? (char hey-bob (1- (length hey-bob)))))
            (all-caps-p (string-upcase-p hey-bob)))
        (cond
          ((and question-p all-caps-p) "Calm down, I know what I'm doing!")
          (question-p "Sure.")
          (all-caps-p "Whoa, chill out!")
          (t "Whatever."))))))
