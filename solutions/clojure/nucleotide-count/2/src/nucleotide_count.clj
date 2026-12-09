(ns nucleotide-count)

(def valid-nucleotides "ACTG")
(def default-map (into {} (map #(vector % 0) valid-nucleotides)))

(defn nucleotide-counts [strand]
  (merge default-map (frequencies strand)))

(defn count-of-nucleotide-in-strand [nucleotide strand]
  (when (not (contains? default-map nucleotide)) 
    (throw (IllegalArgumentException. nucleotide)))
  (get (nucleotide-counts strand) nucleotide))