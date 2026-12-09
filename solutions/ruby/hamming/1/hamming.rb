class Hamming
  def self.compute(s1, s2)
    raise ArgumentError.new unless s1.length == s2.length
    s1.chars.zip(s2.chars).count {_1 != _2}
  end
end
