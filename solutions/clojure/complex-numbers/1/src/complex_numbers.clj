(ns complex-numbers (:use [clojure.math :only (sqrt)]))

(defn real [[a b]]
  a)

(defn imaginary [[a b]]
  b)

(defn abs [[a b]]
  (sqrt (+ (* a a) (* b b))))

(defn conjugate [[a b]]
  [a (- b)])

(defn add [[a b] [c d]]
  [(+ a c) (+ b d)])

(defn sub [[a b] [c d]]
  [(- a c) (- b d)])

(defn mul [[a b] [c d]]
  [(- (* a c) (* b d)) (+ (* b c) (* a d))])

(defn div [[a b] [c d]]
  (let [c2+d2 (+ (* c c) (* d d))]
    [(/ (+ (* a c) (* b d)) c2+d2) (/ (- (* b c) (* a d)) c2+d2)]))
