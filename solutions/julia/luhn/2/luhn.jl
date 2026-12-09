function luhn(cardnum)
    digits = 0
    sum = 0
    odd = false
    for c in Iterators.reverse(cardnum)
        if !isdigit(c)
            !isspace(c) && (return false)
            continue
        end
        d = parse(Int, c)
        if odd
            d *= 2
            d > 9 && (d -= 9)
        end
        digits += 1
        sum += d
        odd = !odd
    end
    digits > 1 && sum % 10 == 0
end
