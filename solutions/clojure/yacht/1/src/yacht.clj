(ns yacht)

(defn- sum-ns [dice n]
  (reduce + (filter #(= % n) dice)))

(defn score
  "Given five dice and a category, it returns the score of the dice
  for that category."
  [dice category]
  (case category
    "choice" (reduce + dice)
    "ones" (sum-ns dice 1)
    "twos" (sum-ns dice 2)
    "threes" (sum-ns dice 3)
    "fours" (sum-ns dice 4)
    "fives" (sum-ns dice 5)
    "sixes" (sum-ns dice 6)
    "four of a kind" (->> (frequencies dice)
                       (keep (fn [[n f]] (when (>= f 4) (* 4 n))))
                       (reduce +))
    "full house" (if (= (sort (vals (frequencies dice))) '(2 3)) (reduce + dice) 0)
    "little straight" (if (= (sort dice) [1 2 3 4 5]) 30 0)
    "big straight" (if (= (sort dice) [2 3 4 5 6]) 30 0)
    "yacht" (if (= (count (distinct dice)) 1) 50 0)))
