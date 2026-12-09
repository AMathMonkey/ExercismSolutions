defmodule Hamming do
  @doc """
  Returns number of differences between two strands of DNA, known as the Hamming Distance.

  ## Examples

  iex> Hamming.hamming_distance(~c"AAGTCATA", ~c"TAGCGATC")
  {:ok, 4}
  """
  @spec hamming_distance([char], [char]) :: {:ok, non_neg_integer} | {:error, String.t()}
  def hamming_distance([], [], acc), do: {:ok, acc}
  def hamming_distance([], _, _), do: {:error, "strands must be of equal length"}
  def hamming_distance(_, [], _), do: {:error, "strands must be of equal length"}
  def hamming_distance([a | rest_a], [b | rest_b], acc \\ 0) do
    hamming_distance(rest_a, rest_b, acc + (if a == b, do: 0, else: 1))
  end
end
