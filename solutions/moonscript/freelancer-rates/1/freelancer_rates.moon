daily_rate = (hourly_rate) -> hourly_rate * 8

apply_discount = (before_discount, discount) -> before_discount * (100 - discount ) / 100

monthly_rate = (hourly_rate, discount) -> math.ceil apply_discount 22 * (daily_rate hourly_rate), discount

days_in_budget = (budget, hourly_rate, discount) -> (budget / apply_discount hourly_rate, discount) // 8

{
  :daily_rate
  :apply_discount
  :monthly_rate
  :days_in_budget
}
