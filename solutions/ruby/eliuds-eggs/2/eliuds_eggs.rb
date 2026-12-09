class EliudsEggs
  def self.egg_count(n)
    return 0 unless n.positive?
    (n & 1) + self.egg_count(n >> 1)
  end
end
