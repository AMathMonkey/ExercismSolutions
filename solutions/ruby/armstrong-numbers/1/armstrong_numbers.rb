module ArmstrongNumbers
  def self.include?(number)
    digits = number.digits
    len = digits.length
    digits.sum {|d| d ** len} == number
  end
end
