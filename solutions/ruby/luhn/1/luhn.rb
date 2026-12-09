module Luhn
  def self.valid?(string)
    return false unless /^[0-9 ]+$/.match?(string)
    digits = string.scan(/[0-9]/).map(&:to_i)
    return false unless digits.length > 1
    odd = false
    sum = 0
    digits.reverse_each do |d|
      if odd
        d *= 2
        d -= 9 if d > 9
      end
      sum += d
      odd = !odd
    end
    sum % 10 == 0
  end
end
