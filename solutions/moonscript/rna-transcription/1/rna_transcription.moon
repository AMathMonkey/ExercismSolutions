mappings = G: 'C', C: 'G', T: 'A', A: 'U'

(dna) -> table.concat [mappings[c] for c in dna\gmatch('.')]
