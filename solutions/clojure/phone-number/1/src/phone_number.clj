(ns phone-number (:require [clojure.string :as str]))

(defn validate10 [digits]
  (every? #(pos? (compare (nth digits %) \1)) (list 0 3)))

(defn number [in]
  (as-> in v
    (filterv #(Character/isDigit %) v)
    (if-not (= 11 (count v)) v (when (= \1 (first v)) (rest v)))
    (if (and (= 10 (count v)) (validate10 v)) (str/join v) "0000000000")))