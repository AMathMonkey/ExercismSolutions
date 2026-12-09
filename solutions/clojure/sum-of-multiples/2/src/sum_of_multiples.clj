(ns sum-of-multiples (:require [clojure.set :refer (union)]))

(defn sum-of-multiples [nums limit]
  (->> nums
    (transduce (map #(set (range % limit %))) union)
    (reduce +)))
