class Raindrops
  def self.convert n
    result = ""
    for f, s in {3 => "Pling", 5 => "Plang", 7 => "Plong"}
      result << s if n % f == 0
    end
    result.empty? ? n.to_s : result
  end
end