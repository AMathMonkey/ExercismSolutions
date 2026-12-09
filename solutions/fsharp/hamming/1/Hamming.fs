module Hamming

let distance (strand1: string) (strand2: string): int option =
    if (String.length strand1) <> (String.length strand2) then 
        None
    else
        Seq.zip strand1 strand2
        |> Seq.filter (function | (c1, c2) -> c1 <> c2)
        |> Seq.length
        |> Some