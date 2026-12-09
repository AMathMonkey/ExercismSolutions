exchange_money(budget, exchange_rate) = budget / exchange_rate

get_change(budget, exchanging_value) = budget - exchanging_value

get_value_of_bills(denomination, number_of_bills) = floor(Int, number_of_bills * denomination)

get_number_of_bills(amount, denomination) = amount ÷ denomination

get_leftover_of_bills(amount, denomination) = amount % denomination

function exchangeable_value(budget, exchange_rate, spread, denomination)
    amount = exchange_money(budget, exchange_rate + exchange_rate * spread / 100)
    amount - get_leftover_of_bills(amount, denomination)
end
