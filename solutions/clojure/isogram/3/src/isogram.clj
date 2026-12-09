(ns isogram (:require [clojure.string :refer [lower-case]]))

(defn isogram? [word]
  (->> word
    lower-case
    (filter #(Character/isLetter %))
    frequencies
    vals
    (every? #(= % 1))))
