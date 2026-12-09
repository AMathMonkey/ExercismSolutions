lookup = [
    (1000, "M"),
    (900, "CM"),
    (500, "D"),
    (400, "CD"),
    (100, "C"),
    (90, "XC"),
    (50, "L"),
    (40, "XL"),
    (10, "X"),
    (9, "IX"),
    (5, "V"),
    (4, "IV"),
    (1, "I"),
]

function to_roman(number)
    number <= 0 && error("Number must be positive")
    Channel() do ch
        while number > 0
            (k, v) = lookup[findfirst(pair -> number >= pair[1], lookup)]
            put!(ch, v)
            number -= k
        end
    end |> join
end
