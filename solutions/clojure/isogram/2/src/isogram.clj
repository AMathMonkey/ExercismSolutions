(ns isogram (:require [clojure.string :refer [lower-case]]))

(defn isogram? [word]
  (->> word
    lower-case
    frequencies
    (every? (fn [[k v]] (or (= v 1) (not (Character/isLetter k)))))))
