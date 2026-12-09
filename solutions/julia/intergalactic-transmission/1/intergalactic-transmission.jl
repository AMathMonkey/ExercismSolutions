function get_transmit_sequence(message)
    res_bits = Char[]
    bits_processed = 0
    parity = false
    for n in message
        for c in lpad(bitstring(n), 8, '0')
            push!(res_bits, c)
            c == '1' && (parity = !parity)
            bits_processed = (bits_processed + 1) % 7
            if bits_processed == 0
                push!(res_bits, parity ? '1' : '0')
                parity = false
            end
        end
    end
    if length(res_bits) % 8 != 0
        append!(res_bits, fill('0', 7 - length(res_bits) % 8))
        push!(res_bits, parity ? '1' : '0')
    end
    map(1:8:length(res_bits)) do i
        parse(Int, join(res_bits[i:i+7]), base=2)
    end
end

function decode_sequence(received_seq)
    res_bits = Char[]
    for n in received_seq
        s = collect(bitstring(n))
        sum(s .== '1') % 2 == 0 || error()
        append!(res_bits, s[1:7])
    end
    if length(res_bits) % 8 != 0
        append!(res_bits, fill('0', 8 - length(res_bits) % 8))
    end
    res = map(1:8:length(res_bits)) do i
        parse(Int, join(res_bits[i:i+7]), base=2)
    end
    if length(res) > 0 && res[end] == 0
        res[1:end-1]
    else
        res
    end
end
