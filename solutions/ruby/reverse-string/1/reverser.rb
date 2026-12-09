class Reverser
  def self.reverse(s)
    (s.length - 1).downto(0).map {|i| s[i]}.join
  end
end
