(ns run-length-encoding (:require [clojure.string :refer (join)]))

(defn- count-run [s]
  (when-first [c s]
    (count (take-while #(= c %) s))))

(defn run-length-encode
  "encodes a string with run-length-encoding"
  ([plain-text] (run-length-encode plain-text '()))
  ([input result]
   (if-let [f (first input)]
     (let [num (count-run input)]
       (recur
        (drop num input)
        (if (> num 1) (conj result num f) (conj result f))))
     (join (reverse result)))))
   
(defn run-length-decode
  "decodes a run-length-encoded string"
  ([cipher-text] (run-length-decode cipher-text '()))
  ([input result]
   (if (seq input) 
     (let [num-str (join (take-while #(Character/isDigit %) input))
           num (if (seq num-str) (Integer/parseInt num-str) 1)
           [c & rest] (drop (count num-str) input)]
       (recur rest (into result (repeat num c))))
     (join (reverse result)))))
