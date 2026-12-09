local ORDER = {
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

local function lookup(color)
  for i, s in ipairs(ORDER) do
    if s == color then
      return i - 1
    end
  end
end

return {
  value = function(colors)
    return 10 * lookup(colors[1]) + lookup(colors[2])
  end
}
