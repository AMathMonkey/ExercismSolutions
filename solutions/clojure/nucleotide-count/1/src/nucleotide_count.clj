(ns nucleotide-count)

(def valid-nucleotides "ACTG")

(defn count-of-nucleotide-in-strand [nucleotide strand]
  (when (not-any? #(= nucleotide %) valid-nucleotides) 
    (throw (IllegalArgumentException. nucleotide)))
  (count (filter #(= nucleotide %) strand)))

(defn nucleotide-counts [strand]
  (into {} (map #(vector % (count-of-nucleotide-in-strand % strand)) valid-nucleotides)))
