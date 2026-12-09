ACTIONS = ["wink", "double blink", "close your eyes", "jump"]

function secret_handshake(code)
    res = []
    for i in 1:4
        (code >> (i - 1)) & 1 > 0 && push!(res, ACTIONS[i])
    end
    (code >> 4) & 1 > 0 && reverse!(res)
    res
end
