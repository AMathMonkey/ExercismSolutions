(ns protein-translation (:require [clojure.string :as str]))

(def ^:private codon-to-protein
  {"AUG" :methionine
   "UUU" :phenylalanine
   "UUC" :phenylalanine
   "UUA" :leucine
   "UUG" :leucine
   "UCU" :serine
   "UCC" :serine
   "UCA" :serine
   "UCG" :serine
   "UAU" :tyrosine
   "UAC" :tyrosine
   "UGU" :cysteine
   "UGC" :cysteine
   "UGG" :tryptophan
   "UAA" :stop
   "UAG" :stop
   "UGA" :stop})

(defn- protein-symbol-to-string [symbol]
  ((if (= symbol :stop) str/upper-case str/capitalize) (name symbol)))

(defn translate-codon [codon]
  (-> codon codon-to-protein protein-symbol-to-string))

(defn translate-rna [rna]
  (->> rna
    (partition 3)
    (map str/join)
    (map codon-to-protein)
    (take-while #(not (= % :stop)))
    (map protein-symbol-to-string)))
