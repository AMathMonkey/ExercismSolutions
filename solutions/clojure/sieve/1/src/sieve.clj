(ns sieve (:require [clojure.set :refer (difference)]))

(defn- remove-multiples [my-set i limit]
  (difference my-set (range (* 2 i) (inc limit) i)))

(defn sieve [limit]
  (let [two-to-limit (range 2 (inc limit))]
    (sort
     (reduce
      (fn [primes i] (cond-> primes (primes i) (remove-multiples i limit)))
      (set two-to-limit)
      two-to-limit))))
