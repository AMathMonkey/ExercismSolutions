class CollatzConjecture
  def self.steps(n)
    raise ArgumentError.new unless n >= 1
    res = 0
    while n > 1
      if n.even?
        n /= 2
      else
        n = n * 3 + 1
      end
      res += 1
    end
    res
  end
end

