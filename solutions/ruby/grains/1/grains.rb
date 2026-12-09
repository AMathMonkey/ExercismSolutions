module Grains
  RANGE = 1..64
  
  def self.square(n)
    raise ArgumentError unless RANGE === n
    1 << (n - 1)
  end

  def self.total
    RANGE.sum {square(_1)}
  end
end