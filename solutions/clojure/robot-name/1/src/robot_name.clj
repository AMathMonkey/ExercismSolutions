(ns robot-name (:require [clojure.string :refer (join)]))

(defn- rand-letter []
  (char (+ (int \A) (rand-int 26))))

(defn- rand-digit []
  (Character/forDigit (rand-int 10) 10))

(def used-names (atom (hash-set)))

(defn- get-random-name []
  (let [name (join (concat
                    (repeatedly 2 rand-letter)
                    (repeatedly 3 rand-digit)))]
    (if (contains? @used-names name) (recur) name)))

(defn robot []
  (let [name (get-random-name)]
    (swap! used-names conj name)
    (atom name)))

(def robot-name deref)

(defn reset-name [rob]
  (let [new-name (get-random-name)]
    (swap! used-names #(-> % (disj (robot-name rob)) (conj new-name)))
    (reset! rob new-name)))
