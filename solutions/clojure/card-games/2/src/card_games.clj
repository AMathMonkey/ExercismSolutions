(ns card-games)

(defn rounds
  "Takes the current round number and returns 
   a `list` with that round and the _next two_."
  [n]
  (range n (+ n 3)))

(defn concat-rounds 
  "Takes two lists and returns a single `list` 
   consisting of all the rounds in the first `list`, 
   followed by all the rounds in the second `list`"
  [l1 l2]
  (concat l1 l2))

(defn contains-round? 
  "Takes a list of rounds played and a round number.
   Returns `true` if the round is in the list, `false` if not."
  [l n]
  (true? (some #(= % n) l)))

(defn card-average
  "Returns the average value of a hand"
  [hand]
  (/ (float (reduce + hand)) (count hand)))

(defn approx-average?
  "Returns `true` if average is equal to either one of:
  - Take the average of the _first_ and _last_ number in the hand.
  - Using the median (middle card) of the hand."
  [hand]
  (let [actual (card-average hand)
        first-last (card-average (list (first hand) (last hand)))
        middle (float (nth hand (quot (count hand) 2)))]
    (or (= actual first-last) (= actual middle))))

(defn- filter-by-index
  [predicate l]
  (->> (range 0 (count l))
    (filter predicate)
    (map (partial nth l))))

(defn average-even-odd?
  "Returns true if the average of the cards at even indexes 
   is the same as the average of the cards at odd indexes."
  [hand]
  (= 
   (card-average (filter-by-index even? hand))
   (card-average (filter-by-index odd? hand))))

(defn maybe-double-last
  "If the last card is a Jack (11), doubles its value
   before returning the hand."
  [hand]
  (let [hand-vec (vec hand)]
    (seq (update hand-vec (dec (count hand-vec)) #(if (= % 11) (* % 2) %)))))
