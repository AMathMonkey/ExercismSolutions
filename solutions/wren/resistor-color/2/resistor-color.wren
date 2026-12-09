var COLORS = [
  "black",
  "brown",
  "red",
  "orange",
  "yellow",
  "green",
  "blue",
  "violet",
  "grey",
  "white",
]
var COLOR_MAP = {}
(0...COLORS.count).each {|i| COLOR_MAP[COLORS[i]] = i}

class Resistor {
  static colorCode(color) { COLOR_MAP[color] }
}