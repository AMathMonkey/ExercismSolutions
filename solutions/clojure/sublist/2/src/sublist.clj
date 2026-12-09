(ns sublist)

(defn- sublist? [haystack needle-length needle]
  (or
   (empty? needle)
   ((set (partition needle-length 1 haystack)) needle)))

(defn classify [list1 list2]
  (let [l1 (count list1) 
        l2 (count list2)]
    (or
     (cond 
      (= l1 l2) (when (= list1 list2) :equal)
      (> l1 l2) (when (sublist? list1 l2 list2) :superlist)
      true (when (sublist? list2 l1 list1) :sublist))
     :unequal)))
