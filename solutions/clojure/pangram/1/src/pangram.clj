(ns pangram)

(defn pangram? [sentence]
  (->>
    sentence
    (mapcat #(when (Character/isLetter %) (list (Character/toLowerCase %))))
    set
    count
    (= 26)))
