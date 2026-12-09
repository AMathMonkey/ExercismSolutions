module PrimeFactors
  def self.of(num)
    result = []
    while num > 1
      (2..num).each do |i|
        d, m = num.divmod(i)
        if m.zero?
          num = d
          result << i
          break
        end
      end
    end
    result
  end
end
