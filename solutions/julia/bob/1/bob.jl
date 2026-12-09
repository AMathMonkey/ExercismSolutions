function bob(stimulus)
    stimulus = strip(stimulus)
    yelling = any(isuppercase(c) for c in stimulus) && all(!islowercase(c) for c in stimulus)
    question = endswith(stimulus, '?')
    if yelling && question
        "Calm down, I know what I'm doing!"
    elseif yelling
        "Whoa, chill out!"
    elseif question
        "Sure." 
    elseif all(isspace(c) for c in stimulus)
        "Fine. Be that way!"
    else
        "Whatever."
    end
end
