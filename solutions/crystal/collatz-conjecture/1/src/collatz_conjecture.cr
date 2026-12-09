module CollatzConjecture
  def self.steps(input : Int) : Int
    raise ArgumentError.new if input < 1
    result = 0
    while input > 1
      input = input.even? ? input // 2 : input * 3 + 1
      result += 1
    end
    result
  end
end
