defmodule CollatzConjecture do
  @doc """
  calc/1 takes an integer and returns the number of steps required to get the
  number to 1 when following the rules:
    - if number is odd, multiply with 3 and add 1
    - if number is even, divide by 2
  """
  @spec calc(input :: pos_integer()) :: non_neg_integer()
  def calc(n) when n >= 1, do: calc(n, 0)
  defp calc(n, acc) when n > 1 and rem(n, 2) == 0, do: calc(div(n, 2), acc + 1)
  defp calc(n, acc) when n > 1, do: calc(3 * n + 1, acc + 1) 
  defp calc(_, acc), do: acc
end
