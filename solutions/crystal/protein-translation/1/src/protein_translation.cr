module ProteinTranslation
  @@mappings = {
    "AUG" => "Methionine",
    "UUU" => "Phenylalanine",
    "UUC" => "Phenylalanine",
    "UUA" => "Leucine",
    "UUG" => "Leucine",
    "UCU" => "Serine",
    "UCC" => "Serine",
    "UCA" => "Serine",
    "UCG" => "Serine",
    "UAU" => "Tyrosine",
    "UAC" => "Tyrosine",
    "UGU" => "Cysteine",
    "UGG" => "Tryptophan",
    "UAA" => "STOP",
    "UAG" => "STOP",
    "UGA" => "STOP",
  }
  
  def self.proteins(strand : String) : Array(String)
    result = [] of String
    strand.chars.in_slices_of(3).each do |codon|
      codon.size == 3 || raise ArgumentError.new
      mapping = @@mappings[codon.join]? || raise ArgumentError.new
      return result if mapping == "STOP"
      result.push(mapping)
    end
    result
  end
end
