(ns etl (:use [clojure.string :only (lower-case)]))

(defn- transform-one-mapping [[v strings]]
  (into {} (map #(vector (lower-case %) v) strings)))

(defn transform [source]
  (into {} (map transform-one-mapping source)))
