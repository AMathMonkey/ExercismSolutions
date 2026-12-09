(ns rna-transcription (:use [clojure.string :only (join)]))

(def mappings {\G \C, \C \G, \T \A, \A \U})

(defn to-rna [dna]
  (join (map #(or (get mappings %) (throw (AssertionError. %))) dna)))
