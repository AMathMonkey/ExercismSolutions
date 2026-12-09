(ns perfect-numbers (:require [clojure.math :refer [sqrt]]))

(defn- aliquot-sum [n]
  (when (< n 0) (throw (IllegalArgumentException.)))
  (->> (range 1 (inc (sqrt n)))
    (mapcat #(when (zero? (rem n %)) (list % (/ n %))))
    (transduce (filter #(not= % n)) +)))

(defn classify [n]
  (let [sum (aliquot-sum n)]
    (cond 
      (< sum n) :deficient
      (> sum n) :abundant
      :else :perfect)))
