(ns anagram)

(defn count-chars [word]
  (reduce 
   (fn [acc c] (update acc (Character/toLowerCase c) #(inc (or % 0))))
   {}
   word))

(defn anagrams-for [word prospect-list]
  (let [target-count (count-chars word)]
    (->> prospect-list
      (filter #(not (.equalsIgnoreCase word %)))
      (filter #(= target-count (count-chars %))))))
