MAPPINGS = Dict{Char, Int}()
for c in "AEIOULNRST"
    MAPPINGS[c] = 1
end
for c in "DG"
    MAPPINGS[c] = 2
end
for c in "BCMP"
    MAPPINGS[c] = 3
end
for c in "FHVWY"
    MAPPINGS[c] = 4
end
MAPPINGS['K'] = 5
for c in "JX"
    MAPPINGS[c] = 8
end
for c in "QZ"
    MAPPINGS[c] = 10
end

score(str) = sum((get(MAPPINGS, c, 0) for c in uppercase(str)), init=0)
