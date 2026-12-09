(ns sum-of-multiples (:require [clojure.set :refer (union)]))

(defn sum-of-multiples [nums limit]
  (reduce + (transduce (map #(set (range % limit %))) union nums)))
