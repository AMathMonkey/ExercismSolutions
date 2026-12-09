require 'prime'

class Prime

  def self.nth(n)
    raise ArgumentError unless n > 0
    i = 2
    primes = 0
    loop do
      if i.prime?
        primes += 1
        return i if primes == n
      end
      i += 1
    end
  end
  
end