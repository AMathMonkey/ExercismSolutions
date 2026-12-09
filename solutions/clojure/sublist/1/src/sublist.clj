(ns sublist)

(defn- classify-prefix [[f1 & r1] [f2 & r2]]
  (cond 
    (and f1 f2) (if (not= f1 f2) :unequal (recur r1 r2))
    (not (or f1 f2)) :equal
    f2 :sublist
    f1 :superlist))

  (defn- flip [symbol]
    (case symbol
      :sublist :superlist
      :superlist :sublist
      symbol))

  (defn- classify-helper [small-list large-list flipper delta first-iteration]
    (let [flipped (flipper (classify-prefix small-list large-list)) 
          result (if (and (not first-iteration) (= flipped :equal)) (flipper :sublist) flipped)]
      (if (not= result :unequal) result
        (if-not (pos? delta) result
          (recur small-list (rest large-list) flipper (dec delta) false)))))

  (defn classify [list1 list2]
    (let [l1 (count list1) 
          l2 (count list2) 
          delta (abs (- l1 l2))]
      (if (<= l1 l2) 
        (classify-helper list1 list2 identity delta true)
        (classify-helper list2 list1 flip delta true))))