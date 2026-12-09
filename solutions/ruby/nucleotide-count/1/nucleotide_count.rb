class Nucleotide
  def self.from_dna(dna)
    self.new(dna)
  end

  attr_reader :histogram
  
  def initialize(dna)
    @histogram = 'ACGT'.each_char.lazy.map {[_1, 0]}.to_h
    dna.each_char do |c|
      raise ArgumentError.new("Invalid nucleotide: #{c}") unless @histogram.has_key?(c)
      @histogram[c] += 1
    end
  end

  def count(c)
    @histogram[c]
  end
end
