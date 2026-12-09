(ns robot-simulator)

(defn robot
  [coordinates bearing]
  {:bearing bearing :coordinates coordinates})

(defn update-bearing [robot direction]
  (update robot :bearing
    #(case direction
        \L (case %
             :north :west
             :east :north
             :south :east
             :west :south)
        \R (case %
             :north :east
             :east :south
             :south :west
             :west :north))))

(defn advance [robot]
  (update robot :coordinates
    #(case (get robot :bearing)
       :north (update % :y inc)
       :east (update % :x inc)
       :south (update % :y dec)
       :west (update % :x dec))))

(defn simulate
  [directions robot]
  (if (empty? directions) robot
    (let [[d & xd] directions]
      (recur xd
        (case d
          (\L \R) (update-bearing robot d)
          (advance robot))))))
