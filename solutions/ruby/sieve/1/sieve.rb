class Sieve

  attr_reader :primes
  
  def initialize(n)
    marks = [false] * (n + 1)
    marks.each_with_index do |m, i|
      next if m || i < 2
      (i * 2 .. n).step(i) do |j|
        marks[j] = true
      end
    end
    @primes = marks.filter_map.with_index do |m, i|
      i unless m || i < 2
    end
  end
  
end
