USING: kernel ascii combinators combinators.short-circuit pair-rocket sequences arrays ;
IN: bob

: response ( str -- str )
    [ blank? ] trim
    [ "Fine. Be that way!" ] [
        [ "?" tail? ] [ { [ [ letter? ] any? not ] [ [ LETTER? ] any? ] } 1&& ] bi
        2array
        {
            { t t } => [ "Calm down, I know what I'm doing!" ]
            { f t } => [ "Whoa, chill out!" ]
            { t f } => [ "Sure." ]
            { f f } => [ "Whatever." ]
        } case
    ] if-empty ;
