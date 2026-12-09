"""
    ispangram(input)

Return `true` if `input` contains every alphabetic character (case insensitive).

"""
function ispangram(input)
    letters = Set()
    for c in input
        isletter(c) && push!(letters, lowercase(c))
    end
    length(letters) == 26
end
