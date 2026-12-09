(ns isogram (:require [clojure.string :refer [lower-case]]))

(defn isogram? [word]
  (->> word
    lower-case
    (reduce 
     (fn [my-set c]
       (cond 
         (not (Character/isLetter c)) my-set
         (contains? my-set c) (reduced false)
         :else (conj my-set c)))
     (hash-set))
    boolean))
