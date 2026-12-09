class EliudsEggs
  def self.egg_count(n)
    return 0 if n < 1
    (n & 1) + self.egg_count(n >> 1)
  end
end
