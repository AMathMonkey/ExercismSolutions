(ns armstrong-numbers
  (:use [clojure.math :only (pow)]))

(defn armstrong? [num]
  (let [num-str (str num)
        len (count num-str)
        armstrong-sum (reduce
                       (fn [acc c] (+ acc (int (pow (Character/digit c 10) len))))
                       0 num-str)]
    (= armstrong-sum num)))
