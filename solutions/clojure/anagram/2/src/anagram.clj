(ns anagram)

(defn normalize [word]
  (apply str (sort (.toLowerCase word))))

(defn anagrams-for [word prospect-list]
  (let [target (normalize word)]
    (->> prospect-list
      (filter #(not (.equalsIgnoreCase word %)))
      (filter #(= (normalize %) target)))))
