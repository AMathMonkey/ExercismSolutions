defmodule PhoneNumber do
  @doc """
  Remove formatting from a phone number if the given number is valid. Return an error otherwise.
  """
  @spec clean(String.t()) :: {:ok, String.t()} | {:error, String.t()}
  def clean(raw) do
    digits = Regex.scan(~r/[0-9]/, raw) |> Enum.join
    len = String.length(digits)
    cond do 
      Regex.match?(~r/[^0-9 .()+-]/, raw) -> {:error, "must contain digits only"}
      len < 10 -> {:error, "must not be fewer than 10 digits"}
      len == 11 ->
        if String.first(digits) == "1" do
          validate_codes(String.slice(digits, 1..-1))
        else
          {:error, "11 digits must start with 1"}
        end
      len == 10 -> validate_codes(digits)
      true -> {:error, "must not be greater than 11 digits"}
    end
  end

  defp validate_codes(ten_digit) do
    n1 = String.at(ten_digit, 0)
    n2 = String.at(ten_digit, 3)
    cond do
      n1 == "1" || n1 == "0" ->
        {:error, "area code cannot start with #{if n1 == "1", do: "one", else: "zero"}"}
      n2 == "1" || n2 == "0" ->
        {:error, "exchange code cannot start with #{if n2 == "1", do: "one", else: "zero"}"}
      true -> {:ok, ten_digit}
    end
  end
end
