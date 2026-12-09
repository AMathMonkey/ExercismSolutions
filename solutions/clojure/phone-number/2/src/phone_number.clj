(ns phone-number (:require [clojure.string :as str]))

(defn validate10 [digits]
  (when (every? #(pos? (compare (nth digits %) \1)) '(0 3))
    digits))

(defn validate11 [digits]
  (and (= \1 (first digits)) (validate10 (subvec digits 1))))

(defn number [in]
  (let [normalized (filterv #(Character/isDigit %) in)
        result (case (count normalized)
                 10 (validate10 normalized)
                 11 (validate11 normalized)
                 nil)]
    (if result (str/join result) "0000000000")))