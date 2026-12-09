(ns run-length-encoding (:require [clojure.string :refer (join)]))

(defn- count-run [[c & rest]]
  (inc (count (take-while #(= c %) rest))))

(defn run-length-encode
  "encodes a string with run-length-encoding"
  ([plain-text] (run-length-encode plain-text '()))
  ([input result]
   (if-let [c (first input)]
     (let [times (count-run input)]
       (recur
        (drop times input)
        (cond->> result
          (> times 1) (cons times)
          :always (cons c))))
     (join (reverse result)))))
   
(defn run-length-decode
  "decodes a run-length-encoded string"
  ([cipher-text] (run-length-decode cipher-text '()))
  ([input result]
   (if (seq input) 
     (let [times-str (join (take-while #(Character/isDigit %) input))
           times (if (seq times-str) (Integer/parseInt times-str) 1)
           [c & rest] (drop (count times-str) input)]
       (recur rest (into result (repeat times c))))
     (join (reverse result)))))
