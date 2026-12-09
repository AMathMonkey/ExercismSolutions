(ns secret-handshake)

(def ^:private mappings ["wink" "double blink" "close your eyes" "jump"])

(defn commands [num]
  (as-> (range (count mappings)) v
    (mapcat #(when (bit-test num %) (list (mappings %))) v)
    ((if (bit-test num 4) reverse identity) v)))
