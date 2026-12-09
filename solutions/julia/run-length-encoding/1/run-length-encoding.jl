function encode(s)
    res = Union{String, Char}[]
    prev = nothing
    count = 0
    maybe_add = function()
        count > 1 && push!(res, string(count))
        count >= 1 && push!(res, prev)
    end
    for c in s
        if c == prev
            count += 1
        else
            maybe_add()
            prev = c
            count = 1
        end
    end
    maybe_add()
    join(res)
end

function decode(s)
    res = Union{String, Char}[]
    num = Char[]
    for c in s
        if isdigit(c)
            push!(num, c)
        else
            append!(res, fill(c, isempty(num) ? 1 : parse(Int, join(num))))
            num = Char[]
        end
    end
    join(res)
end
