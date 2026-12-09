(ns difference-of-squares)

(defn sum-of-squares [n]
  (* n (inc n) (inc (* 2 n)) 1/6))

(defn square-of-sum [n]
  (let [sum (* n (inc n) 1/2)] (* sum sum)))

(defn difference [n]
  (- (square-of-sum n) (sum-of-squares n)))