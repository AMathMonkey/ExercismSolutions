(ns isogram (:require [clojure.string :refer [lower-case]]))

(defn isogram? [word]
  (boolean
    (reduce 
     (fn [my-set c]
       (cond 
         (not (Character/isLetter c)) my-set
         (my-set c) (reduced false)   
         :else (conj my-set c)))
     (hash-set)
     (lower-case word))))