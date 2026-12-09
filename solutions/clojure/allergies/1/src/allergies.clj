(ns allergies)

(def allergens [:eggs :peanuts :shellfish :strawberries :tomatoes :chocolate :pollen :cats])

(defn allergies [n]
  (->> allergens
    (map vector (range))
    (keep (fn [[i a]] (when (bit-test n i) a)))))

(defn allergic-to? [n a]
  (let [i (->> allergens
            (map vector (range))
            (some (fn [[i a1]] (when (= a a1) i))))]
    (bit-test n i)))
