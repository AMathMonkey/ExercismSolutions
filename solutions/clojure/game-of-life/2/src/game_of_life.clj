(ns game-of-life)

(defn- count-neighbors [cells i j]
  (count 
    (filter #(= (get-in cells %) 1)
      [
        [(inc i) j]
        [i (inc j)]
        [(inc i) (inc j)]
        [(dec i) j]
        [i (dec j)]
        [(dec i) (dec j)]
        [(dec i) (inc j)]
        [(inc i) (dec j)]])))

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
