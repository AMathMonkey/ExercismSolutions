MAPPING = Dict('G' => 'C', 'C' => 'G', 'T' => 'A', 'A' => 'U')

function to_rna(dna)
    map(dna) do c
        haskey(MAPPING, c) ? MAPPING[c] : throw(ErrorException("$(c)"))
    end
end
