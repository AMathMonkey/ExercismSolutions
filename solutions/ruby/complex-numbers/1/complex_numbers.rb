class ComplexNumber

  TOLERANCE = 0.00001

  attr_reader :real, :imaginary

  def initialize(real, imaginary = 0)
    @real = real.to_f
    @imaginary = imaginary.to_f
  end

  def ==(other)
    (real - other.real).abs < TOLERANCE && (imaginary - other.imaginary).abs < TOLERANCE
  end

  def +(other)
    ComplexNumber.new(real + other.real, imaginary + other.imaginary)
  end

  def -(other)
    self + ComplexNumber.new(-other.real, -other.imaginary)
  end

  def *(other)
    ComplexNumber.new(
      real * other.real - imaginary * other.imaginary, 
      imaginary * other.real + real * other.imaginary)
  end

  def /(other)
    denom = other.real ** 2 + other.imaginary ** 2
    self * ComplexNumber.new(other.real / denom, -other.imaginary / denom)
  end

  def exp
    ea = Math.exp(real)
    ComplexNumber.new(ea * Math.cos(imaginary), ea * Math.sin(imaginary))
  end

  def conjugate
    ComplexNumber.new(real, -imaginary)
  end

  def abs
    Math.sqrt(real ** 2 + imaginary ** 2)
  end
  
end