(defpackage :rail-fence-cipher
  (:use :cl)
  (:export :encode
           :decode))

(in-package :rail-fence-cipher)

(defun make-rails (nrails)
  (make-array nrails :initial-element nil))

(defun encoded-rails-to-string (rails)
  (coerce (apply #'append (map 'list #'nreverse rails)) 'string))

(defun encode (msg nrails)
  (loop with rails = (make-rails nrails)
   with rail = 0
   with down = t
   for c across msg
   do (push c (svref rails rail))
   if (and (not down) (= rail 0)) do (setq down t)
   else if (and down (= rail (1- nrails))) do (setq down nil)
   do (setq rail (funcall (if down #'1+ #'1-) rail))
   finally (return (encoded-rails-to-string rails))))

(defun decoded-rails-to-string (len rails)
  (coerce
    (loop repeat len
     with nrails = (length rails)
     with rail = 0
     with down = t
     collect (pop (svref rails rail))
     if (and (not down) (= rail 0)) do (setq down t)
     else if (and down (= rail (1- nrails))) do (setq down nil)
     do (setq rail (funcall (if down #'1+ #'1-) rail)))
   'string))

(defun decode (msg nrails)
  (if (= 1 nrails) msg
    (loop with message = (coerce msg 'list)
     with len = (length msg)
     with rails = (make-rails nrails)
     with patlength = (+ nrails nrails -2)
     for rail from 0 below nrails
     do (setf (svref rails rail)
          (loop for alt = t then (not alt)
           for step = (- patlength (* 2 rail))
           for alt-step = (- patlength step)
           for i = rail then (+ i (if alt alt-step step))
           while (< i len)
           if (case rail (0 alt) ((1- nrails) (not alt)) (otherwise t))
           collect (pop message)))
     finally (return (decoded-rails-to-string len rails)))))
