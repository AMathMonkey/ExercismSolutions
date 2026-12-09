(ns isogram (:require [clojure.string :refer [lower-case]]))

(defn isogram? [word]
  (every? (fn [[k v]] (or (= v 1) (not (Character/isLetter k)))) (frequencies (lower-case word))))
