(ns elyses-destructured-enchantments)

(defn first-card
  "Returns the first card from deck."
  [[card]]
  card)

(defn second-card
  "Returns the second card from deck."
  [[_ card]]
  card)

(defn swap-top-two-cards
  "Returns the deck with first two items reversed."
  [[a b & rest]]
  (apply vector b a rest))

(defn discard-top-card
  "Returns a sequence containing the first card and
   a sequence of the remaining cards in the deck."
  [[card & rest]]
  (vector card rest))

(def face-cards
  ["jack" "queen" "king"])

(defn insert-face-cards
  "Returns the deck with face cards between its head and tail."
  [[card & rest]]
  (concat (when card [card]) face-cards rest))
