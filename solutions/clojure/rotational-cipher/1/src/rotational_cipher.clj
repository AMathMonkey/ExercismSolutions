(ns rotational-cipher (:require [clojure.string :as str]))

(def ^:private translation-factor (int \a))

(defn- rotate-char [rot c]
  (if-not (Character/isLetter c) c
    (let [normalized (int (Character/toLowerCase c))
          rotated (mod (+ (- normalized translation-factor) rot) 26)
          lower-result (char (+ rotated translation-factor))]
      ((if (Character/isUpperCase c) #(Character/toUpperCase %) identity) lower-result))))

(defn rotate [string rot]
  (->> string
    (map (partial rotate-char rot))
    (str/join)))
