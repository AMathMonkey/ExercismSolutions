time_to_mix_juice(juice) =
    if juice == "Pure Strawberry Joy"
        0.5
    elseif juice in ["Energizer", "Green Garden"]
        1.5
    elseif juice == "Tropical Island"
        3.0
    elseif juice == "All or Nothing"
        5.0
    else
        2.5
    end

wedges_from_lime(size) =
    if size == "small"
        6
    elseif size == "medium"
        8
    elseif size == "large"
        10
    else
        throw(DomainError(size))
    end

function limes_to_cut(needed, limes)
    res = 0
    i = 0
    for lime in limes
        res >= needed && break
        res += wedges_from_lime(lime)
        i += 1
    end
    i
end

order_times(orders) = map(time_to_mix_juice, orders)

function remaining_orders(time_left, orders)
    res = 1
    for t in order_times(orders)
        time_left > 0 || break
        time_left -= t
        res += 1
    end
    orders[res:end]
end
