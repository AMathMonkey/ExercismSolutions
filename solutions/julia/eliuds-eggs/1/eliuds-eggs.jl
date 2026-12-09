function eggcount(number)
    res = 0
    while number > 0
        res += number & 1
        number >>= 1
    end
    res
end
