(ns game-of-life)

(defn- count-neighbors [cells i j]
  (count 
   (filter #(= % 1)
     [
      (get-in cells [(inc i) j])
      (get-in cells [i (inc j)])
      (get-in cells [(inc i) (inc j)])
      (get-in cells [(dec i) j])
      (get-in cells [i (dec j)])
      (get-in cells [(dec i) (dec j)])
      (get-in cells [(dec i) (inc j)])
      (get-in cells [(inc i) (dec j)])])))

(defn tick
  "Returns the next generation of the cells."
  [cells]
  (map-indexed
    (fn [i row]
      (map-indexed 
        (fn [j cell]
          (let [neighbors (count-neighbors cells i j)]
            (if (or (= neighbors 3) (and (= cell 1) (= neighbors 2))) 1 0)))
        row))
    cells))
