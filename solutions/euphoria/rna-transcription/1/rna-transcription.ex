public function to_rna(sequence dna)
  sequence result = ""
  for i = 1 to length(dna) do
    switch dna[i] do
      case 'G' then result = append(result, 'C')
      case 'C' then result = append(result, 'G')
      case 'T' then result = append(result, 'A')
      case 'A' then result = append(result, 'U')
    end switch
  end for
  return result
end function
