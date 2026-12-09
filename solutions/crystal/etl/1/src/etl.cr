module ETL
  def self.transform(input : Hash(String, Array(String))) : Hash(String, Int32)
    input.flat_map do |score, letters|
      score = score.to_i
      letters.map {|l| {l.downcase, score}}
    end.to_h
  end
end
