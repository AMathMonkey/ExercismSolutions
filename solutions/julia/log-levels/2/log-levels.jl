_split(msg) = split(msg, "]: ", limit=2)

message(msg) = _split(msg)[2] |> strip

log_level(msg) = _split(msg)[1] |> x -> chopprefix(x, "[") |> strip |> lowercase

reformat(msg) = "$(message(msg)) ($(log_level(msg)))"
