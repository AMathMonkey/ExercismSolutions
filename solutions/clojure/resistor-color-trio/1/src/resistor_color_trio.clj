(ns resistor-color-trio 
  (:use [clojure.math :only [pow]]))

(def ^:private ordering
  (list "black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"))

(defn- prefix [n]
  (condp <= n
    1e9 ["giga" (/ n 1e9)]
    1e6 ["mega" (/ n 1e6)]
    1e3 ["kilo" (/ n 1e3)]
    ["" n]))

(defn- format-n [n]
  (let [l (long n)]
    (str (if (== l n) l n))))

(defn resistor-label
  "Returns the resistor label based on the given color bands."
  [colors]
  (let [[tens ones zeroes] 
          (map 
            (fn [s] (first (keep-indexed #(when (= %2 s) %1) ordering)))
            (take 3 colors))
        [prefix divided] 
          (prefix 
            (* (+ (* tens 10) ones) (pow 10 zeroes)))]
    (str (format-n divided) " " prefix "ohm" (if (== 1 divided) "" "s"))))
