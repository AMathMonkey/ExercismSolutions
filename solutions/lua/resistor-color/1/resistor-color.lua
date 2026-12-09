local COLORS = {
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

return {
  color_code = function(color)
    for i, c in ipairs(COLORS) do
      if c == color then
        return i - 1
      end
    end
  end
}
