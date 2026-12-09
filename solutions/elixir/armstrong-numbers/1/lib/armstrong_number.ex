defmodule ArmstrongNumber do
  @moduledoc """
  Provides a way to validate whether or not a number is an Armstrong number
  """

  @spec valid?(integer) :: boolean
  def valid?(number) do
    digits = Integer.digits(number)
    len = Enum.count(digits)
    number == digits |> Stream.map(&Integer.pow(&1, len)) |> Enum.sum
  end
end
