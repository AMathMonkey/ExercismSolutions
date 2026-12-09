(ns atbash-cipher (:require [clojure.string :refer (join)]))

(def ^:private base (int \a))

(defn- encode-char [c]
  (if-not (Character/isLetter c) c
    (as-> c v
      (Character/toLowerCase v)
      (int v)
      (- v base)
      (- 25 v)
      (+ v base)
      (char v))))

(defn encode [s]
  (->> s
    (filter #(Character/isLetterOrDigit %))
    (map encode-char)
    (partition 5 5 nil)
    (map join)
    (join \space)))
