(ns rotational-cipher (:require [clojure.string :as str]))

(defn- rotate-char [rot c]
  (if-not (Character/isLetter c) c
    (let [translation-factor (int (if (Character/isUpperCase c) \A \a))
          rotated (mod (+ (- (int c) translation-factor) rot) 26)]
      (char (+ rotated translation-factor)))))

(defn rotate [string rot]
  (->> string
    (map (partial rotate-char rot))
    (str/join)))
