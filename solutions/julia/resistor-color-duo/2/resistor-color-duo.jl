ALL = ["black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]
lookup(color) = findfirst(==(color), ALL) - 1

colorcode(colors) = lookup(colors[1]) * 10 + lookup(colors[2])
