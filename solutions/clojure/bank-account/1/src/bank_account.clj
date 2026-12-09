(ns bank-account)

(defn open-account []
  (agent 0))

(defn close-account [a]
  (send a (constantly nil)))

(defn get-balance [a]
  (await a)
  @a)

(defn update-balance [a n]
  (send a (partial + n)))
