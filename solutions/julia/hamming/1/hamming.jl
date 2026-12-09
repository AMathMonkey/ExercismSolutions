function distance(a, b)
    length(a) == length(b) || throw(ArgumentError("Unequal argument lengths"))
    count(((x, y),) -> x != y, zip(a, b))
end
