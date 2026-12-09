(defpackage :rotational-cipher
  (:use :cl)
  (:export :rotate))

(in-package :rotational-cipher)

(defun rot-one-char (c key)
  (if (not (alpha-char-p c)) c
    (let* ((translation-factor (char-code (if (upper-case-p c) #\A #\a)))
           (rotated (mod (+ key (- (char-code c) translation-factor)) 26)))
      (code-char (+ rotated translation-factor)))))

(defun rotate (text key)
  (map 'string (lambda (c) (rot-one-char c key)) text))
