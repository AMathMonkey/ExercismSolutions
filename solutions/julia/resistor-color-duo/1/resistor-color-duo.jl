ALL = ["black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]

function colorcode(colors)
    (findfirst((x) -> x == colors[1], ALL) - 1) * 10 + (findfirst((x) -> x == colors[2], ALL) - 1)
end
