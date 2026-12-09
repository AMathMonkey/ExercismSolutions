(ns proverb (:require [clojure.string :as str]))

(defn recite [items]
  (as-> items v
    (map #(str "For want of a " %1 " the " %2 " was lost.") v (rest v))
    (if (empty? items) v (concat v (list (str "And all for the want of a " (first items) "."))))
    (str/join "\n" v)))
