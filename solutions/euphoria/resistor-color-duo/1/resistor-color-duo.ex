constant COLORS = {
  "black",
  "brown",
  "red",
  "orange",
  "yellow",
  "green",
  "blue",
  "violet",
  "grey",
  "white"
}

public function value(sequence colors)
  return 10 * (find(colors[1], COLORS) - 1) + find(colors[2], COLORS) - 1
end function
