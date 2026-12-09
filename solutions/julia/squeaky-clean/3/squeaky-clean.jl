transform(ch) =
    if ch == '-'
        "_"
    elseif isspace(ch) || isdigit(ch)
        ""
    elseif isuppercase(ch)
        '-' * lowercase(ch)
    elseif 'α' <= lowercase(ch) <= 'ω'
        "?"
    else
        string(ch)
    end

clean(str) = join(transform(c) for c in str)
