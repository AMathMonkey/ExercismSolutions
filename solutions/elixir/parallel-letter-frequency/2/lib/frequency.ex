defmodule Frequency do
  @doc """
  Count letter frequency in parallel.

  Returns a map of characters to frequencies.

  The number of worker processes to use can be set with 'workers'.
  """
  @spec frequency([String.t()], pos_integer) :: map
  def frequency(texts, workers) do
    merger = fn _k, v1, v2 -> v1 + v2 end
    Enum.chunk_every(texts, workers)
    |> Enum.map(fn chunk -> 
                  Task.async_stream(chunk, &frequency/1) 
                  |> Enum.reduce(%{}, fn {:ok, m}, acc -> Map.merge(m, acc, merger) end) 
                end)
    |> Enum.reduce(%{}, fn m, acc -> Map.merge(m, acc, merger) end)
  end

  defp frequency(text) do
    text
    |> String.downcase
    |> String.codepoints
    |> Enum.filter(&String.match?(&1, ~r/\p{L}/))
    |> Enum.reduce(%{}, fn c, acc -> Map.update(acc, c, 1, &(&1 + 1)) end)
  end
end
