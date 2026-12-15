(ns matrix
  (:require [clojure.string :as str]))

(defn get-row
  "Returns the i-th row of the matrix."
  [matrix i]
  (map parse-long
    (str/split 
      (nth (str/split-lines matrix) (dec i))
      #"\s+")))

(defn get-column
  "Returns the i-th column of the matrix."
  [matrix i]
  (map
    #(parse-long (nth (str/split %1 #"\s+") (dec i)))
    (str/split-lines matrix)))
