defmodule RomanNumerals do
  @lookup [
    {1000, "M"},
    {900, "CM"},
    {500, "D"},
    {400, "CD"},
    {100, "C"},
    {90, "XC"},
    {50, "L"},
    {40, "XL"},
    {10, "X"},
    {9, "IX"},
    {5, "V"},
    {4, "IV"},
    {1, "I"},
  ]
  @doc """
  Convert the number to a roman number.
  """
  @spec numeral(pos_integer) :: String.t()
  def numeral(number) do
    numeral(number, "")
  end

  defp numeral(0, result), do: result
  defp numeral(n, result) do
    {k, v} = Enum.find(@lookup, fn {k, _v} -> n >= k end)
    numeral(n - k, result <> v)
  end
end
