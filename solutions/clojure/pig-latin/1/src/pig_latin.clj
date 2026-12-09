(ns pig-latin (:require [clojure.string :as str]))

(def ^:private vowels (set "aeiou"))
(def ^:private vowels-and-y (conj vowels \y))
(def ^:private initial-vowel-sounds (conj vowels "xr" "yt"))

(defn- translate-word [word]
  (if (some #(str/starts-with? word (str %)) initial-vowel-sounds) 
    (str word "ay")
    (let [init-consonants (str/join (take-while #(not (vowels-and-y %)) word))
          rest-of-word (subs word (count init-consonants))]
      (cond 
        (and (str/starts-with? rest-of-word "u") (str/ends-with? init-consonants "q"))
          (str (subs rest-of-word 1) (subs init-consonants 0 (dec (count init-consonants))) "quay")
        (and (empty? init-consonants) (str/starts-with? rest-of-word "y"))
          (str (subs rest-of-word 1) "yay")
        :else (str rest-of-word init-consonants "ay")))))

(defn translate [phrase]
  (str/join " " (map translate-word (str/split phrase #"\s+"))))
