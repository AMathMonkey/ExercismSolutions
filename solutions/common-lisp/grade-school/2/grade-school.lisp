(defpackage :grade-school
  (:use :cl)
  (:export :make-school :add :roster :grade))

(in-package :grade-school)

(defstruct school 
  "A hash table of student name => nil, and a hash table of grade => list of students in that grade"
  (student-set (make-hash-table :test #'equal))
  (grade-table (make-hash-table)))

(defun grades (school)
  "Private function returning a list of integers, grades that have students, sorted ascending"
  (let ((result (list)))
    (maphash (lambda (g _) (push g result)) (school-grade-table school))
    (sort result #'<)))

(defun grade (school grade)
  "Get a sorted list of strings, students in SCHOOL who attend GRADE"
  (gethash grade (school-grade-table school)))

(defun roster (school)
  "Get a list of strings, all students in SCHOOL ordered by grade and then by name"
  (mapcan (lambda (g) (grade school g)) (grades school)))

(defun add (school student grade)
  "Add STUDENT in GRADE to SCHOOL if a student with that name isn't already present"
  (let ((student-set (school-student-set school)) 
        (grade-table (school-grade-table school)))
    (unless (nth-value 1 (gethash student student-set)) ; ensure student not in set
      (setf (gethash student student-set) nil) ; add to student set
      (push student (gethash grade grade-table)) ; add to grade list
      (sort (gethash grade grade-table) #'string<)))) ; keep grade list sorted