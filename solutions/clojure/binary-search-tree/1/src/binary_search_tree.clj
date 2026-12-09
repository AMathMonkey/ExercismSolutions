(ns binary-search-tree)

(defrecord Node [value left right])

(def value :value)
(def left :left) 
(def right :right)

(defn singleton [value]
  (Node. value nil nil))

(defn insert [v node]
  (let [child-id (if (<= v (value node)) left right)
        child-node (child-id node)]
    (assoc node child-id (if child-node (insert v child-node) (singleton v)))))

(defn to-list [node]
  (let [l (left node) r (right node)]
    (concat (when l (to-list l)) [(value node)] (when r (to-list r)))))

(defn from-list [[f & r]]
  (reduce #(insert %2 %1) (singleton f) r))
