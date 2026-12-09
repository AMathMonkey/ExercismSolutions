(ns nth-prime (:require [clojure.math :refer (sqrt)]))

(defn- prime? [n]
  (->> (range 2 (inc (int (sqrt n))))
    (not-any? #(zero? (rem n %)))))

(defn nth-prime
  "Returns the prime number in the nth position."
  [n]
  (when (<= n 0) (throw (IllegalArgumentException. n)))
  (as-> (range 2 ##Inf) v
    (filter prime? v)
    (nth v (dec n))))