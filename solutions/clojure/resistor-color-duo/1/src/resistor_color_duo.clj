(ns resistor-color-duo)

(def lookup 
  (zipmap 
    ["black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"]
    (range)))

(defn resistor-value
  "Returns the resistor value based on the given colors"
  [[c1 c2 & _]] (+ (* 10 (lookup c1)) (lookup c2)))
