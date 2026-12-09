(ns square-root)

(defn square-root
  "Calculates the square root of a number."
  [num]
  (loop [res 1]
    (if (= (* res res) num) res
      (recur (inc res)))))
