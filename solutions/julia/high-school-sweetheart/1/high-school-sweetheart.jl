cleanupname(name) = name |> (s -> replace(s, "-" => " ")) |> strip

firstletter(name) = name |> cleanupname |> first |> string

initial(name) = name |> firstletter |> uppercase |> (s -> "$s.")

couple(name1, name2) = "❤ $(name1 |> initial)  +  $(name2 |> initial) ❤"
