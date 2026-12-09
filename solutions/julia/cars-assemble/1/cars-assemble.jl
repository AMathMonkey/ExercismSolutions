function success_rate(speed)
    if speed == 0
        0.0
    elseif speed <= 4
        1.0
    elseif speed <= 8
        0.9
    elseif speed <= 9
        0.8
    else
        0.77
    end 
end

production_rate_per_hour(speed) = 221 * speed * success_rate(speed)

working_items_per_minute(speed)::Int = production_rate_per_hour(speed) ÷ 60
