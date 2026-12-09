module RunLengthEncoding exposing (decode, encode)


encode : String -> String
encode string = encode_ 'x' 0 string ""

encode_ prev count s acc =
    case String.uncons s of
        Just (c, rest) ->
            if count == 0 || c /= prev
                then encode_ c 1 rest (acc ++ (dMkstr prev count))
                else encode_ c (count + 1) rest acc
        Nothing -> acc ++ (dMkstr prev count)

dMkstr prev count =
    case count of
        0 -> ""
        1 -> String.fromChar prev
        _ -> (String.fromInt count) ++ (String.fromChar prev)

decode : String -> String
decode string = decode_ "" string ""

decode_ digits s acc =
    case String.uncons s of
        Just (c, rest) ->
            if Char.isDigit c
                then decode_ (digits ++ (String.fromChar c)) rest acc
                else decode_ "" rest (acc ++ (eMkstr digits c))
        Nothing -> acc

eMkstr digits c =
    if String.isEmpty digits
        then String.fromChar c
        else String.repeat (Maybe.withDefault 0 (String.toInt digits)) (String.fromChar c)
