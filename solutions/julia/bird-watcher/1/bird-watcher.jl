today(birds_per_day) = birds_per_day[end]

increment_todays_count(birds_per_day) = (birds_per_day[end] += 1; birds_per_day)

has_day_without_birds(birds_per_day) = any(birds_per_day .== 0)

count_for_first_days(birds_per_day, num_days) = sum(birds_per_day[1:num_days])

busy_days(birds_per_day) = sum(birds_per_day .>= 5)

average_per_day(week1, week2) = (week1 .+ week2) ./ 2
